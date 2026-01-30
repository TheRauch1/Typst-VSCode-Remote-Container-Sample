#!/usr/bin/env bash
set -euo pipefail

if ! command -v apt-get >/dev/null 2>&1; then
  echo "Error: apt-get is not available on this system." >&2
  exit 1
fi

SUDO=""
if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
  if command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
  else
    echo "Error: sudo is required to install fonts." >&2
    exit 1
  fi
fi

$SUDO apt-get update
$SUDO apt-get install -y \
  fonts-noto-core \
  fonts-roboto

$SUDO rm -rf /var/lib/apt/lists/*
