# Agent Roles

Six original role definitions, one folder each. Every role is a portable
`SKILL.md` file: it can be loaded by a host that supports agent skills, or used
as standing instructions in another agent tool.

| Role | Folder | In one line |
|---|---|---|
| Researcher | `researcher/` | Cited, read-only research briefs |
| Designer | `designer/` | Layouts and design systems, as drafts |
| Design Reviewer | `design-reviewer/` | Defect lists with evidence, before release |
| Marketer | `marketer/` | Copy and campaign drafts, never sends |
| Operations | `operations/` | n8n workflow drafts, human-activated |
| Documents and Finance Support | `documents-and-finance-support/` | Quote and invoice documents from human figures - not an accountant |

Every role states its approval gate and its forbidden actions. Those sections
are part of the role, not decoration: a host or user should not remove them.

Want a new role? Follow the same structure and the rules in `CONTRIBUTING.md`.
