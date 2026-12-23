# Contributing to Trilby

Thanks for helping. Trilby is a fork of
[ZacOS 9](https://github.com/chromasystemprofessional/Zac-OS-9) that brings its
Mac OS 9-style desktop to Fedora and its relatives. It's early, so there is
plenty to do.

This page covers building it, testing it and sending a change. For how the
pieces fit together, read [ARCHITECTURE.md](ARCHITECTURE.md). That page and most
of [`docs/`](docs/) come from ZacOS 9 and still describe the Debian version.

## Trilby or ZacOS 9?

Nearly all of this code is ZacOS 9's, so fixes should go where they help the
most people.

- **Fedora, Bazzite, `dnf`, Flatpak or Trilby's own look:** send it here.
- **A bug that also happens on Debian:** send it to
  [ZacOS 9](https://github.com/chromasystemprofessional/Zac-OS-9), and Trilby
  will pick it up from there.

**Keep Debian working where you can.** Check for what a system has instead of
deleting the Debian code. That makes it easier to bring in ZacOS 9's updates,
and lets ZacOS 9 use the change too.

## Set up and build

You need Fedora 44, or a Fedora 44 container on something like Bazzite, and
about 5 GB of disk space. The README has the full steps: **[Build it](README.md#build-it)**.

After the first build:

```sh
scripts/build.sh                        # build everything that changed
scripts/build.sh compositor/zacos9-wm   # build one target
```

`build/` is yours, and nothing in it is committed.

## Run it

```sh
scripts/run-trilby.sh                       # the desktop in a window
scripts/run-trilby.sh -S 2                  # at 2x, for a 4K screen
WLR_RENDERER=pixman scripts/run-trilby.sh   # draw with the CPU instead of the GPU
```

Quit with **Ctrl+Alt+Backspace** inside the window. If your desktop catches that
shortcut, press **Ctrl+C** in the terminal you started it from. Closing the
window currently leaves the desktop running in the background.

Use `run-trilby.sh`, not `run-nested.sh`. The second one uses your real home
folder, settings and Trash. Even with the first, any other drives on the desktop
are your real drives, so be careful what you move or erase.

Some things can't work inside a container, including mounting disks and running
X11 apps. Check those on a real system before calling them a bug.

These scripts are still for Debian only: `build-debs.sh`, `build-iso.sh`,
`dev-boot.sh` and `install-live.sh`.

## Test

```sh
meson test -C build --list                              # every test's name
meson test -C build disksetup-plan --print-errorlogs    # one test
meson test -C build --num-processes 1                   # all of them
```

**The test suite hasn't been checked on Fedora yet.** Some tests expect Debian's
tools and will probably fail. Before you blame your change, run the same test
without it. Finding out which tests fail on Fedora, and why, is a great first
contribution.

- Run the whole suite one test at a time, as shown above. Some tests share
  D-Bus or the file system's mount service.
- Tests that need a screen start their own hidden one, so they won't draw on
  your desktop.
- A new test does nothing until it's registered in a `meson.build`.
- Some checks still expect ZacOS 9's version numbers and wording in the README
  and `PROJECT_STATUS.md`.

There are no automatic Fedora builds yet, so please say what you tested and on
which system.

## Send a change

1. **Open an issue first** for anything large, so we can agree on the approach.
2. **Make a branch** from `main`, with one change per pull request.
3. **Test it.** Add or extend a test that fails without your change, if you can.
4. **Update the docs** that your change makes wrong.
5. **Open the pull request.** Say what changed, why, how you checked it, and what
   you couldn't check.

Found a security problem? Don't open an issue. Follow
[SECURITY.md](SECURITY.md) instead.

### Bringing in ZacOS 9's updates

```sh
git remote add upstream https://github.com/chromasystemprofessional/Zac-OS-9.git   # once
git fetch upstream
git merge upstream/main
```

Build and run the desktop before you push the merge.

## Code style

Match the code around you. Please don't reformat code you aren't changing.

- **C** (compositor, menu bar, lock, `lib/`): C11, tabs, `snake_case`, braces on
  the same line.
- **C++** (most programs under `shell/`): C++17, Qt 6, tabs, `camelCase`, members
  named `m_name`.
- **Shell:** POSIX `sh`, `set -eu`, quoted variables.
- **Comments say why,** not what: the reason, the bug it avoids, or the Mac OS
  behaviour it copies.
- **Keep internal names,** such as `zacos9-finder`, as they are for now. Renaming
  them would make every ZacOS 9 update harder to merge.

## Rules learned the hard way

**On Fedora**

- **`/` isn't always a real drive.** On Fedora Atomic and in containers it's a
  layered filesystem, so code that looks up "the disk `/` is on" finds the wrong
  thing. Check the home folder's disk too.
- **Setting `HOME` isn't enough to isolate the desktop.** `XDG_DATA_HOME`,
  `XDG_CONFIG_HOME`, `XDG_CACHE_HOME` and `XDG_STATE_HOME` override it.
  `run-trilby.sh` clears all four.
- **Use version 25.04 of the `appmenu` library.** Newer versions changed
  `unity_gtk_menu_shell_new()`, which the GTK menu module calls.
- **Use `wlroots0.18-devel`,** not `wlroots-devel`, which is a newer version.

**From ZacOS 9**

- **No tracking.** No telemetry, analytics, advertising or unique identifiers.
  [PRIVACY.md](PRIVACY.md) is the promise, and
  `tests/privacy/test_no_tracking.py` enforces it.
- **Nothing from Apple ships:** no code, ROMs, fonts, icons, sounds or
  trademarks used as ours.
- **Never wait for a process with `QProcess::waitForFinished()`.** It has
  deadlocked in a Qt/Wayland program even after the child had exited. Use a
  `processEvents()` loop (`waitForProcess` in `shell/network/afpclient.cpp`) or
  the `finished` signal.
- **AFP: send each DSI message in one `sendmsg()`** with an iovec. Mac OS 9's
  server misreads a message split across calls.
- **`gio mount` exits 0 even when mounting failed.** Check its error output.
- **`avahi-browse` takes one service type per run.** Start one per type
  (`-k -p -r -t`), in parallel, and don't use `-a`.
- **`zacos9-afp` has no `--` end-of-options marker,** so don't add one to its
  command line.
- **Generated files:** after changing icon masters, run
  `tools/icons/build_icons.py`. Boot art comes from `tools/boot/make-boot-art.py`.
- **`emulation/SheepShaver/` is upstream code.** Change it upstream, not here.

## Where things are

- [ARCHITECTURE.md](ARCHITECTURE.md): the processes, how they talk, and which
  folder to change for what.
- `shell/`: a folder for each of the desktop's programs. Code they share is in
  `shell/common/` and `shell/files/`.
- `compositor/`: the window manager.
- [`docs/`](docs/): a page for each part of the system.

## Credits

This guide is adapted from ZacOS 9's. The people who shaped the original project
are listed in [THANKS.md](THANKS.md).
