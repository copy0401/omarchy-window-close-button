import QtQuick
import Quickshell.Wayland
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "copy0401.window-close-button"

  readonly property var styleIds: [
    "macos-109", "macos-27", "ubuntu", "windows-xp",
    "windows-7", "windows-8", "windows-10", "windows-11", "chromeos",
    "windows-95", "windows-2000", "cde", "haiku", "nextstep", "amiga", "macos-9"
  ]
  readonly property var styleFiles: [
    "MacOS109.qml", "MacOS27.qml", "Ubuntu.qml", "WindowsXP.qml",
    "Windows7.qml", "Windows8.qml", "Windows10.qml", "Windows11.qml",
    "ChromeOS.qml",
    "Windows95.qml", "Windows2000.qml", "CDE.qml", "Haiku.qml",
    "NeXTSTEP.qml", "Amiga.qml", "MacOS9.qml"
  ]
  readonly property var styleLabels: [
    "macOS 10.9", "macOS 27", "Ubuntu", "Windows XP",
    "Windows 7", "Windows 8", "Windows 10", "Windows 11", "ChromeOS",
    "Windows 95", "Windows 2000", "CDE", "Haiku", "NeXTSTEP", "Amiga", "Mac OS 9"
  ]

  property int styleIndex: {
    var i = root.styleIds.indexOf(setting("style", "macos-109"))
    return i < 0 ? 0 : i
  }

  // The toplevel Hyprland currently has focused, the same source the built-in
  // ActiveWindow widget uses. Closing it goes through the compositor's own
  // close request, so no external command is spawned.
  readonly property var toplevel: ToplevelManager.activeToplevel
  // Fade to the bar's dimmed shade while there is nothing to close.
  property bool dimWithoutWindow: setting("dimWithoutWindow", true)

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  // Middle click steps through the skins; the choice is written back to
  // shell.json so it survives a shell restart.
  function cycleStyle(delta) {
    styleIndex = (styleIndex + delta + styleIds.length) % styleIds.length
    persistStyle()
  }

  function persistStyle() {
    if (!root.bar) return
    var id = root.styleIds[root.styleIndex]
    var registry = root.bar.shell ? root.bar.shell.pluginRegistry : null
    if (registry && typeof registry.setBarWidget === "function") {
      registry.setBarWidget(root.moduleName, "style", id, {})
      return
    }
    root.bar.run("omarchy bar set " + root.moduleName + " style " + id)
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    // A space keeps WidgetButton's own label invisible while its hit area,
    // tooltip, hover state and press feedback stay live beneath the artwork.
    text: " "
    labelVisible: false
    fixedWidth: 26
    dimmed: root.dimWithoutWindow && !root.toplevel
    tooltipText: strings.t("tooltip").arg(root.styleLabels[root.styleIndex])

    onPressed: function(mouseButton) {
      if (!root.bar) return
      if (mouseButton === Qt.MiddleButton) {
        root.cycleStyle(1)
      } else if (mouseButton === Qt.RightButton) {
        // Same fast path the built-in Omarchy menu widget uses: ask the
        // running shell directly, and fall back to the CLI when unavailable.
        if (!root.bar.shell || typeof root.bar.shell.toggle !== "function"
            || !root.bar.shell.toggle("omarchy.menu", JSON.stringify({ menu: "system" })))
          root.bar.run("omarchy menu toggle system")
      } else if (mouseButton === Qt.LeftButton && root.toplevel) {
        root.toplevel.close()
      }
    }
  }

  Item {
    id: art
    anchors.centerIn: parent
    width: 20
    height: 20
    scale: button.pressScale
    opacity: button.opacity

    Loader {
      id: styleLoader
      anchors.fill: parent
      source: Qt.resolvedUrl("styles/" + root.styleFiles[root.styleIndex])

      onLoaded: {
        item.hovered = Qt.binding(function() { return button.tooltipHovered })
        item.pressed = Qt.binding(function() { return button.pressScale < 0.95 })
        item.foreground = Qt.binding(function() {
          return root.bar ? root.bar.barForeground : Commons.Color.foreground
        })
      }
    }
  }
}
