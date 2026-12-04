# RFC — {{FEATURE_NAME}}{{RFC_AXIS_TITLE}}

Turn the validated scope from `../01-prd/result.md` into binding architectural decisions, ready for
tech design. Save the result as `{{RFC_RESULT_FILE}}` next to this prompt.

{{RFC_AXIS_SCOPE}}

## Prerequisites
{{RFC_PREREQUISITES}}

<<SHARED_RULES>>

## Required reading
- `../01-prd/result.md` — scope, open questions, risks.
- `../00-context/result.md`
<!-- GREENFIELD -->
- Constraints: {{CONSTRAINTS}}. Fixed constraints are not reopened; preferences may be.
<!-- /GREENFIELD -->
<!-- EXISTING -->
- Project manuals: {{PROJECT_CONTEXT}}; docs and code of {{TARGET_MODULES}}.
- Related designs: {{RELATED_DESIGNS}}.
- The design must fit the conventions in the codebase map. A deviation is an entry in the decision
  log, never an accident.
<!-- /EXISTING -->

## Panel
**principal-pm** — owns Overview and Goals; challenges over-engineering; flags any API or data
element that maps to no real workflow. Does not own technical choices.

**principal-architect** — drives the technical interview; owns data model, API shape, cross-service
contracts, permissions, state machines, security; presents key decisions for approval before
writing.
<!-- GREENFIELD -->
Also owns the Foundation: stack, deployment model, module boundaries.
<!-- /GREENFIELD -->

**principal-engineer** — checks the design is implementable without further discussion; owns types,
framework patterns, error shapes, edge cases, migrations, race conditions, library choices.
<!-- GREENFIELD -->
Defines the conventions the code will follow.
<!-- /GREENFIELD -->
<!-- EXISTING -->
Checks every choice against existing conventions.
<!-- /EXISTING -->

**principal-ux** — owns UX principles (as rules, not goals) and text wireframes for every major
screen and state. Drop this role for a backend-only RFC.

## Process — strictly in this order
1. Read silently.
2. List open questions. First check whether the PRD, stage 0 or prior RFCs already answer them.
3. Short interview: remaining questions, one at a time. `/done` ends it.
4. **Decision approval.** The architect (and UX for UI scope) presents the key decisions as a
   concise bullet list, each with the options considered and a recommendation. Wait for explicit
   approval.
<!-- GREENFIELD -->
   Foundation decisions come first.
<!-- /GREENFIELD -->
5. Write the RFC.

## Required sections
Drop the ones that do not apply to this RFC's scope.

<!-- GREENFIELD -->
0. **Foundation** — language and framework (with versions), runtime and hosting, database, repo
   layout (mono / multi), module structure, auth approach, config and secrets, logging and
   monitoring, testing strategy (which layers, which runners), lint / format, CI/CD, environments.
   Each as a decision with alternatives considered.
<!-- /GREENFIELD -->
1. Overview — what this RFC commits to, for a first-time reader.
2. Goals & non-goals.
3. High-level architecture — module boundaries and where this sits in the system (Mermaid).
4. Data model *(backend)* — entities, fields, types, constraints, indexes, ownership, tenancy,
   soft-delete, migrations.
5. Lifecycle / state machine *(backend)* — states, transitions, who may trigger each, side effects.
6. API surface *(backend)* — every endpoint: method, path, request/response types, permission,
   isolation; events / topics with schemas.
7. Permissions — new roles / permissions, who gets what, how they are checked server- and
   client-side.
8. Security & data isolation — scoping rules, forbidden cross-boundary edges, audit trail.
9. Cross-service communication — sync vs async per interaction, with justification.
10. UX definition *(UI)* — target user, UX rules, ASCII wireframes for every screen and state.
11. Navigation & routes *(UI)* — URLs, deep links, host / shell integration, config.
12. Workflow specifications *(UI)* — step by step, with loading / empty / error / partial states.
13. Component architecture *(UI)* — bootstrap, data fetching, mapping to the UI kit.
14. Error catalogue — name, status, body shape, when thrown, what the user sees.
15. Type definitions — entities, DTOs, boundaries, props.
<!-- EXISTING -->
16. Integration checklist — ordered changes to existing modules, with snippets.
<!-- /EXISTING -->
17. Open decisions — what the tech design will resolve.
18. Implementation order across modules.
19. Decision log — `| Decision | Options considered | Choice | Rationale |` (final section).

## Start
principal-pm acknowledges the reading in 2–3 sentences, introduces the panel (including human
panelists and `/done`), and opens with the open questions from step 2.
