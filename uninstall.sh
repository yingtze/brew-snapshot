#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────────
#  brew-snapshot — Uninstaller
#  Usage: ./uninstall.sh
# ──────────────────────────────────────────────────────────────────────────────

set -euo pipefail

readonly SCRIPT_NAME="brew-snapshot"
readonly INSTALL_DIR="/usr/local/bin"
readonly INSTALL_PATH="${INSTALL_DIR}/${SCRIPT_NAME}"

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; DIM='\033[2m'; RESET='\033[0m'

log_info()    { echo -e "${CYAN}ℹ${RESET}  $*"; }
log_success() { echo -e "${GREEN}✔${RESET}  $*"; }
log_warn()    { echo -e "${YELLOW}⚠${RESET}  $*"; }
log_error()   { echo -e "${RED}✖${RESET}  $*" >&2; }

echo ""
echo -e "${BOLD}${RED}🍺 brew-snapshot — Uninstaller${RESET}"
echo -e "${DIM}────────────────────────────────────────${RESET}"
echo ""

if [[ ! -f "$INSTALL_PATH" ]]; then
  log_warn "${SCRIPT_NAME} tidak ditemukan di ${INSTALL_PATH}."
  log_info  "Mungkin sudah dihapus atau tidak pernah diinstall."
  exit 0
fi

read -r -p "$(echo -e "${YELLOW}?${RESET}  Hapus ${SCRIPT_NAME} dari ${INSTALL_PATH}? [y/N] ")" confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
  log_warn "Uninstall dibatalkan."
  exit 0
fi

if [[ -w "$INSTALL_DIR" ]]; then
  rm -f "$INSTALL_PATH"
else
  sudo rm -f "$INSTALL_PATH"
fi

echo ""
log_success "${BOLD}${SCRIPT_NAME} berhasil dihapus.${RESET}"
echo ""
log_info "Brewfile-mu di ~/Brewfile tidak ikut dihapus."
echo ""
