import QtQuick

// macOS 27: the Liquid Glass era. A translucent red disc with a bright rim,
// an inner refraction ring, a specular cap, and a white x.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real diameter: 16

  Rectangle {
    id: glass
    width: root.diameter
    height: root.diameter
    radius: width / 2
    anchors.centerIn: parent
    border.width: 1
    border.color: root.hovered ? "#b3ffffff" : "#80ffffff"
    gradient: Gradient {
      GradientStop { position: 0.0; color: root.hovered ? "#f7ff958a" : "#e6ff766a" }
      GradientStop { position: 1.0; color: root.hovered ? "#f7d92d20" : "#f0c92a1e" }
    }
  }

  // Inner refraction ring, offset from the outer rim.
  Rectangle {
    anchors.fill: glass
    anchors.margins: 2
    radius: width / 2
    color: "transparent"
    border.width: 1
    border.color: "#2effffff"
  }

  // Specular cap across the top of the glass.
  Rectangle {
    width: 8
    height: 4.4
    radius: 4
    anchors.horizontalCenter: parent.horizontalCenter
    y: glass.y + 1.4
    gradient: Gradient {
      GradientStop { position: 0.0; color: "#b8ffffff" }
      GradientStop { position: 1.0; color: "#00ffffff" }
    }
  }

  Cross {
    anchors.centerIn: parent
    span: 6
    thickness: 1.1
    rounding: 0.55
    color: "#f5ffffff"
  }
}
