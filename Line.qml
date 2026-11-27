import QtQuick

Item {
    property int thickness: 2
    property int length: 250
    property color color: window.text
    property int bottomPadding: 0
    property int topPadding: 0
    property int leftPadding: 0
    property int rightPadding: 0

    id: root

    width: root.length + root.leftPadding - root.rightPadding
    height: root.thickness + root.topPadding + root.bottomPadding

    Rectangle {
        anchors.verticalCenter: root.verticalCenter
        x: root.leftPadding
        width: root.length - root.leftPadding - root.rightPadding
        height: root.thickness
        color: root.color
    }
}
