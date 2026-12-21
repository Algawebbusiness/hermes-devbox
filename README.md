# hermes-devbox

Always-on Hermes Agent on Coolify (jslim02): official `nousresearch/hermes-agent:stable`
image plus developer tools (gh, glab, uv, jq, psql, sqlite3, tmux), with a signal-cli daemon
sidecar for the Signal channel. Memory provider: Honcho (`honcho-api.algaweb.site`).

Data is bind-mounted from the host:

- `/home/jslim/hermes/data` → `/opt/data` (HERMES_HOME; tool subprocess HOME is `/opt/data/home`)
- `/home/jslim/hermes/signal` → `/var/lib/signal-cli`

No secrets live in this repo; they are in the data directory on the host.
