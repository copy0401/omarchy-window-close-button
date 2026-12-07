import QtQuick

// Windows 8 / 8.1: a flat Metro rectangle. Square corners, no gloss, a muted
// red at rest and the bright #e81123 on hover.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 19
  readonly property real buttonHeight: 15

  Rectangle {
    anchors.centerIn: parent
    width: root.buttonWidth
    height: root.buttonHeight
    color: root.pressed ? "#f1707a" : (root.hovered ? "#e81123" : "#b7332a")
  }

  Cross {
    anchors.centerIn: parent
    span: 7.6
    thickness: 1.15
    color: "#ffffff"
  }
}
