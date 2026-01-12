#!/usr/bin/env bash
# IRONVEIL-LITE-UX v1.0.1 (FIXED)
# Public / noob-friendly hardening with simple UX menu
# Ubuntu / Debian only

set -euo pipefail

have(){ command -v "$1" >/dev/null 2>&1; }

[[ $EUID -eq 0 ]] || { echo "Run as root"; exit 1; }

. /etc/os-release
case "${ID:-}" in ubuntu|debian) ;; *) echo "Ubuntu/Debian only"; exit 1;; esac

SSHD_CONFIG="/etc/ssh/sshd_config"
BACKUP_DIR="/root/ironveil-lite-backups"
mkdir -p "$BACKUP_DIR"

backup(){
  [[ -f "$1" ]] && cp -a "$1" "$BACKUP_DIR/$(basename "$1").$(date +%s).bak"
}

ssh_port(){
  awk 'BEGIN{p=22}/^[[:space:]]*Port[[:space:]]+/{p=$2}END{print p}' "$SSHD_CONFIG"
}

pass_enabled(){
  awk 'BEGIN{v="yes"}/^[[:space:]]*PasswordAuthentication/{v=$2}END{exit tolower(v)=="yes"?0:1}' "$SSHD_CONFIG"
}

root_enabled(){
  awk 'BEGIN{v="yes"}/^[[:space:]]*PermitRootLogin/{v=$2}END{exit tolower(v)=="no"?1:0}' "$SSHD_CONFIG"
}

has_key(){ [[ -s /root/.ssh/authorized_keys ]]; }

install(){
  apt-get update -y && apt-get install -y "$@"
}

restart_ssh(){
  systemctl restart ssh 2>/dev/null || systemctl restart sshd
}

audit(){
  echo
  echo "OS: $PRETTY_NAME"
  echo "SSH Port: $(ssh_port)"
  pass_enabled && echo "PasswordAuth: ENABLED" || echo "PasswordAuth: disabled"
  root_enabled && echo "RootLogin: ENABLED" || echo "RootLogin: disabled"
  have ufw && ufw status || echo "UFW: not installed"
  echo
}

harden(){
  if pass_enabled && ! has_key; then
    echo "No SSH key detected. Aborting to prevent lockout."
    return
  fi

  backup "$SSHD_CONFIG"

  have ufw || install ufw

  sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' "$SSHD_CONFIG"
  sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' "$SSHD_CONFIG"

  ufw --force reset
  ufw default deny incoming
  ufw default allow outgoing
  ufw allow "$(ssh_port)/tcp"
  ufw --force enable

  restart_ssh
  echo "Hardening applied safely."
}

while true; do
  clear
  echo "IRONVEIL-LITE-UX v1.0.1 (FIXED)"
  echo "1) Audit"
  echo "2) Apply Safe Hardening"
  echo "3) Exit"
  read -rp "Select: " c
  case "$c" in
    1) audit; read -rp "Press Enter to continue";;
    2) harden; read -rp "Press Enter to continue";;
    3) exit 0;;
  esac
done
