#!/usr/bin/env bash
set -euo pipefail

# Codespaces injects $GITHUB_TOKEN automatically.
echo "@springcare:registry=https://npm.pkg.github.com" >> ~/.npmrc
echo "//npm.pkg.github.com/:_authToken=$GITHUB_TOKEN" >> ~/.npmrc

# Install the CLI (catalog is bundled).
npm install -g @springcare/ai-registry-cli

# Pre-install whichever items you want in every Codespace.
ai-registry add skill review-pr
ai-registry add skill pr-preflight
ai-registry add agent codebase-investigator
