import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import "themes_data.js" as ThemeData

Window {
    id: root
    width: 460
    height: 440
    visible: true
    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint | Qt.Dialog
    modality: Qt.ApplicationModal

    property var allThemes: ThemeData.themes
    property var filteredThemes: []
    property string activeId: ThemeData.currentId
    property var activePalette: ThemeData.activePalette

    function updateFilter(query) {
        var q = query.trim().toLowerCase()
        var out = []
        for (var i = 0; i < allThemes.length; i++) {
            var t = allThemes[i]
            if (q === "" || t.name.toLowerCase().indexOf(q) !== -1 || t.id.toLowerCase().indexOf(q) !== -1) {
                out.push(t)
            }
        }
        filteredThemes = out
        if (themeList.count > 0) {
            themeList.currentIndex = 0
            themeList.positionViewAtIndex(0, ListView.Beginning)
        }
    }

    function selectCurrent() {
        if (themeList.currentIndex >= 0 && themeList.currentIndex < filteredThemes.length) {
            var chosen = filteredThemes[themeList.currentIndex]
            console.log("SELECT:" + chosen.id)
            Qt.quit()
        }
    }

    Component.onCompleted: {
        updateFilter("")
        for (var i = 0; i < filteredThemes.length; i++) {
            if (filteredThemes[i].id === activeId) {
                themeList.currentIndex = i
                themeList.positionViewAtIndex(i, ListView.Contain)
                break
            }
        }
        enterAnim.start()
        searchInput.forceActiveFocus()
    }

    ParallelAnimation {
        id: enterAnim
        NumberAnimation {
            target: card
            property: "opacity"
            from: 0.0
            to: 1.0
            duration: 200
            easing.type: Easing.OutCubic
        }
        NumberAnimation {
            target: cardScale
            property: "xScale"
            from: 0.94
            to: 1.0
            duration: 200
            easing.type: Easing.OutCubic
        }
        NumberAnimation {
            target: cardScale
            property: "yScale"
            from: 0.94
            to: 1.0
            duration: 200
            easing.type: Easing.OutCubic
        }
    }

    Rectangle {
        id: card
        anchors.fill: parent
        anchors.margins: 8
        radius: 14
        color: activePalette.bg
        border.color: activePalette.accent
        border.width: 1
        opacity: 0.0

        transform: Scale {
            id: cardScale
            origin.x: card.width / 2
            origin.y: card.height / 2
            xScale: 0.94
            yScale: 0.94
        }

        Keys.onEscapePressed: Qt.quit()

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: "Theme Switcher"
                    color: activePalette.fg
                    font.pixelSize: 15
                    font.bold: true
                }

                Item { Layout.fillWidth: true }

                Text {
                    text: "Enter: apply · Esc: close"
                    color: activePalette.muted
                    font.pixelSize: 11
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 38
                radius: 8
                color: activePalette.bg_dark
                border.color: searchInput.activeFocus ? activePalette.accent : activePalette.surface
                border.width: 1

                TextInput {
                    id: searchInput
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    verticalAlignment: TextInput.AlignVCenter
                    color: activePalette.fg
                    selectionColor: activePalette.selection
                    font.pixelSize: 13
                    focus: true

                    Text {
                        anchors.fill: parent
                        verticalAlignment: Text.AlignVCenter
                        text: "Search themes..."
                        color: activePalette.muted
                        font.pixelSize: 13
                        visible: searchInput.text.length === 0
                    }

                    onTextChanged: root.updateFilter(text)

                    Keys.onDownPressed: {
                        if (themeList.currentIndex < themeList.count - 1) {
                            themeList.currentIndex++
                            themeList.positionViewAtIndex(themeList.currentIndex, ListView.Contain)
                        }
                    }
                    Keys.onUpPressed: {
                        if (themeList.currentIndex > 0) {
                            themeList.currentIndex--
                            themeList.positionViewAtIndex(themeList.currentIndex, ListView.Contain)
                        }
                    }
                    Keys.onReturnPressed: root.selectCurrent()
                    Keys.onEnterPressed: root.selectCurrent()
                    Keys.onEscapePressed: Qt.quit()
                }
            }

            ListView {
                id: themeList
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: root.filteredThemes
                highlightFollowsCurrentItem: false
                boundsBehavior: Flickable.StopAtBounds
                spacing: 4

                ScrollBar.vertical: ScrollBar {
                    policy: ScrollBar.AsNeeded
                }

                highlight: Rectangle {
                    width: themeList.width
                    height: 48
                    radius: 8
                    color: activePalette.selection
                    y: themeList.currentItem ? themeList.currentItem.y : 0

                    Behavior on y {
                        NumberAnimation {
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
                    }
                }

                delegate: Item {
                    width: themeList.width
                    height: 48

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onEntered: themeList.currentIndex = index
                        onClicked: {
                            themeList.currentIndex = index
                            root.selectCurrent()
                        }
                    }

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 12
                        spacing: 10

                        Text {
                            text: modelData.name
                            color: activePalette.fg
                            font.pixelSize: 14
                            font.bold: modelData.id === root.activeId
                            Layout.fillWidth: true
                        }

                        Text {
                            text: "active"
                            color: activePalette.accent
                            font.pixelSize: 11
                            visible: modelData.id === root.activeId
                        }

                        Row {
                            spacing: 5
                            Repeater {
                                model: [
                                    modelData.red,
                                    modelData.green,
                                    modelData.yellow,
                                    modelData.blue,
                                    modelData.purple,
                                    modelData.cyan
                                ]
                                delegate: Rectangle {
                                    width: 11
                                    height: 11
                                    radius: 6
                                    color: modelData
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
