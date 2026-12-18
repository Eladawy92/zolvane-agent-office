# Architecture

Zolvane Agent Office has three layers, added one phase at a time. Only the
first two are part of the standard setup. The third is optional, isolated,
and deliberately last.

## Overview

```text
                         ┌─────────────────────────────┐
                         │  OWNER (human, approver)    │
                         │  approves money, messages,  │
                         │  publishing, commitments    │
                         └──────────────┬──────────────┘
                                        │ reviews drafts,
                                        │ approves exact actions
              ┌─────────────────────────▼─────────────────────────┐
              │  LAPTOP - the office (Phase 1)                    │
              │  AI coding host (e.g. Claude Code) in WSL2/       │
              │  terminal, loading this kit's role skills:        │
              │    Researcher · Designer · Design Reviewer ·      │
              │    Marketer · Operations · Documents Support      │
              │  + optional upstream skill packs (see             │
              │    THIRD_PARTY.md)                                 │
              └─────────────────────────┬─────────────────────────┘
                                        │ workflow drafts, reviewed
                                        │ before activation (API/HTTPS)
              ┌─────────────────────────▼─────────────────────────┐
              │  VPS - the back office (Phase 2)                  │
              │  n8n in Docker, bound to 127.0.0.1:5678, behind   │
              │  a reverse proxy with HTTPS                       │
              │  Runs approved, repeatable workflows:             │
              │  form -> register -> notify owner, reminders,     │
              │  scheduled reports                                │
              └───────────────────────────────────────────────────┘

              OPTIONAL, ISOLATED, PHASE 3 ONLY - separate server/VM,
              low-privilege user, no access to the layers above:
                · MemPalace-type local memory for agent recall
                · OpenClaw-type always-on messaging agent
              See SECURITY.md before considering either.
```

## Principles

1. **Interactive work happens where the human is.** Drafting, design, research,
   and document preparation happen on the laptop, in a session the owner can
   watch and stop.
2. **Unattended work is a workflow, not a chat.** Anything that must run on a
   schedule or in response to an event is an n8n workflow: visible, testable,
   and switchable-off. An LLM conversation is not a reliable unattended
   process.
3. **Approval gates sit between layers.** A draft from the laptop becomes a
   live workflow, a sent message, or a published page only after a human
   approves that exact item.
4. **No shared secrets.** Each layer holds only its own credentials, in its
   own store. The memory and messaging experiments in Phase 3 get no access
   to n8n credentials, mailboxes, or business files.
5. **Skills are instructions, not software.** Most roles in this kit are
   `SKILL.md` instruction packs. They have no uptime and no abilities beyond
   what the host model and its tools give them. The only always-on software
   in the standard setup is n8n.

## Data flow, worked example

```text
Website form submitted
  -> n8n workflow (approved) records the enquiry and notifies the owner
  -> Owner asks the Marketer role for a reply draft (laptop)
  -> Researcher role checks a factual question if one is needed
  -> Documents role prepares a quote from figures the owner supplies
  -> Owner checks figures, approves the exact reply and quote, and sends
```

Nothing in that chain sends itself.
