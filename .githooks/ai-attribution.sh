#!/usr/bin/env bash
# AI attribution check, shared by the commit-msg and pre-push hooks and by CI.
# Blocks (never strips) AI trailers, AI session links and AI author or committer
# identities, so a forgotten setting can never let one in. Portable: bash, awk and
# grep -E only, the same on Linux and macOS.
#
# As a library: source it and call ai_message_lines, ai_identity_lines or
# ai_check_commits. As a command, for CI:
#   bash .githooks/ai-attribution.sh <rev-list arguments>   e.g. base..head

# Message lines that name an AI tool as author, helper or source.
AI_MESSAGE_PATTERN='^[[:space:]]*co-authored-by:.*(anthropic|claude|openai|chatgpt|gpt-[0-9]|codex|copilot|cursor|gemini|codeium|windsurf|devin|aider|tabnine|codewhisperer|amazon q)'
AI_MESSAGE_PATTERN+='|^[[:space:]]*(generated|made|created|assisted|written|authored)[-_ ](by|with):'
AI_MESSAGE_PATTERN+='|generated (with|by) \[?(claude|chatgpt|openai|codex|copilot|cursor|gemini|aider|windsurf|devin)'
AI_MESSAGE_PATTERN+='|^[[:space:]]*(claude|ai)-session:'
AI_MESSAGE_PATTERN+='|claude\.(ai|com)/code|noreply@anthropic\.com|cursoragent@cursor\.com'
AI_MESSAGE_PATTERN+='|🤖'

# Author and committer identities ("Name <email>") of AI tools.
AI_IDENTITY_PATTERN='@anthropic\.com|@openai\.com|cursoragent@cursor\.com|copilot|^(claude|chatgpt|codex|cursor|devin)[[:space:]]*<'

# Prints, numbered, the lines of the message on stdin that carry AI attribution.
# Git's comment lines and the diff that `git commit -v` adds below the scissors
# are left out: they never reach the commit.
ai_message_lines() {
  awk '/^# -+ >8 -+$/ { exit } /^#/ { next } { print }' | grep -inE "$AI_MESSAGE_PATTERN"
}

# Prints the identities on stdin that belong to an AI tool.
ai_identity_lines() {
  grep -iE "$AI_IDENTITY_PATTERN"
}

# Checks every commit that `git rev-list "$@"` lists. Prints what it finds and
# returns 1 when any commit carries AI attribution.
ai_check_commits() {
  local sha found=0 commits
  commits="$(git rev-list "$@")" || return 2
  for sha in $commits; do
    if git log -1 --format='%B' "$sha" | ai_message_lines; then
      echo "✖ AI attribution in the message of commit ${sha} (lines above)."
      found=1
    fi
    if git log -1 --format='%an <%ae>%n%cn <%ce>' "$sha" | ai_identity_lines; then
      echo "✖ AI author or committer in commit ${sha} (identity above)."
      found=1
    fi
  done
  return "$found"
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
  if [ "$#" -eq 0 ]; then
    echo "usage: bash $0 <rev-list arguments>, e.g. origin/development..HEAD" >&2
    exit 2
  fi
  if ai_check_commits "$@"; then
    echo "✔ no AI attribution."
  else
    echo ""
    echo "Rewrite the commits above without it (git rebase -i <commit>~1, then reword)."
    exit 1
  fi
fi
