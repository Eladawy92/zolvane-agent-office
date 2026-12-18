# Zolvane Agent Office

**A human-led, multi-agent office kit for small businesses.**

Zolvane Agent Office is an original, open-source starting kit from
[ZOLVANE](https://zolvane.com) that helps a small business organise AI-assisted
work into clear roles: research, design, design review, marketing, operations
automation, and document support. Each role is a portable agent definition with
defined inputs, outputs, allowed tools, and - most importantly - a human
approval gate.

> **Honest scope:** This is not a "company with no humans", and it does not
> replace employees, an accountant, a lawyer, or your own judgement. It is a
> structured way for a person to get better, more consistent work out of an AI
> coding assistant and an automation platform, while keeping a human in charge
> of money, messages, publishing, and commitments.

Status: **Early access / work in progress.** The kit is a scaffold: agent
definitions, setup scripts that check your machine, and a self-hosted
automation template. It is not a finished product and it is not for sale in
this repository.

## What is inside

| Folder | Contents |
|---|---|
| `agents/` | Six original agent role definitions in portable `SKILL.md` format |
| `scripts/` | Setup scripts for Windows (PowerShell) and Linux / WSL (bash), with a check-only mode |
| `docker/n8n/` | A Docker Compose template for self-hosting n8n on your own VPS, bound to localhost |
| `docs/` | Architecture, phased installation guide |

## The six roles

1. **Researcher** - gathers sources, compares options, and returns cited notes. Read-only by default.
2. **Designer** - produces layouts, design systems, and interface copy drafts for review.
3. **Design Reviewer** - checks finished interfaces against a quality checklist before anything ships.
4. **Marketer** - drafts campaigns, page copy, and content plans. It never sends or posts on its own.
5. **Operations** - builds and documents n8n workflow drafts that a human reviews before activation.
6. **Documents and Finance Support** - prepares quotes, proposals, and invoice *documents* from figures a human supplies. It is **not an accountant**: a human checks every figure, tax treatment, and total.

## How it fits together

- **Your laptop is the office.** An AI coding host (for example Claude Code)
  loads the role definitions as skills and does interactive work with you.
- **Your VPS is the back office.** n8n runs there in Docker and executes
  reviewed, repeatable workflows (forms, notifications, schedules).
- **You are the approver.** Nothing in this kit is designed to spend money,
  message a customer, publish content, or sign anything without a named human
  approving that exact action first. See `SECURITY.md`.

Optional later additions (documented, not installed by default) include a
long-term memory tool and an always-on messaging agent, isolated on their own
server. See `docs/ARCHITECTURE.md` and `docs/INSTALL.md`.

## Quick start

Check your machine first. The check mode changes nothing:

```powershell
# Windows (PowerShell)
.\scripts\setup.ps1 -Check
```

```bash
# Linux or WSL
./scripts/setup.sh --check
```

Then read `docs/INSTALL.md` and follow Phase 1 only. Do not skip ahead to the
always-on components.

## Upstream projects

This kit stands on the shoulders of public projects it links to but does not
bundle. Credits, licences, and important restrictions (including n8n's
fair-code Sustainable Use License) are listed in `THIRD_PARTY.md`.

## About ZOLVANE

ZOLVANE is a Netherlands-based studio offering websites, e-commerce, AI
automation, and **cybersecurity** services for small and medium-sized
businesses and startups. Cybersecurity is a named service area in its own
right - website security review and hardening, and practical security guidance
alongside web and automation work.

## Contributing and security

- Contributions: see `CONTRIBUTING.md`.
- Security model, sandboxing rules, and approval gates: see `SECURITY.md`.
- Licence: MIT for the original code and text in this repository - see
  `LICENSE`. Third-party projects keep their own licences - see
  `THIRD_PARTY.md`.

## Arabic summary

An Arabic summary of this project is available in `README.ar.md`.
