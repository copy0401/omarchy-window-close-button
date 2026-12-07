import QtQuick

// CDE / Motif (Unix): a chunky beveled grey square with a raised frame and a
// thin dark X. The "windows menu" close was an outlined box; here we give it a
// small X so it reads as close. Hover tints it pale blue (the CDE selection
// colour).
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 20
  readonly property real buttonHeight: 18

  // Raised 3D square with the Motif light-top/dark-bottom bevel.
  Rectangle {
    id: face
    width: root.buttonWidth
    height: root.buttonHeight
    anchors.centerIn: parent
    gradient: Gradient {
      GradientStop { position: 0.0; color: root.hovered ? "#a8c8ff" : "#e4e0d8" }
      GradientStop { position: 1.0; color: root.hovered ? "#6c92d8" : "#b8b4ac" }
    }
    border.width: 1
    border.color: "#7c7870"
  }
  // White top/left bevel and dark bottom/right bevel, drawn as thin frames.
  Rectangle {
    x: face.x + 1
    y: face.y + 1
    width: face.width - 2
    height: face.height - 2
    border.width: 1
    border.color: "#fcfaf6"
    color: "transparent"
  }

  Cross {
    anchors.centerIn: parent
    span: 6.4
    thickness: 1.2
    rounding: 0.1
    color: root.hovered ? "#10223c" : "#1a1a18"
  }
}
