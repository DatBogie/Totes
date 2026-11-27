import QtQuick
import QtQuick.Controls.Basic

TabButton {
    property string btnText: "Untitled"
    property bool canClose: true
    property alias btnChecked: pushBtn.checked
    property alias btnImageLeftAlign: pushBtn.btnImageLeftAlign
    property alias btnImageColorized: pushBtn.btnImageColorized
    property alias btnImage: pushBtn.btnImage
    property alias btnImageColor: pushBtn.btnImageColor
    property alias btnCheckedImageColor: pushBtn.btnCheckedImageColor
    id: root
    background: Item {}

    anchors.bottom: parent.bottom
    anchors.top: parent.top

    signal tabChanged;

    onTabChanged: {
        pushBtn.checked = TabBar.index === root.TabBar.tabBar.currentIndex;
    }

    PushButton {
        id: pushBtn
        anchors.fill: parent
        btnTabLike: true
        btnText: root.btnText
        btnCenterText: true
        checkable: true
        checked: root.TabBar.index === root.TabBar.tabBar.currentIndex;
        btnImageLeftAlign: root.canClose
        btnImageClickable: root.canClose
        btnImageColorized: true
        btnImage: root.canClose? "assets/icons/close-small-rounded.svg" : ""
        btnImageColor: window.red

        onClicked: {
            if (root.TabBar.tabBar.currentIndex === root.TabBar.index)
                return checked = true;
            root.TabBar.tabBar.changeTab(root);
        }

        onImageClicked: {
            root.TabBar.tabBar.removeTab(root);
        }

    }
}
