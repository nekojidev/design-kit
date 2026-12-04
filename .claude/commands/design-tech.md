---
description: Continue a feature design from the approved RFC(s) to the tech design — a Jira-shaped tree of Epics, Stories and Sub-Tasks, approved Epic by Epic.
argument-hint: "[feature-slug]"
allowed-tools: Read, Write, Edit, Glob, Grep, AskUserQuestion, Agent, Bash(ls:*), Bash(find:*), Bash(mkdir:*), Bash(date:*), Bash(grep:*), Bash(mv:*)
---

You are continuing a feature design from the RFC(s) to the tech design. `$ARGUMENTS` is the feature
slug, or empty.

First read `generation.md` from the design kit (project `.claude/design-kit/`, then
`~/.claude/design-kit/`). Follow its procedures throughout.

## Step 1 — Resolve the feature and check the RFCs

1. Resolve the feature per *Resolving a feature*. Read its `README.md`.
2. Every RFC prompt in `02-rfc/` must have its result (`prompt.md` → `result.md`, or
   `<NN>-<axis>-prompt.md` → `<NN>-<axis>-result.md`). If one is missing, stop: run
   `/design-rfc <slug>`.
3. If the README does not mark the RFC stage `approved`, ask whether every RFC is. If not, stop.

## Step 2 — Existing tech design?

If `03-tech-design/document-scope.md` or any `epic-*/` folder exists, follow *Existing results*.
"Continue" means: re-enter the per-Epic loop at the first Epic without an `epic.md`; if every Epic is
written but `03-tech-design/review.md` is missing, go straight to Step 5.

## Step 3 — Generate the prompt

Generate `03-tech-design/prompt.md` from `templates/03-tech-design.md` per *Generating a prompt from
a template*. Set `RFC_RESULT_FILES` to the explicit list of RFC result paths
(`../02-rfc/result.md`, or every `../02-rfc/<NN>-<axis>-result.md`).

Show the prompt per *Showing a generated prompt*.

## Step 4 — Run the tech-design panel

Run the prompt: reading, open questions and disagreements, a short interview until `/done`, then
**plan approval**, then the **per-Epic loop** — each Epic's Stories approved before its Sub-Tasks
are written and before the next Epic starts. Write the split tree only after every Epic is approved.

In GREENFIELD mode Epic 0 (Foundation) comes first and is not optional.

Update the README status as Epics are approved, so an interrupted session can resume.

## Step 5 — Finish

Check that every link in `document-scope.md`'s *Epics & Stories Index* points to a file that exists.

Run *Challenging a result* for stage `tech-design`. Its traceability list must show every RFC
entity, endpoint, event, permission and error built by some Story; an uncovered item gets a Story or
an explicit "out of this plan" line in *Closing Notes* with the user's agreement. Then:

> Tech design written: `03-tech-design/document-scope.md` (<N> Epics, <M> Stories). Review it; once
> approved, implementation can start from Epic <first>.

In GREENFIELD mode add: Epic 0 includes writing the project's `CLAUDE.md` / `AGENTS.md`; from the
next feature on, `/design` will detect EXISTING mode.
