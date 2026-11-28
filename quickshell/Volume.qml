
import Quickshell
import QtQuick
import Quickshell.Hyprland
import Quickshell.Services.Pipewire
import QtQuick.Controls
import QtMultimedia
import Quickshell.Io

PopupWindow {
    id: volume

    visible: false
    anchor.window: null
    anchor.rect.x: 600
    anchor.rect.y: 500

    color: "#121214"
    width: 600
    height: 500

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1

        color: "transparent"
        border.width: 1
        border.color: "#b0b0b5"
        antialiasing: true

        Column {
            anchors.fill: parent
            spacing: 10

            Repeater {
                model: Pipewire.nodes

                delegate: Rectangle {
                    id: volumeItem

                    required property var modelData
                    PwObjectTracker {
                        objects: [modelData]
                    }
                    width: parent.width
                    height: 80

                    visible: modelData.isSink
                             && !modelData.isStream
                             && modelData.audio !== null

                    color: hover.hovered
                           ? "#303036"
                           : "transparent"
                    SoundEffect {
                        id: moveEffect
                        source: "pop.mp3"
                        volume: 0.2
                    }
                    
                    Timer {
                        id: soundTimer
                        interval: 70
                        repeat: false
                    
                        onTriggered: {
                            moveEffect.play()
                        }
                    }
                    Text {
                        anchors.top: parent.top
                        anchors.horizontalCenter: parent.horizontalCenter

                        text: modelData.description
                        color: "white"
                        font.pixelSize: 18

                        horizontalAlignment: Text.AlignLeft
                        verticalAlignment: Text.AlignTop
                    }

                    Slider {
                        id: volumeSlider

                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: 10

                        width: parent.width * 0.8

                        from: 0
                        to: 100

                        enabled: modelData.ready
                                 && modelData.audio !== null

                        value: enabled
                               ? modelData.audio.volume * 100
                               : 0

                        onMoved: {
                            if (modelData.ready && modelData.audio) {
                                modelData.audio.volume = value / 100
                                
                                if (!soundTimer.running) {
                                    soundTimer.start()
                                }
                            }
                        }
                    }

                    HoverHandler {
                        id: hover
                    }

                    Component.onCompleted: {
                        console.log(
                            "Nodo:", modelData.description,
                            "| Ready:", modelData.ready,
                            "| Audio:", modelData.audio
                        )
                    }
                }
            }
 
               
            Rectangle {
                visible: true
                width: parent.width
                color: "transparent"
                height: 40
                MouseArea {
                    id: mouse
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: function(){
                        Quickshell.execDetached('pavucontrol')
                        volume.visible = false
                    }
                }
                Text {
                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: "Advanced settings"
                    color: mouse.containsMouse ?'#a7a7a7':'#ffffff'
                    font.pixelSize: 18
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignTop
                }
                
            }
            
        }
    }
}
