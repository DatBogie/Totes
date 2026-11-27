import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.Effects
import QtQuick.Dialogs


ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Totes")

    /* Colors */
    property color rosewater: "#f4dbd6"
    property color flamingo: "#f0c6c6"
    property color pink: "#f5bde6"
    property color mauve: "#c6a0f6"
    property color red: "#ed8796"
    property color maroon: "#ee99a0"
    property color peach: "#f5a97f"
    property color yellow: "#eed49f"
    property color green: "#a6da95"
    property color teal: "#8bd5ca"
    property color sky: "#91d7e3"
    property color sapphire: "#7dc4e4"
    property color blue: "#8aadf4"
    property color lavender: "#b7bdf8"
    property color text: "#cad3f5"
    property color subtext1: "#b8c0e0"
    property color subtext0: "#a5adcb"
    property color overlay2: "#939ab7"
    property color overlay1: "#8087a2"
    property color overlay0: "#6e738d"
    property color surface2: "#5b6078"
    property color surface1: "#494d64"
    property color surface0: "#363a4f"
    property color base: "#24273a"
    property color mantle: "#1e2030"
    property color crust: "#181926"
    property color accent: lavender
    property color transparent: "#00000000"

    property int globalCtrlSize: 25
    property int globalPadding: 5
    property int globalBorderRadius: 10
    property real globalBorderWidth: 1.0
    property real globalIconScale: .8
    property real globalModpackScale: .85
    property int globalHeaderSize: 18
    property int globalTextSize: 14

    leftPadding: window.globalPadding
    rightPadding: window.globalPadding
    topPadding: window.globalPadding
    bottomPadding: window.globalPadding

    color: window.base

    function clamp(x, min, max) {
        return x<min? min : (x>max? max : x);
    }

    property var tabButtonComponent: Qt.createComponent("TabPushButton.qml");

    menuBar: MenuBar {
        id: windowMenuBar

        Menu {
            title: qsTr("&File")
            Action {
                text: qsTr("&New Note")
            }
            Action {
                text: qsTr("New &Blank Note")
            }
        }

        Menu {
            title: qsTr("&Help")
            Action {
                text: qsTr("&About")
                onTriggered: {
                    windowAbout.visible = true;
                }
            }
        }
    }

    Window {
        id: windowAbout

        title: qsTr("About Totes")
        color: window.color
        width: 400
        height: 300
        maximumWidth: width
        maximumHeight: height
        minimumWidth: width
        minimumHeight: height

        ColumnLayout {
            anchors.fill: parent

            Heading {
                id: windowAboutHeading
                text: "Totes"
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignTop
                horizontalAlignment: Text.AlignHCenter
            }

            Line {
                length: windowAboutHeading.width
            }

            Text {
                text: "Help"
                color: window.text
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        TabBar {
            id: rootTabBar
            Layout.fillWidth: true
            Layout.preferredHeight: 25
            background: Rectangle {
                radius: window.globalBorderRadius
                color: window.mantle
            }

            TabPushButton {
                btnText: "Home"
                canClose: false
                btnImage: "assets/icons/home-rounded.svg"
                btnImageColorized: true
                btnImageColor: window.text
                btnCheckedImageColor: "black"
            }

            currentIndex: 0

            function setCurrentIndex(index) {
                let oldTab = currentItem;
                currentIndex = index;
                oldTab.tabChanged();
                currentItem.tabChanged();
            }

            function selectedTab() {
                for (let i=0; i<this.count; i++) {
                    let item = itemAt(i);
                    if (item.btnChecked === true) return item;
                }
                return null;
            }

            function changeTab(tab) {
                setCurrentIndex(tab.TabBar.index);
            }

            function removeTab(tab) {
                if (tab.TabBar.index === currentIndex)
                    if (currentIndex-1 >= 0)
                        setCurrentIndex(currentIndex-1);
                    else
                        setCurrentIndex(count-1);
                tab.destroy();
            }

            function addBlankTab() {
                if (window.tabButtonComponent.status !== Component.Ready) return;
                let tab = tabButtonComponent.createObject(this);
                if (tab !== null) {
                    addItem(tab);
                    setCurrentIndex(count-1);
                }
            }

        }

        StackLayout {
            id: rootTabStack

            currentIndex: rootTabBar.currentIndex

            Item {
                ColumnLayout {
                    Layout.fillWidth: true

                    Row {
                        Layout.fillWidth: true
                        spacing: window.globalPadding

                        Column {
                            leftPadding: window.globalPadding
                            rightPadding: window.globalPadding

                            Heading {
                                id: headingMain
                                headingType: 2
                                text: "My Notes"
                            }

                            Line {
                                length: headingMain.width
                            }
                        }

                        PushButton {
                            id: btnBlankNote
                            btnText: "New Blank Note"
                            btnImage: "assets/icons/add-rounded.svg"
                            btnImageScale: window.globalIconScale*.5

                            onClicked: {
                                rootTabBar.addBlankTab();
                            }
                        }

                        PushButton {
                            id: btnNewNote
                            btnText: "New Note..."
                        }

                        PushButton {
                            id: btnImportFile
                            btnText: "Import from File..."
                        }
                    }
                }
            }
        }
    }
}
