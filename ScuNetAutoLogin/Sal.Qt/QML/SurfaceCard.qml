import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    required property Theme theme
    property string title: ""
    property string subtitle: ""
    property string iconName: ""
    property int contentPadding: theme.spXl
    property int contentSpacing: theme.spLg
    property alias headerTrailing: trailingSlot.data
    default property alias content: bodyLayout.data

    readonly property bool hasHeader: title.length > 0 || subtitle.length > 0 || iconName.length > 0

    radius: theme.radiusXl
    color: theme.surfaceCard
    border.width: 1
    border.color: theme.outlineVariant
    implicitHeight: mainColumn.implicitHeight + contentPadding * 2

    Behavior on color {
        ColorAnimation { duration: theme.animNormal; easing.type: theme.easingStandard }
    }
    Behavior on border.color {
        ColorAnimation { duration: theme.animNormal; easing.type: theme.easingStandard }
    }

    ColumnLayout {
        id: mainColumn
        anchors.fill: parent
        anchors.margins: root.contentPadding
        spacing: root.hasHeader ? root.contentSpacing : 0

        RowLayout {
            Layout.fillWidth: true
            visible: root.hasHeader
            spacing: root.theme.spMd

            Rectangle {
                visible: root.iconName.length > 0
                width: 34
                height: 34
                radius: root.theme.radiusMd
                color: root.theme.primaryContainer

                Behavior on color {
                    ColorAnimation { duration: root.theme.animNormal; easing.type: root.theme.easingStandard }
                }

                VectorIcon {
                    anchors.centerIn: parent
                    name: root.iconName
                    size: 17
                    color: root.theme.textOnPrimaryContainer
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                Label {
                    Layout.fillWidth: true
                    visible: root.title.length > 0
                    text: root.title
                    font.pixelSize: root.theme.fontTitle
                    font.weight: Font.DemiBold
                    color: root.theme.textPrimary
                    elide: Text.ElideRight
                }

                Label {
                    Layout.fillWidth: true
                    visible: root.subtitle.length > 0
                    text: root.subtitle
                    font.pixelSize: root.theme.fontCaption
                    color: root.theme.textSecondary
                    elide: Text.ElideRight
                }
            }

            RowLayout {
                id: trailingSlot
                spacing: root.theme.spSm
            }
        }

        Rectangle {
            Layout.fillWidth: true
            visible: root.hasHeader
            height: 1
            color: root.theme.outlineVariant
            opacity: 0.7
        }

        ColumnLayout {
            id: bodyLayout
            Layout.fillWidth: true
            spacing: root.contentSpacing
        }
    }
}
