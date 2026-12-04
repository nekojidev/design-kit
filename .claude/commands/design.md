---
description: Design a feature PRD → RFC → tech design. Asks what you want to build, generates the prompts, runs stage 0 (context) and the PRD interview. With a feature slug, continues that feature.
argument-hint: "[what you want to build | feature-slug]"
allowed-tools: Read, Write, Edit, Glob, Grep, AskUserQuestion, Agent, Bash(ls:*), Bash(git ls-files:*), Bash(find:*), Bash(mkdir:*), Bash(date:*), Bash(grep:*), Bash(mv:*)
---

You are starting, or continuing, a design lifecycle — **context → PRD → RFC → tech design** — for a
feature in this project. `$ARGUMENTS` is either free text describing what the user wants, a slug of
an existing feature, or empty.

First read `generation.md` from the design kit (see *Locating the kit* in it — project
`.claude/design-kit/`, then `~/.claude/design-kit/`). Follow its procedures throughout.

---

## Step 1 — New feature or an existing one?

Determine `DESIGN_ROOT` (see `generation.md`). If `$ARGUMENTS` is a single kebab-case word and
`DESIGN_ROOT/[0-9][0-9]-$ARGUMENTS` exists, this is a **continuation** — go to *Continuing a
feature* at the end. Otherwise it is a new feature.

## Step 2 — Detect the mode

List the project's own files, ignoring tooling and design folders:

```bash
{ git ls-files --cached --others --exclude-standard 2>/dev/null \
  || find . -type f -not -path './.git/*' -not -path '*/node_modules/*' | sed 's|^\./||'; } \
  | grep -vE '^(docs/design/|\.claude/|\.github/|\.vscode/|\.idea/)' \
  | grep -viE '(^|/)(readme(\.md)?|license(\.md)?|changelog(\.md)?|\.gitignore|\.gitattributes|\.editorconfig)$' \
  | head -20
```

- No output → propose **GREENFIELD** (empty project).
- Any output → propose **EXISTING**, naming up to five of the files found as the reason.

Confirm with `AskUserQuestion` — options: the detected mode (Recommended), and the other one. Note
in the question that EXISTING also covers a feature whose existing code lives in other repositories
next to this one.

## Step 3 — Ask what the user wants to build

If `$ARGUMENTS` holds a description, use it. Otherwise ask, in the user's language:

> What do you want to build? A few sentences: what it is, who it is for, and why.

Wait for the answer. Then ask the setup questions below — **one at a time**, skipping any the
description already answers, and always offering a proposed answer the user can accept:

1. **Feature name** — propose a kebab-case slug from the description.
2. **Who it is for and why now** — only if the description did not say.
3. **External inputs** — tickets, specs, Figma, docs, meeting notes: links or paths. `none` is fine.
4. Depending on the mode:
   - **GREENFIELD — constraints.** Anything already fixed: language or framework, cloud or hosting,
     compliance, deadline, team size and skills. `none yet` is fine.
   - **EXISTING — target modules.** Look at the top-level structure first (`ls`, and the manuals
     found — `CLAUDE.md`, `AGENTS.md`, `README.md`, `docs/`, `ARCHITECTURE.md`), then propose the
     modules, packages or sibling repos the feature likely touches. The user confirms or corrects.
     If other feature folders exist in `DESIGN_ROOT`, ask whether any is related.
5. **Document language** — propose English.

That is all. This is setup, not the interview — product questions belong to the PRD panel. Do not
ask more than these.

## Step 4 — Scaffold the feature

1. `NN` = the highest two-digit prefix in `DESIGN_ROOT` plus one, zero-padded; `01` if none.
2. If a folder with the same slug exists under any number, stop and ask — offer to continue it.
3. Create:
   ```
   DESIGN_ROOT/NN-<slug>/
   ├── README.md              ← from templates/feature-readme.md
   ├── 00-context/prompt.md   ← from templates/00-context.md
   └── 01-prd/prompt.md       ← from templates/01-prd.md
   ```
   `02-rfc/` and `03-tech-design/` are created later by their commands, from approved results.
4. Generate every file per *Generating a prompt from a template*, and run the clean-check on each.
5. Show the result per *Showing a generated prompt*: run stage 0 now, or edit first. On "edit",
   stop and say: `/design <slug>` continues.

## Step 5 — Stage 0: context

Run `00-context/prompt.md`; write `00-context/result.md`; update the status.

In EXISTING mode you may hand the codebase map to a read-only subagent. Before writing, open the
files it cites for its key claims — a subagent's confident summary is not verification.

Then run *Challenging a result* for stage `context`. Stage 0 is done when every finding — its own
and the reviewer's — has a disposition the user confirmed. Ask the user to approve the result.

## Step 6 — Stage 1: the PRD interview

Ask whether to start the PRD interview now or later (`/design <slug>` resumes). Then run
`01-prd/prompt.md`: the panel in this conversation, one question at a time, until `/done`. Write
`01-prd/result.md` and update the status. Run *Challenging a result* for stage `prd`, then end
with:

> PRD written: `<path>`. Review it; when it is approved, start a **new session** and run
> `/design-rfc <slug>`. The RFC reads only approved documents.

---

## Continuing a feature

Read the feature's `README.md` Status table and pick up from the first stage that is not `approved`:

| First unapproved stage | Action |
|---|---|
| 0. Context | its `result.md` missing → Step 5; present but no `review.md` → *Challenging a result*; reviewed → ask the user to approve it |
| 1. PRD | `prompt.md` missing → generate it; `result.md` missing → Step 6; present but no `review.md` → *Challenging a result*; reviewed → ask for approval |
| 2. RFC | tell the user to run `/design-rfc <slug>` |
| 3. Tech design | tell the user to run `/design-tech <slug>` |
| all approved | say the design is complete; suggest moving living docs into the repo's docs |

If the user edited a generated prompt, use it as it is — do not regenerate over their edits.
