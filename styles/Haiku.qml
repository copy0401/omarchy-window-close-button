import QtQuick

// Haiku: the classic BeOS-inspired window tab. A short yellow tab with a
// small dark close square on its right; hovering fills the square with the
// accent red.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  // The yellow tab with the rounded right end Haiku uses.
  Rectangle {
    id: tab
    width: 22
    height: 16
    anchors.centerIn: parent
    radius: 5
    color: root.pressed ? "#d8c450" : (root.hovered ? "#ffe87a" : "#f2d94e")
  }
  // Dark close square sitting on the tab's right side, with the X centered
  // inside it.
  Item {
    id: closeBox
    width: 9
    height: 9
    anchors.right: tab.right
    anchors.rightMargin: 2
    anchors.verticalCenter: parent.verticalCenter

    Rectangle {
      anchors.fill: parent
      radius: 1.5
      color: root.hovered ? "#e22" : "#5b5600"
    }
    Cross {
      anchors.centerIn: parent
      span: 5
      thickness: 1.2
      rounding: 0.3
      color: "#ffffff"
    }
  }
}
