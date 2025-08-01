import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ApplicationWindow {
    visible: true
    width: 600
    height: 500
    title: "SystemMonitor"

    background: Rectangle {
        gradient: Gradient {
            GradientStop { position: 0; color: "#000000" }
            GradientStop { position: 1; color: "#c1bbf9" }
        }
    }

    ColumnLayout {
        anchors.fill: parent

        // TOP - IP PING
        Item {
            Layout.preferredHeight: parent.height * 0.6
            Layout.fillWidth: true

            Column {
                spacing: 10
                anchors.centerIn: parent

                TextField {
                    id: ipField
                    placeholderText: "Enter an IP Address"
                    width: 200
                    onAccepted: networkMonitor.targetIP = text
                }

                Button {
                    text: "Send Ping"
                    onClicked: {
                        networkMonitor.targetIP = ipField.text;
                        networkMonitor.startPing();
                    }
                    enabled: networkMonitor !== null && !networkMonitor.isPinging
                }

                Text {
                    text: networkMonitor && networkMonitor.isPinging ? "Ping in progress..." : ""
                    visible: networkMonitor.isPinging
                    color: "yellow"
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }

                Text {
                        text:
                            !networkMonitor.isPinging
                                ? "Latency: " +
                                  (networkMonitor.latency >= 0
                                      ? networkMonitor.latency + " ms"
                                      : "Timeout")
                                : ""
                        color: "white"
                    }

                Text {
                        text:
                            !networkMonitor.isPinging
                                ? "Package Loss: " + networkMonitor.packetLoss + " %"
                                : ""
                        color: "white"
                    }
            }
        }

        // BOTTOM - SYSTEM PERFORMANCE
        Item {
            Layout.preferredHeight: parent.height * 0.4
            Layout.fillWidth: true

            RowLayout {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 30

                // CPU
                ColumnLayout {
                    Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                    Layout.preferredWidth: 120

                    CircularBar {
                        value: systemInfo ? systemInfo.cpuUsage : 0
                        label: "CPU"
                        barColor: "gray"
                    }

                    Text {
                        text: "Min: " + (systemInfo ? systemInfo.minCpuUsage : "N/A") + "%"
                        font.pixelSize: 12
                        color: "white"
                        Layout.alignment: Qt.AlignHCenter
                    }

                    Text {
                        text: "Max: " + (systemInfo ? systemInfo.maxCpuUsage : "N/A") + "%"
                        font.pixelSize: 12
                        color: "white"
                        Layout.alignment: Qt.AlignHCenter
                    }
                }

                // RAM
                ColumnLayout {
                    Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                    Layout.preferredWidth: 120

                    CircularBar {
                        value: systemInfo ? systemInfo.ramUsage : 0
                        label: "RAM"
                        barColor: "gray"
                    }

                    Text {
                        text: "Min: " + (systemInfo ? systemInfo.minRamUsage : "N/A") + "%"
                        font.pixelSize: 12
                        color: "white"
                        Layout.alignment: Qt.AlignHCenter
                    }

                    Text {
                        text: "Max: " + (systemInfo ? systemInfo.maxRamUsage : "N/A") + "%"
                        font.pixelSize: 12
                        color: "white"
                        Layout.alignment: Qt.AlignHCenter
                    }
                }

                // GPU (N/A)
                ColumnLayout {
                    Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                    Layout.preferredWidth: 120

                    CircularBar {
                        value: systemInfo ? systemInfo.gpuUsage : 0
                        label: "GPU"
                        barColor: "gray"
                    }

                    Text {
                        text: "Min: N/A"
                        font.pixelSize: 12
                        color: "#888"
                        Layout.alignment: Qt.AlignHCenter
                    }

                    Text {
                        text: "Max: N/A"
                        font.pixelSize: 12
                        color: "#888"
                        Layout.alignment: Qt.AlignHCenter
                    }
                }
            }
        }
    }
}

