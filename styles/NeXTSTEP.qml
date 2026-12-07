import QtQuick

// NeXTSTEP: the dark square close button on the light title bar with a thin
// white X. X-for-close became widespread from NeXT; the button is a flat black
// rounded-corner square.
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
      GradientStop { position: 0.0; color: root.hovered ? "#3a3a42" : (root.pressed ? "#202026" : "#3c3c44") }
      GradientStop { position: 1.0; color: root.hovered ? "#232328" : (root.pressed ? "#16161a" : "#26262c") }
    }
    border.width: 1
    border.color: "#0a0a0c"
  }

  Cross {
    anchors.centerIn: parent
    span: 6.2
    thickness: 1.05
    rounding: 0.2
    color: "#f2f2f6"
  }
}
