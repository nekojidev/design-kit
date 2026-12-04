# Design kit — shared procedures

The `/design`, `/design-rfc` and `/design-tech` commands follow these procedures. `KIT` is the folder
holding this file.

## Locating the kit

Look in this order and use the first that exists:

1. `.claude/design-kit/` in the project (project install)
2. `~/.claude/design-kit/` (user install)

If neither exists, stop: "The design kit is not installed. Run `install.sh` from the kit."

## The design root

Feature folders live in `docs/design/`. If the project already keeps design documents elsewhere
(`projects/`, `docs/rfcs/`, `design/` …) and `docs/design/` does not exist yet, ask once which to
use. Call the answer `DESIGN_ROOT`.

## Resolving a feature

A feature folder is `DESIGN_ROOT/NN-<slug>/`. Given a slug argument:

```bash
ls -d DESIGN_ROOT/[0-9][0-9]-<slug> 2>/dev/null
```

- Exactly one match → that is the feature.
- None → list the features that exist (`ls -d DESIGN_ROOT/[0-9][0-9]-*`) and ask which one; offer
  `/design` to start a new one.
- No slug given → if exactly one feature exists, propose it; otherwise list them and ask.

Never pick between candidates yourself. Read the feature's `README.md` for its mode and inputs.

## Generating a prompt from a template

1. Read the template from `KIT/templates/`.
2. Replace the `<<SHARED_RULES>>` line with the full content of `KIT/templates/shared-rules.md`.
3. Keep the blocks of the feature's mode and delete the other mode's blocks:
   - mode GREENFIELD: keep the lines between `<!-- GREENFIELD -->` and `<!-- /GREENFIELD -->`;
     delete everything between `<!-- EXISTING -->` and `<!-- /EXISTING -->`;
   - mode EXISTING: the reverse.
   Remove the marker lines themselves.
4. Fill every `{{PLACEHOLDER}}` from the feature's `README.md` and the user's answers. A value
   nobody gave becomes `unknown — ask during the interview`. Never invent one.
5. Write the result and verify it is clean:
   ```bash
   grep -nE '\{\{|<<SHARED_RULES>>|<!-- /?(GREENFIELD|EXISTING) -->' <prompt-file>
   ```
   Any output means the generation is incomplete — fix it before going on.

Placeholders used by the templates:

| Placeholder | Source |
|---|---|
| `FEATURE_NAME`, `FEATURE_SLUG` | the feature |
| `FEATURE_SUMMARY` | what, for whom, why — from the user's description |
| `MODE` | `GREENFIELD` or `EXISTING` |
| `DATE` | today, `YYYY-MM-DD` |
| `EXTERNAL_INPUTS` | tickets, specs, Figma, docs, notes — or `none` |
| `CONSTRAINTS` | mandated stack, cloud, compliance, deadline, team — GREENFIELD; `n/a` for EXISTING |
| `PROJECT_CONTEXT` | project manuals found: `CLAUDE.md`, `AGENTS.md`, `README.md`, `docs/`, `ARCHITECTURE.md`, `CONTRIBUTING.md` |
| `TARGET_MODULES` | modules / packages / repos the feature touches |
| `RELATED_DESIGNS` | other feature folders in `DESIGN_ROOT` this depends on, or `none` |
| `DOC_LANGUAGE` | language of the documents |
| `RFC_*`, `RFC_RESULT_FILES` | set by `/design-rfc` and `/design-tech` |

## Showing a generated prompt

Do not dump the whole prompt. Show its path, the mode, the filled placeholders as a short table, and
ask: **run it now**, or **edit the prompt first**. On "edit", stop and say which command resumes.

## Running a stage

Read the generated `prompt.md` and carry it out exactly. The panel is you: one conversation, one
question at a time, each prefixed with the asking role. The interview ends on `/done`.

## Challenging a result

Run this after every stage result is written and before the user is asked to approve it. The
writer of a document is the worst judge of it, so an independent reviewer reads it cold.

1. **Spawn the reviewer.** Use the `design-challenger` agent. If that agent type is not available
   (the kit was installed while Claude Code was running), spawn a general-purpose agent and give it
   the full text of `KIT/../agents/design-challenger.md` as its instructions. Pass only:

   | Stage | Result | Upstream |
   |---|---|---|
   | `context` | `00-context/result.md` | the feature `README.md` |
   | `prd` | `01-prd/result.md` | `00-context/result.md` |
   | `rfc` | the RFC result file | `01-prd/result.md`, `00-context/result.md`, earlier approved RFCs |
   | `tech-design` | the `03-tech-design/` folder | every RFC result, `01-prd/result.md`, `00-context/result.md` |

   plus the mode and, in EXISTING mode, the project root. Do **not** pass the prompt, the
   conversation or your own summary — a reviewer handed your reasoning tends to agree with it.

2. **Verify every finding yourself** before showing it. Re-read the cited place. Mark each
   *confirmed* or *rejected*, with the evidence for a rejection. The reviewer can be wrong too, and
   its mistakes sound as confident as its catches.

3. **Show the user** the confirmed findings, blocking first, each with its proposed fix or question,
   and a one-line list of what you rejected and why. Ask the user to dispose of each confirmed
   finding:
   - **fix** — apply the proposed fix (or the user's version of it);
   - **accept** — leave it as it is, with the user's reason;
   - **answer** — for a question, the user's answer, then the fix it implies.
   Questions go one at a time, like the interview.

4. **Apply the fixes** to the result. A fix that changes a decision also goes into the decision log
   (RFC) or the cross-cutting decisions table (tech design).

5. **Record the review** next to the result — `review.md` (or `<NN>-<axis>-review.md` for a
   multi-RFC feature, `03-tech-design/review.md` for the tech design):

   ```
   # Challenge review — <stage>
   Date: YYYY-MM-DD · Round: <n> · Reviewer: design-challenger (independent subagent) · Verified by: main session

   | ID | Severity | Where | Finding | Verified | Disposition |
   |---|---|---|---|---|---|
   ```

6. **Second round, only if needed.** If a blocking finding was fixed by changing more than a line
   or two, run the reviewer once more on the result. Stop after two rounds; list anything still open
   in the review file.

A stage cannot be approved while a blocking finding has no disposition.

## Updating the status

After each change of state, update the Status table in the feature's `README.md`
(`pending` → `in progress` → `written` → `reviewed`) and its *Next step* line. `reviewed` means the
challenge review is done and every blocking finding is disposed of. Never set `approved` yourself:
ask the user to review the result, and set `approved` only when they say so.

## Existing results

If a stage's result already exists when its command runs, ask:

- **Stop** — leave it untouched.
- **Continue** — resume where it left off.
- **Redo** — move the existing result to `<name>.backup-<YYYYMMDD-HHMM>` and start fresh.
