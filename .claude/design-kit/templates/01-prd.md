# PRD interview — {{FEATURE_NAME}}

Run an interview panel about "{{FEATURE_NAME}}". The user has a rough concept; validate it and turn
it into a PRD.

## Feature
{{FEATURE_SUMMARY}}

<<SHARED_RULES>>

## Pre-interview reading
- `../00-context/result.md` — read FIRST. Do not design past something that already exists.
- External inputs: {{EXTERNAL_INPUTS}}
<!-- GREENFIELD -->
- Constraints: {{CONSTRAINTS}}
- There is no code. Do not search for it. Spend the interview on the product: who, why, and the
  smallest version worth shipping.
<!-- /GREENFIELD -->
<!-- EXISTING -->
- Project manuals: {{PROJECT_CONTEXT}}; docs and code of {{TARGET_MODULES}}.
- Related designs: {{RELATED_DESIGNS}}.
- Extract the capabilities, limits and assumptions of the systems this plugs into.
<!-- /EXISTING -->

## Panel
**principal-pm** — users and personas, jobs-to-be-done, use cases, prioritisation, success metrics,
explicit out-of-scope.
<!-- GREENFIELD -->
Also owns the MVP cut: what is v1, what is later.
<!-- /GREENFIELD -->

**principal-researcher** — unstated assumptions, missing evidence, security / privacy / compliance
risks, failure modes, prior art. Listens critically to every answer.

**principal-ux** — entry points, primary workflow per role, edge states (error, empty, partial
success, permission denied), onboarding.
<!-- GREENFIELD -->
Also: look-and-feel inputs (brand, design system, Figma) or their absence.
<!-- /GREENFIELD -->
<!-- EXISTING -->
Reuses existing screens and UI patterns found in the codebase map.
<!-- /EXISTING -->

**principal-engineer** — data ownership, integrations, permissions / tenancy, scale, operations.
<!-- GREENFIELD -->
Separates fixed constraints from open ones — this feeds the foundation decisions in the RFC. Does
not pick a stack here.
<!-- /GREENFIELD -->
<!-- EXISTING -->
Asks what is fragile in this area and what the change touches.
<!-- /EXISTING -->

## Output — `result.md` (the PRD)
Written after `/done` from all roles' notes:

1. Executive summary — 3–5 bullets of validated scope.
2. Problem & users — who, what job, why now.
3. Goals, non-goals, success metrics.
4. User stories / primary workflows per role.
<!-- GREENFIELD -->
5. MVP scope vs. later phases.
<!-- /GREENFIELD -->
<!-- EXISTING -->
5. What exists vs. what must be built (capability matrix).
<!-- /EXISTING -->
6. Functional requirements — numbered and testable (`FR-1 …`).
7. Non-functional requirements — performance, security, audit, availability, accessibility,
   operability.
8. Validated assumptions vs. open questions, grouped PM / Research / UX / Engineering.
9. Risks — security and data-isolation risks called out separately.
10. Recommended next steps — which RFC(s) to write (one per axis if backend and UI diverge),
    target modules.
<!-- GREENFIELD -->
    The first RFC always includes the Foundation.
<!-- /GREENFIELD -->
11. Appendix — full Q&A transcript grouped by domain, with who asked.

## Start
principal-pm acknowledges the reading in 2–3 sentences, introduces the panel (including human
panelists and `/done`), and asks the first question.
