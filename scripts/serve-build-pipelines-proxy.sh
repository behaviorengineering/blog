#!/usr/bin/env bash
# Compile pipelines-proxy before process-compose so readiness does not wait on go build.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
lib="${root}/providers/content-pipelines"
# shellcheck source=scripts/pipelines-bin-dir.sh
source "${root}/scripts/pipelines-bin-dir.sh"
bin_dir="$(pipelines_bin_dir)"
bin="${bin_dir}/pipelines-proxy"

if [[ ! -d "${lib}" ]]; then
	echo "providers/content-pipelines missing; run ./scripts/link-providers.sh" >&2
	exit 1
fi

force=false
if [[ "${SERVE_FORCE_BUILD:-}" == "1" ]]; then
	force=true
fi

mkdir -p "${bin_dir}"

need_build=false
if [[ "${force}" == true ]] || [[ ! -x "${bin}" ]]; then
	need_build=true
elif find "${lib}" \( -path '*/.git/*' -o -path '*/tmp/*' \) -prune -o \( -name '*.go' -o -name 'go.mod' -o -name 'go.sum' \) -newer "${bin}" -print -quit 2>/dev/null | grep -q .; then
	need_build=true
fi

if [[ "${need_build}" == true ]]; then
	echo "serve: building pipelines-proxy -> ${bin}" >&2
	go build -C "${lib}" -o "${bin}" ./cmd/pipelines-proxy
	echo "serve: pipelines-proxy binary ready" >&2
else
	echo "serve: using existing ${bin}" >&2
fi