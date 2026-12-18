# Installation - Phased Plan

Install in phases, and finish each phase before starting the next. Most small
businesses get most of the value from Phases 1 and 2 alone.

What you need: a Windows 10/11 laptop (8 GB RAM minimum, 16 GB recommended)
or a Linux machine, and - from Phase 2 - a Linux VPS you control (Ubuntu,
about 4 GB RAM and 2 vCPU is a sensible floor for n8n alone). Model access
(for example a Claude Code subscription) is arranged by you with the provider;
the free parts of this kit do not include the model.

## Phase 1 - The office on your laptop (start here)

1. On Windows, install WSL2 from an administrator PowerShell: `wsl --install`,
   restart, and open Ubuntu. (On Linux, skip this step.) Working inside WSL2
   keeps sandboxing options available.
2. Install the basics inside WSL2: Node.js LTS, Python 3.10+, git, and uv.
3. Install your AI coding host from its official source (for Claude Code, the
   installer at https://claude.ai), sign in with your own subscription, and
   run its health check (`claude doctor`).
   Note: if an `ANTHROPIC_API_KEY` environment variable is set, the host may
   bill API rates instead of your subscription. Check before you start.
4. Run this kit's check-only setup:
   - WSL/Linux: `./scripts/setup.sh --check`
   - Native Windows: `.\scripts\setup.ps1 -Check`
   Fix anything reported missing.
5. Run the setup without `--check` / `-Check` to install the free starter
   skill packs, then do the one manual Claude Code step the script prints
   (adding Anthropic's document skills plugin). Start with a subset, not
   every pack that exists.
6. Copy the role folders from `agents/` into your project, or load them as
   skills in your host, keeping their approval-gate and forbidden-action
   sections intact.

**Phase 1 exit test:** in one sitting, produce a landing-page draft with the
Designer, a checked defect list with the Design Reviewer, a marketing copy
draft with the Marketer, and a quote document with the Documents role. If that
does not work yet, a server will not fix it - stop and fix Phase 1.

## Phase 2 - The back office: n8n on your VPS

1. Harden the VPS first: key-only SSH, a firewall allowing only SSH and
   HTTPS, automatic security updates, and a non-root user for deployment.
2. Install Docker Engine with the Compose plugin (Docker's official Ubuntu
   instructions) and verify `docker compose version`.
3. Copy `docker/n8n/` to the server, create `.env` from `.env.example`, set a
   generated `N8N_ENCRYPTION_KEY`, and **back that key up outside the
   server**.
4. Start n8n (`docker compose up -d`). It listens on `127.0.0.1:5678` only.
   Reach it through an SSH tunnel, then put a reverse proxy with HTTPS in
   front before exposing any webhook.
5. Build two or three simple, valuable workflows first: for example
   form -> spreadsheet/register -> notify owner; a reminder schedule; a daily
   digest to the owner. Draft, test with test data, then let a human activate.
6. Optional: connect your coding host to n8n through the upstream n8n-mcp
   bridge to draft workflows. Use it against a copy or staging instance -
   never let an AI edit a live production workflow directly.

## Phase 3 - Optional: memory and an always-on agent (only if Phase 2 pays)

Do not start Phase 3 out of curiosity. Start it only for a named need, after
reading `SECURITY.md` in full.

1. **Memory (lower risk):** install a local memory tool such as MemPalace on
   the laptop first, from its upstream repository. Decide one canonical
   location for its data, back it up, and test recall on old decisions before
   trusting it.
2. **Always-on messaging agent (high risk):** software of the OpenClaw type
   can run shell commands and act through messaging accounts. Install it only
   on a separate server or virtual machine, as a low-privilege user, with no
   access to your n8n credentials, SSH keys, mailboxes, or business files.
   Bind its dashboard to localhost, use an SSH tunnel, keep its contact
   policy on pairing or an allowlist, connect one easily-revoked channel
   first, and read every skill in full before adding it - malicious skills
   have been distributed in these ecosystems.
3. Re-check current upstream security advisories before and during any
   Phase 3 trial, and keep the trial read-only until it has run safely for
   several weeks.

## Costs to expect (for orientation, checked December 2026)

The kit and the skill packs are free. Running the system is not: a VPS
(roughly the price of a small cloud server), model access (a coding-host
subscription is the minimum; heavy daily use costs more, whether by a higher
subscription tier or API billing), and any paid services your workflows call.
Budget for your own review time as well - the approval gates are real work.
