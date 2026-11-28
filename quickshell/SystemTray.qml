

import Quickshell
import QtQuick
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Column {
    id: sysTray
    spacing: open ? 1 : -40 // Separación entre iconos

    property var items_opacity: 0
    property var open: false
    property int offsetX: 0
    property int offsetY: 0

    transform: Translate {
        x: sysTray.offsetX
        y: sysTray.offsetY
    }
    function getIco(){
        if (sysTray.open){
            return ""
        }else{
            return ""
        }
    }
    NumberAnimation {
        id: spacingAnimation
        target: sysTray
        property: "spacing"
        duration: 500
        easing.type: Easing.OutCubic
    }
    NumberAnimation {
        id: opacityAnimation
        target: sysTray
        property: "items_opacity"
        duration: 500
        easing.type: Easing.OutCubic
    }

    function toggle() {
        spacingAnimation.stop()
        spacingAnimation.from = sysTray.spacing
        spacingAnimation.to = open ? -30 : 1

        opacityAnimation.stop()
        opacityAnimation.from = sysTray.items_opacity
        opacityAnimation.to = open ? 0 : 1
        open = !open
        spacingAnimation.start()
        opacityAnimation.start()
    }
    Repeater {
        model: SystemTray.items

        delegate: Item {
            id: trayItem

            width: 35
            height: 35
            property string trayName:
                modelData.title || modelData.tooltipTitle || modelData.id
            IconImage {
                anchors.centerIn: parent
                source: modelData.icon
                implicitSize: 25
                opacity: sysTray.items_opacity
            }
            QsMenuAnchor {
                id: menuAnchor
                anchor.item: parent
                menu: modelData.menu
            }
            visible: sysTray.open || sysTray.spacing > -25
            MouseArea {
                id: mouse_area
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                hoverEnabled: true
                onClicked: mouse => {
                    if (mouse.button === Qt.RightButton && modelData.hasMenu)
                        menuAnchor.open()
                    else if (mouse.button === Qt.LeftButton)
                        modelData.activate()
                }
            }
            
            
        }
    }
    
    Text {
        text: " "+getIco()
        color: "white"
        font.pixelSize: 29
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked: function(){
                sysTray.toggle()
            }
        }
    }
}
