import QtQuick

// ChromeOS (OAK caption buttons, refreshed with ChromeOS 129): a plain,
// glyph-colored x at rest; on hover the close button fills with a red circle
// holding a white x — the signature "close" affordance across Chromebooks.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 20
  readonly property real buttonHeight: 20

  Rectangle {
    anchors.centerIn: parent
    width: root.buttonWidth
    height: root.buttonHeight
    radius: width / 2
    color: root.pressed ? "#b72b1e" : (root.hovered ? "#d93025" : "transparent")
  }

  Cross {
    anchors.centerIn: parent
    span: 6.6
    thickness: 1.3
    rounding: 0.5
    color: root.hovered || root.pressed ? "#ffffff" : root.foreground
  }
}
