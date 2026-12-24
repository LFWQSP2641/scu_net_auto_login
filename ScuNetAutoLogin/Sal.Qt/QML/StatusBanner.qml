import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    required property Theme theme
    property bool shown: false
    property string text: ""
    // "info" | "success" | "error" | "running"
    property string severity: "info"
    property bool dismissible: false

    signal dismissed()

    readonly property color bgColor: {
        if (severity === "success") return theme.successContainer
        if (severity === "error") return theme.errorContainer
        return theme.infoContainer
    }
    readonly property color fgColor: {
        if (severity === "success") return theme.textOnSuccess
        if (severity === "error") return theme.textOnError
        return theme.textOnInfo
    }
    readonly property color accentColor: {
        if (severity === "success") return theme.success
        if (severity === "error") return theme.error
        return theme.primary
    }
    readonly property string iconName: {
        if (severity === "success") return "checkCircle"
        if (severity === "error") return "alert"
        return "info"
    }

    visible: opacity > 0.01
    opacity: shown ? 1.0 : 0.0
    implicitHeight: shown ? bannerRow.implicitHeight + theme.spMd * 2 : 0
    radius: theme.radiusMd
    color: bgColor
    border.width: 1
    border.color: Qt.alpha(accentColor, 0.35)
    clip: true

    Behavior on opacity {
        NumberAnimation { duration: theme.animNormal; easing.type: theme.easingStandard }
    }
    Behavior on implicitHeight {
        NumberAnimation { duration: theme.animNormal; easing.type: theme.easingEmphasized }
    }
    Behavior on color {
        ColorAnimation { duration: theme.animFast }
    }

    RowLayout {
        id: bannerRow
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.margins: root.theme.spMd
        spacing: root.theme.spSm

        BusyIndicator {
            visible: root.severity === "running"
            running: visible && root.shown
            implicitWidth: 16
            implicitHeight: 16
            Material.accent: root.accentColor
        }

        VectorIcon {
            visible: root.severity !== "running"
            name: root.iconName
            size: 16
            color: root.accentColor
        }

        TextEdit {
            Layout.fillWidth: true
            text: root.text
            font.pixelSize: root.theme.fontBody
            color: root.fgColor
            wrapMode: Text.Wrap
            readOnly: true
            selectByMouse: true
            selectionColor: Qt.alpha(root.accentColor, 0.25)
            selectedTextColor: root.fgColor
        }

        Rectangle {
            visible: root.dismissible
            width: 24
            height: 24
            radius: root.theme.radiusFull
            color: dismissArea.containsMouse ? Qt.alpha(root.accentColor, 0.16) : "transparent"

            VectorIcon {
                anchors.centerIn: parent
                name: "close"
                size: 12
                color: root.fgColor
            }

            MouseArea {
                id: dismissArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: root.dismissed()
            }
        }
    }
}
