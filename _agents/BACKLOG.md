# BACKLOG — Plasma-AI task board

> Sync protocol in `_agents/masterplan.md` §7. Line format:
> `- [STATUS] task-id — short desc — @handle — note`
> `STATUS ∈ {TODO, CLAIMED, IN-PROGRESS, REVIEW, DONE, BLOCKED}`.
> To take a task: set it `[CLAIMED] @yourhandle`, commit, push. One task per agent at a time.

---

## v0.1 — Contracts + read-only introspection

These must all land before any component code. **`docs/contracts/` is the gate.**

- [TODO] CONTRACT-001 — element-id-scheme — @unclaimed — define stable ID grammar (win:/el:/wgt:/desktop:)
- [TODO] CONTRACT-002 — plasma-dbus.xml (Introspect iface) — @unclaimed — Role A authors; Role B consumes
- [TODO] CONTRACT-003 — mcp-tools.json (Layer 1 + Layer 2 + assert_state schemas) — @unclaimed — Role B authors; Role C consumes
- [TODO] CONTRACT-004 — delegate_task + result envelope schema — @unclaimed — Role C authors
- [TODO] CONTRACT-005 — log.jsonl.schema — @unclaimed — Role B authors; Role D consumes
- [TODO] CONTRACT-006 — capability-registry schema (applet caps/actions) — @unclaimed — Role A authors

- [TODO] D-001 — test-session.sh (nested kwin_wayland + test plasmashell, own buses) — @unclaimed — unblocks everyone; Role D
- [TODO] B-001 — MCP server skeleton: tool registration + transport + empty stubs — @unclaimed
- [TODO] B-002 — AT-SPI2 client (a11y tree → element-tree markdown) — @unclaimed
- [TODO] B-003 — KWin D-Bus client (desktops/windows) — @unclaimed
- [TODO] B-004 — Layer 1 query tools wired (list_desktops, list_windows, get_window, get_window_contents, get_element_tree, get_actions) — @unclaimed
- [TODO] B-005 — field projection + depth control — @unclaimed
- [TODO] B-006 — instructions + plasma://capabilities resource + introspect_capabilities() — @unclaimed
- [TODO] B-007 — JSONL log stream — @unclaimed
- [TODO] D-002 — task harness: 3 read-only tasks + token budgets + assert_state scoring — @unclaimed
- [TODO] D-003 — HITL viewer TUI (tails JSONL) — @unclaimed
- [TODO] D-004 — CI: build/test per component + BACKLOG lint — @unclaimed
- [TODO] C-001 — Ollama setup (3B always-on + 8B candidates) + 3-task benchmark — @unclaimed
- [TODO] C-002 — orchestrator skeleton: MCP client + main agent loop — @unclaimed

## v0.2 — Actions (start after v0.1 contracts land)
- [TODO] A-001 — KWin scripting/tiling hooks — @unclaimed
- [TODO] B-008 — Layer 2 action tools (invoke_action, window_tile, window_move_resize, click/hover/scroll, type_text) — @unclaimed
- [TODO] B-009 — rejected-action contract — @unclaimed

## v0.3 — Fork integration + orchestrator
- [TODO] A-002 — Plasma::Applet supportedCapabilities() / supportedActions() — @unclaimed
- [TODO] A-003 — Applet::describeSelf() for digital clock, launcher, systemtray, weather — @unclaimed
- [TODO] A-004 — org.kde.PlasmaShell.Introspect live on plasmashell — @unclaimed
- [TODO] B-010 — D-Bus client for PlasmaShell.Introspect + widget_transform tool — @unclaimed
- [TODO] C-003 — delegate_task + assert_state + schema summary handback — @unclaimed
- [TODO] C-004 — hybrid 3B/8B routing — @unclaimed
- [TODO] C-005 — sliced-doc delivery to subagents — @unclaimed

## v0.4 — HITL viewer (in-fork)
- [TODO] D-005 — QML HITL viewer in the fork — @unclaimed

## v0.5 — Model-management native app
- [TODO] C-006 / A-005 — native app: local model APIs, hybrid routing UI — @unclaimed

## Future — modular adapters
- [TODO] B-011 — adapter interface (browsers, Electron, 3rd-party, optional client-side submodel) — @unclaimed
