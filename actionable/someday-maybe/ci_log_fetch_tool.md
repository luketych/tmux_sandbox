# Better CI Log Fetch Tool

## Goal
Create a reliable CLI helper that fetches raw GitHub Actions logs when `gh run view --log` returns empty output.

## Why
In recent runs, `gh run view --log-failed` and `gh run view --job ... --log` returned no output even though the job failed. We had to derive the Azure blob URL manually to read the logs.

## Manual Steps That Worked
1) Attempted the standard GH CLI log commands (all returned empty output):
- `gh run view 21324690050 --log-failed`
- `gh run view 21324690050 --job 61379810004 --log`
- `GH_PAGER=cat GH_FORCE_TTY=1 gh run view ...`
- `gh run view ... --repo luketych/tmux_sandboxes`

2) Confirmed job metadata:
- `gh api /repos/luketych/tmux_sandboxes/actions/jobs/61379810004`

3) Fetch the logs redirect URL with a raw HEAD request:
```bash
TOKEN="$(gh auth token)"
curl -sI \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/luketych/tmux_sandboxes/actions/jobs/61379810004/logs"
```

4) The response returned `HTTP/2 302` with a `location:` header pointing at Azure Blob Storage, e.g.:
```
https://productionresultssa4.blob.core.windows.net/.../logs/job/job-logs.txt?...<SAS params>
```

5) Download the raw logs directly:
```bash
curl -s "<raw-logs-url>"
```

6) Used `webfetch` to read the raw URL when the CLI logs were empty.

## Proposed Helper Script
Create `scripts/gh_ci_log_fetch.sh` that:
- Accepts a run ID or job ID.
- Calls the GitHub API for `/actions/jobs/<id>/logs` and captures the redirect `Location` header.
- Prints the raw logs URL and optionally downloads the log.

Optional flags:
- `--job <id>` or `--run <id>`
- `--open` to open the URL in a browser
- `--save <path>` to persist the log file

## Notes
- `gh api ... --jq '.logs_url'` returned empty during this failure; the raw redirect was only visible via `curl -sI`.
- `gh api .../logs -i` returns the log body directly but does not expose the raw URL.
