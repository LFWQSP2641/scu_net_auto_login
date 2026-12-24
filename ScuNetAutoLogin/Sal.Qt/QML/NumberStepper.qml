import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

RowLayout {
    id: root

    required property Theme theme
    property string label: ""
    property string hint: ""
    property string unit: ""
    property int value: 0
    property int minimumValue: 0
    property int maximumValue: 2147483647
    property int step: 1

    signal valueEdited(int newValue)

    function commit(candidate) {
        const clamped = Math.max(root.minimumValue, Math.min(root.maximumValue, candidate))
        if (clamped !== root.value) {
            root.valueEdited(clamped)
        }
    }

    spacing: theme.spMd

    ColumnLayout {
        Layout.fillWidth: true
        spacing: 2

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
            visible: root.hint.length > 0
            text: root.hint
            font.pixelSize: root.theme.fontCaption
            color: root.theme.textMuted
            elide: Text.ElideRight
        }
    }

    Rectangle {
        id: stepperBox
        implicitWidth: 164
        height: 36
        radius: root.theme.radiusMd
        color: numInput.activeFocus ? root.theme.surfaceCard : root.theme.surfaceInput
        border.width: numInput.activeFocus ? 2 : 1
        border.color: numInput.activeFocus ? root.theme.primary : root.theme.outlineVariant

        Behavior on border.color {
            ColorAnimation { duration: root.theme.animFast }
        }
        Behavior on color {
            ColorAnimation { duration: root.theme.animFast }
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 4
            anchors.rightMargin: 4
            spacing: 2

            // Decrement button
            Rectangle {
                width: 28
                height: 28
                radius: root.theme.radiusSm
                color: decArea.containsMouse && root.value > root.minimumValue
                       ? root.theme.surfaceHighest
                       : "transparent"
                opacity: root.value > root.minimumValue ? 1.0 : 0.35

                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast }
                }

                VectorIcon {
                    anchors.centerIn: parent
                    name: "minus"
                    size: 13
                    color: root.theme.textPrimary
                }

                MouseArea {
                    id: decArea
                    anchors.fill: parent
                    enabled: root.value > root.minimumValue
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.commit(root.value - root.step)
                }
            }

            TextInput {
                id: numInput
                Layout.fillWidth: true
                Layout.fillHeight: true
                horizontalAlignment: TextInput.AlignHCenter
                verticalAlignment: TextInput.AlignVCenter
                text: root.value.toString()
                font.pixelSize: root.theme.fontBody
                font.weight: Font.Medium
                color: root.theme.textPrimary
                selectionColor: root.theme.primaryContainer
                selectedTextColor: root.theme.textOnPrimaryContainer
                selectByMouse: true
                validator: IntValidator {
                    bottom: root.minimumValue
                    top: root.maximumValue
                }

                onTextEdited: {
                    if (acceptableInput) {
                        root.valueEdited(Number(text))
                    }
                }
                onEditingFinished: {
                    if (!acceptableInput) {
                        text = root.value.toString()
                    }
                }
                Keys.onUpPressed: root.commit(root.value + root.step)
                Keys.onDownPressed: root.commit(root.value - root.step)
            }

            Label {
                visible: root.unit.length > 0
                text: root.unit
                font.pixelSize: root.theme.fontCaption
                color: root.theme.textMuted
                rightPadding: 2
            }

            // Increment button
            Rectangle {
                width: 28
                height: 28
                radius: root.theme.radiusSm
                color: incArea.containsMouse && root.value < root.maximumValue
                       ? root.theme.surfaceHighest
                       : "transparent"
                opacity: root.value < root.maximumValue ? 1.0 : 0.35

                Behavior on color {
                    ColorAnimation { duration: root.theme.animFast }
                }

                VectorIcon {
                    anchors.centerIn: parent
                    name: "plus"
                    size: 13
                    color: root.theme.textPrimary
                }

                MouseArea {
                    id: incArea
                    anchors.fill: parent
                    enabled: root.value < root.maximumValue
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: root.commit(root.value + root.step)
                }
            }
        }
    }
}
