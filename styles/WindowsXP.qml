import QtQuick

// Windows XP Luna: a chunky rounded red button with a bold white X, a hard
// two-tone gradient and a glossy upper half.
Item {
  id: root

  property bool hovered: false
  property bool pressed: false
  property color foreground: "#ffffff"

  readonly property real buttonWidth: 18
  readonly property real buttonHeight: 15

  Rectangle {
    id: body
    width: root.buttonWidth
    height: root.buttonHeight
    radius: 2.5
    anchors.centerIn: parent
    border.width: 1
    border.color: root.pressed ? "#5e0f09" : "#7d1a12"
    gradient: Gradient {
      GradientStop {
        position: 0.0
        color: root.pressed ? "#d97c70" : (root.hovered ? "#ffc9c0" : "#f6a99d")
      }
      GradientStop {
        position: 0.12
        color: root.pressed ? "#c85548" : (root.hovered ? "#ff9a8a" : "#ee7d6e")
      }
      GradientStop {
        position: 0.5
        color: root.pressed ? "#a52a1e" : (root.hovered ? "#e35b4c" : "#d74b3e")
      }
      GradientStop {
        position: 0.52
        color: root.pressed ? "#8f1f15" : (root.hovered ? "#cf3c2e" : "#b92e22")
      }
      GradientStop {
        position: 1.0
        color: root.pressed ? "#6e130c" : (root.hovered ? "#aa2418" : "#9c1a10")
      }
    }
  }

  Rectangle {
    x: body.x + 1
    y: body.y + 1
    width: body.width - 2
    height: 6
    radius: 2
    gradient: Gradient {
      GradientStop { position: 0.0; color: "#8cffffff" }
      GradientStop { position: 1.0; color: "#00ffffff" }
    }
  }

  Cross {
    anchors.centerIn: parent
    span: 7.2
    thickness: 2
    rounding: 0.2
    color: "#ffffff"
  }
}
