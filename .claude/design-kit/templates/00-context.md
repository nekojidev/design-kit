# Stage 0 — context for {{FEATURE_NAME}}

Before any design work, establish what already exists. Write the findings to `result.md` next to
this prompt. Every finding gets a disposition before the PRD interview starts. Do not design
anything yet.

## Feature
{{FEATURE_SUMMARY}}

<<SHARED_RULES>>

<!-- GREENFIELD -->
## The repository is empty

There is no code to search. Context lives outside it. Read {{EXTERNAL_INPUTS}}, then ask the user —
one question at a time — until each section below is filled or explicitly marked "unknown".
Known constraints so far: {{CONSTRAINTS}}.

### 1. Existing tickets, specs and designs
What do they already DECIDE (scope, data, integrations, out-of-scope)? Not what they are about.

| Source | What it decides | Agree / differ / undecided | Disposition |
|---|---|---|---|

### 2. Systems we must live with
Existing services, databases, identity providers, APIs, data sources this product integrates with
or replaces. For each: owner, interface, what we may and may not change.

### 3. Constraints
Mandated language / framework / cloud, hosting, compliance (GDPR, SOC2…), budget, deadline, team
size and skills, who maintains it after delivery. Mark each *fixed* or *preference*.

### 4. Prior art
Comparable products or internal tools already solving this. What to copy, what to avoid.

### 5. What this changes about the feature
One paragraph, written last.
<!-- /GREENFIELD -->

<!-- EXISTING -->
## A working product

### 1. Codebase map
Project manuals found: {{PROJECT_CONTEXT}}. Read them and verify against the code. Where there are
none, or they are thin, build the map from the code itself. Modules in scope: {{TARGET_MODULES}}.

- Stack and versions (from package / build files, not guesses).
- Structure: modules, layers, where each kind of thing lives.
- Patterns: how a typical endpoint / page / job is built — cite one real example with `path:line`.
- Data: database, migration tool, how tenancy / ownership is scoped.
- Auth and permissions: how a request is authenticated and authorised.
- Conventions: naming, error handling, logging, config, i18n, UI kit.
- How to run, test, lint, build; which test runners exist in which module.
- Fragile or surprising areas (TODOs, workarounds, known issues).

### 2. Is there a ticket / spec already?
Inputs given: {{EXTERNAL_INPUTS}}. Also ask the user whether the tracker has an epic for this. If an
epic exists, read it and every child. Record what it already DECIDES, not what it is about.

| What the ticket decides | Agree / differ / undecided | Disposition |
|---|---|---|

### 3. Does the feature already exist, in whole or in part?
Search the modules in scope for the feature's own vocabulary and synonyms — code, DB schemas, UI
screens AND translation files (users can see things a code-only search misses).

| What was found | Where | Read by anything? | Disposition |
|---|---|---|---|

"Read by anything?" matters: an unused field is a second answer to the same question.
Dispositions: *this is the feature* · *must be kept in step* · *superseded — the design must say so
out loud* · *unrelated*.

### 4. What this changes about the feature
One paragraph. If nothing was found, say so — searched-and-found-nothing is a result.
<!-- /EXISTING -->

## Finish
Show the user every finding with its disposition. Ask them to confirm or change each one. The stage
is done when no finding is left without a disposition.
