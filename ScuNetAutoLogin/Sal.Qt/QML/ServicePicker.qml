import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    id: root

    required property Theme theme
    property string label: ""
    property var model: []
    property string selectedValue: ""

    signal valueSelected(string value)

    spacing: 8

    Label {
        visible: root.label.length > 0
        text: root.label
        font.pixelSize: root.theme.fontLabel
        font.weight: Font.Medium
        color: root.theme.textSecondary
    }

    Flow {
        Layout.fillWidth: true
        spacing: root.theme.spSm

        Repeater {
            model: root.model

            delegate: Rectangle {
                id: chip
                required property var modelData
                readonly property bool isSelected: modelData.id === root.selectedValue

                height: 36
                width: chipRow.implicitWidth + root.theme.spLg * 2
                radius: root.theme.radiusFull
                color: isSelected
                       ? root.theme.primaryContainer
                       : chipArea.containsMouse
                         ? root.theme.surfaceHighest
                         : root.theme.surfaceInput
                border.width: 1
                border.color: isSelected ? root.theme.primary : root.theme.outlineVariant
                opacity: root.enabled ? 1.0 : 0.55
                scale: chipArea.pressed ? 0.96 : 1.0

                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
                }
                Behavior on border.color {
                    ColorAnimation { duration: root.theme.animFast; easing.type: root.theme.easingStandard }
                }
                Behavior on scale {
                    NumberAnimation { duration: 100; easing.type: Easing.OutCubic }
                }

                RowLayout {
                    id: chipRow
                    anchors.centerIn: parent
                    spacing: 6

                    VectorIcon {
                        visible: chip.isSelected
                        name: "check"
                        size: 13
                        strokeWidth: 2.4
                        color: root.theme.textOnPrimaryContainer
                    }

                    Label {
                        text: chip.modelData.name
                        font.pixelSize: root.theme.fontBody
                        font.weight: chip.isSelected ? Font.DemiBold : Font.Normal
                        color: chip.isSelected
                               ? root.theme.textOnPrimaryContainer
                               : root.theme.textPrimary
                    }
                }

                MouseArea {
                    id: chipArea
                    anchors.fill: parent
                    enabled: root.enabled
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.valueSelected(chip.modelData.id)
                }
            }
        }
    }
}
