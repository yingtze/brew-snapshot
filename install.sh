#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────────
#  brew-snapshot — Installer
#  Usage: ./install.sh
# ──────────────────────────────────────────────────────────────────────────────

set -euo pipefail

readonly SCRIPT_NAME="brew-snapshot"
readonly INSTALL_DIR="/usr/local/bin"
readonly SOURCE_FILE="./brew-snapshot"

# Colors
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; DIM='\033[2m'; RESET='\033[0m'

log_info()    { echo -e "${CYAN}ℹ${RESET}  $*"; }
log_success() { echo -e "${GREEN}✔${RESET}  $*"; }
log_warn()    { echo -e "${YELLOW}⚠${RESET}  $*"; }
log_error()   { echo -e "${RED}✖${RESET}  $*" >&2; }

echo ""
echo -e "${BOLD}${CYAN}🍺 brew-snapshot — Installer${RESET}"
echo -e "${DIM}────────────────────────────────────────${RESET}"
echo ""

# Cek file script tersedia
if [[ ! -f "$SOURCE_FILE" ]]; then
  log_error "File '${SOURCE_FILE}' tidak ditemukan."
  log_info  "Pastikan kamu menjalankan install.sh dari direktori yang benar."
  exit 1
fi

# Cek apakah sudah terinstall
if command -v "$SCRIPT_NAME" &>/dev/null; then
  local_ver="$("$SCRIPT_NAME" version 2>/dev/null || echo "unknown")"
  log_warn "${SCRIPT_NAME} sudah terinstall (${local_ver}). Akan di-overwrite."
fi

# Install
log_info "Menginstall ke ${INSTALL_DIR}/${SCRIPT_NAME}..."

if [[ -w "$INSTALL_DIR" ]]; then
  cp "$SOURCE_FILE" "${INSTALL_DIR}/${SCRIPT_NAME}"
  chmod +x "${INSTALL_DIR}/${SCRIPT_NAME}"
else
  log_warn "Butuh akses sudo untuk menulis ke ${INSTALL_DIR}"
  sudo cp "$SOURCE_FILE" "${INSTALL_DIR}/${SCRIPT_NAME}"
  sudo chmod +x "${INSTALL_DIR}/${SCRIPT_NAME}"
fi

# Verifikasi
if command -v "$SCRIPT_NAME" &>/dev/null; then
  echo ""
  log_success "${BOLD}Instalasi berhasil!${RESET}"
  echo ""
  echo -e "  Mulai dengan:"
  echo -e "  ${BOLD}brew-snapshot export${RESET}   — cadangkan environment Homebrew-mu"
  echo -e "  ${BOLD}brew-snapshot restore${RESET}  — restore di Mac baru"
  echo -e "  ${BOLD}brew-snapshot help${RESET}     — lihat semua command"
  echo ""
else
  log_error "Instalasi gagal. Coba tambahkan ${INSTALL_DIR} ke PATH-mu:"
  echo "  export PATH=\"\$PATH:${INSTALL_DIR}\""
  exit 1
fi
