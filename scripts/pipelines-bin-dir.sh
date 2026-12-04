#!/usr/bin/env bash
# Resolve the shared operator binary directory (PIPELINES_BIN_DIR or ~/.local/bin).
set -euo pipefail

pipelines_bin_dir() {
	if [[ -n "${PIPELINES_BIN_DIR:-}" ]]; then
		printf '%s\n' "${PIPELINES_BIN_DIR}"
	else
		printf '%s\n' "${HOME}/.local/bin"
	fi
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
	pipelines_bin_dir
	exit 0
fi