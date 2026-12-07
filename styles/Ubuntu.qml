import QtQuick

// Ubuntu (Ambiance / Yaru): a charcoal circle with a light warm-grey cross,
// turning orange with a white cross on hover.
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
    border.color: root.hovered ? "#a33a14" : "#151412"
    gradient: Gradient {
      GradientStop {
        position: 0.0
        color: root.hovered ? "#f29065" : (root.pressed ? "#3d3b37" : "#514f49")
      }
      GradientStop {
        position: 0.5
        color: root.hovered ? "#e05d2a" : (root.pressed ? "#2a2926" : "#383632")
      }
      GradientStop {
        position: 1.0
        color: root.hovered ? "#c93f10" : (root.pressed ? "#1e1d1a" : "#2a2925")
      }
    }
  }

  Rectangle {
    anchors.fill: body
    anchors.margins: 1
    radius: width / 2
    gradient: Gradient {
      GradientStop { position: 0.0; color: "#2effffff" }
      GradientStop { position: 0.5; color: "#00ffffff" }
    }
  }

  Cross {
    anchors.centerIn: parent
    span: 6.4
    thickness: 1.4
    rounding: 0.6
    color: root.hovered ? "#ffffff" : "#e4e1da"
  }
}
