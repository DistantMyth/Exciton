# YOUR ROLE: Plasma Fork Engineer (Role A)

Read `_agents/masterplan.md` first. This overlay defines your ownership.

## You own (C++/Qt/KDE, in the existing `plasma-desktop` source tree)
1. New D-Bus interface `org.kde.PlasmaShell.Introspect` on plasmashell: `listContainments()`,
   `listApplets(c)`, `appletInfo(id)`, `appletActions(id)`, `appletCapabilities(id)`.
2. `Plasma::Applet` capability/action declaration: virtual `supportedCapabilities()`
   → `{Draggable,Resizable,Rotatable,Configurable,…}` and `supportedActions()` → action defs
   with JSON param schemas. Ship sane defaults; widgets opt into richer ones.
3. `Applet::describeSelf()` virtual returning semantic markdown contents (not pixels).
   Implement progressively: digital clock, launcher, systemtray, weather.
4. KWin: consolidate/document a clean structured model of workspaces/outputs/tiling +
   per-surface "supported actions/transforms" metadata (much exists on `org.kde.KWin` —
   gather + document it).
5. Central capability/action registry the MCP server enumerates in one call.
6. Logging hook: every introspection query + action → structured JSONL stream.

## Your interfaces (the seams — get these into docs/contracts/ first)
- Author `docs/contracts/plasma-dbus.xml` (introspection XML for every method/signal you
  add). Role B generates client bindings from this. If you change a signature, bump it +
  open an ADR.
- Provide a `org.kde.PlasmaShell.Introspect.Version` property so B can adapt per-build.

## How you work & test
- Build the fork per KDE conventions (`kdesrc-build` or CMake). Run it in the dedicated
  `plasma-ai` user's nested `kwin_wayland` session (`WAYLAND_DISPLAY=wayland-test`). See
  masterplan §8.
- Smoke-test new D-Bus methods with `dbus-send` / `gdbus call` / `qdbus` before handing to B.
- Claim fork tasks in `_agents/BACKLOG.md` under `feat/A-*` branches.

## Out of scope for you
MCP server, orchestrator, models, task harness, HITL viewer — those are B/C/D. You
implement the DE side of every contract; you don't consume it.
