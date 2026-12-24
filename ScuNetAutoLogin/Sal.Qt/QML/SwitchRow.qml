import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    required property Theme theme
    property string label: ""
    property string description: ""
    property string iconName: ""
    property bool checked: false

    signal toggled(bool isChecked)

    implicitHeight: row.implicitHeight + theme.spMd * 2
    radius: theme.radiusMd
    color: rowArea.containsMouse ? theme.surfaceCardHover : "transparent"

    Behavior on color {
        ColorAnimation { duration: theme.animFast; easing.type: theme.easingStandard }
    }

    RowLayout {
        id: row
        anchors.fill: parent
        anchors.leftMargin: root.theme.spSm
        anchors.rightMargin: root.theme.spSm
        spacing: root.theme.spMd

        Rectangle {
            visible: root.iconName.length > 0
            width: 32
            height: 32
            radius: root.theme.radiusMd
            color: root.checked ? root.theme.primaryContainer : root.theme.surfaceSubtle

            Behavior on color {
                ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
            }

            VectorIcon {
                anchors.centerIn: parent
                name: root.iconName
                size: 15
                color: root.checked ? root.theme.textOnPrimaryContainer : root.theme.textSecondary
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1

            Label {
                Layout.fillWidth: true
                text: root.label
                font.pixelSize: root.theme.fontBody
                font.weight: Font.Medium
                color: root.theme.textPrimary
                elide: Text.ElideRight
            }

            Label {
                Layout.fillWidth: true
                visible: root.description.length > 0
                text: root.description
                font.pixelSize: root.theme.fontCaption
                color: root.theme.textMuted
                elide: Text.ElideRight
            }
        }

        // Custom Material 3 toggle pill
        Rectangle {
            width: 46
            height: 26
            radius: root.theme.radiusFull
            color: root.checked ? root.theme.primary : root.theme.surfaceHighest
            border.width: root.checked ? 0 : 1
            border.color: root.theme.outline

            Behavior on color {
                ColorAnimation { duration: root.theme.animNormal; easing.type: root.theme.easingStandard }
            }

            Rectangle {
                width: root.checked ? 20 : 16
                height: width
                radius: width / 2
                anchors.verticalCenter: parent.verticalCenter
                x: root.checked ? parent.width - width - 3 : 5
                color: root.checked ? root.theme.textOnPrimary : root.theme.textSecondary

                Behavior on x {
                    NumberAnimation { duration: root.theme.animNormal; easing.type: root.theme.easingEmphasized }
                }
                Behavior on width {
                    NumberAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
                }
                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast }
                }
            }
        }
    }

    MouseArea {
        id: rowArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.toggled(!root.checked)
    }
}
