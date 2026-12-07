import QtQuick

// Windows 2000: the "classic" grey caption button — a flat beveled square
// with a thin dark x, turning red only on hover. Slimmer and plainer than
// Windows 95's chunky bevel.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 18
  readonly property real buttonHeight: 16

  Rectangle {
    id: face
    width: root.buttonWidth
    height: root.buttonHeight
    anchors.centerIn: parent
    gradient: Gradient {
      GradientStop { position: 0.0; color: root.hovered ? "#e81123" : "#d6d3cd" }
      GradientStop { position: 1.0; color: root.hovered ? "#b0121a" : "#a8a49c" }
    }
    border.width: 1
    border.color: root.hovered ? "#8a0f13" : "#f4f2ee"
  }
  Rectangle {
    anchors.fill: face
    anchors.margins: -1
    border.width: 1
    border.color: "#7a766e"
    color: "transparent"
  }

  Cross {
    anchors.centerIn: parent
    span: 6.8
    thickness: 1.15
    rounding: 0.15
    color: root.hovered ? "#ffffff" : "#0c0a08"
  }
}
