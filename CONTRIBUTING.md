# Contributing to Zolvane Agent Office

Thank you for considering a contribution. This project values small, clear,
reviewable changes over large rewrites.

## Ground rules

1. **Original work only.** Do not copy code, prompts, or text from other
   projects into this repository. Linking to an upstream project, with credit
   in `THIRD_PARTY.md`, is the correct way to build on it.
2. **Keep the approval gates.** A contribution must never weaken the rule that
   money, customer messages, publishing, and commitments require a named human
   approving the exact action.
3. **No secrets, ever.** No API keys, passwords, tokens, customer data, or
   private business data in code, examples, issues, or screenshots.
4. **Honest descriptions.** Do not describe any role as a licensed professional
   (accountant, lawyer, security auditor) and do not promise results
   (rankings, revenue, security guarantees) the kit cannot guarantee.

## How to contribute

1. Fork the repository and create a short, descriptive branch.
2. Make one focused change. If you add an agent role, follow the structure of
   the existing roles in `agents/`: purpose, inputs, outputs, allowed tools,
   approval gate, forbidden actions.
3. If you change a script, keep the check-only mode working
   (`--check` / `-Check`) and test it.
4. Open a pull request explaining what changed, why, and how you tested it.

## Reporting problems

- Functional bugs and documentation fixes: open an issue with steps to
  reproduce.
- Security problems: follow `SECURITY.md` instead of opening a public issue.

By contributing, you agree that your contribution is licensed under the MIT
License in `LICENSE`.
