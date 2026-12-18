#!/usr/bin/env bash
# Zolvane Agent Office - setup helper (Linux / WSL)
#
# Usage:
#   ./scripts/setup.sh --check   Report prerequisites only. Changes nothing.
#   ./scripts/setup.sh           Check, then install the free skill packs
#                                listed below using their official commands.
#
# Nothing in this script installs an always-on agent, creates an account,
# or asks for a password or API key. Paid model access (for example a Claude
# subscription for Claude Code) is arranged by you, separately, with the
# provider - this script never handles payment.
set -u

CHECK_ONLY=0
case "${1:-}" in
  --check) CHECK_ONLY=1 ;;
  "") ;;
  *) echo "Unknown option: $1 (use --check or no option)"; exit 2 ;;
esac

missing=0
check_tool() {
  # $1 = command, $2 = human name, $3 = install hint
  if command -v "$1" >/dev/null 2>&1; then
    version="$("$1" --version 2>/dev/null | head -n 1)"
    printf '[OK]      %-12s %s\n' "$2" "$version"
  else
    printf '[MISSING] %-12s %s\n' "$2" "$3"
    missing=1
  fi
}

echo "Zolvane Agent Office - prerequisite check"
echo "------------------------------------------"
check_tool node    "Node.js"    "Install the current LTS from https://nodejs.org or your package manager."
check_tool npm     "npm"        "Comes with Node.js."
check_tool npx     "npx"        "Comes with Node.js."
check_tool python3 "Python 3"   "Install Python 3.10 or newer."
check_tool uv      "uv"         "Install from https://docs.astral.sh/uv/ (curl -LsSf https://astral.sh/uv/install.sh | sh)"
check_tool git     "git"        "Install git from your package manager."
check_tool docker  "Docker"     "Needed only in Phase 2, on the VPS. See docs/INSTALL.md."
check_tool claude  "Claude Code" "Install from https://claude.ai (official installer), then run: claude doctor"

if [ "$CHECK_ONLY" -eq 1 ]; then
  echo
  echo "Check-only mode: nothing was installed or changed."
  [ "$missing" -eq 1 ] && echo "Some tools are missing - see the hints above."
  exit 0
fi

if [ "$missing" -eq 1 ]; then
  echo
  echo "Install the missing tools above first, then run this script again."
  echo "Stopping here so a half-installed setup is not created."
  exit 1
fi

echo
echo "Installing free skill packs using their official upstream commands."
echo "Each pack is installed from its own upstream project; see THIRD_PARTY.md."
echo

echo "1/4  ui-ux-pro-max (design skill)"
npm install -g ui-ux-pro-max-cli
uipro init --ai claude

echo "2/4  marketingskills (marketing skills, starter subset only)"
npx -y skills add coreyhaines31/marketingskills --skill product-marketing cro copywriting

echo "3/4  impeccable (design review)"
npx -y impeccable install

echo "4/4  Agent-Reach (read-only research, default channels)"
uv tool install "https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip"
agent-reach setup
agent-reach doctor --text

echo
echo "Manual step inside Claude Code (these are Claude Code commands, not shell):"
echo "  /plugin marketplace add anthropics/skills"
echo "  /plugin install document-skills@anthropic-agent-skills"
echo
echo "Done. Work through Phase 1 in docs/INSTALL.md before adding anything else."
echo "Optional Phase 3 tools (MemPalace, OpenClaw) are NOT installed by this script."
