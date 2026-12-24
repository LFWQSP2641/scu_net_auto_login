import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import Application

ApplicationWindow {
    id: root

    Theme {
        id: appTheme
    }

    Material.theme: appTheme.isDark ? Material.Dark : Material.Light
    Material.primary: appTheme.primary
    Material.accent: appTheme.primary
    Material.background: appTheme.surface
    Material.foreground: appTheme.textPrimary

    visible: true
    title: LocalizationAdaptor.getString("AppTitle")
    width: 860
    height: 600
    minimumWidth: 660
    minimumHeight: 490
    color: appTheme.surface

    property bool closeSaving: false
    property string closeError: ""
    readonly property int currentIndex: MainWindowAdaptor.currentPage === "config" ? 1 : 0

    function navigateTo(pageKey) {
        if (MainWindowAdaptor.currentPage === pageKey) {
            return
        }
        MainWindowAdaptor.currentPage = pageKey
        pageTransition.restart()
    }

    // Keyboard shortcuts for snappy Qt-style navigation
    Shortcut {
        sequence: "Ctrl+1"
        onActivated: root.navigateTo("login")
    }
    Shortcut {
        sequence: "Ctrl+2"
        onActivated: root.navigateTo("config")
    }

    onClosing: function(close) {
        if (close.accepted) {
            close.accepted = false
            if (!root.closeSaving) {
                root.closeSaving = true
                ConfigEditAdaptor.saveAndCloseQtC.execute()
            }
        }
    }

    Connections {
        target: ConfigEditAdaptor.saveAndCloseQtC

        function onIsRunningChanged() {
            if (!root.closeSaving || target.isRunning) {
                return
            }

            root.closeSaving = false
            if (ConfigEditAdaptor.saveError.length === 0) {
                Qt.quit()
            } else {
                root.closeError = ConfigEditAdaptor.saveError
            }
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Left navigation rail (compact desktop sidebar)
        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: 204
            color: appTheme.surfaceRail

            Behavior on color {
                ColorAnimation { duration: appTheme.animNormal; easing.type: appTheme.easingStandard }
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: appTheme.spMd
                spacing: appTheme.spSm

                // Brand header
                RowLayout {
                    Layout.fillWidth: true
                    Layout.topMargin: appTheme.spXs
                    Layout.bottomMargin: appTheme.spLg
                    Layout.leftMargin: appTheme.spXs
                    spacing: appTheme.spMd

                    Rectangle {
                        width: 34
                        height: 34
                        radius: appTheme.radiusMd
                        color: appTheme.primary

                        Behavior on color {
                            ColorAnimation { duration: appTheme.animNormal }
                        }

                        VectorIcon {
                            anchors.centerIn: parent
                            name: "brand"
                            size: 18
                            strokeWidth: 2.0
                            color: appTheme.textOnPrimary
                        }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 0

                        Label {
                            text: "SCUNET"
                            font.pixelSize: 14
                            font.weight: Font.Bold
                            color: appTheme.textPrimary
                        }

                        Label {
                            text: LocalizationAdaptor.getString("AppSubtitle")
                            font.pixelSize: appTheme.fontCaption
                            color: appTheme.textMuted
                        }
                    }
                }

                // Navigation items
                NavRailItem {
                    Layout.fillWidth: true
                    theme: appTheme
                    iconName: "login"
                    text: LocalizationAdaptor.getString("NavLogin")
                    shortcutHint: "Ctrl+1"
                    active: root.currentIndex === 0
                    onClicked: root.navigateTo("login")
                }

                NavRailItem {
                    Layout.fillWidth: true
                    theme: appTheme
                    iconName: "settings"
                    text: LocalizationAdaptor.getString("NavConfig")
                    shortcutHint: "Ctrl+2"
                    active: root.currentIndex === 1
                    onClicked: root.navigateTo("config")
                }

                Item {
                    Layout.fillHeight: true
                }

                // Bottom divider
                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: appTheme.outlineVariant
                }

                // Theme switcher pill
                Rectangle {
                    Layout.fillWidth: true
                    Layout.topMargin: appTheme.spXs
                    height: 36
                    radius: appTheme.radiusMd
                    color: themeToggleArea.containsMouse ? appTheme.surfaceSubtle : "transparent"

                    Behavior on color {
                        ColorAnimation { duration: appTheme.animFast }
                    }

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: appTheme.spMd
                        anchors.rightMargin: appTheme.spMd
                        spacing: appTheme.spSm

                        VectorIcon {
                            name: appTheme.modeIcon()
                            size: 15
                            color: appTheme.textSecondary
                        }

                        Label {
                            Layout.fillWidth: true
                            text: appTheme.modeTooltip()
                            font.pixelSize: appTheme.fontLabel
                            color: appTheme.textSecondary
                        }

                        Label {
                            text: appTheme.isDark ? LocalizationAdaptor.getString("ThemeDark") : LocalizationAdaptor.getString("ThemeLight")
                            font.pixelSize: 10
                            color: appTheme.textMuted
                        }
                    }

                    MouseArea {
                        id: themeToggleArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: appTheme.cycleMode()
                    }
                }
            }

            // Hairline right divider
            Rectangle {
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                anchors.right: parent.right
                width: 1
                color: appTheme.outlineVariant
            }
        }

        // Main content area with kept-alive StackLayout + subtle expressive transition
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true

            StackLayout {
                id: pageStack
                anchors.fill: parent
                currentIndex: root.currentIndex
                opacity: 1.0
                transform: Translate {
                    id: pageSlide
                    y: 0
                }

                LoginPage {
                    theme: appTheme
                }

                ConfigPage {
                    theme: appTheme
                }
            }

            ParallelAnimation {
                id: pageTransition

                NumberAnimation {
                    target: pageStack
                    property: "opacity"
                    from: 0.35
                    to: 1.0
                    duration: appTheme.animNormal
                    easing.type: appTheme.easingStandard
                }
                NumberAnimation {
                    target: pageSlide
                    property: "y"
                    from: 10
                    to: 0
                    duration: appTheme.animNormal
                    easing.type: appTheme.easingEmphasized
                }
            }

            // Floating close-save error snackbar
            StatusBanner {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: appTheme.spLg
                theme: appTheme
                shown: root.closeError.length > 0
                severity: "error"
                dismissible: true
                text: LocalizationAdaptor.getString("SaveErrorPrefix") + root.closeError
                onDismissed: root.closeError = ""
            }
        }
    }
}
