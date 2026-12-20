# Configs

These are the files behind the setup in [the main guide](../README.md). Copy them to rebuild the same behavior. Back up existing files first.

## File map

| File in this folder | Copy to |
| --- | --- |
| `komorebi/komorebi.json` | `%USERPROFILE%\komorebi.json` |
| `komorebi/start.ps1` | `%USERPROFILE%\.config\komorebi\start.ps1` |
| `komorebi/whkdrc` | `%USERPROFILE%\.config\whkdrc` |
| `look/config` | `%USERPROFILE%\.look\config` |
| `look/super-actions.toml` | `%USERPROFILE%\.look\super-actions.toml` |
| `look/sources/apps.toml` | `%USERPROFILE%\.look\sources\apps.toml` |
| `look-watchdog/LookWatchdog.ahk` | `%USERPROFILE%\.config\look-watchdog\LookWatchdog.ahk` |
| `alacritty/alacritty.toml` | `%APPDATA%\alacritty\alacritty.toml` |
| `arke/settings.template.json` | `%APPDATA%\Arke\settings.json` |
| `powershell/Microsoft.PowerShell_profile.ps1` | `%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1` |
| `starship/starship.toml` | `%USERPROFILE%\.config\starship.toml` |
| `color-picker/ColorPickerHotkey.ahk` | `%USERPROFILE%\.config\color-picker\ColorPickerHotkey.ahk` |

## Komorebi

- Install komorebi `0.1.41` and whkd. The default installer path `C:\Program Files\komorebi\bin` is assumed. If yours differs, edit `$komorebic` in `start.ps1`.
- Run `komorebic fetch-app-specific-configuration` to create `%USERPROFILE%\applications.json`. `komorebi.json` points at that file. If you do not want it, remove `app_specific_configuration_path`.
- `komorebi.json` sets one workspace named `I`, Scrolling layout, 2 columns, 4 px square borders, 10 px gaps, and centers floating windows. `color_picker.exe` always floats. Chrome picture-in-picture floats too.
- `start.ps1` starts komorebi with whkd, forces workspace 0 on monitor 0 to Scrolling with 2 columns, then refocuses workspace 0. This works around komorebi falling back when more than one monitor is present.
- To start at login, create a shortcut in `shell:startup` named `komorebi`:
  - Target: `powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "C:\Users\YourName\.config\komorebi\start.ps1"`
  - Start in: `C:\Users\YourName\.config\komorebi`
  - Replace `YourName` with your Windows user folder.

Hotkeys in `whkdrc`:

| Press | Action |
| --- | --- |
| `Win+Left` | Focus the previous window |
| `Win+Right` | Focus the next window |
| `Win+Shift+Left` | Move the window left |
| `Win+Shift+Right` | Move the window right |
| `Alt+Shift+f` | Toggle full focus |
| `Alt+q` | Close the focused window |

## Look

- Install Look `0.7.6`, then copy the three files into `%USERPROFILE%\.look`.
- `config` sets `Alt+Space` as the launcher hotkey, starts Look at login, enables super actions, sets clipboard history to 10, and hides the original `Arke`, `Alacritty`, `Terminal`, and `File Explorer` rows.
- `sources/apps.toml` adds the renamed `File Explorer` and `Terminal` rows. It expects Arke at `%LOCALAPPDATA%\Programs\Arke\arke.exe` and Alacritty at `%LOCALAPPDATA%\Programs\Alacritty\alacritty.exe`. Edit the paths if yours differ.
- `super-actions.toml` defines the empty-search tile layout with Bluetooth, Wi-Fi, battery, weather, theme, Keep Awake, screensaver, microphone, restart, shutdown, and now playing.

## Look watchdog

- Look `0.7.6` has a known Windows crash in its background index refresh, upstream issue [#797](https://github.com/kunkka19xx/look/issues/797).
- Install AutoHotkey v2. Copy `LookWatchdog.ahk` to `%USERPROFILE%\.config\look-watchdog\LookWatchdog.ahk`.
- Add a `shell:startup` shortcut named `Look Watchdog`. Target: `"C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" "C:\Users\YourName\.config\look-watchdog\LookWatchdog.ahk"`. Start in: `C:\Users\YourName\.config\look-watchdog`. Replace `YourName` with your Windows user folder.
- The script checks every 5 seconds. After Look has been running once, it restarts Look with `--hidden` when the process exits. If Look is still missing 25 seconds after login, it starts Look too.
- Create a file named `pause` in `%USERPROFILE%\.config\look-watchdog` to suspend restarts during an upgrade. Delete `pause` to resume. Exit `LookWatchdog.ahk` from the AutoHotkey tray to unload it.

## Alacritty

- Copy `alacritty.toml` to `%APPDATA%\alacritty\alacritty.toml`.
- Install the `MesloLGL Nerd Font` font. `Meslo-NF` from the Scoop `nerd-fonts` bucket provides it.
- The config runs `pwsh.exe -NoProfileLoadTime`, hides window decorations, uses font size 10, sets `Ctrl+N` to a new window, `Ctrl+=`, `Ctrl+-`, and `Ctrl+0` for font size, and `Ctrl+V` to paste.

## Arke

- Install Arke `0.14.1`, then close Arke.
- Copy `settings.template.json` to `%APPDATA%\Arke\settings.json` and replace `YourName` with your Windows user folder name.
- The template keeps the layout preferences: vertical tabs, one tab per folder, single window, details view, large icons, hidden dotfiles, folder sizes, Mica, accent `#8e4ec6`, Arke autostart, `open_folders_in_arke`, and `win_e_opens_arke`.
- Recent folders, search history, saved windows, and personal favorites were removed from the template.
- The current setup starts Arke at login with `arke.exe --background` from a `shell:startup` shortcut. Create one if you want the same fast launch.

## PowerShell profile

- Copy `Microsoft.PowerShell_profile.ps1` to `%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1`.
- It is the Chris Titus Tech profile plus `starship` and `zoxide` init.
- Install `starship` and `zoxide` first. `starship` and `zoxide` must be on `PATH`.
- Terminal-Icons is optional. It loads only when you run `Use-Icons`.

## Starship

- Copy `starship.toml` to `%USERPROFILE%\.config\starship.toml`.
- It sets `add_newline = false` and `format = "$directory $character"`. The prompt is one line: `~ ❯`.

## Color Picker

- Install `HexCore99/color-picker` `0.6.0`. Use the fork at `https://github.com/Magid-William/color-picker/tree/pick-mode` for `--pick`, `-p`, and live drag sampling. Build it with `cargo build --release --locked`.
- Keep the `color_picker.exe` floating rule in `komorebi.json` and resize the window to 700 by 380.
- Install AutoHotkey v2. Copy `ColorPickerHotkey.ahk` to `%USERPROFILE%\.config\color-picker\ColorPickerHotkey.ahk`.
- Add a `shell:startup` shortcut named `Color Picker Hotkey`. Target: `"C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe" "C:\Users\YourName\.config\color-picker\ColorPickerHotkey.ahk"`. Start in: `C:\Users\YourName\.config\color-picker`. Replace `YourName` with your Windows user folder.
- `Win+Alt+C` opens Color Picker with `--pick`, so it starts in picking mode. Click a pixel outside the window to sample its color, or hold the left button and drag to keep sampling live. The preview, sliders, and values update while held, and the final position sets the color on release. If Color Picker is focused, the key minimizes it. If it is open behind another window, the key restores and focuses the same window without opening a second copy. It does not re-arm picking on an existing idle window.
- Edit the last line of the script to change the hotkey. `Win+Shift+C` is already taken on this PC.

## Not included

- Backup files from this PC.
- Arke search history, recent folders, folder views, and menu edits.
- This PC's `applications.json`. Fetch the current upstream copy instead.
- RSCode settings.
