import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Application

Item {
    id: root

    required property Theme theme

    readonly property bool isLoggingIn: LoginAdaptor.loginQtC.isRunning
    readonly property bool isSuccess: LoginAdaptor.hasLoginMessage
                                      && LoginAdaptor.loginMessage === LocalizationAdaptor.getString("MsgLoginSuccess")
    readonly property string bannerSeverity: {
        if (isLoggingIn) return "running"
        if (!LoginAdaptor.hasLoginMessage) return "info"
        return isSuccess ? "success" : "error"
    }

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
                Layout.maximumWidth: 560
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                spacing: root.theme.spMd

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2

                    Label {
                        text: LocalizationAdaptor.getString("LbLogin")
                        font.pixelSize: root.theme.fontDisplay
                        font.weight: Font.Bold
                        color: root.theme.textPrimary
                    }

                    Label {
                        text: LocalizationAdaptor.getString("LoginSubtitle")
                        font.pixelSize: root.theme.fontLabel
                        color: root.theme.textSecondary
                    }
                }

                // Live status chip
                Rectangle {
                    visible: root.isLoggingIn || LoginAdaptor.hasLoginMessage
                    height: 28
                    width: statusChipRow.implicitWidth + root.theme.spMd * 2
                    radius: root.theme.radiusFull
                    color: root.isLoggingIn
                           ? root.theme.infoContainer
                           : root.isSuccess
                             ? root.theme.successContainer
                             : root.theme.errorContainer

                    Behavior on color {
                        ColorAnimation { duration: root.theme.animFast }
                    }

                    RowLayout {
                        id: statusChipRow
                        anchors.centerIn: parent
                        spacing: 6

                        Rectangle {
                            width: 7
                            height: 7
                            radius: 4
                            color: root.isLoggingIn
                                   ? root.theme.primary
                                   : root.isSuccess
                                     ? root.theme.success
                                     : root.theme.error
                        }

                        Label {
                            text: root.isLoggingIn
                                  ? LocalizationAdaptor.getString("StatusSigningIn")
                                  : root.isSuccess
                                    ? LocalizationAdaptor.getString("StatusConnected")
                                    : LocalizationAdaptor.getString("StatusFailed")
                            font.pixelSize: root.theme.fontCaption
                            font.weight: Font.DemiBold
                            color: root.isLoggingIn
                                   ? root.theme.textOnInfo
                                   : root.isSuccess
                                     ? root.theme.textOnSuccess
                                     : root.theme.textOnError
                        }
                    }
                }
            }

            // Primary credentials card
            SurfaceCard {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 560
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                theme: root.theme
                contentSpacing: root.theme.spLg

                FieldInput {
                    id: usernameField
                    Layout.fillWidth: true
                    theme: root.theme
                    iconName: "user"
                    label: LocalizationAdaptor.getString("LbUsername")
                    placeholder: LocalizationAdaptor.getString("PlaceholderStudentId")
                    text: LoginAdaptor.username
                    onTextEdited: function(newText) {
                        LoginAdaptor.username = newText
                    }
                    onSubmitted: passwordField.inputItem.forceActiveFocus()
                }

                FieldInput {
                    id: passwordField
                    Layout.fillWidth: true
                    theme: root.theme
                    iconName: "lock"
                    isPassword: true
                    label: LocalizationAdaptor.getString("LbPassword")
                    placeholder: LocalizationAdaptor.getString("PlaceholderPassword")
                    text: LoginAdaptor.password
                    onTextEdited: function(newText) {
                        LoginAdaptor.password = newText
                    }
                    onSubmitted: {
                        if (LoginAdaptor.loginQtC.canRun && !LoginAdaptor.loginQtC.isRunning) {
                            LoginAdaptor.loginQtC.execute()
                        }
                    }
                }

                ServicePicker {
                    Layout.fillWidth: true
                    theme: root.theme
                    label: LocalizationAdaptor.getString("LbService")
                    model: LoginAdaptor.serviceChoices
                    selectedValue: LoginAdaptor.service
                    onValueSelected: function(value) {
                        LoginAdaptor.service = value
                    }
                }

                ActionButton {
                    Layout.fillWidth: true
                    Layout.topMargin: root.theme.spXs
                    theme: root.theme
                    variant: "filled"
                    buttonHeight: 46
                    iconName: "login"
                    text: root.isLoggingIn ? LocalizationAdaptor.getString("LabelConnecting") : LocalizationAdaptor.getString("LbLogin")
                    command: LoginAdaptor.loginQtC
                }

                StatusBanner {
                    Layout.fillWidth: true
                    theme: root.theme
                    shown: LoginAdaptor.hasLoginMessage || root.isLoggingIn
                    severity: root.bannerSeverity
                    text: root.isLoggingIn
                          ? LocalizationAdaptor.getString("StatusAuthenticating")
                          : LoginAdaptor.loginMessage
                }
            }

            // Quick network actions card
            SurfaceCard {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.maximumWidth: 560
                Layout.leftMargin: root.theme.spXxl
                Layout.rightMargin: root.theme.spXxl
                theme: root.theme
                contentPadding: root.theme.spLg
                contentSpacing: root.theme.spMd

                Label {
                    text: LocalizationAdaptor.getString("LabelQuickActions")
                    font.pixelSize: root.theme.fontLabel
                    font.weight: Font.DemiBold
                    color: root.theme.textSecondary
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: root.theme.spMd

                    ActionButton {
                        Layout.fillWidth: true
                        theme: root.theme
                        variant: "tonal"
                        iconName: "hotspot"
                        text: LocalizationAdaptor.getString("LbEnableHotspot")
                        command: LoginAdaptor.openHotspotQtC
                    }

                    ActionButton {
                        Layout.fillWidth: true
                        theme: root.theme
                        variant: "tonal"
                        iconName: "wifi"
                        text: LocalizationAdaptor.getString("LbConnectWifi")
                        command: LoginAdaptor.connectScunetWifiQtC
                    }
                }
            }

            Item { Layout.preferredHeight: root.theme.spLg }
        }
    }
}
