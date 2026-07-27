#!/usr/bin/env bash
set -euo pipefail

echo "Installing CubeLabs3D dependencies..."
npm ci

echo "Installing OpenAI Codex CLI..."
npm install -g @openai/codex

echo "Installing or updating gstack for Codex..."
if [ -d "$HOME/gstack/.git" ]; then
  git -C "$HOME/gstack" pull --ff-only
else
  git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git "$HOME/gstack"
fi

cd "$HOME/gstack"
./setup --host codex

cd "$OLDPWD"

echo ""
echo "Codespace setup complete."
echo "Run: npm run dev"
echo "Then open another terminal and run: codex"
echo "Recommended first prompt: Load gstack. Run /review. Do not modify files, push, merge, or deploy."
