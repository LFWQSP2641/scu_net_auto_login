import QtQuick
import Application

QtObject {
    id: theme

    // Theme mode: "system" | "light" | "dark"
    property string mode: "system"

    readonly property bool systemIsDark: {
        if (typeof Application !== "undefined"
                && Application.styleHints
                && Application.styleHints.colorScheme !== undefined) {
            return Application.styleHints.colorScheme === Qt.ColorScheme.Dark
        }
        return false
    }

    readonly property bool isDark: mode === "dark" || (mode === "system" && systemIsDark)

    // Material 3 inspired palette (Cobalt / Indigo primary with cool slate surfaces)
    readonly property color primary: isDark ? "#A6BAFF" : "#3258D6"
    readonly property color textOnPrimary: isDark ? "#0D2468" : "#FFFFFF"
    readonly property color primaryHover: isDark ? "#BAC9FF" : "#274AC0"
    readonly property color primaryPressed: isDark ? "#8FA8FF" : "#203FA8"
    readonly property color primaryContainer: isDark ? "#1E3473" : "#E1E7FF"
    readonly property color textOnPrimaryContainer: isDark ? "#DAE2FF" : "#122663"

    // Surface hierarchy (clean tonal elevation without heavy drop shadows)
    readonly property color surface: isDark ? "#111318" : "#F4F6FA"
    readonly property color surfaceRail: isDark ? "#161921" : "#ECEFF6"
    readonly property color surfaceCard: isDark ? "#1B1F29" : "#FFFFFF"
    readonly property color surfaceCardHover: isDark ? "#222734" : "#F8F9FD"
    readonly property color surfaceInput: isDark ? "#141720" : "#F6F7FB"
    readonly property color surfaceSubtle: isDark ? "#242A37" : "#EEF1F7"
    readonly property color surfaceHighest: isDark ? "#2D3444" : "#E3E7F0"

    // Text & border hierarchy
    readonly property color textPrimary: isDark ? "#E6EAF2" : "#171B26"
    readonly property color textSecondary: isDark ? "#9CA4B5" : "#5B6478"
    readonly property color textMuted: isDark ? "#737C8F" : "#80899D"
    readonly property color outline: isDark ? "#3A4254" : "#C5CCD9"
    readonly property color outlineVariant: isDark ? "#282E3C" : "#DFE3EC"

    // Semantic feedback colors
    readonly property color success: isDark ? "#6DD58C" : "#157F3D"
    readonly property color successContainer: isDark ? "#123421" : "#E4F6EA"
    readonly property color textOnSuccess: isDark ? "#B7F0C7" : "#0D5227"

    readonly property color error: isDark ? "#FFB4AB" : "#B3261E"
    readonly property color errorContainer: isDark ? "#4A1816" : "#FDECEB"
    readonly property color textOnError: isDark ? "#FFDAD6" : "#7A1610"

    readonly property color warning: isDark ? "#F7C97E" : "#9A6200"
    readonly property color warningContainer: isDark ? "#3A290E" : "#FFF3DE"
    readonly property color textOnWarning: isDark ? "#FFE1AD" : "#6B4300"

    readonly property color infoContainer: isDark ? "#1A2B4C" : "#E8EFFD"
    readonly property color textOnInfo: isDark ? "#CFE0FF" : "#1A3A75"

    // Spacing scale
    readonly property int spXs: 4
    readonly property int spSm: 8
    readonly property int spMd: 12
    readonly property int spLg: 16
    readonly property int spXl: 20
    readonly property int spXxl: 24
    readonly property int spHuge: 32

    // Corner radius scale
    readonly property int radiusSm: 8
    readonly property int radiusMd: 10
    readonly property int radiusLg: 14
    readonly property int radiusXl: 18
    readonly property int radiusFull: 999

    // Typography
    readonly property int fontDisplay: 22
    readonly property int fontTitle: 17
    readonly property int fontSection: 14
    readonly property int fontBody: 13
    readonly property int fontLabel: 12
    readonly property int fontCaption: 11

    // Motion timings & easings (Material 3 expressive feel)
    readonly property int animFast: 120
    readonly property int animNormal: 200
    readonly property int animSlow: 300
    readonly property int easingStandard: Easing.OutCubic
    readonly property int easingEmphasized: Easing.OutQuint

    function cycleMode() {
        if (mode === "system") {
            mode = "light"
        } else if (mode === "light") {
            mode = "dark"
        } else {
            mode = "system"
        }
    }

    function modeIcon() {
        if (mode === "light") {
            return "sun"
        }
        if (mode === "dark") {
            return "moon"
        }
        return "system"
    }

    function modeTooltip() {
        if (mode === "light") {
            return LocalizationAdaptor.getString("ThemeLight")
        }
        if (mode === "dark") {
            return LocalizationAdaptor.getString("ThemeDark")
        }
        return LocalizationAdaptor.getString("ThemeSystem")
    }
}
