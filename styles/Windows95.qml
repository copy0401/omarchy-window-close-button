import QtQuick

// Windows 95 classic: a flat beveled grey square, a bold dark X at rest, and
// a red fill on hover — the original "grey until you hover" close button.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 19
  readonly property real buttonHeight: 17

  // 3D beveled face (raised grey button).
  Rectangle {
    id: face
    width: root.buttonWidth
    height: root.buttonHeight
    anchors.centerIn: parent
    gradient: Gradient {
      GradientStop { position: 0.0; color: root.hovered ? "#e81123" : "#c8c4bc" }
      GradientStop { position: 1.0; color: root.hovered ? "#a51217" : "#9c9890" }
    }
    border.width: 2
    border.color: root.hovered ? "#7d0f12" : "#ffffff"
  }
  // Outer sunken edge (the classic bevel).
  Rectangle {
    anchors.fill: face
    anchors.margins: -2
    border.width: 1
    border.color: "#6f6b63"
    color: "transparent"
  }

  Cross {
    anchors.centerIn: parent
    span: 7.2
    thickness: 1.7
    rounding: 0.1
    color: root.hovered ? "#ffffff" : "#1a1713"
  }
}
