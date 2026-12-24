import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    id: root

    required property Theme theme
    property string label: ""
    property string placeholder: ""
    property string iconName: ""
    property string text: ""
    property bool isPassword: false
    property bool showPassword: false
    property alias inputItem: field

    signal textEdited(string newText)
    signal submitted()

    spacing: 6

    RowLayout {
        Layout.fillWidth: true
        visible: root.label.length > 0
        spacing: root.theme.spXs

        Label {
            text: root.label
            font.pixelSize: root.theme.fontLabel
            font.weight: Font.Medium
            color: field.activeFocus ? root.theme.primary : root.theme.textSecondary

            Behavior on color {
                ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
            }
        }
    }

    Rectangle {
        id: frame
        Layout.fillWidth: true
        height: 44
        radius: root.theme.radiusMd
        color: field.activeFocus ? root.theme.surfaceCard
             : hoverHandler.hovered ? root.theme.surfaceCardHover
             : root.theme.surfaceInput
        border.width: field.activeFocus ? 2 : 1
        border.color: field.activeFocus ? root.theme.primary
                    : hoverHandler.hovered ? root.theme.outline
                    : root.theme.outlineVariant
        opacity: root.enabled ? 1.0 : 0.55

        Behavior on color {
            ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
        }
        Behavior on border.color {
            ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
        }

        HoverHandler {
            id: hoverHandler
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: root.theme.spMd
            anchors.rightMargin: root.theme.spSm
            spacing: root.theme.spSm

            VectorIcon {
                visible: root.iconName.length > 0
                name: root.iconName
                size: 16
                color: field.activeFocus ? root.theme.primary : root.theme.textMuted
            }

            TextInput {
                id: field
                Layout.fillWidth: true
                Layout.fillHeight: true
                verticalAlignment: TextInput.AlignVCenter
                text: root.text
                enabled: root.enabled
                font.pixelSize: root.theme.fontBody
                color: root.theme.textPrimary
                selectionColor: root.theme.primaryContainer
                selectedTextColor: root.theme.textOnPrimaryContainer
                clip: true
                echoMode: root.isPassword && !root.showPassword ? TextInput.Password : TextInput.Normal
                passwordCharacter: "•"
                selectByMouse: true

                onTextEdited: root.textEdited(text)
                onAccepted: root.submitted()

                Text {
                    anchors.fill: parent
                    verticalAlignment: Text.AlignVCenter
                    visible: field.text.length === 0 && !field.activeFocus && root.placeholder.length > 0
                    text: root.placeholder
                    font.pixelSize: root.theme.fontBody
                    color: root.theme.textMuted
                    elide: Text.ElideRight
                }
            }

            // Clear button (shown when hovered or focused and non-empty)
            Rectangle {
                visible: field.text.length > 0 && root.enabled && (hoverHandler.hovered || field.activeFocus)
                width: 26
                height: 26
                radius: root.theme.radiusFull
                color: clearArea.containsMouse ? root.theme.surfaceHighest : "transparent"

                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast }
                }

                VectorIcon {
                    anchors.centerIn: parent
                    name: "close"
                    size: 13
                    color: root.theme.textSecondary
                }

                MouseArea {
                    id: clearArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        field.text = ""
                        root.textEdited("")
                        field.forceActiveFocus()
                    }
                }
            }

            // Password reveal toggle
            Rectangle {
                visible: root.isPassword && root.enabled
                width: 28
                height: 28
                radius: root.theme.radiusFull
                color: eyeArea.containsMouse ? root.theme.surfaceHighest : "transparent"

                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast }
                }

                VectorIcon {
                    anchors.centerIn: parent
                    name: root.showPassword ? "eyeOff" : "eye"
                    size: 15
                    color: root.showPassword ? root.theme.primary : root.theme.textSecondary
                }

                MouseArea {
                    id: eyeArea
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.showPassword = !root.showPassword
                }
            }
        }
    }
}
