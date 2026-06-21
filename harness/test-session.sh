#!/usr/bin/env bash
# harness/test-session.sh — bring up/tear down an isolated nested Plasma session for testing.
#
# Owned by Role D. See _agents/masterplan.md §8 (HOW WE TEST).
#
# What this does:
#   - runs a dedicated nested kwin_wayland session on its own WAYLAND_DISPLAY=wayland-test
#   - starts a test plasmashell against it
#   - isolates D-Bus (DBUS_SESSION_BUS_ADDRESS) + AT-SPI2 (ATSPI bus) so model-driven
#     actions hit ONLY this session, never the dev's real desktop
#
# Requirements (install once, owned by Role D):
#   - a built plasma-desktop fork (see _agents/roles/A-plasma-fork.md)
#   - kwin_wayland, plasmashell on PATH or set via PLASMA_PREFIX
#   - dbus-run-session / dbus-daemon
#
# Usage:
#   ./harness/test-session.sh up     # start the session (writes env to .session.env)
#   ./harness/test-session.sh down   # tear it down
#   ./harness/test-session.sh status # is it up?
#   ./harness/test-session.sh env    # print exports to source for integration tests
#
# NOTE: DRAFT scaffold. Role D fills in the real paths/flags for this machine.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/.." && pwd)"
ENV_FILE="$HERE/.session.env"
PID_FILE="$HERE/.session.pids"
LOG_DIR="$HERE/.logs"
TEST_USER="${PLASMA_AI_USER:-plasma-ai}"   # dedicated local user (masterplan §8)
WAYLAND_DISPLAY="wayland-test"

mkdir -p "$LOG_DIR"

usage() { sed -n '2,30p' "${BASH_SOURCE[0]}"; exit "${1:-0}"; }

cmd_up() {
  if [ -f "$ENV_FILE" ]; then echo "session already up? ($ENV_FILE exists)"; exit 1; fi
  echo "[$0] bringing up nested Plasma test session as user=$TEST_USER"

  # TODO(Role D): verify the fork is built (PLASMA_PREFIX) and binaries are findable.
  # TODO(Role D): decide whether to run as $TEST_USER via sudo -u or just isolate buses.

  # 1. private D-Bus session
  eval "$(dbus-launch --sh-syntax)"
  export DBUS_SESSION_BUS_ADDRESS DBUS_SESSION_BUS_PID

  # 2. private AT-SPI2 bus on this session (so a11y introspection is scoped here)
  # TODO(Role D): start at-spi2-registryd against the above bus.

  # 3. nested kwin_wayland on its own socket
  export WAYLAND_DISPLAY
  # TODO(Role D): real invocation, e.g.:
  #   kwin_wayland --socket="$WAYLAND_DISPLAY" --wayland --x11=none &> "$LOG_DIR/kwin.log" &
  echo "$!" > "$PID_FILE"

  # 4. test plasmashell against this session
  # TODO(Role D): real invocation, e.g.:
  #   PLASMA_USE_QT_SCALING=1 plasmashell &> "$LOG_DIR/plasmashell.log" &
  echo "kwin_pids_placeholder" >> "$PID_FILE"

  # persist env for tests / MCP server to source
  {
    echo "export WAYLAND_DISPLAY='$WAYLAND_DISPLAY'"
    echo "export DBUS_SESSION_BUS_ADDRESS='$DBUS_SESSION_BUS_ADDRESS'"
    echo "export PLASMA_AI_SESSION=1"
  } > "$ENV_FILE"

  echo "[$0] up. env written to $ENV_FILE. logs in $LOG_DIR/"
  echo "[$0] TODO: Role D replaces placeholder invocations with real binaries."
}

cmd_down() {
  [ -f "$PID_FILE" ] || { echo "no session running"; exit 0; }
  echo "[$0] tearing down nested session"
  while read -r pid; do
    [ -n "$pid" ] && kill "$pid" 2>/dev/null || true
  done < "$PID_FILE"
  [ -n "${DBUS_SESSION_BUS_PID:-}" ] && kill "$DBUS_SESSION_BUS_PID" 2>/dev/null || true
  rm -f "$PID_FILE" "$ENV_FILE"
  echo "[$0] down."
}

cmd_status() {
  if [ -f "$ENV_FILE" ]; then echo "up"; cat "$ENV_FILE"; else echo "down"; fi
}

cmd_env() { [ -f "$ENV_FILE" ] && cat "$ENV_FILE" || { echo "no session"; exit 1; }; }

case "${1:-}" in
  up)      cmd_up ;;
  down)    cmd_down ;;
  status)  cmd_status ;;
  env)     cmd_env ;;
  -h|--help|help) usage 0 ;;
  *) echo "unknown command: ${1:-}"; usage 1 ;;
esac
