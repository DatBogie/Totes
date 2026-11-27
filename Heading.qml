import QtQuick

Text {
    id: root

    property int headingType: 0 // 0–2
    property bool bold: true
    property bool italic: false

    color: window.text
    text: "Heading"
    font.pointSize: root.headingType <= 0? 48 : (root.headingType === 1? 32 : 24)
    font.bold: root.bold
    font.italic: root.italic
}
