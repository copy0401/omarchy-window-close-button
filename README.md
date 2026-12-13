# Window Close Button

A window-close **X** button for the Omarchy bar with **16 switchable skins** modelled on famous operating-system close buttons.

![All 16 button skins](docs/styles-preview.png)

![Preview on the bar](preview.png)

![In use on the Omarchy bar](docs/usage.png)

Left click closes the active window, right click opens the Omarchy system menu, and middle click cycles through the skins.

## Features

- **Left click** — closes the focused window through the compositor's own close
  request (`ToplevelManager.activeToplevel.close()`), the same path the built-in
  ActiveWindow widget uses. No process is spawned.
- **Right click** — opens the Omarchy system menu at its `system` route: About,
  Screensaver, Lock, Suspend, Hibernate, Logout, Reboot, Shutdown.
- **Middle click** — cycles the button through **16 window-button skins**.
  The choice is written back to `shell.json` and survives a shell restart.
- **Dim when unfocused** — the icon fades while no window is focused
  (set `"dimWithoutWindow": false` in the widget's `shell.json` entry to disable).
- Follows the bar theme via `barForeground`, so transparent bars and all themes work.

## The 16 skins

In cycle order:

| # | Skin | Look | Hover |
|---|------|------|-------|
| 1 | macOS 10.9 | red gel traffic light, maroon x | brighter |
| 2 | macOS 27 | translucent Liquid Glass disc, white x | brighter rim |
| 3 | Ubuntu | charcoal Ambiance/Yaru circle, light x | orange |
| 4 | Windows XP | Luna rounded red, bold white X | brighter |
| 5 | Windows 7 | Aero glossy red, thin white x | brighter red |
| 6 | Windows 8 | flat Metro red square | bright red |
| 7 | Windows 10 | no chrome, thin x | flat red square |
| 8 | Windows 11 | thin x | rounded red caption button |
| 9 | ChromeOS | no chrome, thin x | solid red circle |
| 10 | Windows 95 | beveled grey square, dark X | red |
| 11 | Windows 2000 | flat grey square, thin dark x | red |
| 12 | CDE | Motif beveled square, thin dark X | pale blue |
| 13 | Haiku | yellow window tab, red close square | brighter |
| 14 | NeXTSTEP | flat black square, thin white X | lighter |
| 15 | Amiga | 2D beveled gadget square, small X | pale blue-grey |
| 16 | Mac OS 9 | empty beveled close box (no X) | pale platinum blue |

## Installation

Omarchy 4.5 / 4.6+ (Qt 6.12, Quickshell). Install the plugin by cloning this
repository into your Omarchy plugins folder, then put the widget on the bar.

```bash
git clone https://github.com/copy0401/omarchy-window-close-button \
  ~/.config/omarchy/plugins/copy0401.window-close-button

omarchy plugin validate ~/.config/omarchy/plugins/copy0401.window-close-button
omarchy plugin enable copy0401.window-close-button
omarchy bar put copy0401.window-close-button --section right
```

> The plugin folder **must** be named `copy0401.window-close-button` to match
> the plugin id in `manifest.json`.

## Usage

- **Middle click** the button to cycle the skin.
- Set a specific skin directly:

  ```bash
  omarchy bar set copy0401.window-close-button style macos-27
  ```

  Valid skin ids: `macos-109`, `macos-27`, `ubuntu`, `windows-xp`, `windows-7`,
  `windows-8`, `windows-10`, `windows-11`, `chromeos`, `windows-95`,
  `windows-2000`, `cde`, `haiku`, `nextstep`, `amiga`, `macos-9`.

- If a change from `omarchy bar set` does not appear immediately, restart the
  shell so it rereads the config: `omarchy restart shell`.
- Move the widget anywhere on the bar:

  ```bash
  omarchy bar move copy0401.window-close-button --after omarchy.power
  ```

## Recommended: click-to-focus (follow_mouse = 0)

By default Hyprland switches focus to whichever window the mouse pointer moves
over. With a dedicated close button on the bar, moving the pointer across the
screen can accidentally focus (or even close) a window you did not intend to
touch. Setting `follow_mouse = 0` makes focus follow **clicks** only — like
Windows/macOS — which pairs well with this close button.

Edit `~/.config/hypr/input.lua`:

```lua
hl.config({
  input = {
    -- 0 = switch focus on click only (like Windows/macOS) (recommended with the close window button)
    -- 1 = switch focus when the mouse moves over a window (Omarchy default)
    follow_mouse = 0,
  },
})
```

After editing, reload the Hyprland config (`omarchy hyprland reload` or log out
and back in) for the change to take effect.

## Dependencies

None beyond Omarchy itself (Quickshell / `omarchy-shell`). All art is drawn in
QML (no icon fonts, no external assets).

## Removal

```bash
omarchy bar remove copy0401.window-close-button
omarchy plugin disable copy0401.window-close-button
rm -rf ~/.config/omarchy/plugins/copy0401.window-close-button
```

## License

MIT. See [LICENSE](LICENSE).

## Files

- `manifest.json` — plugin manifest (`bar-widget`)
- `BarWidget.qml` — interactions and style switching
- `styles/` — one QML component per skin, plus `Cross.qml`
- `i18n/` — tooltip strings (English, Traditional Chinese, Simplified Chinese, Japanese, Korean)
- `preview.png` — marketplace preview
- `docs/styles-preview.png` — the 16 skins side by side
- `docs/usage.png` — the button in use on the bar
