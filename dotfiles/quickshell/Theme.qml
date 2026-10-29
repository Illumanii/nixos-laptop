pragma Singleton
import QtQuick

QtObject {
    // CozyShell palette: Catppuccin Mocha-inspired with pink and lavender accents.
    readonly property color base: "#1e1e2e"
    readonly property color mantle: "#181825"
    readonly property color surface: "#313244"
    readonly property color surfaceRaised: "#45475a"
    readonly property color text: "#cdd6f4"
    readonly property color subtext: "#a6adc8"
    readonly property color lavender: "#b4befe"
    readonly property color pink: "#f5c2e7"
    readonly property color mauve: "#cba6f7"
    readonly property color rosewater: "#f5e0dc"
    readonly property color peach: "#fab387"
    readonly property color green: "#a6e3a1"
    readonly property color border: "#585b70"

    readonly property int radius: 16
    readonly property int smallRadius: 10
    readonly property int barHeight: 42
}
