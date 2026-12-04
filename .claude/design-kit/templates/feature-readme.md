# {{FEATURE_NAME}}

| | |
|---|---|
| **Mode** | {{MODE}} |
| **Created** | {{DATE}} |
| **Summary** | {{FEATURE_SUMMARY}} |
| **Target modules** | {{TARGET_MODULES}} |
| **External inputs** | {{EXTERNAL_INPUTS}} |
| **Constraints** | {{CONSTRAINTS}} |
| **Document language** | {{DOC_LANGUAGE}} |

## Status

Statuses: `pending` → `in progress` → `written` → `reviewed` → `approved`. `reviewed` = the
independent challenge review is done and no blocking finding is left open (`review.md` next to the
result). Only the user sets `approved`.

| Stage | Status | Result |
|---|---|---|
| 0. Context | pending | [`00-context/result.md`](00-context/result.md) |
| 1. PRD | pending | [`01-prd/result.md`](01-prd/result.md) |
| 2. RFC | pending | [`02-rfc/`](02-rfc/) |
| 3. Tech design | pending | [`03-tech-design/document-scope.md`](03-tech-design/document-scope.md) |

## Next step

Run `/design {{FEATURE_SLUG}}`.
