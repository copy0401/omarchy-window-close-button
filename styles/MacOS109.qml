import QtQuick

// macOS 10.9 Mavericks: a small red gel traffic light with a dark maroon x,
// a hard top sheen and a shaded lower rim.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real diameter: 15

  Rectangle {
    id: body
    width: root.diameter
    height: root.diameter
    radius: width / 2
    anchors.centerIn: parent
    border.width: 1
    border.color: root.pressed ? "#6d120c" : "#8d1a11"
    gradient: Gradient {
      GradientStop {
        position: 0.0
        color: root.pressed ? "#e04a3e" : (root.hovered ? "#ff9288" : "#ff7f73")
      }
      GradientStop {
        position: 0.5
        color: root.pressed ? "#b9241b" : (root.hovered ? "#ef5143" : "#e6473b")
      }
      GradientStop {
        position: 1.0
        color: root.pressed ? "#8f150e" : (root.hovered ? "#d02f24" : "#c62c22")
      }
    }
  }

  Rectangle {
    anchors.fill: body
    anchors.margins: 1
    radius: width / 2
    gradient: Gradient {
      GradientStop { position: 0.0; color: "#6effffff" }
      GradientStop { position: 0.45; color: "#12ffffff" }
      GradientStop { position: 0.55; color: "#00ffffff" }
      GradientStop { position: 1.0; color: "#33000000" }
    }
  }

  Cross {
    anchors.centerIn: parent
    span: 6
    thickness: 1.25
    rounding: 0.6
    color: root.pressed ? "#4d0b07" : "#66100a"
  }
}
