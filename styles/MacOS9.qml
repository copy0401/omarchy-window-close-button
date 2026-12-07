import QtQuick

// Mac OS 9 Platinum: the earliest close box — a small square bevel in the
// window's top-left. It has NO X (the box itself is the button). On hover the
// box tints with the Platinum selection blue.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 15
  readonly property real buttonHeight: 15

  Rectangle {
    id: face
    width: root.buttonWidth
    height: root.buttonHeight
    radius: 2
    anchors.centerIn: parent
    gradient: Gradient {
      GradientStop { position: 0.0; color: root.hovered ? "#a8c8e0" : (root.pressed ? "#d8d4cc" : "#ece8e0") }
      GradientStop { position: 1.0; color: root.hovered ? "#7a9cc0" : (root.pressed ? "#c8c4bc" : "#c8c4bc") }
    }
    border.width: 1
    border.color: root.hovered ? "#4a6c92" : "#6a6a66"
  }
  // Platinum inner bevel (lighter on top, darker at bottom).
  Rectangle {
    x: face.x + 1
    y: face.y + 1
    width: face.width - 2
    height: face.height - 2
    radius: 1.5
    border.width: 1
    border.color: "#fcfaf6"
    color: "transparent"
  }
  Rectangle {
    x: face.x + 1
    y: face.y + 1
    width: face.width - 2
    height: face.height - 2
    radius: 1.5
    gradient: Gradient {
      GradientStop { position: 0.0; color: "#00000000" }
      GradientStop { position: 1.0; color: "#40000000" }
    }
  }
}
