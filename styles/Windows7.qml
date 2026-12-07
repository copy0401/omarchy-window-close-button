import QtQuick

// Windows 7 Aero: a wider glossy red button, brighter along the top, with a
// thin white cross.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 19
  readonly property real buttonHeight: 15

  Rectangle {
    id: body
    width: root.buttonWidth
    height: root.buttonHeight
    radius: 3
    anchors.centerIn: parent
    border.width: 1
    border.color: root.pressed ? "#570c06" : "#6d0f08"
    gradient: Gradient {
      GradientStop {
        position: 0.0
        color: root.pressed ? "#d9887e" : (root.hovered ? "#ffb3a9" : "#f5a49b")
      }
      GradientStop {
        position: 0.45
        color: root.pressed ? "#b13c30" : (root.hovered ? "#ef6f62" : "#df5a4e")
      }
      GradientStop {
        position: 0.46
        color: root.pressed ? "#8f2117" : (root.hovered ? "#cf3d30" : "#bb3125")
      }
      GradientStop {
        position: 1.0
        color: root.pressed ? "#6b0f09" : (root.hovered ? "#a81d14" : "#97170f")
      }
    }
  }

  Rectangle {
    x: body.x + 1
    y: body.y + 1
    width: body.width - 2
    height: 6.5
    radius: 2.5
    gradient: Gradient {
      GradientStop { position: 0.0; color: "#73ffffff" }
      GradientStop { position: 1.0; color: "#00ffffff" }
    }
  }

  Rectangle {
    x: body.x + 1.5
    y: body.y + 1
    width: body.width - 3
    height: 0.8
    radius: 0.4
    color: "#59ffffff"
  }

  Cross {
    anchors.centerIn: parent
    span: 7.4
    thickness: 1.5
    color: "#ffffff"
  }
}
