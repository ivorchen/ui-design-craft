#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="ui-design-craft"
DEFAULT_REPO="ivorchen/ui-design-craft"
DEFAULT_BRANCH="main"

REPO="${UI_DESIGN_CRAFT_REPO:-$DEFAULT_REPO}"
BRANCH="${UI_DESIGN_CRAFT_BRANCH:-$DEFAULT_BRANCH}"
SCOPE="global"
PROJECT_DIR="$(pwd)"
CUSTOM_DEST=""
USE_SYMLINK=0
UNINSTALL=0
DRY_RUN=0
AGENTS=()
TMP_DIR=""

cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

usage() {
  cat <<EOF
Install or uninstall the '$SKILL_NAME' agent skill.

Usage:
  ./install.sh [options]
  curl -fsSL https://raw.githubusercontent.com/$DEFAULT_REPO/$DEFAULT_BRANCH/install.sh | bash -s -- [options]

Options:
  -a, --agent <name>      Target agent (repeatable or comma-separated):
                            antigravity  (~/.gemini/config/skills | .agents/skills)
                            agents       (~/.agents/skills        | .agents/skills)
                            claude       (~/.claude/skills        | .claude/skills)
                            cursor       (~/.cursor/skills        | .cursor/skills)
                            gemini       (~/.gemini/skills        | .gemini/skills)
                            all          (install to all supported agent directories)
                          If omitted, auto-detects installed agent directories
                          (defaulting to antigravity + agents).
  -s, --scope <scope>     Installation scope: global (default) or project
  -p, --project-dir <dir> Project root directory when --scope project (default: pwd)
  -d, --dest <dir>        Install directly into a custom skills parent directory
      --symlink           Symlink instead of copying (local checkout only)
      --uninstall         Remove '$SKILL_NAME' from selected target(s)
      --repo <owner/repo> GitHub repo for remote install (default: $DEFAULT_REPO)
      --branch <ref>      Git branch or tag for remote install (default: $DEFAULT_BRANCH)
      --dry-run           Print planned actions without modifying files
  -h, --help              Show this help message

Examples:
  ./install.sh
  ./install.sh --agent antigravity
  ./install.sh --agent claude,cursor --scope global
  ./install.sh --agent antigravity --scope project --project-dir /path/to/repo
  ./install.sh --agent all
  ./install.sh --uninstall --agent antigravity
EOF
}

log() {
  printf '%s\n' "$*"
}

err() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -a|--agent)
      [[ $# -ge 2 ]] || err "Missing value for $1"
      IFS=',' read -r -a parsed <<< "$2"
      for item in "${parsed[@]}"; do
        [[ -n "$item" ]] && AGENTS+=("$item")
      done
      shift 2
      ;;
    -s|--scope)
      [[ $# -ge 2 ]] || err "Missing value for $1"
      SCOPE="$2"
      shift 2
      ;;
    -p|--project-dir)
      [[ $# -ge 2 ]] || err "Missing value for $1"
      PROJECT_DIR="$2"
      shift 2
      ;;
    -d|--dest)
      [[ $# -ge 2 ]] || err "Missing value for $1"
      CUSTOM_DEST="$2"
      shift 2
      ;;
    --symlink)
      USE_SYMLINK=1
      shift
      ;;
    --uninstall)
      UNINSTALL=1
      shift
      ;;
    --repo)
      [[ $# -ge 2 ]] || err "Missing value for $1"
      REPO="$2"
      shift 2
      ;;
    --branch)
      [[ $# -ge 2 ]] || err "Missing value for $1"
      BRANCH="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      err "Unknown option: $1 (use --help for usage)"
      ;;
  esac
done

if [[ "$SCOPE" != "global" && "$SCOPE" != "project" ]]; then
  err "Invalid --scope '$SCOPE'. Expected 'global' or 'project'."
fi

resolve_target_dir() {
  local agent="$1"
  if [[ "$SCOPE" == "global" ]]; then
    case "$agent" in
      antigravity) printf '%s/.gemini/config/skills' "$HOME" ;;
      agents|codex) printf '%s/.agents/skills' "$HOME" ;;
      claude) printf '%s/.claude/skills' "$HOME" ;;
      cursor) printf '%s/.cursor/skills' "$HOME" ;;
      gemini) printf '%s/.gemini/skills' "$HOME" ;;
      *) err "Unsupported agent: '$agent'. Supported: antigravity, agents, claude, cursor, gemini, all." ;;
    esac
  else
    case "$agent" in
      antigravity|agents|codex) printf '%s/.agents/skills' "$PROJECT_DIR" ;;
      claude) printf '%s/.claude/skills' "$PROJECT_DIR" ;;
      cursor) printf '%s/.cursor/skills' "$PROJECT_DIR" ;;
      gemini) printf '%s/.gemini/skills' "$PROJECT_DIR" ;;
      *) err "Unsupported agent: '$agent'. Supported: antigravity, agents, claude, cursor, gemini, all." ;;
    esac
  fi
}

detect_default_agents() {
  local detected=()
  if [[ "$SCOPE" == "project" ]]; then
    detected+=("antigravity")
  else
    [[ -d "$HOME/.gemini/config" || -d "$HOME/.gemini/antigravity" ]] && detected+=("antigravity")
    [[ -d "$HOME/.agents" ]] && detected+=("agents")
    [[ -d "$HOME/.claude" ]] && detected+=("claude")
    [[ -d "$HOME/.cursor" ]] && detected+=("cursor")
    [[ -d "$HOME/.gemini/skills" ]] && detected+=("gemini")
    if [[ ${#detected[@]} -eq 0 ]]; then
      detected+=("antigravity" "agents")
    fi
  fi
  printf '%s\n' "${detected[@]}"
}

TARGET_DIRS=()
add_unique_dir() {
  local dir="$1"
  local existing
  for existing in "${TARGET_DIRS[@]:-}"; do
    [[ "$existing" == "$dir" ]] && return 0
  done
  TARGET_DIRS+=("$dir")
}

if [[ -n "$CUSTOM_DEST" ]]; then
  add_unique_dir "$CUSTOM_DEST"
else
  if [[ ${#AGENTS[@]} -eq 0 ]]; then
    while IFS= read -r a; do
      [[ -n "$a" ]] && AGENTS+=("$a")
    done < <(detect_default_agents)
  fi

  EXPANDED_AGENTS=()
  for a in "${AGENTS[@]}"; do
    if [[ "$a" == "all" ]]; then
      EXPANDED_AGENTS+=("antigravity" "agents" "claude" "cursor" "gemini")
    else
      EXPANDED_AGENTS+=("$a")
    fi
  done

  for a in "${EXPANDED_AGENTS[@]}"; do
    add_unique_dir "$(resolve_target_dir "$a")"
  done
fi

if [[ "$UNINSTALL" -eq 1 ]]; then
  for parent in "${TARGET_DIRS[@]}"; do
    dest="$parent/$SKILL_NAME"
    if [[ -e "$dest" || -L "$dest" ]]; then
      if [[ "$DRY_RUN" -eq 1 ]]; then
        log "[dry-run] Would remove $dest"
      else
        rm -rf "$dest"
        log "Removed $dest"
      fi
    else
      log "Not installed at $dest (skipped)"
    fi
  done
  exit 0
fi

# Locate local skill source, or fetch tarball from GitHub when piped via curl.
SKILL_SRC=""
SCRIPT_PATH="${BASH_SOURCE[0]:-}"
if [[ -n "$SCRIPT_PATH" && -f "$SCRIPT_PATH" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "$SCRIPT_PATH")" && pwd)"
  if [[ -f "$SCRIPT_DIR/skills/$SKILL_NAME/SKILL.md" ]]; then
    SKILL_SRC="$SCRIPT_DIR/skills/$SKILL_NAME"
  fi
fi

if [[ -z "$SKILL_SRC" ]]; then
  if [[ "$USE_SYMLINK" -eq 1 ]]; then
    err "--symlink requires running install.sh from a local clone of the repository."
  fi
  command -v curl >/dev/null 2>&1 || err "curl is required for remote installation."
  command -v tar >/dev/null 2>&1 || err "tar is required for remote installation."

  TMP_DIR="$(mktemp -d)"
  TARBALL_URL="https://github.com/$REPO/archive/refs/heads/$BRANCH.tar.gz"
  log "Downloading $SKILL_NAME from $TARBALL_URL ..."
  curl -fsSL "$TARBALL_URL" | tar -xz -C "$TMP_DIR"

  SKILL_SRC="$(find "$TMP_DIR" -maxdepth 4 -type f -path "*/skills/$SKILL_NAME/SKILL.md" -print -quit)"
  [[ -n "$SKILL_SRC" ]] || err "Could not find skills/$SKILL_NAME/SKILL.md in downloaded archive."
  SKILL_SRC="$(dirname "$SKILL_SRC")"
fi

for parent in "${TARGET_DIRS[@]}"; do
  dest="$parent/$SKILL_NAME"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    if [[ "$USE_SYMLINK" -eq 1 ]]; then
      log "[dry-run] Would symlink $dest -> $SKILL_SRC"
    else
      log "[dry-run] Would install $SKILL_SRC -> $dest"
    fi
    continue
  fi

  mkdir -p "$parent"
  rm -rf "$dest"
  if [[ "$USE_SYMLINK" -eq 1 ]]; then
    ln -s "$SKILL_SRC" "$dest"
    log "Symlinked $dest -> $SKILL_SRC"
  else
    cp -R "$SKILL_SRC" "$dest"
    log "Installed $SKILL_NAME -> $dest"
  fi

  [[ -f "$dest/SKILL.md" ]] || err "Verification failed: $dest/SKILL.md is missing."
done

if [[ "$DRY_RUN" -eq 0 ]]; then
  log ""
  log "Done! Start a new session in your agent to activate '$SKILL_NAME'."
fi
