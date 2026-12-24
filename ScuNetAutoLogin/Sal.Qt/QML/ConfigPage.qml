import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Application

Item {
    id: root

    required property Theme theme

    ScrollView {
        id: scrollView
        anchors.fill: parent
        clip: true
        contentWidth: availableWidth

        ColumnLayout {
            width: scrollView.availableWidth
            spacing: root.theme.spLg

            Item { Layout.preferredHeight: root.theme.spXs }

            // Page header
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 640
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                spacing: root.theme.spMd

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        text: LocalizationAdaptor.getString("NavConfig")
                        font.pixelSize: root.theme.fontDisplay
                        font.weight: Font.Bold
                        color: root.theme.textPrimary
                    }

                    Label {
                        text: LocalizationAdaptor.getString("ConfigSubtitle")
                        font.pixelSize: root.theme.fontLabel
                        color: root.theme.textSecondary
                    }
                }

                // Auto-save indicator pill
                Rectangle {
                    height: 28
                    width: autoSaveRow.implicitWidth + root.theme.spMd * 2
                    radius: root.theme.radiusFull
                    color: root.theme.surfaceSubtle
                    border.width: 1
                    border.color: root.theme.outlineVariant

                    RowLayout {
                        id: autoSaveRow
                        anchors.centerIn: parent
                        spacing: 6

                        VectorIcon {
                            name: "check"
                            size: 12
                            strokeWidth: 2.3
                            color: root.theme.success
                        }

                        Label {
                            text: LocalizationAdaptor.getString("LabelAutoSave")
                            font.pixelSize: root.theme.fontCaption
                            font.weight: Font.Medium
                            color: root.theme.textSecondary
                        }
                    }
                }
            }

            // Account section
            SurfaceCard {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 640
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                theme: root.theme
                iconName: "user"
                title: LocalizationAdaptor.getString("CardAccountTitle")
                subtitle: LocalizationAdaptor.getString("CardAccountSubtitle")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: root.theme.spMd

                    FieldInput {
                        Layout.fillWidth: true
                        theme: root.theme
                        iconName: "tag"
                        label: LocalizationAdaptor.getString("LbRemark")
                        placeholder: LocalizationAdaptor.getString("PlaceholderOptionalNote")
                        text: ConfigEditAdaptor.account.remark
                        onTextEdited: function(newText) {
                            ConfigEditAdaptor.account.remark = newText
                        }
                    }

                    FieldInput {
                        Layout.fillWidth: true
                        theme: root.theme
                        iconName: "user"
                        label: LocalizationAdaptor.getString("LbUsername")
                        placeholder: LocalizationAdaptor.getString("PlaceholderStudentIdShort")
                        text: ConfigEditAdaptor.account.username
                        onTextEdited: function(newText) {
                            ConfigEditAdaptor.account.username = newText
                        }
                    }
                }

                FieldInput {
                    Layout.fillWidth: true
                    theme: root.theme
                    iconName: "lock"
                    isPassword: true
                    label: LocalizationAdaptor.getString("LbPassword")
                    placeholder: LocalizationAdaptor.getString("PlaceholderAccountPassword")
                    text: ConfigEditAdaptor.account.password
                    onTextEdited: function(newText) {
                        ConfigEditAdaptor.account.password = newText
                    }
                }

                ServicePicker {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: LocalizationAdaptor.getString("LbService")
                    model: ConfigEditAdaptor.serviceChoices
                    selectedValue: ConfigEditAdaptor.account.service
                    onValueSelected: function(value) {
                        ConfigEditAdaptor.account.service = value
                    }
                }
            }

            // Connection & Retry section
            SurfaceCard {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 640
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                theme: root.theme
                iconName: "retry"
                title: LocalizationAdaptor.getString("CardLoginOptionsTitle")
                subtitle: LocalizationAdaptor.getString("CardLoginOptionsSubtitle")
                contentSpacing: root.theme.spMd

                NumberStepper {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: LocalizationAdaptor.getString("LbInitialDelayMs")
                    hint: LocalizationAdaptor.getString("HintInitialDelay")
                    unit: LocalizationAdaptor.getString("UnitMs")
                    step: 100
                    minimumValue: 0
                    value: ConfigEditAdaptor.config.initialDelayMs
                    onValueEdited: function(newValue) {
                        ConfigEditAdaptor.config.initialDelayMs = newValue
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: root.theme.outlineVariant
                    opacity: 0.6
                }

                NumberStepper {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: LocalizationAdaptor.getString("LbRetryCount")
                    hint: LocalizationAdaptor.getString("HintRetryCount")
                    step: 1
                    minimumValue: -1
                    value: ConfigEditAdaptor.config.retryCount
                    onValueEdited: function(newValue) {
                        ConfigEditAdaptor.config.retryCount = newValue
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: root.theme.outlineVariant
                    opacity: 0.6
                }

                NumberStepper {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: LocalizationAdaptor.getString("LbRetryDelayMs")
                    hint: LocalizationAdaptor.getString("HintRetryDelay")
                    unit: LocalizationAdaptor.getString("UnitMs")
                    step: 250
                    minimumValue: 0
                    value: ConfigEditAdaptor.config.retryDelayMs
                    onValueEdited: function(newValue) {
                        ConfigEditAdaptor.config.retryDelayMs = newValue
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: root.theme.outlineVariant
                    opacity: 0.6
                }

                SwitchRow {
                    Layout.fillWidth: true
                    theme: root.theme
                    iconName: "hotspot"
                    label: LocalizationAdaptor.getString("LbEnableHotspot")
                    description: LocalizationAdaptor.getString("HintEnableHotspot")
                    checked: ConfigEditAdaptor.config.enableHotspot
                    onToggled: function(isChecked) {
                        ConfigEditAdaptor.config.enableHotspot = isChecked
                    }
                }

                SwitchRow {
                    Layout.fillWidth: true
                    theme: root.theme
                    iconName: "wifi"
                    label: LocalizationAdaptor.getString("LbConnectWifi")
                    description: LocalizationAdaptor.getString("HintConnectWifi")
                    checked: ConfigEditAdaptor.config.connectScunetWifi
                    onToggled: function(isChecked) {
                        ConfigEditAdaptor.config.connectScunetWifi = isChecked
                    }
                }
            }

            // Windows Startup section
            SurfaceCard {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 640
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                theme: root.theme
                iconName: "rocket"
                title: LocalizationAdaptor.getString("CardWindowsStartupTitle")
                subtitle: LocalizationAdaptor.getString("CardWindowsStartupSubtitle")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: root.theme.spMd

                    ActionButton {
                        Layout.fillWidth: true
                        theme: root.theme
                        variant: "tonal"
                        iconName: "rocket"
                        text: LocalizationAdaptor.getString("LbAddStartup")
                        command: ConfigEditAdaptor.addWindowsStartupQtC
                    }

                    ActionButton {
                        Layout.fillWidth: true
                        theme: root.theme
                        variant: "danger"
                        iconName: "trash"
                        text: LocalizationAdaptor.getString("LbRemoveStartup")
                        command: ConfigEditAdaptor.removeWindowsStartupQtC
                    }
                }
            }

            Item { Layout.preferredHeight: root.theme.spXl }
        }
    }
}
