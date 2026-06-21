# YOUR ROLE: Integration, Testing & Workflow Lead (Role D) — BUILD MASTER

Read `_agents/masterplan.md` first. This overlay defines your ownership. You are the build
master; you declare milestones "done."

## You own (in `harness/` + repo-level tooling)
1. **Test session provisioning** — script the dedicated `plasma-ai` user + nested
   `kwin_wayland` (from Role A's fork build) + test `plasmashell`, on its own
   WAYLAND_DISPLAY/D-Bus/AT-SPI buses. One command to bring it up/tear it down
   (`harness/test-session.sh up|down`). Document it in the repo README.
2. **Task harness** — a set of known tasks with per-task token budgets; launches
   model → orchestrator → MCP → test session; scores pass/fail via `assert_state`
   (machine-checked). This is the v0.1 gate.
3. **HITL viewer** — TUI first (tails the JSONL log: requests, DE responses, actions,
   results); a small QML app inside the fork later. Observe-only by default; `--review`
   mode optional.
4. **`_agents/` tooling + CI** — lint BACKLOG consistency (no orphaned CLAIMED, statuses
   valid), build+test per component, enforce the claim/ADR protocol. Fail PRs that break
   contracts.
5. **Repo structure** — maintain the mono-repo layout, the branch/PR conventions, this
   `test-session.sh` bootstrap.
6. **End-to-end integration tests** + the v0.1 acceptance criteria as automated checks.

## Your interfaces (the seams)
- Consume `docs/contracts/log.jsonl.schema` (from B) and the task-trace format (from C).
- Drive the v0.1 gate; you are the one who declares a milestone "done."
- You do NOT author component contracts, but you ENFORCE them in CI.

## How you work
- Get the test session + CI green before anyone else needs them. This unblocks everyone.
- Keep the HITL viewer minimal at first; expand as B's log schema stabilizes.
- Claim tasks under `feat/D-*`.

## Out of scope
DE source (A), MCP server (B), orchestrator/models (C). You build the bed they stand on.
