#!/bin/bash
set -euo pipefail

REPO_ROOT="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
readonly REPO_ROOT
readonly SKILLS_DIR="${REPO_ROOT}/skills"

escape_json() {
  local value="$1"
  value="${value//\\/\\\\}"
  value="${value//\"/\\\"}"
  printf '%s' "${value}"
}

install_rules() {
  local config_dir="$1"
  local repo_path="$2"
  local escaped_path
  escaped_path="$(escape_json "${repo_path}")"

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

install_skills() {
  local config_dir="$1"
  local skills_path="$2"
  local escaped_path
  escaped_path="$(escape_json "${skills_path}")"

  mkdir -p "${config_dir}"

  cat > "${config_dir}/skills.json" << EOF
{
  "entries": [
    {
      "path": "${escaped_path}"
    }
  ]
}
EOF
}

install_config() {
  local config_dir="$1"
  local repo_path="$2"
  local skills_path="$3"

  install_rules "${config_dir}" "${repo_path}"
  install_skills "${config_dir}" "${skills_path}"
}

# Install global rules and skills for the unified Gemini config
install_config "${HOME}/.gemini/config" "${REPO_ROOT}" "${SKILLS_DIR}"

# Detect WSL and add Windows-side directory
if grep -qEi "(Microsoft|WSL)" /proc/sys/kernel/osrelease 2>/dev/null; then
  # Get Windows USERPROFILE and convert to WSL path
  WIN_USERPROFILE=$(cmd.exe /c "echo %USERPROFILE%" 2>/dev/null | tr -d '\r' || true)
  if [[ -n "${WIN_USERPROFILE}" ]]; then
    WIN_HOME=$(wslpath "${WIN_USERPROFILE}")
    WIN_REPO_ROOT=$(wslpath -w "${REPO_ROOT}" 2>/dev/null || printf '%s' "${REPO_ROOT}")
    WIN_SKILLS_DIR=$(wslpath -w "${SKILLS_DIR}" 2>/dev/null || printf '%s' "${SKILLS_DIR}")
    install_config "${WIN_HOME}/.gemini/config" "${WIN_REPO_ROOT}" "${WIN_SKILLS_DIR}"
  fi
fi
