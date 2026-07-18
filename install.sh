#!/usr/bin/env bash
# studio installer — drops the eleven agents into your Claude Code.
#
#   curl -fsSL https://raw.githubusercontent.com/mazemichaela/studio/main/install.sh | bash
#
# Each agents/NN-name.md is a human-readable role card. This script turns each
# one into a valid Claude Code subagent (frontmatter + body) and installs it to
# ~/.claude/agents/, so you can invoke them by name (e.g. /ryo).
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/mazemichaela/studio/main"
DEST="${STUDIO_DEST:-$HOME/.claude/agents}"
TOOLS="Bash, Read, Edit, Write, Grep, Glob, Agent, WebFetch, WebSearch, Skill"

AGENTS=(
  "01-ryo:ryo:Architect. Owns what gets built and in what order, then delegates."
  "02-turrell:turrell:Builder. Takes scoped work and ships it complete, no stubs."
  "03-picasso:picasso:Web. Scopes, designs, and ships the whole web product."
  "04-davinci:davinci:iOS parity. Makes iOS match the web, then beat it."
  "05-monet:monet:iOS first-run. Owns the first sixty seconds and nothing else."
  "06-modigliani:modigliani:Ship-readiness. A go/no-go verdict before you push."
  "07-matisse:matisse:Security. Secrets, OAuth scopes, and threat models."
  "08-dali:dali:Hygiene. Dead code, drift, lint, and clutter."
  "09-captain-hook:captain-hook:Growth. The funnel, the leak, and the experiment."
  "10-manifesto:manifesto:Taste. The design point of view and the design system."
  "11-renoir:renoir:Context. Pulls the exact conversation context, on demand."
)

say() { printf '\033[1m%s\033[0m\n' "$*"; }

fetch() {
  # fetch a repo file; prefer a local checkout, fall back to the network
  local path="$1"
  if [ -f "$path" ]; then cat "$path"; else curl -fsSL "$REPO_RAW/$path"; fi
}

main() {
  say "studio → installing 11 agents into $DEST"
  mkdir -p "$DEST"

  local installed=0
  for entry in "${AGENTS[@]}"; do
    IFS=":" read -r file name desc <<<"$entry"
    local body
    body="$(fetch "agents/$file.md")"
    {
      printf -- '---\n'
      printf 'name: %s\n' "$name"
      printf 'description: %s\n' "$desc"
      printf 'tools: %s\n' "$TOOLS"
      printf -- '---\n\n'
      printf '%s\n' "$body"
    } >"$DEST/$name.md"
    printf '  ✓ /%s\n' "$name"
    installed=$((installed + 1))
  done

  say "done — $installed agents installed. Invoke one with /ryo in Claude Code."
}

main "$@"
