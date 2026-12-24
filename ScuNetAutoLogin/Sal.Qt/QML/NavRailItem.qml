import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    required property Theme theme
    property string text: ""
    property string iconName: ""
    property string shortcutHint: ""
    property bool active: false

    signal clicked()

    implicitHeight: 40
    radius: theme.radiusMd
    color: active
           ? theme.primaryContainer
           : hoverArea.containsMouse
             ? theme.surfaceSubtle
             : "transparent"
    scale: hoverArea.pressed ? 0.98 : 1.0

    Behavior on color {
        ColorAnimation { duration: theme.animFast; easing.type: theme.easingStandard }
    }
    Behavior on scale {
        NumberAnimation { duration: 100; easing.type: Easing.OutCubic }
    }

    // Active indicator bar on the left edge
    Rectangle {
        width: 3
        height: root.active ? 18 : 0
        radius: 2
        anchors.left: parent.left
        anchors.leftMargin: 3
        anchors.verticalCenter: parent.verticalCenter
        color: root.theme.primary
        opacity: root.active ? 1.0 : 0.0

        Behavior on height {
            NumberAnimation { duration: root.theme.animNormal; easing.type: root.theme.easingEmphasized }
        }
        Behavior on opacity {
            NumberAnimation { duration: root.theme.animFast }
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: root.theme.spMd + 2
        anchors.rightMargin: root.theme.spMd
        spacing: root.theme.spMd

        VectorIcon {
            name: root.iconName
            size: 16
            color: root.active ? root.theme.textOnPrimaryContainer : root.theme.textSecondary
        }

        Label {
            Layout.fillWidth: true
            text: root.text
            font.pixelSize: root.theme.fontBody
            font.weight: root.active ? Font.DemiBold : Font.Medium
            color: root.active ? root.theme.textOnPrimaryContainer : root.theme.textPrimary
            elide: Text.ElideRight
        }

        Label {
            visible: root.shortcutHint.length > 0 && hoverArea.containsMouse && !root.active
            text: root.shortcutHint
            font.pixelSize: 10
            color: root.theme.textMuted
        }
    }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
