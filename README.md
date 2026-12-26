# CinnaFrost (`CinnaFrost@tylerlmelton`)

A Cinnamon 6.x desktop blur and frosted-glass extension forked from [Blur Cinnamon](https://github.com/klangman/BlurCinnamon) (`BlurCinnamon@klangman` v2.8.0 by Kevin Langman and contributors), adding **multi-card `PopupMenu` blur support** so stacked floating cards inside a single popup menu each get their own independently rounded blur backdrop with a completely untouched, transparent gap between them.

## Features

- **Multi-card `PopupMenu` blur**: Reads `menu._cinnaFrostTargets` or `menu._blurCinnamonTargets` to render an independent blur backdrop, viewport, and corner-radius mask per card (built for stacked Fluent-style flyouts like `fluent-calendar-and-notifications@tylerlmelton`).
- **Auto light/dark theme adaptation**: Detects per-surface luminance (supporting both full light themes and hybrid themes like dark panel + light menus) and automatically switches to a configurable light frost tint, subtle hairline panel border, and light-friendly hover/accent highlights.
- **Dynamic card tracking**: Tracks per-card `allocation`, `size`, `position`, and `visible` changes so collapsing, expanding, or hiding individual cards updates each blur backdrop on the very next frame—even when the outer `PopupMenu` bounds stay fixed.
- **Full Cinnamon component coverage**: Supports Panels, Popup Menus, Notifications, Tooltips, OSD, Overview, Expo, Alt-Tab (Classic & 3D), Desktop, Desklets, and Application Windows.
- **Multiple blur engines**: Simple, Gaussian, Monte Carlo, Dual Kawase, Dynamic Blur (live window cloning behind surfaces), and Liquid Glass refraction, with per-component overrides for tint color, opacity, blur intensity, saturation, and film grain.
- **X11 & Wayland compatible** on Cinnamon 6.0+.

## Multi-Card Popup Menu API (for Applet Developers)

If your Cinnamon applet renders multiple separate rounded cards inside a single `PopupMenu` (for example, a Notifications card stacked above a Calendar card with a transparent gap between them), expose an array of the card actors on the menu:

```js
// Expose individual card actors for multi-card blur (CinnaFrost)
this.menu._blurCinnamonTargets = [this._notifCard, this._calCard];
// (menu._cinnaFrostTargets is also supported and takes precedence if set)
```

CinnaFrost will:
1. Allocate an independent blur backdrop (and dynamic window-clone layer, when using a Dynamic blur type) for each visible, mapped target actor.
2. Clip each backdrop to that target's stage allocation (`Cinnamon.util_get_transformed_allocation(target)`), leaving gaps between cards completely transparent and unblurred.
3. Read each target's CSS `border-radius` (`TOPLEFT`, `TOPRIGHT`, `BOTTOMLEFT`, `BOTTOMRIGHT`) independently from its `St.ThemeNode`.
4. Mirror `menu.blurCinnamonSignalManager` while attached so applets that detect active menu blur (e.g., to switch card backgrounds to translucent acrylic) continue to work seamlessly.

## Installation

### Standard install (copy)
```bash
git clone https://github.com/tylerlmelton/CinnaFrost.git
cd CinnaFrost
./install.sh
```

### Development install (symlink)
```bash
./install.sh --symlink
```

### Enable & Configure
1. Open **System Settings → Extensions** and enable **CinnaFrost** (disable **Blur Cinnamon** if it is installed to avoid conflicts).
2. Click the **Configure** (gear) button on CinnaFrost (or run `xlet-settings extension CinnaFrost@tylerlmelton`).
3. Under **General setup**, enable **Popup Menus** (and any other components you want blurred), and adjust **Blur intensity** / **Tint** under **Generic effect settings** or **Component specific settings**.
4. On X11, press `Alt+F2`, type `r`, and press Enter to reload Cinnamon if needed.

## Credits & Attribution

- Forked from [Blur Cinnamon](https://github.com/klangman/BlurCinnamon) by Kevin Langman and contributors.
- Rounded corners, Gaussian, Monte Carlo, and Liquid Glass effects are based on [Blur my Shell](https://github.com/aunetx/blur-my-shell) by Aurélien Hamy (`aunetx`) and contributors.
- Dual Kawase blur effect by [Lucas-X-A](https://github.com/Lucas-X-A).
- Overview effect partially based on BlurOverview by `nailfarmer`.
- Extension icon by [Selinaru](https://github.com/Selinaru).

## License

Licensed under the [GNU General Public License v3.0](LICENSE).
