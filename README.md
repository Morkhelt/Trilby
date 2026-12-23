<h1 align="center">Trilby</h1>

<p align="center">
  <b>It's 1999 again, but your computer still works.</b><br>
  A Mac OS 9-style Platinum desktop for Fedora and its relatives, Bazzite included.
</p>

<p align="center">
  <img alt="Status: early work in progress" src="https://img.shields.io/badge/status-early_work_in_progress-c8963e?style=for-the-badge">
  <a href="#build-it"><img alt="Builds on Fedora 44" src="https://img.shields.io/badge/builds_on-Fedora_44-51a2da?style=for-the-badge"></a>
  <a href="https://github.com/chromasystemprofessional/Zac-OS-9"><img alt="Forked from ZacOS 9" src="https://img.shields.io/badge/forked_from-ZacOS_9-6a6ac8?style=for-the-badge"></a>
  <a href="#license"><img alt="License: GPL-3.0" src="https://img.shields.io/badge/license-GPL--3.0-555?style=for-the-badge"></a>
</p>

<p align="center">
  <img src="docs/screenshots/trilby.png" alt="Trilby running on Fedora: the Software window browsing Flathub over a blue desktop pattern, with disk icons on the right and a control strip along the bottom">
</p>

## Why Trilby?

A trilby is the hat everyone mistakes for a fedora. This is a Fedora desktop
that everyone will mistake for a Mac from 1999. It seemed only fair.

Trilby is a fork of [ZacOS 9](https://github.com/chromasystemprofessional/Zac-OS-9),
which rebuilt the classic Platinum desktop from scratch for Debian. It isn't a
skin over another desktop: the window manager, file browser, menu bar and
control panels are all its own, right down to the scroll arrows. Trilby's job
is to bring all of that to Fedora, and to image-based systems like Bazzite.

## Where it stands

**You can't install Trilby yet.** There's no ISO and no package. It builds from
source and runs in a window on your current desktop.

| | |
|---|---|
| Builds on Fedora 44 | ✅ |
| Runs in a window, drawn by the GPU | ✅ |
| Menu bar, file browser, control strip | ✅ |
| Browsing Flathub in the Software window | ✅ |
| Installing apps without `apt` | 🔧 In progress |
| Logging in to Trilby as your desktop | ⏳ Planned |
| Fedora packages and a Bazzite image | ⏳ Planned |
| Its own name, logo and icons throughout | ⏳ Planned |

You'll still see the ZacOS name and a certain dog in a lot of places. He's a
good boy, but he belongs to ZacOS, and he'll be heading home once Trilby has
artwork of its own.

## Build it

These steps use a [Distrobox](https://distrobox.it) container, so nothing is
installed on your actual system. That makes them a good fit for Bazzite and
other Fedora Atomic desktops.

**1. Make a Fedora 44 container**

```sh
distrobox create --name trilby --image registry.fedoraproject.org/fedora-toolbox:44
distrobox enter trilby
```

**2. Install the tools and libraries**

```sh
sudo dnf install git gcc gcc-c++ meson ninja-build cmake gettext \
  wlroots0.18-devel qt6-qtbase-devel qt6-qtbase-private-devel \
  layer-shell-qt-devel pam-devel dbus-daemon foot xorg-x11-server-Xwayland \
  python3-pillow python3-fonttools python3-gobject pulseaudio-utils \
  flatpak appstream \
  'pkgconfig(glib-2.0)' 'pkgconfig(gio-unix-2.0)' 'pkgconfig(fontconfig)' \
  'pkgconfig(wayland-protocols)' 'pkgconfig(harfbuzz)' 'pkgconfig(freetype2)' \
  'pkgconfig(libxcrypt)' 'pkgconfig(libgcrypt)' 'pkgconfig(gtk+-3.0)' \
  'pkgconfig(gstreamer-video-1.0)' 'pkgconfig(gstreamer-app-1.0)' \
  'pkgconfig(gdk-pixbuf-2.0)' 'pkgconfig(fuse3)' 'pkgconfig(fribidi)' \
  'pkgconfig(cairo)'
```

**3. Build the one library Fedora doesn't have**

It puts GTK apps' menus in the menu bar. Use version 25.04, because newer
releases changed a function Trilby relies on.

```sh
git clone --depth 1 --branch 25.04 https://github.com/rilian-la-te/vala-panel-appmenu.git
cd vala-panel-appmenu/subprojects/appmenu-gtk-module
meson setup build --prefix=/usr -Dgtk=3
ninja -C build
sudo meson install -C build
```

**4. Build and run Trilby**

```sh
git clone https://github.com/Morkhelt/Trilby.git ~/trilby
cd ~/trilby
scripts/run-trilby.sh
```

The first run compiles everything, which takes a few minutes. After that it
only rebuilds what changed. Quit with **Ctrl+Alt+Backspace**.

> **Your drives are real.** Trilby gets its own home folder in `~/trilby-home`,
> so your settings and Trash are left alone. Any other drives on its desktop are
> your actual drives, though, so be careful what you move or erase.

## New in 1.18

Trilby is based on ZacOS 9 1.18.79. So far, the fork adds:

- One icon for the system disk on Fedora Atomic and in containers, instead of
  half a dozen copies of it.
- `scripts/run-trilby.sh`, which runs the desktop in a window with its own home
  folder and draws it with the GPU.

For everything that came before, see the
[ZacOS 9 release notes](https://github.com/chromasystemprofessional/Zac-OS-9/releases).

## What's in the box

Trilby inherits all of this from ZacOS 9. Not everything has been tested on
Fedora yet.

- **A spatial file browser**, where every folder opens in its own window and
  stays where you left it.
- **One menu bar** across the top, including the menus of many GTK and Qt apps.
- **Real control panels** for appearance, sound, monitors, mouse and more.
- **A control strip** in the corner for volume, media, power and the rest.
- **Your own Mac OS 9 themes**, rebuilt from the original theme files.
- **Classic Mac software** through SheepShaver, if you bring your own ROM and
  system disk.
- **Old network friends:** AppleShare and Windows file sharing.

The [user guide](docs/user-guide.md) and the rest of [`docs/`](docs/) come from
ZacOS 9 and still describe the Debian version.

## Bugs and ideas

If something breaks on Fedora, open an
[issue here](https://github.com/Morkhelt/Trilby/issues). Please don't report
Trilby's problems to ZacOS 9 unless they happen there too.

## Credits

Trilby exists because **ZacOS 9** does. It's the work of
[chromasystemprofessional](https://github.com/chromasystemprofessional) and
everyone in [THANKS.md](THANKS.md), and nearly all the code here is theirs. If
you run Debian, go use the original. It's great.

The Fedora port is by [Morkhelt](https://github.com/Morkhelt).

## License

GPL-3.0-or-later, the same as ZacOS 9.

Trilby is a modified version of ZacOS 9, changed by Morkhelt since December 2026.

Trilby is an independent project. It isn't affiliated with or endorsed by
ZacOS 9, the Fedora Project, Red Hat, Bazzite or Apple. Fedora is a trademark of
Red Hat, Inc. Apple, Mac, Mac OS and Macintosh are trademarks of Apple Inc. No
Apple code, ROMs, fonts, icons or sounds are included.
