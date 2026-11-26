#!/usr/bin/env bash
# Installs the personal Claude Code setup described in manifest.conf.
# Idempotent. Never exits non-zero: a failing step is reported and skipped, so it
# cannot block a cloud session from starting.
set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="${1:-$HERE/manifest.conf}"
SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
FAILED=()

say()  { printf '[claude-setup] %s\n' "$*"; }
fail() { say "WARN: $*"; FAILED+=("$*"); }

install_skills() {   # <owner/repo> <commit|HEAD> <subpath>...
  local repo="$1" ref="$2"; shift 2
  local dir="$WORK/${repo//\//__}"
  git clone -q "https://github.com/$repo" "$dir" 2>/dev/null || { fail "clone $repo"; return; }
  if [ "$ref" != HEAD ]; then git -C "$dir" checkout -q "$ref" 2>/dev/null || { fail "checkout $repo@$ref"; return; }; fi
  mkdir -p "$SKILLS_DIR"
  local sp src name
  for sp in "$@"; do
    for src in $dir/$sp; do
      [ -f "$src/SKILL.md" ] || { fail "no SKILL.md at $repo:$sp"; continue; }
      if [ "$sp" = . ]; then name="${repo#*/}"; else name="$(basename "$src")"; fi
      rm -rf "$SKILLS_DIR/$name" && mkdir -p "$SKILLS_DIR/$name" \
        && cp -a "$src/." "$SKILLS_DIR/$name/" && rm -rf "$SKILLS_DIR/$name/.git" \
        && say "skill  $name  (from $repo@${ref})" || fail "copy $repo:$sp"
    done
  done
}

while read -r kind a b rest; do
  case "$kind" in ''|\#*) continue ;; esac
  case "$kind" in
    marketplace)
      claude plugin marketplace add "$a" >/dev/null 2>&1 && say "marketplace $a" \
        || { claude plugin marketplace list 2>/dev/null | grep -q "${a#*/}\|$a" && say "marketplace $a (already added)" || fail "marketplace $a"; } ;;
    plugin)
      claude plugin install "$a" --scope user >/dev/null 2>&1 && say "plugin $a" || fail "plugin $a" ;;
    skills)
      # shellcheck disable=SC2086
      install_skills "$a" "$b" $rest ;;
    local)
      # skills kept in this repo: skills/<name>/ -> ~/.claude/skills/<name>/
      [ -f "$HERE/skills/$a/SKILL.md" ] || { fail "local skill $a not found"; continue; }
      mkdir -p "$SKILLS_DIR" && rm -rf "$SKILLS_DIR/$a" && cp -a "$HERE/skills/$a" "$SKILLS_DIR/$a" \
        && say "local skill $a" || fail "local skill $a" ;;
    env)
      # persist an env var for Claude Code sessions via ~/.claude/settings.json ("env" key)
      python3 -I -c '
import json,os,sys
p=os.path.join(os.environ.get("CLAUDE_CONFIG_DIR") or os.path.expanduser("~/.claude"),"settings.json")
try: d=json.load(open(p))
except FileNotFoundError: d={}
d.setdefault("env",{})[sys.argv[1]]=sys.argv[2]
os.makedirs(os.path.dirname(p),exist_ok=True)
json.dump(d,open(p,"w"),indent=2)' "$a" "$b" </dev/null && say "env $a=$b" || fail "env $a" ;;
    manual)
      # make an installed skill user-invoke-only (adds disable-model-invocation: true to its frontmatter)
      f="$SKILLS_DIR/$a/SKILL.md"
      [ -f "$f" ] || { fail "manual: $a not installed"; continue; }
      python3 -I -c '
import sys
p=sys.argv[1]; t=open(p).read()
if t.startswith("---\n") and "disable-model-invocation:" not in t.split("\n---",1)[0]:
    t=t.replace("---\n","---\ndisable-model-invocation: true\n",1)
    open(p,"w").write(t)' "$f" </dev/null && say "manual-only skill $a" || fail "manual $a" ;;
    npm)
      command -v npm >/dev/null || { fail "npm missing for $a"; continue; }
      npm install -g "$a" >/dev/null 2>&1 && say "npm $a" || fail "npm $a" ;;
    uvtool)
      command -v uv >/dev/null || { fail "uv missing for $a"; continue; }
      uv tool install --quiet "$a" >/dev/null 2>&1 && say "uv tool $a" || { fail "uv tool $a"; continue; }
      export PATH="$HOME/.local/bin:$PATH"
      if [ -n "${b:-}" ]; then ( eval "$b $rest" ) >/dev/null 2>&1 && say "post-install: $b $rest" || fail "post-install: $b $rest"; fi ;;
    *) fail "unknown manifest kind: $kind" ;;
  esac
done < "$MANIFEST"

if [ ${#FAILED[@]} -eq 0 ]; then say "done, all steps ok"; else say "done with ${#FAILED[@]} warning(s):"; printf '  - %s\n' "${FAILED[@]}"; fi
exit 0
