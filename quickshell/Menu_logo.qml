import Quickshell
import QtQuick
import Quickshell.Widgets
import Quickshell.Io
import QtQuick.Layouts

PopupWindow {
    id: menu_logo
    visible: false
    anchor.window: null
    anchor.rect.x: 700
    anchor.rect.y: 450
    color: '#121214'
    //anchors.fill: parent
    width: 700
    height: 450
    property var _KERNEL: "kernel_ver"
    property var _DISTRO: "distro"
    property var _DISK: "?G/?G"
    property var data_items: [
        {
            name: "|USER|",
            data: Quickshell.env("USER"),
            color: "#FDFF38"
        },
        {
            name: "|KERNEL|",
            data: _KERNEL,
            color: '#ff8838'
        },
        {
            name: "|DISTRO|",
            data: _DISTRO,
            color: '#ff3838'
        },
        {
            name: "|SPACE|",
            data: _DISK,
            color: '#3874ff'
        },
    ]
    Process{
        id: shutdown
        command: ["sh", "-c", "shutdown now"]
        running: false
    }
    Process{
        id: log_out
        command: ["sh", "-c", "logout"]
        running: false
    }
    property var _options: [
        {
            id: 0,
            ico: "",
            icoColor: '#ff0303',
            name: "Shutdown",
            action: function(){
                shutdown.running = true
            }
        },
        {
            id: 1,
            name: "Log out",
            ico: "󰗽",
            icoColor: '#239cff',
            action: function(){
                log_out.running = true
            }
        },
        {
            id: 2,
            name: "Reboot",
            ico: "󰝳",
            icoColor: '#c823ff',
            action: function(){
                reboot.running = true
            }
        }
    ]
    Process{
        id: kernel_get
        command: ["sh", "-c", "uname -r"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: _KERNEL = this.text
        }
    }
    Process{
        id: reboot
        command: ["sh", "-c", "reboot"]
        running: false
    }
    Process{
        id: dstroName_get
        command: ["sh", "-c", '. /etc/os-release && printf "%s\n" "$NAME"']
        running: true

        stdout: StdioCollector {
            onStreamFinished: _DISTRO = this.text
        }
    }
    Process{
        id: diskSpace
        command: ["sh", "-c", "df -h / --output=used,size | awk 'NR==2 {print $1,\"/\",$2}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: _DISK = this.text
        }
    }
    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        color: "transparent"
        border.width: 1
        border.color: '#b0b0b5'
        antialiasing: true
        Column{
            spacing: 8
            anchors.fill: parent
            anchors.rightMargin: 10
       
            Rectangle{
                visible:true
                color:"transparent"
                width:200
                height:200
                Image{
                    anchors.centerIn: parent
                    source: "/usr/share/sddm/faces/gustavo.face.icon"
                    sourceSize.width: 220
                    sourceSize.height: 220
                    sourceClipRect: Qt.rect(20, 0, 160, 160)

                }
            }
        }
        Column{
            spacing: 8
            //anchors.fill: parent
            x: 190
            anchors.rightMargin: 10
            Text{
                text: "   "
            }
            Repeater {
                model: data_items
                
                delegate: Text{
                    required property var modelData
                    textFormat: Text.RichText
                    text: '<span style="color:' + modelData.color + '">' 
                    + modelData.name + '</span>: ' + modelData.data
                    color: "white"
                    font.pixelSize: 20
                    //anchors.right: parent.right
                }

            }
        }
        Repeater{
            model: _options
            delegate: Rectangle{
                required property var modelData
                width: 200
                height: 50
                x: 20 + modelData.id * 220
                y: 370
                color: mArea.hovered ? '#606069' : '#2a2a2e'
                
                property var _Ico: '<span style="color:' + modelData.icoColor + '; font-size:38px; vertical-align:middle;">' + modelData.ico + '</span> '

                Item {
                    anchors.centerIn: parent
                    width: childrenRect.width
                    height: 50

                    Text {
                        id: ico
                        text: modelData.ico
                        font.pixelSize: 38
                        color: modelData.icoColor
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        text: modelData.name
                        font.pixelSize: 20
                        color: "#ececed"
                        anchors.left: ico.right
                        anchors.leftMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
                HoverHandler {
                    id: mArea
                }
                MouseArea{
                    
                    anchors.fill: parent
                    onClicked: modelData.action()
                    hoverEnabled: true
                }
            }
        }
        

    }

}
