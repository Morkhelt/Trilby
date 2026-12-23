#!/bin/sh
# Run Trilby in a window with its own home folder, settings and message bus,
# so it can't touch the real desktop's files.
cd "$(dirname "$0")/.."
export HOME="$HOME/trilby-home"
mkdir -p "$HOME"
unset XDG_DATA_HOME XDG_CONFIG_HOME XDG_CACHE_HOME XDG_STATE_HOME
exec dbus-run-session -- scripts/run-nested.sh "$@"
export WLR_RENDERER="${WLR_RENDERER:-gles2}"
