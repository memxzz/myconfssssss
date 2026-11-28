import Quickshell
import QtQuick
import Quickshell.Hyprland
import Quickshell.Widgets
import Quickshell.Networking
import QtQuick.Controls
import Quickshell.Services.Polkit
import Quickshell.Services.UPower 

PopupWindow {
    id: battery
    visible: false
    anchor.window: null
    anchor.rect.x: 70
    anchor.rect.y: 70
    color: '#121214'
    //anchors.fill: parent
    width: 70
    height: 70
    property bool hasBattery: UPower.devices.values.some(
        device => device.type === UPowerDeviceType.Battery
    )
    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        color: "transparent"
        border.width: 1
        border.color: '#b0b0b5'
        antialiasing: true
        Text {
            anchors.centerIn: parent
            text: UPower.displayDevice.percentage+"%"
            color: "white"
            font.pixelSize: 18
            horizontalAlignment: Text.AlignLeft
        }

    }

}
