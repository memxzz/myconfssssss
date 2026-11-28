import Quickshell
import QtQuick
import Quickshell.Hyprland
import Quickshell.Widgets
import Quickshell.Networking
import QtQuick.Controls
import Quickshell.Services.Polkit

PopupWindow {
    id: wifi
    visible: false
    anchor.window: null
    anchor.rect.x: 300
    anchor.rect.y: 300
    color: '#121214'
    //anchors.fill: parent
    width: 300
    height: 300
    property var network_selected
    property bool connected: true
    readonly property var wifiDevice: {
        for (let device of Networking.devices.values) {
            console.log("Dispositivo:", device.name)

            if (device.type === DeviceType.Wifi) {
                return device;
            }
        }

        return null;
    }
    function getStrengthIco(strength) {
        if (!strength){
            return "󰤭"
        }
            
        if (strength > 0.75)
            return "󰤨" // max
        if (strength > 0.5)
            return "󰤥" // good
        if (strength > 0.25)
            return "󰤢" // mid
        return "󰤟" // bad
    }
    function refreshActiveNetwork() {
        network_selected = null

        if (!wifiDevice || !wifiDevice.connected)
            return

        for (let network of wifiDevice.networks.values) {
            if (network.connected) {
                network_selected = network
                connected = true
                break
            }
        }
    }
    function connect_to_network(network){
        console.log('Attempting to connect to:',network.name)
        console.log('Security: ',network.security)
        network.connect()
        network_selected = network
        connected = true
    }
    function getIcoIfConnected(connected){
        if (connected){
            return "󰄬"
        }
        return ""
    }
    Component.onCompleted: {
        console.log("Cantidad:", Networking.devices.values.length)

        if (wifiDevice) {
            console.log("WiFi encontrado:", wifiDevice.name)
            wifiDevice.scannerEnabled = true
            refreshActiveNetwork()
        }
    }
    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        color: "transparent"
        border.width: 1
        border.color: '#b0b0b5'
        antialiasing: true
        Column {
            anchors.fill: parent
            spacing: 10
            Repeater {
                model: wifiDevice ? wifiDevice.networks : []
                
                delegate: Rectangle {
                    id: network

                    required property var modelData

                    width: parent.width
                    height: 40
                    color: mouse.containsMouse ? "#303036" : "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: getStrengthIco(modelData.signalStrength)+"  "+modelData.name+ "  " + getIcoIfConnected(modelData.connected)
                        color: "white"
                        font.pixelSize: 18
                        horizontalAlignment: Text.AlignLeft
                    }

                    Connections {
                        target: network.modelData

                        function onConnectionFailed(reason) {
                            console.log("Error al conectar:", toString(reason))
                            connected = false
                        }
                       function onConnectedChanged() {
                            wifi.refreshActiveNetwork()
                        }
                    }
                    MouseArea {
                        id: mouse
                        anchors.fill: parent
                        hoverEnabled: true

                        onClicked: {
                            console.log("security:",modelData.security)
                            console.log("Seleccionaste:", modelData.name)
                            connect_to_network(modelData)
                            
                        }
                    }
                }
            }
            Connections {
                target: wifi.wifiDevice

                function onConnectedChanged() {
                    wifi.refreshActiveNetwork()
                    console.log("Estado WiFi:", wifi.wifiDevice.connected)
                }
            }
        }

    }

}
