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
                        text: MainWindowAdaptor.configTitle
                        font.pixelSize: root.theme.fontDisplay
                        font.weight: Font.Bold
                        color: root.theme.textPrimary
                    }

                    Label {
                        text: qsTr("Changes are saved automatically in the background")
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
                            text: qsTr("Auto-save")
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
                title: qsTr("Account")
                subtitle: qsTr("Default credentials used for automatic login")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: root.theme.spMd

                    FieldInput {
                        Layout.fillWidth: true
                        theme: root.theme
                        iconName: "tag"
                        label: ConfigEditAdaptor.remarkLabel
                        placeholder: qsTr("Optional note")
                        text: ConfigEditAdaptor.account.remark
                        onTextEdited: function(newText) {
                            ConfigEditAdaptor.account.remark = newText
                        }
                    }

                    FieldInput {
                        Layout.fillWidth: true
                        theme: root.theme
                        iconName: "user"
                        label: ConfigEditAdaptor.usernameLabel
                        placeholder: qsTr("Student ID")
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
                    label: ConfigEditAdaptor.passwordLabel
                    placeholder: qsTr("Account password")
                    text: ConfigEditAdaptor.account.password
                    onTextEdited: function(newText) {
                        ConfigEditAdaptor.account.password = newText
                    }
                }

                ServicePicker {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: ConfigEditAdaptor.serviceLabel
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
                title: qsTr("Login Options")
                subtitle: qsTr("Timing, retry policy, and post-login automation")
                contentSpacing: root.theme.spMd

                NumberStepper {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: ConfigEditAdaptor.initialDelayLabel
                    hint: qsTr("Wait time before starting login")
                    unit: "ms"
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
                    label: ConfigEditAdaptor.retryCountLabel
                    hint: qsTr("Use -1 to retry indefinitely")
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
                    label: ConfigEditAdaptor.retryDelayLabel
                    hint: qsTr("Interval between failed attempts")
                    unit: "ms"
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
                    label: ConfigEditAdaptor.hotspotLabel
                    description: qsTr("Automatically turn on mobile hotspot after login")
                    checked: ConfigEditAdaptor.config.enableHotspot
                    onToggled: function(isChecked) {
                        ConfigEditAdaptor.config.enableHotspot = isChecked
                    }
                }

                SwitchRow {
                    Layout.fillWidth: true
                    theme: root.theme
                    iconName: "wifi"
                    label: ConfigEditAdaptor.connectWifiLabel
                    description: qsTr("Automatically connect to SCUNET WiFi before login")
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
                title: qsTr("Windows Startup")
                subtitle: qsTr("Manage automatic launch when signing in to Windows")

                RowLayout {
                    Layout.fillWidth: true
                    spacing: root.theme.spMd

                    ActionButton {
                        Layout.fillWidth: true
                        theme: root.theme
                        variant: "tonal"
                        iconName: "rocket"
                        text: ConfigEditAdaptor.addStartupLabel
                        command: ConfigEditAdaptor.addWindowsStartupQtC
                    }

                    ActionButton {
                        Layout.fillWidth: true
                        theme: root.theme
                        variant: "danger"
                        iconName: "trash"
                        text: ConfigEditAdaptor.removeStartupLabel
                        command: ConfigEditAdaptor.removeWindowsStartupQtC
                    }
                }
            }

            Item { Layout.preferredHeight: root.theme.spXl }
        }
    }
}
