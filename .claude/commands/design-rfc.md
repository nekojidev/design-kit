---
description: Continue a feature design from the approved PRD to the RFC(s). Proposes one RFC or one per axis, generates the prompt, runs the RFC panel with a decision-approval step.
argument-hint: "[feature-slug]"
allowed-tools: Read, Write, Edit, Glob, Grep, AskUserQuestion, Agent, Bash(ls:*), Bash(find:*), Bash(mkdir:*), Bash(date:*), Bash(grep:*), Bash(mv:*)
---

You are continuing a feature design from the PRD to the RFC. `$ARGUMENTS` is the feature slug, or
empty.

First read `generation.md` from the design kit (project `.claude/design-kit/`, then
`~/.claude/design-kit/`). Follow its procedures throughout.

## Step 1 — Resolve the feature and check the PRD

1. Resolve the feature per *Resolving a feature*. Read its `README.md`.
2. `01-prd/result.md` must exist. If not, stop: run `/design <slug>` first.
3. If the README does not mark the PRD `approved`, ask whether it is. If not, stop — the RFC is built
   only on an approved PRD.

## Step 2 — One RFC or several?

Read the PRD's *Recommended next steps*. Propose one of the following with `AskUserQuestion`,
marking your pick (Recommended):

- **One RFC** — the usual case.
- **One RFC per axis** — e.g. `01-backend`, `02-ui`, when backend and UI are large and diverge.
  Later RFCs depend on earlier ones being approved.

In GREENFIELD mode the first RFC always carries the Foundation section.

## Step 3 — Pick the RFC to work on

Inside `02-rfc/`:

- One RFC: `prompt.md` → `result.md`.
- Several: `<NN>-<axis>-prompt.md` → `<NN>-<axis>-result.md`, in order.

Work on the first RFC without a result. If it has a result but no review file, go straight to
*Challenging a result*. If it is already reviewed, follow *Existing results*. For a
later axis, every earlier RFC result must exist and be approved — otherwise stop and say which.

## Step 4 — Generate the prompt

Generate from `templates/02-rfc.md` per *Generating a prompt from a template*. The RFC-specific
placeholders:

| Placeholder | One RFC | Several RFCs |
|---|---|---|
| `RFC_AXIS_TITLE` | empty | ` — <Axis>` |
| `RFC_AXIS_SCOPE` | empty | `**Scope of this RFC:** <axis> only. Other axes: <list, with their files>.` |
| `RFC_RESULT_FILE` | `result.md` | `<NN>-<axis>-result.md` |
| `RFC_PREREQUISITES` | `None.` | the earlier RFC results, each as a path, plus: `STOP if any of these is missing.` |

Then drop the sections that cannot apply to the axis (e.g. UI sections for a backend-only RFC, the
`principal-ux` role too) and say which you dropped.

Show the prompt per *Showing a generated prompt*.

## Step 5 — Run the RFC panel

Run the prompt: reading, open questions, a short interview until `/done`, then the **decision
approval** — present the key decisions and wait for explicit approval before writing a word of the
RFC. Write the result, update the status.

Then run *Challenging a result* for stage `rfc`. Its traceability list must show every PRD
requirement with a home in the RFC; an uncovered requirement is either added or explicitly moved to
non-goals with the user's agreement.

## Step 6 — Finish

- More axes left → "RFC `<axis>` written. Review and approve it, then run `/design-rfc <slug>`
  again for the next one."
- All RFCs written → "RFC written: `<path>`. Review it; when it is approved, start a **new session**
  and run `/design-tech <slug>`."
