#!/usr/bin/env bash
# discover.sh - snapshot of what this machine can see on the local network.
# Output goes to private/scans/<timestamp>/ (git-ignored: it contains MACs and hostnames).
# Usage: ./scripts/discover.sh            (run from the repo root, on a wired machine if possible)
#        sudo ./scripts/discover.sh       (nmap shows MAC vendors when run as root)

set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
stamp="$(date +%Y-%m-%d_%H%M)"
out="$repo_root/private/scans/$stamp"
mkdir -p "$out"

section() { printf '\n===== %s =====\n' "$1"; }

{
  section "Host"
  echo "Hostname: $(hostname)"
  echo "Date:     $(date)"

  section "Interfaces (ip -br addr)"
  ip -br addr

  section "Routes (ip route)"
  ip route

  section "Default gateway"
  ip route show default

  section "DNS servers"
  if command -v resolvectl >/dev/null 2>&1; then
    resolvectl dns 2>/dev/null || cat /etc/resolv.conf
  else
    cat /etc/resolv.conf
  fi

  section "Path to the internet (first hops reveal double NAT)"
  if command -v tracepath >/dev/null 2>&1; then
    tracepath -n -m 5 1.1.1.1 2>&1 || true
  elif command -v traceroute >/dev/null 2>&1; then
    traceroute -n -m 5 1.1.1.1 2>&1 || true
  else
    echo "Neither tracepath nor traceroute installed (pacman -S iputils traceroute)."
  fi

  section "Neighbors this host has talked to (ip neigh)"
  ip neigh
} | tee "$out/summary.txt"

# Ping sweep of every IPv4 subnet this host sits on
if command -v nmap >/dev/null 2>&1; then
  ip -4 -o addr show scope global | awk '{print $4}' | while read -r cidr; do
    safe_name="${cidr//\//_}"
    echo
    echo "===== nmap ping sweep: $cidr ====="
    nmap -sn "$cidr" -oN "$out/sweep_${safe_name}.txt"
  done
else
  echo
  echo "nmap not installed - skipping ping sweep (sudo pacman -S nmap)."
fi

echo
echo "Saved to: $out"
echo "Copy what matters into 01-baseline/notes.md - leave MACs out of anything you commit."

# If run with sudo, hand the output back to the real user
if [ -n "${SUDO_USER:-}" ]; then
  chown -R "$SUDO_USER": "$repo_root/private"
  echo "Ownership of private/ returned to $SUDO_USER."
fi