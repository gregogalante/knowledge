#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
source "$REPO_ROOT/lib.sh"

# Antigravity loads every global rule file it finds (~/.gemini/AGENTS.md,
# ~/.gemini/GEMINI.md, ~/.gemini/config/{AGENTS,GEMINI}.md, config/rules/*.md),
# so only one is linked. GEMINI.md is avoided: Gemini CLI reads it too.
# Rest of ~/.gemini/config (config.json, mcp_config.json) stays app-owned.
link_rules "$REPO_ROOT/antigravity/AGENTS.md" "$HOME/.gemini/config/AGENTS.md"
