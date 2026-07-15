#!/usr/bin/env bash
# ============================================================
# Mac mini setup — Agent Native Summer Camp control machine
# Run this in YOUR everyday (admin) account on the fresh mini.
# The Hermes AGENT gets its own separate locked-down account later.
#
# HOW TO RUN (type these 3 lines on the mini):
#   git clone https://github.com/<YOUR-GH>/mini-setup.git
#   cd mini-setup
#   bash setup.sh
#
# Steps that need YOUR password or a login are marked [YOU].
# The script is safe to re-run — it skips anything already done.
# ============================================================
set -e

echo ""
echo "==> Step 1/5: Command Line Tools (this is what gives you 'git')"
if ! xcode-select -p >/dev/null 2>&1; then
  echo "    A little Apple popup will appear. Click INSTALL, wait for it to"
  echo "    finish (a few minutes), then run 'bash setup.sh' again."
  xcode-select --install || true
  exit 0
fi
echo "    OK — already installed."

echo ""
echo "==> Step 2/5: Homebrew (the Mac 'app store' for developer tools)"
if ! command -v brew >/dev/null 2>&1; then
  echo "    [YOU] Homebrew's installer will ask for your Mac password and a Return."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
echo "    OK."

echo ""
echo "==> Step 3/5: Core tools — gh (GitHub), node, uv (Python helper)"
brew install gh node@22 uv
brew link --overwrite --force node@22 >/dev/null 2>&1 || true
echo "    OK."

echo ""
echo "==> Step 4/5: Claude Code"
if ! command -v claude >/dev/null 2>&1; then
  npm install -g @anthropic-ai/claude-code
fi
echo "    OK — $(claude --version 2>/dev/null || echo 'installed')."

echo ""
echo "==> Step 5/5: [YOU] Log in to the two accounts (interactive):"
echo "    1) gh auth login   -> choose GitHub.com, HTTPS, 'login with a web browser'"
echo "    2) claude          -> it prompts you to sign in on first launch"
echo ""
echo "Base machine is ready. Next: bring your ~/.claude blueprints over"
echo "(AirDrop from the Air), then clone the camp repo. Claude will drive"
echo "the Hermes install from there."
echo ""
