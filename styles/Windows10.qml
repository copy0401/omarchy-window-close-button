import QtQuick

// Windows 10: no chrome at rest, a thin cross in the titlebar's own colour,
// and a flat #e81123 square carrying a white cross on hover.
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
    color: root.pressed ? "#f1707a" : (root.hovered ? "#e81123" : "transparent")
  }

  Cross {
    anchors.centerIn: parent
    span: 7.6
    thickness: 1.1
    color: root.hovered || root.pressed ? "#ffffff" : root.foreground
  }
}
