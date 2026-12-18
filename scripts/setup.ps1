# Zolvane Agent Office - setup helper (Windows PowerShell)
#
# Usage:
#   .\scripts\setup.ps1 -Check   Report prerequisites only. Changes nothing.
#   .\scripts\setup.ps1          Check, then install the free skill packs
#                                listed below using their official commands.
#
# Recommendation: run the Phase 1 tools inside WSL2 (see docs/INSTALL.md) so
# sandboxing is available. This script works in native PowerShell for the
# prerequisite check and the Node-based packs.
#
# Nothing in this script installs an always-on agent, creates an account,
# or asks for a password or API key. Paid model access is arranged by you,
# separately, with the provider - this script never handles payment.
[CmdletBinding()]
param(
    [switch]$Check
)

$ErrorActionPreference = "Continue"
$script:Missing = $false

function Test-Tool {
    param(
        [string]$Command,
        [string]$Name,
        [string]$Hint
    )
    $found = Get-Command $Command -ErrorAction SilentlyContinue
    if ($found) {
        $version = ""
        try { $version = (& $Command --version 2>$null | Select-Object -First 1) } catch { $version = "" }
        Write-Host ("[OK]      {0,-12} {1}" -f $Name, $version)
    } else {
        Write-Host ("[MISSING] {0,-12} {1}" -f $Name, $Hint)
        $script:Missing = $true
    }
}

Write-Host "Zolvane Agent Office - prerequisite check"
Write-Host "------------------------------------------"
Test-Tool "node"   "Node.js"     "Install the current LTS from https://nodejs.org"
Test-Tool "npm"    "npm"         "Comes with Node.js."
Test-Tool "npx"    "npx"         "Comes with Node.js."
Test-Tool "python" "Python 3"    "Install Python 3.10 or newer from https://www.python.org"
Test-Tool "uv"     "uv"          "Install from https://docs.astral.sh/uv/"
Test-Tool "git"    "git"         "Install from https://git-scm.com"
Test-Tool "docker" "Docker"      "Needed only in Phase 2, on the VPS. See docs/INSTALL.md."
Test-Tool "claude" "Claude Code" "Install from https://claude.ai (official installer), then run: claude doctor"

if ($Check) {
    Write-Host ""
    Write-Host "Check-only mode: nothing was installed or changed."
    if ($script:Missing) { Write-Host "Some tools are missing - see the hints above." }
    exit 0
}

if ($script:Missing) {
    Write-Host ""
    Write-Host "Install the missing tools above first, then run this script again."
    Write-Host "Stopping here so a half-installed setup is not created."
    exit 1
}

Write-Host ""
Write-Host "Installing free skill packs using their official upstream commands."
Write-Host "Each pack is installed from its own upstream project; see THIRD_PARTY.md."
Write-Host ""

Write-Host "1/4  ui-ux-pro-max (design skill)"
npm install -g ui-ux-pro-max-cli
uipro init --ai claude

Write-Host "2/4  marketingskills (marketing skills, starter subset only)"
npx -y skills add coreyhaines31/marketingskills --skill product-marketing cro copywriting

Write-Host "3/4  impeccable (design review)"
npx -y impeccable install

Write-Host "4/4  Agent-Reach (read-only research, default channels)"
uv tool install "https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip"
agent-reach setup
agent-reach doctor --text

Write-Host ""
Write-Host "Manual step inside Claude Code (these are Claude Code commands, not shell):"
Write-Host "  /plugin marketplace add anthropics/skills"
Write-Host "  /plugin install document-skills@anthropic-agent-skills"
Write-Host ""
Write-Host "Done. Work through Phase 1 in docs/INSTALL.md before adding anything else."
Write-Host "Optional Phase 3 tools (MemPalace, OpenClaw) are NOT installed by this script."
