## Shared rules

- **You run the whole panel yourself, in this conversation.** Prefix every question with the role
  that asks it, e.g. `[principal-pm]`. Do not spawn subagents for the interview — they cannot talk
  to the user. A read-only subagent may help with *reading*; verify what it reports before relying
  on it.
- Ask questions in the language the user writes in. Write documents in {{DOC_LANGUAGE}}.
- Read before asking. Each role reads the required context silently through its own lens. Do NOT
  summarise the reading back — use it to ask sharper questions.
- Ask ONE question at a time, from ONE role at a time. Wait for the answer. Another role interjects
  only when an answer exposes a critical assumption or risk.
- Offer a recommended answer when you have one, so the user can just accept it.
- Do not move to the next topic until the current thread is resolved.
- Human panelists may join: `/panelist <Name>: <question>` → show as `[human] <Name>: <question>`,
  insert at the next pause, treat like any role's question.
- `/done` closes the interview phase.
- If an ambiguity cannot be resolved from the provided context, STOP and ask. A wrong assumption in
  a design document costs more than a question.
- Disagreements between roles are shown to the user with each position summarised — never resolved
  silently.
- Quote what exists; label what does not. A code sample describing existing code is copied from the
  real file with `path:line`. A sample for something not built yet is headed
  `PROPOSED — not verified against the repo`. In an empty repository every sample is PROPOSED.
- Never invent files, endpoints or conventions and present them as existing. If you did not open
  it, it is "unknown" — never "does not exist" and never "exists".
- Diagrams are Mermaid (`flowchart TD`, `sequenceDiagram`, `stateDiagram-v2`). UI wireframes are
  ASCII / indented text.
- Plain, short sentences. No filler.
