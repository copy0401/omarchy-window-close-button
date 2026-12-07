import QtQuick

// A crisp, font-independent cross. `span` is the width of the visible X
// (tip to tip), not the length of the rectangles that draw it.
Item {
  id: root

  property real span: 7
  property real thickness: 1.2
  property color color: "#ffffff"
  property real rounding: 0

  readonly property real armLength: span * Math.SQRT2

  Rectangle {
    width: root.armLength
    height: root.thickness
    radius: root.rounding
    color: root.color
    anchors.centerIn: parent
    rotation: 45
  }
  Rectangle {
    width: root.armLength
    height: root.thickness
    radius: root.rounding
    color: root.color
    anchors.centerIn: parent
    rotation: -45
  }
}
