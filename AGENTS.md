# AGENTS.md — Trilby

A Platinum-style desktop for Fedora, forked from ZacOS 9 (Debian 13): a
C/wlroots compositor and a Qt 6 shell. Programs keep their `zacos9-` names so
ZacOS 9's updates merge cleanly; don't rename them. Keep Debian working where
possible: check for a tool instead of deleting the Debian code.

**Read these first; they are the source of truth for people and agents:**

- [CONTRIBUTING.md](CONTRIBUTING.md): setting up, building, running, testing,
  code style, and the rules learned the hard way (never
  `QProcess::waitForFinished()`, one `sendmsg()` per AFP DSI message, nothing
  from Apple ships…).
- [ARCHITECTURE.md](ARCHITECTURE.md): the processes, how they talk, and which
  folder to change for what.
- `docs/<part>.md`: each part in detail. [PROJECT_STATUS.md](PROJECT_STATUS.md):
  what's being worked on.

## Particular to agents

- Never read or edit `build/`, `emulation/SheepShaver/` (upstream),
  `uploads/`, `upload assets/`, `macos/` or `tools/measure/figs/` (Apple
  reference material that must never ship).
- One logical change per pull request; no unrelated cleanup.
- Test in a window with `scripts/run-trilby.sh`. The ISO, package and
  `scripts/dev-boot.sh` tooling is for Debian only.
- Never run a nested or headless desktop on the user's own session bus or
  home folder; `scripts/run-trilby.sh` and `tests/disksetup/stage.py` show how
  to isolate one.
- PROJECT_STATUS.md is the current state, not a log: update it when the state
  changes, and add no "what I did" rows.
