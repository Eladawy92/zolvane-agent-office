# Security Policy and Safe-Use Rules

This kit gives AI agents real leverage: they can read the web, draft customer
copy, build automations, and prepare financial documents. That leverage is the
reason the rules below are part of the project, not an afterthought.

## The approval-gate rule (non-negotiable)

An agent working with this kit must stop and get a named human's approval of
the **exact** action before it:

- sends an email, message, or reply to a customer or supplier;
- posts, schedules, or deletes public content;
- spends money, places an order, starts a subscription or trial, or issues a
  refund;
- sends a quote, invoice, contract, or price list;
- changes prices, terms, or availability anywhere;
- deletes data, changes credentials, or changes who has access to a system.

Drafting is free. Acting is gated.

## Sandboxing rules

1. **Run interactive agents on your working machine, unattended agents
   nowhere near it.** Always-on agent runtimes of the OpenClaw type - software
   that can run shell commands and act through messaging accounts - must
   **never** be installed on your main computer, and must never be given your
   main email, banking, or messaging accounts.
2. If you later experiment with such a runtime (Phase 3 in `docs/INSTALL.md`),
   isolate it: a separate server or virtual machine, a low-privilege user, no
   access to your business drives, SSH keys, password manager, or the n8n
   credentials on the same host. Bind its dashboard to localhost and reach it
   through an SSH tunnel only. Keep its contact policy on pairing or an
   allowlist, never open to everyone.
3. **Treat every third-party skill as untrusted code.** A skill file is a set
   of instructions your agent will follow. Read a skill fully before
   installing it, install only from the canonical upstream repositories listed
   in `THIRD_PARTY.md`, and install few - not hundreds.
4. **Use throwaway accounts for logged-in reading tools.** Research tools that
   read platforms through a logged-in session can breach those platforms'
   terms and can get accounts restricted. Never use your main business
   accounts for them.
5. **Keep secrets out of agent reach.** API keys and passwords belong in the
   target system's own credential store (for example n8n's encrypted store) or
   a password manager - not in prompts, skill files, chat logs, or this
   repository. Back up the n8n encryption key outside the server; losing it
   means losing every credential n8n has stored.

## Known risk notes (checked December 2026)

- Always-on agent ecosystems have already seen malicious third-party skills
  distributed through skill marketplaces, and many publicly exposed agent
  dashboards. This is why rule 2 exists. Verify current advisories before any
  Phase 3 experiment.
- Automation platforms must not be exposed directly to the internet on their
  default port. The Compose template in `docker/n8n/` binds n8n to
  `127.0.0.1` for this reason; put a reverse proxy with HTTPS in front of it.

## Reporting a vulnerability

If you find a security problem in this kit itself, please report it privately
to ZOLVANE through the contact route on https://zolvane.com rather than
opening a public issue, and allow reasonable time for a fix before disclosure.
