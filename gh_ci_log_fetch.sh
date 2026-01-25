#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: gh_ci_log_fetch.sh <job-id|raw-url> [--save <path>]

Examples:
  ./gh_ci_log_fetch.sh 61380504426
  ./gh_ci_log_fetch.sh "https://productionresultssa11.blob.core.windows.net/..."
  ./gh_ci_log_fetch.sh 61380504426 --save /tmp/job-logs.txt
EOF
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ] || [ -z "${1:-}" ]; then
  usage
  exit 0
fi

input="$1"
shift || true

save_path=""
if [ "${1:-}" = "--save" ]; then
  save_path="${2:-}"
  if [ -z "$save_path" ]; then
    echo "Missing path after --save" >&2
    exit 1
  fi
fi

fetch_url() {
  local url="$1"

  if [ -n "$save_path" ]; then
    curl -s "$url" > "$save_path"
    echo "Saved logs to $save_path"
  else
    curl -s "$url"
  fi
}

if [[ "$input" == http* ]]; then
  fetch_url "$input"
  exit 0
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI not found. Install gh or provide a raw log URL." >&2
  exit 1
fi

job_id="$input"
if ! [[ "$job_id" =~ ^[0-9]+$ ]]; then
  echo "Expected a numeric job ID or raw URL. Got: $job_id" >&2
  exit 1
fi

origin_url="$(git config --get remote.origin.url || true)"
if [ -z "$origin_url" ]; then
  echo "Unable to resolve origin URL for repo" >&2
  exit 1
fi

repo_path="$origin_url"
repo_path="${repo_path#git@github.com:}"
repo_path="${repo_path#https://github.com/}"
repo_path="${repo_path%.git}"

token="$(gh auth token)"
if [ -z "$token" ]; then
  echo "Unable to read gh auth token" >&2
  exit 1
fi

location="$(curl -sI \
  -H "Authorization: Bearer $token" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/$repo_path/actions/jobs/$job_id/logs" \
  | awk -F' ' 'tolower($1)=="location:" {print $2}' \
  | tr -d '\r')"

if [ -z "$location" ]; then
  echo "Failed to resolve raw logs URL for job $job_id" >&2
  exit 1
fi

fetch_url "$location"
