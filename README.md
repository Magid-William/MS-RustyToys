# MS RustyToys

Small native tools that replace [Microsoft PowerToys](https://github.com/microsoft/PowerToys) on Windows 11.

Ask your Agent to 
```
Copy the files from [`config/README.md`](config/README.md) to rebuild this setup.
```

## Why

- **PowerToys is one package.** Turning off a module leaves it behind, and removing one module removes the whole suite.
- **Separate tools stay simple.** Fix or replace one tool without touching the rest.
- **Rust first.** tools made by rust are usually run blazingly fast. Although there are gaps see the note below

## Start here

`Alt+Space` opens Look, the launcher. Type part of an app, folder, or setting name and press `Enter`. `Esc` closes Look without running anything.

| I want to | Do this |
| --- | --- |
| Open any app or setting | `Alt+Space`, type its name, press `Enter` |
| Open the file manager | `Alt+Space`, type `file explorer`, press `Enter` |
| Open a terminal | `Alt+Space`, type `terminal`, press `Enter` |
| Pick a color | `Alt+Space`, type `color picker`, press `Enter` |
| Preview a file in Arke | `Space` |
| Focus the previous or next window | `Win+Left` or `Win+Right` |
| Move the focused window | `Win+Shift+Left` or `Win+Shift+Right` |
| Toggle full focus | `Alt+Shift+f` |
| Close the focused window | `Alt+q` |

## Apps

### Window manager: [komorebi](https://github.com/LGUG2Z/komorebi)

![Two windows tiled in komorebi with a 4 px square border and a 10 px gap](screenshots/komorebi.png)

komorebi replaces FancyZones. It puts each window in a column and scrolls sideways. There is one workspace, `I`, with the Scrolling layout and 2 visible columns.

| I want to | Press |
| --- | --- |
| Focus the previous window | `Win+Left` |
| Focus the next window | `Win+Right` |
| Move the focused window left | `Win+Shift+Left` |
| Move the focused window right | `Win+Shift+Right` |
| Toggle full focus | `Alt+Shift+f` |
| Close the focused window | `Alt+q` |

komorebi starts at login through `%USERPROFILE%\.config\komorebi\start.ps1`. The script starts komorebi and [whkd](https://github.com/LGUG2Z/whkd), then sets Scrolling with 2 columns on workspace `I`. It repeats this at login because komorebi blocks Scrolling from static config when it detects more than one monitor.

Borders are 4 px with square corners. Gaps are 10 px. Keep transparency off while using Scrolling. The komorebi license covers personal use only.

Config: `%USERPROFILE%\komorebi.json` and `%USERPROFILE%\.config\whkdrc`. The top bar is off.

### App launcher: [Look](https://github.com/kunkka19xx/look)

![Look with file explorer typed and the File Explorer row selected](screenshots/look.png)

*Look* replaces Command Palette and PowerToys Run. The old Microsoft Command Palette app is uninstalled.

`Alt+Space` opens Look. Type a name and press `Enter`. `Esc` closes it.

**Super actions.** Open Look with an empty search, then press:

| Press | Action |
| --- | --- |
| `Alt+B` | Toggle Bluetooth |
| `Alt+W` | Toggle Wi-Fi |
| `Alt+M` | Toggle the microphone |
| `Alt+T` | Toggle light and dark theme |
| `Alt+K` | Toggle Keep Awake |
| `Alt+R` twice | Restart the PC |
| `Alt+D` twice | Shut down the PC |

Press `Esc` to cancel an armed action.

**Row actions.**

| Press | Action |
| --- | --- |
| `Ctrl+K` | Show actions for the selected row |
| `Ctrl+T` | Open a terminal at the folder |
| `Ctrl+E` | Open the folder in the editor |
| `Ctrl+Shift+;` | Reload the config |

**Command mode.** 

| Press | Action |
| --- | --- |
| `Ctrl+/` | to use `calc`, `pomo`, `todo`, `speed`, `kill`, `shell`, or `sys` |

*Look* also keeps clipboard history for text and images. This covers the history part of Advanced Paste.

Config: `%USERPROFILE%\.look`. Renamed rows: `%USERPROFILE%\.look\sources\apps.toml`. Hidden old names: `app_exclude_names` in `%USERPROFILE%\.look\config`. Look starts at login.

Look 0.7.6 has a known Windows crash in its background index refresh, upstream issue [#797](https://github.com/kunkka19xx/look/issues/797). A small AutoHotkey watchdog at `%USERPROFILE%\.config\look-watchdog\LookWatchdog.ahk` restarts Look hidden within about 5 seconds after it exits. It starts at login from `shell:startup`. Create `%USERPROFILE%\.config\look-watchdog\pause` to pause restarts during an upgrade.

### Color picker: [Color Picker](https://github.com/HexCore99/color-picker)

![Color Picker showing the preview, RGB sliders, HEX value, and Pick button](screenshots/color-picker.png)

Color Picker replaces PowerToys ColorPicker. It opens as a floating window at 700 by 380.

- Press `Win+Alt+C` to open Color Picker in picking mode from anywhere. Click a pixel outside the window to sample its color, or hold the mouse button and drag to keep sampling live. Release to keep the final color. Click **Picking....** to stop picking.
- If Color Picker is already open, `Win+Alt+C` restores and focuses it instead of opening a second copy. It does not re-arm picking on that existing window. Press it while Color Picker is focused to minimize it.
- To open it idle, use Look with `Alt+Space`, type `color picker`, and press `Enter`. The Start Menu works too.
- Drag the red, green, and blue sliders to adjust the color. Copy HEX, RGB, HSL, or HSV from the copy icons. Use the pin button to keep the window on top.

The hotkey comes from `%USERPROFILE%\.config\color-picker\ColorPickerHotkey.ahk` and runs `color_picker.exe --pick`. The `--pick` flag, `-p` alias, and live drag sampling come from the fork at `https://github.com/Magid-William/color-picker/tree/pick-mode`. The fork is installed locally for a few days of use before an upstream PR is opened.

The app lives at `%LOCALAPPDATA%\Programs\ColorPicker\color_picker.exe`. Pixel was the first candidate. Defender removed it as `Behavior:Win32/Persistence.A!ml`, and `Win+Shift+C` was already taken. `Win+Alt+C` was free.

### Files: [Arke](https://github.com/Koimsurai/Arke)

![Arke file manager open on the user home folder](screenshots/arke.png)

Arke is the file manager. Look calls it **File Explorer**. It starts at login in background mode, so a window opens fast.

- `Space` opens Quick Look for images, PDF, Office, Markdown, code, archives, audio, and video. This replaces PowerToys Peek.
- Batch rename replaces PowerRename.
- The preview pane covers file previews inside Arke. It does not add previews to Windows File Explorer.

### Terminal: [Alacritty](https://github.com/alacritty/alacritty)

![Alacritty terminal showing the starship prompt and macchina output](screenshots/alacritty.png)

Alacritty is the terminal. Look calls it **Terminal**. It lives at `%LOCALAPPDATA%\Programs\Alacritty\alacritty.exe`.

### Editor: [RSCode](https://github.com/rokartur/rscode)

![RSCode showing the MS RustyToys README preview](screenshots/rscode.png)

RSCode is the editor and the winner for daily use. It lives at `%LOCALAPPDATA%\Programs\RSCode`. Run `rscode .` to open a folder. [Zed](https://github.com/zed-industries/zed) is the alternative native editor.

### Command line

![yazi file manager running in Alacritty](screenshots/command-line.png)

Rust tools: [`ripgrep`](https://github.com/BurntSushi/ripgrep), [`fd`](https://github.com/sharkdp/fd), [`bat`](https://github.com/sharkdp/bat), [`eza`](https://github.com/eza-community/eza), [`zoxide`](https://github.com/ajeetdsouza/zoxide), [`bottom`](https://github.com/ClementTsang/bottom), [`starship`](https://github.com/starship/starship), [`atuin`](https://github.com/atuinsh/atuin), [`yazi`](https://github.com/sxyazi/yazi), [`zellij`](https://github.com/zellij-org/zellij), [`delta`](https://github.com/dandavison/delta), [`television`](https://github.com/alexpasmantier/television), [`gitui`](https://github.com/gitui-org/gitui), and [`macchina`](https://github.com/Macchina-CLI/macchina).

`starship` drives the one-line PowerShell prompt. Run `gitui` inside a repository for Git. Run `macchina` for a system summary. `atuin` is installed but not active. `yazi`, `zellij`, `delta`, `tv`, `gitui`, and `macchina` work now.

## If something stops working

| Problem | Fix |
| --- | --- |
| Windows stops scrolling sideways | Run `%USERPROFILE%\.config\komorebi\start.ps1` |
| A komorebi key does nothing | The active keys are `Win+Left`, `Win+Right`, `Win+Shift+Left`, `Win+Shift+Right`, `Alt+Shift+f`, and `Alt+q` |
| `Alt+Space` does nothing | Look 0.7.6 crashed from known bug [#797](https://github.com/kunkka19xx/look/issues/797). Wait 5 seconds for Look Watchdog to restart it, then press `Alt+Space`. If it still fails, check the Look Watchdog shortcut in `shell:startup` |
| Color Picker hotkey does nothing | Run the Color Picker Hotkey shortcut in `shell:startup`, or open Color Picker from Look or the Start Menu |
| Color Picker opens idle from the hotkey | The original 0.6.0 exe ignores `--pick`. Install the fork build from `https://github.com/Magid-William/color-picker/tree/pick-mode` |
| The top bar is missing | Intended. The bar is off. |

## Alternatives

Rust apps found online for PowerToys gaps. None are installed or tested yet. Some cover only part of a utility and are marked `partial`.

### Windows and layout

- **Always on Top:** [`Pin-It`](https://github.com/Razee4315/Pin-It). Pure Rust, global hotkey, opacity slider, and re-pins after reboot.
- **Window Hopper:** [`sigoden/window-switcher`](https://github.com/sigoden/window-switcher). Switches between windows of the same app with `Alt` plus backtick. Rust Alt+Tab replacements also exist.

### Files and folders

- **File Explorer Add-ons:** `partial`. [`win-svg-thumbs-rust`](https://github.com/ThioJoe/win-svg-thumbs-rust) adds SVG thumbnails and [`ai-psd-thumbnails`](https://github.com/teexiii/ai-psd-thumbnails) adds PSD, SVG, and PDF previews. No single suite covers every file type. Arke previews files inside Arke.
- **File Locksmith:** [`locksmith`](https://github.com/wangfu91/locksmith), [`filelocksmith-rs`](https://github.com/velopack/filelocksmith-rs), [`wholock`](https://github.com/Hellager/wholock-rs), and [`OFLH`](https://github.com/karimz1/open-file-lock-handle). CLI or library only, no Explorer context menu.
- **Image Resizer:** [`resize-rs`](https://github.com/EricSpeidel/resize-rs) for a batch GUI and [`imgshrink`](https://github.com/mariustz/imgshrink) for a CLI. No Explorer right-click entry.

### Keyboard and text input

- **Keyboard Manager:** [`kanata`](https://github.com/jtroo/kanata), [`keydo`](https://github.com/argenkiwi/keydo), and [`keymapper-rs`](https://github.com/mamrhein/keymapper.rs). Keyboard remapping, layers, and macros. Kanata is the mature pick.

### Mouse and cursor

- **Mouse Utilities:** `partial`. Scattered Rust cursor highlighters, click visualizers, and pointer spotlight tools exist. No single app covers all 8 features.
- **Mouse Without Borders:** [`lan-mouse`](https://github.com/feschber/lan-mouse). Software KVM over LAN with encryption. Mainly keyboard and mouse sharing.

### Screen tools

- **Text Extractor:** [`PinSight`](https://github.com/yiqiui/PinSight), [`screenit`](https://github.com/Busbar2297/screenit), [`OpenCircle`](https://github.com/AmerAlreyahi/OpenCircle), [`snapflare`](https://github.com/winters27/snapflare), and [`mark-shot`](https://github.com/jswysnemc/mark-shot). Screenshot tools with OCR built in Rust. Some use Windows OCR. OpenCircle and screenit claim Arabic support. [`ocrs`](https://github.com/robertknight/ocrs) CLI is Latin-only.
- **Screen Ruler:** [`Genymobile/screen-ruler`](https://github.com/Genymobile/screen-ruler) Rust rewrite, currently a preview, and [`Vernier`](https://github.com/jondkinney/vernier).
- **ZoomIt:** `partial`. No single clone. [`penlight`](https://github.com/Ramonvdo/penlight) handles live annotation, cursor halo, spotlight, and zoom. [`screenit`](https://github.com/Busbar2297/screenit) and [`Vuoom`](https://github.com/Razee4315/Vuoom) record. [`screen-mark`](https://github.com/Real-Fruit-Snacks/screen-mark) and [`snapflare`](https://github.com/winters27/snapflare) annotate captures.

### Clipboard

- **Advanced Paste:** `partial`. Look already keeps clipboard history. Rust clipboard managers with transforms: [`Clipdeck`](https://github.com/HenkDz/clipdeck), [`clipmonger`](https://github.com/martinambrus/clipmonger), [`RustClip`](https://rustclip.com/), and [`clipvault`](https://github.com/Londopy/clipvault). Format transforms exist, AI formatting is thin.

### System and power

- **Awake:** Look has a Keep Awake tile on `Alt+K`, untested. Standalone Rust apps: [`keepawake-rs`](https://github.com/segevfiner/keepawake-rs), [`keepawake`](https://github.com/cesarferreira/keepawake), [`stay-awake-rs`](https://github.com/curtisalexander/stay-awake-rs), and [`rust-never-sleep`](https://github.com/jabibamman/rust-never-sleep).
- **Power Display:** [`tarsier`](https://github.com/HenryZhang-ZHY/tarsier), [`LumenDeck`](https://github.com/snowyukitty/LumenDeck), [`brightnessctl-rs`](https://github.com/ujjukumar/brightnessctl-rs), and [`MonitorBrightnessControl`](https://github.com/kingchenc/MonitorBrightnessControl). DDC/CI brightness, contrast, input, and color. [`MonitorPilot`](https://automatalabs.ca/products/monitorpilot/) has the full paid feature set.
- **Light Switch:** [`Windows_AutoTheme`](https://github.com/tuyangJs/Windows_AutoTheme) and [`win-theme-toggle`](https://github.com/maboloshi/win-theme-toggle). Light and dark scheduling or manual toggle.
- **Environment Variables:** [`Envarly`](https://github.com/iray-tno/envarly) and [`Env Manager`](https://codeberg.org/Xxx91n/env-manager). Rust/Tauri editors with PATH checks, profiles, and snapshots.
- **Hosts File Editor:** `partial`. [`Hostly`](https://github.com/zengyufei/Hostly) switches hosts profiles from a GUI or CLI. No full table editor like the C# [Hosts File Editor](https://github.com/scottlerch/HostsFileEditor) found.

## Gaps

No Rust replacement found, even partial. Partial options above are marked `partial`.

### Windows and layout

- **Crop and Lock:** static screenshot pins exist, but no live cropped or reparented window mirror.
- **Grab and Move:** no Rust modifier-drag-anywhere tool. Komorebi moves windows by hotkey only.
- **Workspaces:** no free Rust app that launches a saved app set into exact positions. [`MonitorPilot`](https://automatalabs.ca/products/monitorpilot/) has paid workspaces but is not a general replacement.

### Files and folders

- **New+:** no Rust Explorer template tool.

### Keyboard and text input

- **Quick Accent:** no Rust hold-key accented-character picker.

### Screen tools

- **Shortcut Guide:** no Rust Win-hold shortcut overlay.

### System and power

- **Registry Preview:** no Rust `.reg` tree viewer or editor.

> [!TIP]
> Open an issue on this repository to tell me about any Rust app that covers a gap or improves an alternative.
