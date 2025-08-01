
import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: circularBar
    width: 120
    height: 140

    property real value: 0
    property color backgroundColor: "#333"
    property color barColor: "#00BCD4"
    property string label: ""

    Canvas {
        id: canvas
        width: 120
        height: 120
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter

        onPaint: {
            var ctx = getContext("2d");
            ctx.clearRect(0, 0, width, height);

            var centerX = width / 2;
            var centerY = height / 2;
            var radius = width / 2 - 10;

            ctx.beginPath();
            ctx.lineWidth = 12;
            ctx.strokeStyle = backgroundColor;
            ctx.arc(centerX, centerY, radius, 0, 2 * Math.PI);
            ctx.stroke();

            ctx.beginPath();
            ctx.lineWidth = 12;
            ctx.strokeStyle = barColor;
            var endAngle = (Math.min(value, 100) / 100) * 2 * Math.PI;
            ctx.arc(centerX, centerY, radius, -Math.PI / 2, endAngle - Math.PI / 2, false);
            ctx.stroke();
        }

        Connections {
            target: circularBar
            onValueChanged: {
                if (canvas.visible) canvas.requestPaint();
            }
        }
    }

    Text {
        id: valueText
        anchors.centerIn: canvas
        text: Math.round(value) + "%"
        font.pixelSize: 22
        color: "white"
    }

    Text {
        id: labelText
        text: label
        anchors.horizontalCenter: canvas.horizontalCenter
        anchors.top: canvas.bottom
        anchors.topMargin: 6
        font.pixelSize: 14
        color: "white"
    }
}
