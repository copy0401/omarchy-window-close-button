import QtQuick

// Amiga Workbench: a chunky 2D beveled "gadget" square in the window border,
// with a small X. The close gadget lived in the top-left, drawn with a strong
// light/dark 3D frame rather than any gloss.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 13
  readonly property real buttonHeight: 13

  Rectangle {
    id: face
    width: root.buttonWidth
    height: root.buttonHeight
    anchors.centerIn: parent
    gradient: Gradient {
      GradientStop { position: 0.0; color: root.hovered ? "#cfe4f0" : (root.pressed ? "#b8b4ac" : "#e4e0d8") }
      GradientStop { position: 1.0; color: root.hovered ? "#9cc0d8" : (root.pressed ? "#d8d4cc" : "#b8b4ac") }
    }
    border.width: 1
    border.color: "#5a5852"
  }
  // Raised highlight along the top edge (the classic Amiga bevel).
  Rectangle {
    x: face.x + 1
    y: face.y + 1
    width: face.width - 2
    height: face.height - 2
    border.width: 1
    border.color: "#ffffff"
    color: "transparent"
  }

  Cross {
    anchors.centerIn: parent
    span: 5.2
    thickness: 1.1
    rounding: 0.1
    color: "#1a1a18"
  }
}
