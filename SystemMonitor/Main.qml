import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Dialogs
import QtQuick.Layouts
import QtQuick.Controls.Universal
import QtQuick.Controls.Basic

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

    // header: ToolBar{
    //     Universal.theme: Universal.Dark
    //     Universal.accent: Universal.Taupe
    //     Universal.background: Universal.Taupe
    //     Layout.alignment: Qt.AlignRight
    //     anchors.rightMargin: 2

    //     RowLayout{
    //         anchors.fill: parent
    //         anchors.centerIn:parent
    //         // Layout.alignment: Qt.AlignRight
    //         // height: 25
    //         // background
    //         ToolButton{

    //             action: Action{
    //                 text: "Send Ping"
    //                 onTriggered: ipPing.open()
    //             }
    //         }
    //         ToolButton{

    //             text: "System Performance"
    //             onClicked: sysPerf.open()

    //         }
    //         ToolButton{
    //             text: "Application Performance"
    //         }
    //     }
    // }

    // ColumnLayout {
    //     anchors.fill: parent
    SwipeView{
        id:view
        anchors.fill:parent
        currentIndex: 0


        // IP PING KISMI
        Item {
            id: ipPing
            Layout.preferredHeight: parent.height * 0.6
            Layout.fillWidth: true

            Column {
                spacing: 10
                anchors.centerIn: parent
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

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


        // SYSTEM PERFORMANCE KISMI


        Item {
            id: sysPerf
            // Layout.preferredHeight: parent.height * 0.4
            Layout.fillWidth: true

            RowLayout {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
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

        // UYGULAMA PERFORMANS GÖSTERGELERİ KISMI
        Item{
            id: appPerf
            ColumnLayout{
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
            }

        }

    }
    // footer:

    // SpinBox {
    //     id: control
    //     value: 0
    //     editable: true
    //     width: 100
    //     Layout.fillWidth: true

    //     contentItem: TextInput {
    //         z: 2
    //         text: control.textFromValue(control.value, control.locale)

    //         font: control.font
    //         color: "#21be2b"
    //         selectionColor: "#21be2b"
    //         selectedTextColor: "#ffffff"
    //         horizontalAlignment: Qt.AlignHCenter
    //         verticalAlignment: Qt.AlignVCenter

    //         readOnly: !control.editable
    //         validator: control.validator
    //         inputMethodHints: Qt.ImhFormattedNumbersOnly
    //     }

    //     up.indicator: Rectangle {
    //         x: control.mirrored ? 0 : parent.width - width
    //         height: parent.height
    //         implicitWidth: 30
    //         implicitHeight: 30
    //         color: control.up.pressed ? "#e4e4e4" : "#f6f6f6"
    //         border.color: enabled ? "#21be2b" : "#bdbebf"

    //         Text {
    //             text: "+"
    //             font.pixelSize: control.font.pixelSize * 2
    //             color: "#21be2b"
    //             anchors.fill: parent
    //             fontSizeMode: Text.Fit
    //             horizontalAlignment: Text.AlignHCenter
    //             verticalAlignment: Text.AlignVCenter
    //         }
    //     }

    //     down.indicator: Rectangle {
    //         x: control.mirrored ? parent.width - width : 0
    //         height: parent.height
    //         implicitWidth: 30
    //         implicitHeight: 30
    //         color: control.down.pressed ? "#e4e4e4" : "#f6f6f6"
    //         border.color: enabled ? "#21be2b" : "#bdbebf"

    //         Text {
    //             text: "-"
    //             font.pixelSize: control.font.pixelSize * 2
    //             color: "#21be2b"
    //             anchors.fill: parent
    //             fontSizeMode: Text.Fit
    //             horizontalAlignment: Text.AlignHCenter
    //             verticalAlignment: Text.AlignVCenter
    //         }
    //     }

    //     background: Rectangle {
    //         implicitWidth: 140
    //         border.color: "#bdbebf"
    //     }
    // }






        // Slider {
        //     id: slider
        //     value: 1
        //     from: 1
        //     to: 3
        //     anchors.centerIn: parent

        //     background: Rectangle {

        //         x: control.leftPadding
        //         y: control.topPadding + control.availableHeight / 2 - height / 2
        //         implicitWidth: 200
        //         implicitHeight: 4
        //         width: control.availableWidth
        //         height: implicitHeight
        //         radius: 2
        //         color: "#bdbebf"

        //         Rectangle {
        //             width: control.visualPosition * parent.width
        //             height: parent.height
        //             color: "#21be2b"
        //             radius: 2
        //         }
        //     }

        //     handle: Rectangle {
        //         x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        //         y: control.topPadding + control.availableHeight / 2 - height / 2
        //         implicitWidth: 26
        //         implicitHeight: 26
        //         radius: 13
        //         color: control.pressed ? "#f0f0f0" : "#f6f6f6"
        //         border.color: "#bdbebf"
        //     }
        // }


    Keys.onRightPressed: {
        if (view.currentIndex < view.count - 1)
            view.currentIndex += 1;
    }

    Keys.onLeftPressed: {
        if (view.currentIndex > 0)
            view.currentIndex -= 1;
    }

    // Sağ-sol ok butonları
    Rectangle {
        id: navOverlay
        anchors.fill: parent
        color: "transparent"
        z: 10  // En üstte olsun

        // Ortalanmış sol buton
        Rectangle {
            id: leftArrow
            width: 40; height: 100
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            radius: 5
            color: "#c1bbf9"
            opacity: 0.0
            visible: view.currentIndex > 0
            Behavior on opacity { NumberAnimation { duration: 300 } }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    if (view.currentIndex > 0)
                        view.currentIndex -= 1
                }

                onEntered: leftArrow.opacity = 0.4
                onExited: leftArrow.opacity = 0.0
            }

            Text {
                anchors.centerIn: parent
                text: "<"
                font.pixelSize: 20
                color: "black"
            }
        }

        // Ortalanmış sağ buton
        Rectangle {
            id: rightArrow
            width: 40; height: 100
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            radius: 5
            color: "#c1bbf9"
            opacity: 0.0
            visible: view.currentIndex < view.count - 1
            Behavior on opacity { NumberAnimation { duration: 300 } }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    if (view.currentIndex < view.count - 1)
                        view.currentIndex += 1
                }

                onEntered: rightArrow.opacity = 0.4
                onExited: rightArrow.opacity = 0.0
            }

            Text {
                anchors.centerIn: parent
                text: ">"
                font.pixelSize: 20
                color: "black"
            }
        }
    }

}

