import Quickshell
import QtQuick

FloatingWindow {
    visible: true
    width: 300
    height: 200

    AnimatedImage {
        anchors.centerIn: parent
        source: "file:///home/yourname/Pictures/animation.gif"
        playing: true
    }
}
