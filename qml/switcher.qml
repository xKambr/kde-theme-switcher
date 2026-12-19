import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import "themes_data.js" as ThemeData

Window {
    id: root
    visibility: Window.FullScreen
    visible: true
    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint

    property var allThemes: ThemeData.themes
    property var filteredThemes: []
    property string activeId: ThemeData.currentId
    property var activePalette: ThemeData.activePalette
    property var previewTheme: (themeList.currentIndex >= 0 && themeList.currentIndex < filteredThemes.length)
        ? filteredThemes[themeList.currentIndex]
        : activePalette

    function hasImageFile(wp) {
        if (!wp) return false
        var lower = wp.toLowerCase()
        return lower.endsWith(".png") || lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".webp")
    }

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
            from: 0.96
            to: 1.0
            duration: 200
            easing.type: Easing.OutCubic
        }
        NumberAnimation {
            target: cardScale
            property: "yScale"
            from: 0.96
            to: 1.0
            duration: 200
            easing.type: Easing.OutCubic
        }
    }

    Image {
        anchors.fill: parent
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        opacity: 0.45
        Behavior on opacity { NumberAnimation { duration: 150 } }
        visible: root.hasImageFile(root.previewTheme.wallpaper)
        source: root.hasImageFile(root.previewTheme.wallpaper)
            ? ("file://" + root.previewTheme.wallpaper)
            : ""
    }

    Rectangle {
        anchors.fill: parent
        color: Qt.rgba(0, 0, 0, 0.32)

        MouseArea {
            anchors.fill: parent
            onClicked: Qt.quit()
        }
    }

    Rectangle {
        id: card
        anchors.centerIn: parent
        width: Math.min(parent.width * 0.78, 1060)
        height: Math.min(parent.height * 0.74, 640)
        radius: 16
        color: Qt.alpha(root.previewTheme.bg, 0.92)
        border.color: root.previewTheme.accent
        border.width: 1
        opacity: 0.0

        Behavior on color { ColorAnimation { duration: 150 } }
        Behavior on border.color { ColorAnimation { duration: 150 } }

        transform: Scale {
            id: cardScale
            origin.x: card.width / 2
            origin.y: card.height / 2
            xScale: 0.96
            yScale: 0.96
        }

        MouseArea {
            anchors.fill: parent
        }

        Keys.onEscapePressed: Qt.quit()

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 14

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: "Theme Switcher"
                    color: root.previewTheme.fg
                    font.pixelSize: 17
                    font.bold: true
                }

                Item { Layout.fillWidth: true }

                Text {
                    text: "Enter: apply · Esc or click outside: close"
                    color: root.previewTheme.muted
                    font.pixelSize: 12
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 18

                ColumnLayout {
                    Layout.preferredWidth: 320
                    Layout.fillHeight: true
                    spacing: 10

                    Rectangle {
                        Layout.fillWidth: true
                        height: 40
                        radius: 8
                        color: root.previewTheme.bg_dark
                        border.color: searchInput.activeFocus ? root.previewTheme.accent : root.previewTheme.surface
                        border.width: 1

                        TextInput {
                            id: searchInput
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12
                            verticalAlignment: TextInput.AlignVCenter
                            color: root.previewTheme.fg
                            selectionColor: root.previewTheme.selection
                            font.pixelSize: 14
                            focus: true

                            Text {
                                anchors.fill: parent
                                verticalAlignment: Text.AlignVCenter
                                text: "Search themes..."
                                color: root.previewTheme.muted
                                font.pixelSize: 14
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
                            color: root.previewTheme.selection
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
                                spacing: 8

                                Text {
                                    text: modelData.name
                                    color: root.previewTheme.fg
                                    font.pixelSize: 14
                                    font.bold: modelData.id === root.activeId
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }

                                Text {
                                    text: "active"
                                    color: root.previewTheme.accent
                                    font.pixelSize: 11
                                    visible: modelData.id === root.activeId
                                }

                                Row {
                                    spacing: 4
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
                                            width: 10
                                            height: 10
                                            radius: 5
                                            color: modelData
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    spacing: 12

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: Math.round(card.height * 0.46)
                        radius: 10
                        clip: true
                        color: root.previewTheme.bg_dark
                        border.color: root.previewTheme.surface
                        border.width: 1

                        gradient: Gradient {
                            GradientStop { position: 0.0; color: root.previewTheme.bg_dark }
                            GradientStop { position: 1.0; color: root.previewTheme.surface }
                        }

                        Image {
                            anchors.fill: parent
                            fillMode: Image.PreserveAspectCrop
                            asynchronous: true
                            visible: root.hasImageFile(root.previewTheme.wallpaper)
                            source: root.hasImageFile(root.previewTheme.wallpaper)
                                ? ("file://" + root.previewTheme.wallpaper)
                                : ""
                        }

                        Rectangle {
                            anchors.left: parent.left
                            anchors.bottom: parent.bottom
                            anchors.margins: 12
                            radius: 6
                            color: Qt.alpha(root.previewTheme.bg_dark, 0.82)
                            implicitWidth: badgeRow.implicitWidth + 18
                            implicitHeight: badgeRow.implicitHeight + 10

                            RowLayout {
                                id: badgeRow
                                anchors.centerIn: parent
                                spacing: 8

                                Text {
                                    text: root.previewTheme.name
                                    color: root.previewTheme.fg
                                    font.pixelSize: 14
                                    font.bold: true
                                }

                                Rectangle {
                                    visible: root.previewTheme.id === root.activeId
                                    radius: 4
                                    color: root.previewTheme.accent
                                    implicitWidth: activeLabel.implicitWidth + 10
                                    implicitHeight: activeLabel.implicitHeight + 4

                                    Text {
                                        id: activeLabel
                                        anchors.centerIn: parent
                                        text: "Active"
                                        color: root.previewTheme.bg_dark
                                        font.pixelSize: 10
                                        font.bold: true
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        radius: 10
                        color: root.previewTheme.bg_dark
                        border.color: root.previewTheme.surface
                        border.width: 1
                        clip: true

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 14
                            spacing: 8

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 6

                                Rectangle { width: 10; height: 10; radius: 5; color: root.previewTheme.red }
                                Rectangle { width: 10; height: 10; radius: 5; color: root.previewTheme.yellow }
                                Rectangle { width: 10; height: 10; radius: 5; color: root.previewTheme.green }

                                Text {
                                    text: "konsole — " + root.previewTheme.name
                                    color: root.previewTheme.muted
                                    font.family: "monospace"
                                    font.pixelSize: 12
                                    Layout.leftMargin: 6
                                }
                                Item { Layout.fillWidth: true }
                            }

                            Column {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                spacing: 5

                                Text {
                                    font.family: "monospace"
                                    font.pixelSize: 13
                                    textFormat: Text.RichText
                                    text: "<font color='" + root.previewTheme.muted + "'># " + root.previewTheme.name + " palette preview</font>"
                                }
                                Text {
                                    font.family: "monospace"
                                    font.pixelSize: 13
                                    textFormat: Text.RichText
                                    text: "<font color='" + root.previewTheme.green + "'>xkamber@cachyos</font> "
                                        + "<font color='" + root.previewTheme.blue + "'>theme-switch</font> "
                                        + "<font color='" + root.previewTheme.cyan + "'>--apply</font> "
                                        + "<font color='" + root.previewTheme.yellow + "'>\"" + root.previewTheme.id + "\"</font>"
                                }
                                Text {
                                    font.family: "monospace"
                                    font.pixelSize: 13
                                    textFormat: Text.RichText
                                    text: "<font color='" + root.previewTheme.purple + "'>let</font> "
                                        + "<font color='" + root.previewTheme.fg + "'>accent</font> = "
                                        + "<font color='" + root.previewTheme.accent + "'>" + root.previewTheme.accent + "</font>  "
                                        + "<font color='" + root.previewTheme.muted + "'>// " + root.previewTheme.scheme_name + "</font>"
                                }
                                Text {
                                    font.family: "monospace"
                                    font.pixelSize: 13
                                    textFormat: Text.RichText
                                    text: "<font color='" + root.previewTheme.fg_dim + "'>Targets:</font> "
                                        + "<font color='" + root.previewTheme.fg + "'>Plasma · Konsole · Ghostty · Alacritty · Fish · btop</font>"
                                }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Repeater {
                            model: [
                                root.previewTheme.bg,
                                root.previewTheme.surface,
                                root.previewTheme.selection,
                                root.previewTheme.accent,
                                root.previewTheme.red,
                                root.previewTheme.green,
                                root.previewTheme.yellow,
                                root.previewTheme.blue,
                                root.previewTheme.purple,
                                root.previewTheme.cyan
                            ]
                            delegate: Rectangle {
                                Layout.fillWidth: true
                                height: 20
                                radius: 5
                                color: modelData
                                border.color: root.previewTheme.surface
                                border.width: 1
                            }
                        }
                    }
                }
            }
        }
    }
}
