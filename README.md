# Design kit — PRD → RFC → Tech design for Claude Code

Three slash commands that take a feature from an idea to an implementation-ready plan. You say what
you want to build; the command asks a few setup questions, generates the prompts, and runs each
stage as an interview with a panel of AI roles (PM, researcher, UX, architect, engineer, delivery
manager). Nothing is written until you have answered the questions and approved the key decisions.

Works for an **empty folder** (GREENFIELD) and for an **existing product** (EXISTING) — the mode is
detected automatically and you confirm it.

## Install

```bash
# For one project — commit .claude/ so the whole team gets the commands
./install.sh /path/to/project

# For yourself — available in every project on this machine
./install.sh --user
```

Existing files are never overwritten unless you pass `--force`. Install in one place, not both.
Restart Claude Code if it was already running.

## Use

```
/design                          ← asks what you want to build
/design "CSV export of invoices for accountants"
/design invoice-export           ← continue an existing feature
/design-rfc invoice-export       ← after the PRD is approved, in a new session
/design-tech invoice-export      ← after the RFC is approved, in a new session
```

```mermaid
flowchart LR
  A["/design"] --> B[setup questions] --> C["0. Context"] --> D["1. PRD interview"]
  D -->|reviewed + you approve| E["/design-rfc"] --> F["2. RFC: interview + decision approval"]
  F -->|reviewed + you approve| G["/design-tech"] --> H["3. Tech design: plan + Epic-by-Epic approval"]
```

**Every stage ends with an independent review.** After a result is written, a separate
`design-challenger` agent reads it cold — only the result and the approved documents above it, never
the conversation — and hunts for gaps, contradictions and false claims about the code. For the RFC
and tech design it also builds a traceability list (every PRD requirement → an RFC section, every
RFC item → a Story). The main session verifies each finding, you decide fix / accept / answer, and
the outcome is recorded in `review.md` next to the result. A stage cannot be approved while a
blocking finding is open.

The panel runs **in the chat**: questions arrive one at a time, prefixed with the role asking
(`[principal-pm] …`), and you answer in plain text. Type `/done` to end an interview. Colleagues can
add questions with `/panelist <Name>: <question>`.

## What each stage produces

All under `docs/design/NN-<feature>/` (the command asks if your project keeps designs elsewhere):

| Stage | Result | GREENFIELD | EXISTING |
|---|---|---|---|
| 0. Context | `00-context/result.md` | tickets, systems to live with, constraints, prior art | codebase map, existing ticket, does the feature already exist |
| 1. PRD | `01-prd/result.md` | MVP vs. later | what exists vs. what to build |
| 2. RFC | `02-rfc/result.md` (or one per axis) | adds a **Foundation** section: stack, structure, tests, CI | must fit existing conventions |
| 3. Tech design | `03-tech-design/` tree of Epics → Stories → Sub-Tasks | starts with **Epic 0 — Foundation** | adds **Change safety** per Epic |

Each stage also leaves a `review.md` — the challenge review and what was done about every finding.

`README.md` in each feature folder tracks the status of every stage
(`pending` → `in progress` → `written` → `reviewed` → `approved`), so any command can resume an
interrupted session. Only you mark a stage `approved`.

## Rules the panel follows

- Reads the project before asking; asks one question at a time; proposes an answer when it has one.
- Stops and asks rather than assuming.
- Shows disagreements between roles instead of resolving them silently.
- Quotes existing code with `path:line`; labels everything not yet built as `PROPOSED`.
- Never presents an unchecked file, endpoint or convention as existing — unchecked is "unknown".
- The RFC reads only the approved PRD; the tech design reads only the approved RFCs.

## Customise

| To change | Edit |
|---|---|
| Rules for every stage | `.claude/design-kit/templates/shared-rules.md` |
| What the reviewer checks, severities, output | `.claude/agents/design-challenger.md` |
| A stage's panel, process or sections | `.claude/design-kit/templates/<stage>.md` |
| Folder, placeholder or status handling | `.claude/design-kit/generation.md` |
| The command flow | `.claude/commands/design*.md` |

Project-wide contracts (auth, permissions, multi-tenancy, UI kit) belong in the project's own
`CLAUDE.md` / `AGENTS.md` — the panel reads it in EXISTING mode.

## Why stage 0 exists

Without a context pass, a ticket that already decided the feature, or a field that already
implements part of it, tends to be found only after the design is approved.

## License

MIT — see [LICENSE](LICENSE).
