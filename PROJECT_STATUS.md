# Project status

Updated: 2026-12-22. Based on ZacOS 9. Latest release: **1.18.79**
(ZacOS 9's; Trilby has no releases yet).

This page is what's true about Trilby now and what's next. For the desktop
itself, see [ZacOS 9's status page](https://github.com/chromasystemprofessional/Zac-OS-9/blob/main/PROJECT_STATUS.md).

## Where things stand

- **It builds on Fedora 44** with wlroots 0.18 and Qt 6. One library has to be
  built by hand first ([Build it](README.md#build-it)).
- **It runs in a window** on another desktop, with its own home folder and message
  bus, and draws with the GPU (`scripts/run-trilby.sh`). Tested on Bazzite, in a
  Fedora 44 container.
- **The menu bar, the Sniffer and the Collar start,** and the Collar finds the
  sound system.
- **Software can browse Flathub.** Installing and running programs from it hasn't
  been tested.

## Being worked on

**Software without `apt`:** skip Debian's catalog where `dpkg` doesn't exist, and
point Featured and the other lists at Flathub instead of Debian packages.

## Known gaps

- **There's nothing to install:** no packages, no image, and no way to log in to
  Trilby as your desktop.
- **The test suite hasn't been run on Fedora.**
- **Software Update and the Extras** still expect ZacOS 9's releases and Debian
  packages.
- **In a container,** disks can't be mounted and X11 programs don't run. Both need
  checking on a real system.
- **Closing the window** leaves the desktop running. Quit with Ctrl+Alt+Backspace.
- **The name and artwork** are still ZacOS 9's in most places.

Found in ZacOS 9 1.18.41, and not checked in Trilby yet:

- Desktop icons keep their old places when the screen's size changes.
- The installer lists disks without their size or model.
- Swapping a CD while running leaves the old one mounted.
- A disk's window shows a folder icon in its title bar.
- Firefox shows only File and Edit in the menu bar.

## Next

1. Finish Software, then install and run a program from Flathub.
2. Run the test suite on Fedora and sort out what fails.
3. Build on Fedora 45, which current Bazzite is based on.
4. Log in to Trilby as a real session.
5. Fedora packages, then a Bazzite image.
6. Trilby's own name, logo and icons.

## Keeping this page

Change it when the state changes: something finished, started, put on hold or
found missing. It isn't a log, so leave out "what I did" entries.
