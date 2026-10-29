import QtQuick
import Quickshell
import Quickshell.Wayland
import "." as Cozy

ShellRoot {
    Variants {
        model: Quickshell.screens

        delegate: PanelWindow {
            required property var modelData

            screen: modelData
            anchors {
                top: true
                left: true
                right: true
            }

            implicitHeight: Cozy.Theme.barHeight
            color: "transparent"
            exclusiveZone: Cozy.Theme.barHeight + 8
            margins {
                top: 8
                left: 12
                right: 12
            }

            Rectangle {
                anchors.fill: parent
                radius: Cozy.Theme.radius
                color: Cozy.Theme.base
                border.width: 1
                border.color: Cozy.Theme.border

                Row {
                    anchors.left: parent.left
                    anchors.leftMargin: 16
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 10

                    Rectangle {
                        width: 28
                        height: 28
                        radius: Cozy.Theme.smallRadius
                        color: Cozy.Theme.surface
                        anchors.verticalCenter: parent.verticalCenter

                        Text {
                            anchors.centerIn: parent
                            text: "✿"
                            color: Cozy.Theme.pink
                            font.pixelSize: 18
                        }
                    }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: "cozy"
                        color: Cozy.Theme.text
                        font.pixelSize: 14
                        font.weight: Font.DemiBold
                    }

                    Rectangle {
                        width: 1
                        height: 20
                        color: Cozy.Theme.border
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: "Hyprland"
                        color: Cozy.Theme.subtext
                        font.pixelSize: 12
                    }
                }

                Text {
                    anchors.centerIn: parent
                    text: "✧  take it easy  ✧"
                    color: Cozy.Theme.mauve
                    font.pixelSize: 12
                }

                Row {
                    anchors.right: parent.right
                    anchors.rightMargin: 16
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 12

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: "●"
                        color: Cozy.Theme.green
                        font.pixelSize: 10
                    }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: Qt.formatDateTime(clock.currentTime, "ddd, MMM d  ·  hh:mm")
                        color: Cozy.Theme.text
                        font.pixelSize: 12
                    }
                }
            }

            Timer {
                id: clock
                property date currentTime: new Date()
                interval: 1000
                running: true
                repeat: true
                onTriggered: currentTime = new Date()
            }
        }
    }
}
