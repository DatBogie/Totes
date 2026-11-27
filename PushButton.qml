import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import QtQuick.Effects


Button {
    id: root
    padding: 0
    property string btnText: "Button"
    property color btnColor: window.surface1
    property color btnPressColor: window.surface0
    property color btnHoverColor: window.surface2
    property color btnImageColor: window.green
    property color btnTextColor: window.text
    property double btnImageScale: window.globalIconScale
    property int borderRadius: window.globalBorderRadius
    property string btnImage: ""
    property int btnHeight: 35
    property bool btnImageColorized: false
    property bool btnCenterText: false
    property color btnCheckedColor: window.accent
    property color btnCheckedImageColor: root.btnImageColor
    property color btnCheckedTextColor: "black"
    property bool btnImageLeftAlign: false
    property bool btnImageClickable: false
    property bool btnTabLike: false

    signal imageClicked()

    Layout.fillHeight: true
    background: Rectangle {
        color: root.checkable && root.checked? root.btnCheckedColor : (root.down? root.btnPressColor : (root.hovered? root.btnHoverColor : root.btnColor))
        radius: root.borderRadius
    }

    implicitHeight: root.btnHeight
    hoverEnabled: true

    contentItem: RowLayout {
        height: parent.height
        spacing: 0

        Button {
            id: btnIconBtn
            Layout.fillHeight: true
            Layout.preferredWidth: height
            Layout.alignment: root.btnImageLeftAlign? Qt.AlignLeft : Qt.AlignCenter
            visible: btnImage !== ""
            enabled: visible && root.btnImageClickable
            scale: root.btnImageScale
            background: Rectangle {
                color: parent.hovered && !parent.pressed? root.btnColor : root.btnPressColor
                visible: root.btnImageClickable
                radius: parent.Layout.preferredWidth/2
            }

            onClicked: {
                root.imageClicked();
            }

            hoverEnabled: true

            Image {
                id: btnIcon
                anchors.fill: parent
                source: root.btnImage
                fillMode: Image.PreserveAspectFit
            }

            MultiEffect {
                visible: root.btnImageColorized
                enabled: visible
                anchors.fill: btnIcon
                source: btnIcon
                colorization: 1.0
                colorizationColor: root.checkable && !root.btnImageClickable && root.checked? root.btnCheckedImageColor : root.btnImageColor
            }
        }

        Text {
            Layout.fillWidth: root.btnCenterText
            text: parent.parent.btnText
            horizontalAlignment: root.btnCenterText? Text.AlignHCenter : Text.AlignLeft
            color: root.checkable && root.checked? root.btnCheckedTextColor : root.btnTextColor
            rightPadding: root.btnCenterText? 0 : window.globalPadding
            leftPadding: root.btnCenterText? 0 : (btnImage === ""? window.globalPadding : 0)
        }
    }
}