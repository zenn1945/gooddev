#!/usr/bin/env bash
set -euo pipefail

# GoodDev one-line installer for macOS & Linux (no git clone required)
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/zenn1945/gooddev/main/install.sh | bash

REPO_USER="${GOODDEV_REPO_USER:-zenn1945}"
REPO_NAME="${GOODDEV_REPO_NAME:-gooddev}"
BRANCH="${GOODDEV_BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO_USER}/${REPO_NAME}/${BRANCH}"

fetch_file() {
  local url="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$url" -o "$dest"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$dest" "$url"
  else
    echo "Error: butuh 'curl' atau 'wget' untuk mengunduh file." >&2
    exit 1
  fi
}

# Detect installed coding agents
NAMES=()
SOURCES=()
TARGETS=()

add_if_exists() {
  local name="$1"
  local detect_dir="$2"
  local src_path="$3"
  local target_file="$4"
  if [ -d "$detect_dir" ]; then
    NAMES+=("$name")
    SOURCES+=("$src_path")
    TARGETS+=("$target_file")
  fi
}

add_if_exists "Antigravity" "$HOME/.gemini/config"      "SKILL.md"                        "$HOME/.gemini/config/skills/gooddev/SKILL.md"
if [ ${#NAMES[@]} -eq 0 ] && [ -d "$HOME/.gemini/antigravity" ]; then
  add_if_exists "Antigravity" "$HOME/.gemini/antigravity" "SKILL.md"                      "$HOME/.gemini/config/skills/gooddev/SKILL.md"
fi
add_if_exists "Claude Code" "$HOME/.claude"             "commands/claude-code/gooddev.md" "$HOME/.claude/commands/gooddev.md"
add_if_exists "OpenCode"    "$HOME/.config/opencode"    "commands/opencode/gooddev.md"    "$HOME/.config/opencode/commands/gooddev.md"
add_if_exists "Cursor"      "$HOME/.cursor"             "SKILL.md"                        "$HOME/.cursor/rules/gooddev.md"
add_if_exists "Windsurf"    "$HOME/.codeium/windsurf"   "SKILL.md"                        "$HOME/.codeium/windsurf/memories/gooddev.md"
add_if_exists "Codex CLI"   "$HOME/.codex"              "commands/claude-code/gooddev.md" "$HOME/.codex/prompts/gooddev.md"

COUNT=${#NAMES[@]}
if [ "$COUNT" -eq 0 ]; then
  echo "Tidak ada coding agent populer yang terdeteksi di PC ini."
  echo "Lihat README.md untuk panduan instalasi manual."
  exit 0
fi

SELECTED=()
for ((i=0; i<COUNT; i++)); do
  if [ "$i" -eq 0 ]; then SELECTED+=(1); else SELECTED+=(0); fi
done

CURSOR=0

install_selected() {
  local installed=0
  echo ""
  for ((i=0; i<COUNT; i++)); do
    if [ "${SELECTED[$i]}" -eq 1 ]; then
      fetch_file "${BASE_URL}/${SOURCES[$i]}" "${TARGETS[$i]}"
      echo "[OK] ${NAMES[$i]} -> ${TARGETS[$i]}"
      installed=$((installed + 1))
    fi
  done
  if [ "$installed" -eq 0 ]; then
    echo "Tidak ada agent yang dipilih. Tidak ada file yang dipasang."
  else
    echo ""
    echo "Selesai! Ketik /gooddev <ide kamu> di coding agent yang sudah terpasang."
  fi
}

# Interactive selector if /dev/tty is available
if [ -r /dev/tty ] && [ -w /dev/tty ]; then
  render() {
    printf "\033[2J\033[H" >/dev/tty
    echo "GoodDev Installer (macOS / Linux)" >/dev/tty
    echo "Panah Atas/Bawah: geser | Spasi: pilih | Enter: install | Q: batal" >/dev/tty
    echo "" >/dev/tty
    for ((i=0; i<COUNT; i++)); do
      local ptr=" "
      local chk="[ ]"
      [ "$i" -eq "$CURSOR" ] && ptr=">"
      [ "${SELECTED[$i]}" -eq 1 ] && chk="[x]"
      echo "  ${ptr} ${chk} ${NAMES[$i]}" >/dev/tty
    done
    echo "" >/dev/tty
  }

  render
  while true; do
    IFS= read -rsn1 key </dev/tty
    case "$key" in
      $'\x1b')
        IFS= read -rsn2 rest </dev/tty || true
        case "$rest" in
          "[A") CURSOR=$(( (CURSOR - 1 + COUNT) % COUNT )); render ;;
          "[B") CURSOR=$(( (CURSOR + 1) % COUNT )); render ;;
        esac
        ;;
      " ")
        if [ "${SELECTED[$CURSOR]}" -eq 1 ]; then SELECTED[$CURSOR]=0; else SELECTED[$CURSOR]=1; fi
        render
        ;;
      "")
        install_selected
        exit 0
        ;;
      q|Q)
        echo ""
        echo "Instalasi dibatalkan."
        exit 0
        ;;
    esac
  done
else
  # Non-interactive fallback: install all detected
  for ((i=0; i<COUNT; i++)); do SELECTED[$i]=1; done
  install_selected
fi
