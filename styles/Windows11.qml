import QtQuick

// Windows 11 (Fluent): a thin cross at rest; on hover a rounded #c42b1c
// caption button with a white cross.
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
    radius: 4.5
    color: root.pressed ? "#9d2418" : (root.hovered ? "#c42b1c" : "transparent")
  }

  Cross {
    anchors.centerIn: parent
    span: 7.4
    thickness: 1.05
    rounding: 0.1
    color: root.hovered || root.pressed ? "#ffffff" : root.foreground
  }
}
