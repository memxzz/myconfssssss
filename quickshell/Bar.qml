
import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import Quickshell.Networking
import Quickshell.Services.UPower 

Scope {
    Wifi_mod {
        id: wifi
    }

    Volume {
        id: volume
    }
    Sensors {
        id: sensors
    }
    Battery {
        id: battery
    }
    Menu_logo {
        id: menu_logo
    }
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: root

            required property var modelData
            screen: modelData

            anchors {
                top: true
                bottom: true
                left: true
            }

            implicitWidth: 55
            color: "transparent"
            exclusiveZone: 55

            function getStrengthIco_here(strength) {
                if (!strength || !wifi.connected) {
                    console.log(strength)
                    return "󰤭"
                }

                if (strength > 0.75)
                    return "󰤨"
                if (strength > 0.5)
                    return "󰤥"
                if (strength > 0.25)
                    return "󰤢"

                return "󰤟"
            }
            function getBatteryIco(percentage){
                if (!battery.hasBattery)
                    return"󱉝"
                
                if (percentage <= 10)
                    return"󰁺"
                if (percentage <= 30)
                    return"󰁼"
                if (percentage <= 60)
                    return"󰁿" 
                if (percentage <= 90)
                    return"󰂂" 
                
                return "󰁹"
            }
            function openPanel(panel, item) {
                var og = panel.visible

                wifi.visible = false
                volume.visible = false
                menu_logo.visible = false
                panel.anchor.window = root

                let pos = item.mapToItem(root.contentItem, 0, 0)

                panel.anchor.rect.x = pos.x + 55
                panel.anchor.rect.y = pos.y

                panel.visible = !og
            }

            property var actual_external_window_id
            property var mouse_pos: [0, 0]
            property var up_items: [
                {
                    ico: "󰤨",
                    name: "logo",
                    customIco: false,
                    active: false,

                    action: function(item) {
                        openPanel(menu_logo,item)
                        actual_external_window_id = menu_logo
                    }
                },
                {
                    ico: "",
                    name: "cpu",
                    customText: true,
                    customIco: true,
                    rotation: -90,
                    active: true,
                    customIcoFunc: function(){
                        return "   "+sensors.cpu_usage
                    },
                    
                },
                {
                    ico: "",
                    name: "ram",
                    customText: true,
                    customIco: true,
                    rotation: -90,
                    active: true,
                    customIcoFunc: function(){
                        return "[]:   "+sensors.ram_usage+"                  "
                    },
                    
                }
            ]
            property var down_items: [
                {
                    ico: "󰤨",
                    name: "wifi",
                    customIco: true,
                    active: true,
                    customIcoFunc: function() {
                        return getStrengthIco_here(
                            wifi.network_selected?.signalStrength ?? 0
                        )
                    },

                    action: function(item) {
                        openPanel(wifi,item)
                        actual_external_window_id = wifi
                    }
                },
                {
                    ico: "󰕾",
                    name: "volume",
                    active: true,
                    action: function(item) {
                        openPanel(volume,item)
                    }
                },
                {
                    ico: "󰁹",
                    name: "battery",
                    customIco: true,
                    active: false,
                    customIcoFunc: function() {
                        return getBatteryIco(UPower.displayDevice.percentage)
                    },
                
                    action: function(item) {
                        openPanel(battery,item)
                        actual_external_window_id = battery
                    }
                },
                {
                    ico: "󰂚",
                    name: "notif",
                    active: true,
                    action: function() {
                    }
                }
            ]

            function getStrengthIco(strength) {
                if (!strength)
                    return "󰤭"
                if (strength > 0.75)
                    return "󰤨"
                if (strength > 0.5)
                    return "󰤥"
                if (strength > 0.25)
                    return "󰤢"

                return "󰤟"
            }

            Rectangle {
                anchors.fill: parent
                color: "#121214"
                id: logo
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 15

                    
                    Item { //logo
                        Layout.fillWidth: true

                        Text {
                            text: "󰣇"
                            color: "white"
                            font.pixelSize: 43
                            anchors.centerIn: parent
                            anchors.verticalCenterOffset: 25
                        }
                        MouseArea {
                            //anchors.fill: parent
                            width: 300
                            height: 50
                            hoverEnabled: true
                            onPositionChanged: (mouse) => {
                                mouse_pos[0] = mouse.x
                                mouse_pos[1] = mouse.y
                            }
                            onClicked: {
                                console.log("poop")
                                up_items[0].action(logo)
                            }
                        }
                    }

                    Item {
                        Layout.preferredHeight: 45
                    }

                    // Workspaces
                    Repeater {
                        model: Hyprland.workspaces

                        delegate: Text {
                            required property var modelData

                            property bool isFocused:
                                modelData.id === Hyprland.focusedWorkspace?.id

                            property bool isEmpty:
                                !Hyprland.toplevels.values.some(
                                    window => window.workspace?.id === modelData.id
                                )

                            text: {
                                if (modelData.focused)
                                    return ""

                                if (isEmpty)
                                    return ""
                                else
                                    return ""
                            }

                            color: "white"
                            font.pixelSize: 24
                            Layout.alignment: Qt.AlignHCenter
                        }
                    }
                    Item {
                        Layout.preferredHeight: 25
                    }
                    // up_items
                    Repeater {
                        model: root.up_items

                        delegate: Item {
                            id: iconItem

                            Layout.preferredWidth: 35
                            Layout.preferredHeight: 30
                            Layout.alignment: Qt.AlignHCenter
                            visible: modelData.active
                            Text {
                                anchors.centerIn: parent

                                text: modelData.customIco
                                    ? modelData.customIcoFunc()
                                    : modelData.ico

                                color: "white"
                                rotation: modelData.rotation 
                                        ? modelData.rotation 
                                        : 0
                                font.pixelSize: 18
                            }

                            MouseArea {
                                anchors.fill: parent

                                onPositionChanged: (mouse) => {
                                    mouse_pos[0] = mouse.x
                                    mouse_pos[1] = mouse.y
                                }

                                onClicked: modelData.action(iconItem)
                            }
                        }
                    }

                    // Espaciador
                    Item {
                        Layout.fillHeight: true
                    }

                    // System tray
                    SystemTray {
                        offsetX: 0
                        offsetY: -80
                    }

                    // Reloj
                    Item {
                        Layout.preferredHeight: 35
                        Layout.alignment: Qt.AlignHCenter

                        Clock {id:clock_obj}
                    }

                    // Iconos inferiores
                    Repeater {
                        model: root.down_items

                        delegate: Item {
                            id: iconItem

                            Layout.preferredWidth: 35
                            Layout.preferredHeight: 30
                            Layout.alignment: Qt.AlignHCenter
                            visible: modelData.active
                            Text {
                                anchors.centerIn: parent

                                text: modelData.customIco
                                    ? modelData.customIcoFunc()
                                    : modelData.ico

                                color: "white"
                                font.pixelSize: 22
                            }

                            MouseArea {
                                anchors.fill: parent

                                onPositionChanged: (mouse) => {
                                    mouse_pos[0] = mouse.x
                                    mouse_pos[1] = mouse.y
                                }

                                onClicked: modelData.action(iconItem)
                            }
                        }
                    }
                }

                // Centro
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 15
                }
            }
        }
    }
}
