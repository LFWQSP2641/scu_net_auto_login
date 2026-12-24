import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    id: root

    required property Theme theme
    property string text: ""
    property string iconName: ""
    // "filled" | "tonal" | "outlined" | "danger"
    property string variant: "tonal"
    property var command: null
    property bool loading: false
    property int buttonHeight: 42

    signal clicked()

    readonly property bool hasCommand: command !== null && command !== undefined
    readonly property bool effectiveLoading: loading || (hasCommand && command.isRunning)
    readonly property bool effectiveEnabled: enabled
                                             && !effectiveLoading
                                             && (!hasCommand || command.canRun)

    implicitHeight: buttonHeight
    implicitWidth: contentRow.implicitWidth + theme.spXl * 2
    height: buttonHeight

    Rectangle {
        id: bg
        anchors.fill: parent
        radius: root.theme.radiusMd
        scale: mouseArea.pressed && root.effectiveEnabled ? 0.975 : 1.0
        opacity: root.effectiveEnabled || root.effectiveLoading ? 1.0 : 0.48

        color: {
            if (root.variant === "filled") {
                if (mouseArea.pressed && root.effectiveEnabled) return root.theme.primaryPressed
                if (mouseArea.containsMouse && root.effectiveEnabled) return root.theme.primaryHover
                return root.theme.primary
            }
            if (root.variant === "tonal") {
                if (mouseArea.pressed && root.effectiveEnabled) return root.theme.surfaceHighest
                if (mouseArea.containsMouse && root.effectiveEnabled) return root.theme.primaryContainer
                return root.theme.surfaceSubtle
            }
            if (root.variant === "danger") {
                if (mouseArea.containsMouse && root.effectiveEnabled) return root.theme.errorContainer
                return "transparent"
            }
            // outlined
            if (mouseArea.containsMouse && root.effectiveEnabled) return root.theme.surfaceSubtle
            return "transparent"
        }

        border.width: (root.variant === "outlined" || root.variant === "danger") ? 1 : 0
        border.color: {
            if (root.variant === "danger") {
                return mouseArea.containsMouse && root.effectiveEnabled
                       ? root.theme.error
                       : root.theme.outlineVariant
            }
            return root.theme.outline
        }

        Behavior on color {
            ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
        }
        Behavior on border.color {
            ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
        }
        Behavior on scale {
            NumberAnimation { duration: 100; easing.type: Easing.OutCubic }
        }
        Behavior on opacity {
            NumberAnimation { duration: root.theme.animFast }
        }

        readonly property color fgColor: {
            if (root.variant === "filled") return root.theme.textOnPrimary
            if (root.variant === "tonal") {
                return mouseArea.containsMouse && root.effectiveEnabled
                       ? root.theme.textOnPrimaryContainer
                       : root.theme.textPrimary
            }
            if (root.variant === "danger") {
                return mouseArea.containsMouse && root.effectiveEnabled
                       ? root.theme.error
                       : root.theme.textSecondary
            }
            return root.theme.textPrimary
        }

        RowLayout {
            id: contentRow
            anchors.centerIn: parent
            spacing: root.theme.spSm

            BusyIndicator {
                visible: root.effectiveLoading
                running: visible
                implicitWidth: 18
                implicitHeight: 18
                Material.accent: bg.fgColor
            }

            VectorIcon {
                visible: !root.effectiveLoading && root.iconName.length > 0
                name: root.iconName
                size: 16
                color: bg.fgColor
            }

            Label {
                text: root.text
                font.pixelSize: root.theme.fontBody
                font.weight: root.variant === "filled" ? Font.DemiBold : Font.Medium
                color: bg.fgColor
                elide: Text.ElideRight

                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast }
                }
            }
        }

        MouseArea {
            id: mouseArea
            anchors.fill: parent
            enabled: root.effectiveEnabled
            hoverEnabled: true
            cursorShape: root.effectiveEnabled ? Qt.PointingHandCursor : Qt.ArrowCursor
            onClicked: {
                if (root.hasCommand) {
                    root.command.execute()
                }
                root.clicked()
            }
        }
    }
}
