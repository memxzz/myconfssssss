import Quickshell
import QtQuick

Item {
    property real margin: 5
    property bool date_mode: false

    implicitHeight: child.implicitWidth + margin * 2
    implicitWidth: child.implicitHeight + margin * 2

    anchors.centerIn: parent

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    function getText() {
        if (date_mode) {
            return "                       " + Qt.formatDateTime(new Date(), "d - MM, yy")
        } else {
            return "                   " + Qt.formatDateTime(clock.date, "h:mm AP")
        }
    }

    Rectangle {
        id: child
        anchors.fill: parent
        anchors.margins: parent.margin

        implicitWidth: 50
        implicitHeight: 50
        color: "transparent"

        Text {
            text: ""
            font.pixelSize: 30
            color: "white"
            rotation: -90
            anchors.centerIn: parent
        }

        Text {
            id: poop
            text: getText()
            font.pixelSize: 18
            color: "white"
            rotation: -90
            anchors.centerIn: parent
        }
        MouseArea {
            id: mouse
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                date_mode = !date_mode
            }
        }
    }
}