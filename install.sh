#!/bin/bash
set -euo pipefail

readonly REPO_ROOT="$(realpath .)"

install_rule() {
  local config_dir="$1"
  local repo_path="$2"
  local escaped_path="${repo_path//\\/\\\\}"
  escaped_path="${escaped_path//\"/\\\"}"

  mkdir -p "${config_dir}"

  cat > "${config_dir}/rules.json" << EOF
{
  "entries": [
    {
      "path": "${escaped_path}",
      "include_only": [
        "AGENTS.md"
      ]
    }
  ]
}
EOF
}

# Install as a global rule for the unified Gemini config
install_rule "${HOME}/.gemini/config" "${REPO_ROOT}"

# Detect WSL and add Windows-side directory
if grep -qEi "(Microsoft|WSL)" /proc/sys/kernel/osrelease 2>/dev/null; then
  # Get Windows USERPROFILE and convert to WSL path
  WIN_USERPROFILE=$(cmd.exe /c "echo %USERPROFILE%" 2>/dev/null | tr -d '\r' || true)
  if [[ -n "${WIN_USERPROFILE}" ]]; then
    WIN_HOME=$(wslpath "${WIN_USERPROFILE}")
    WIN_REPO_ROOT=$(wslpath -w "${REPO_ROOT}" 2>/dev/null || printf '%s' "${REPO_ROOT}")
    install_rule "${WIN_HOME}/.gemini/config" "${WIN_REPO_ROOT}"
  fi
fi
