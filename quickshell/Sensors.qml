import Quickshell
import QtQuick
import Quickshell.Io
Scope {
    id: sensors
    property var cpu_usage: "0%"
    property var ram_usage: "0/0Gb"
    property var battery: "0%"
    Process{
        id: proc_cpu_usage
        command: ["sh", "-c", "LC_ALL=C mpstat 1 1 | awk '$1 == \"Average:\" && $2 == \"all\" {print 100 - $6 - $NF}'"]
        running: false

        stdout: StdioCollector {
            onStreamFinished: cpu_usage = Math.round(Number(this.text))+"%"
        }
    }
    Process{
        id: proc_ram_usage
        command: ["bash", "/home/gustavo/.config/quickshell/get_ram.sh"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                ram_usage = this.text.trim()
            }
        }
    }
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: function(){
            proc_cpu_usage.running = true
            proc_ram_usage.running = true
        }
    }

}
