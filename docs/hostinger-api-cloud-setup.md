# Hostinger API in Claude Code cloud sessions

How to make the Hostinger API usable from a Claude Code cloud session (claude.ai/code,
`claude --cloud`, routines, mobile). Three things have to be true, in this order:

1. The environment's **network policy** allows `developers.hostinger.com`.
2. A **token** is available to the session as `HOSTINGER_API_TOKEN`.
3. A **client** is wired up — raw `curl`, the CLI, or the MCP server in `.mcp.json`.

Step 1 is the one that catches people out, because the failure looks like a
Hostinger problem when it is actually the session's egress proxy.

## The API itself

| | |
| --- | --- |
| Base URL | `https://developers.hostinger.com` |
| Auth | `Authorization: Bearer <token>` |
| Token page | <https://hpanel.hostinger.com/profile/api> (`hpanel.hostinger.com/api` redirects here) |
| Docs | <https://developers.hostinger.com> |

Endpoint groups, all versioned under `/api/<group>/v1/`:

`billing`, `dns`, `domains`, `ecommerce`, `hosting`, `horizons`, `reach`, `vps`

Example:

```bash
curl -sS "https://developers.hostinger.com/api/domains/v1/portfolio" \
  -H "Authorization: Bearer $HOSTINGER_API_TOKEN"
```

## Step 1 — allow the domain (required)

Cloud sessions run behind an egress proxy. The default **Trusted** network level
covers package registries and GitHub, and `developers.hostinger.com` is not on
that list. Every request fails at the CONNECT stage before it reaches Hostinger:

```
curl: (56) CONNECT tunnel failed, response 403
```

That is a policy denial, not a Hostinger outage, not a bad token, and not
something a retry or a different HTTP client will fix.

To fix it:

1. Open <https://claude.ai/code>.
2. Select the cloud icon above the message box (it shows the current environment
   name) to open the environment selector.
3. Hover the environment and select the gear icon, or **Add cloud environment**.
4. Set **Network access** to **Custom**.
5. In **Allowed domains**, one per line:

   ```
   developers.hostinger.com
   ```

   Add `auth.hostinger.com` as well *only* if you plan to use the MCP server's
   OAuth flow instead of a static token. With a static token it is not needed.

6. Tick **Also include default list of common package managers** — otherwise you
   lose npm, PyPI, and GitHub, and the MCP server can no longer be installed.
7. Save.

The change applies to **new** sessions. A session already running keeps the
policy it started with, so start a fresh session after saving.

Changing allowed hosts also invalidates the environment cache, so the next
session re-runs the setup script.

## Step 2 — provide the token

### Generate it

In hPanel: profile icon → **Account Information** → **API** in the sidebar →
**Generate token**. Name it, set an expiry, copy it. It is shown once.

Scope the expiry tightly — 30 days is plenty, and short expiries limit the blast
radius of the storage caveat below.

### Store it

Cloud environment variables are the only mechanism available, and they have a
real caveat worth stating plainly:

> Cloud environments have **no dedicated secrets store**. Environment variables
> are readable by anyone who can use the environment, and on a Team or Enterprise
> shared environment that means every member of the org.

Given that, use a **personal** environment rather than a shared one, and treat the
token as compromised the moment the environment is shared.

In the environment dialog, **Environment variables** field (`.env` format, one per
line, no quotes needed):

```
HOSTINGER_API_TOKEN=your-token-here
```

Values are copied into the session once, at startup. Editing them does not affect
sessions that are already running.

### What not to do

- Don't paste the token into the chat. Session transcripts can be shared, and on
  Pro/Max accounts "shared" can mean public.
- Don't commit it. There is no `.env` in this repo for that reason; add one to
  `.gitignore` first if you introduce one.
- Don't put it in the setup script — same visibility as environment variables,
  plus it ends up in build logs.

## Step 3 — pick a client

### Option A — `curl` (nothing to install)

Works as soon as steps 1 and 2 are done. Good for one-off checks.

### Option B — MCP server (best for conversational use)

`.mcp.json` in this repo is already configured. Project-scoped `.mcp.json` is
cloned with the repo, so it reaches cloud sessions automatically. It reads the
token from the environment via `${HOSTINGER_API_TOKEN}` — the token itself is
never in the file.

The package ships scoped binaries, and this matters: the catch-all
`hostinger-api-mcp` registers **275 tools**, which is a large, permanent context
cost in every session. Prefer a narrow binary:

| Binary | Tools | Covers |
| --- | --- | --- |
| `hostinger-dns-mcp` | — | Zones and records |
| `hostinger-domains-mcp` | — | Portfolio, WHOIS |
| `hostinger-hosting-mcp` | 48 | Websites, setup |
| `hostinger-wordpress-mcp` | 35 | WordPress |
| `hostinger-mail-mcp` | 38 | Mail |
| `hostinger-vps-mcp` | 62 | VMs, Docker |
| `hostinger-billing-mcp` | — | Orders, subscriptions |
| `hostinger-reach-mcp` | — | Email marketing |
| `hostinger-ecommerce-mcp` | — | Store |
| `hostinger-horizons-mcp` | — | Horizons |
| `hostinger-api-mcp` | 275 | Everything |

To swap, edit the `args` in `.mcp.json`. To add a second scope, add another entry
under `mcpServers` with its own key.

`npx -y` fetches the package per session. To avoid that startup cost, add this to
the environment's **Setup script** instead — the result is cached in the
filesystem snapshot and reused by later sessions:

```bash
#!/bin/bash
npm install -g hostinger-api-mcp || true
```

Then change the `.mcp.json` `command` to the binary name directly and drop the
`npx` args. The `|| true` matters: a setup script that exits non-zero stops the
session from starting at all.

### Option C — the CLI

Not pre-installed on the session VM, and Homebrew isn't either. Install from the
GitHub releases in a setup script if you want it; it reads the same
`HOSTINGER_API_TOKEN` variable, so step 2 covers it. For most cloud work the MCP
server or plain `curl` is less setup for the same result.

### Option D — the official agent skills

Hostinger publishes a Claude Code plugin with skills for billing, dns, domains,
hosting, reach, and vps. It uses the same `HOSTINGER_API_TOKEN`. Installation is
via `/plugin marketplace add`, which is a terminal-only command — cloud sessions
can't run it. To get it into cloud sessions, declare the plugin in this repo's
`.claude/settings.json` `enabledPlugins` so it installs at session start.

Repo: <https://github.com/hostinger/hostinger-agent-skills>

## Verify

Run the preflight script. It separates the three failure modes instead of
collapsing them into one unhelpful error:

```bash
bash scripts/hostinger-preflight.sh
```

It checks, in order: token present → domain reachable through the proxy → token
accepted by the API.

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| `curl: (56) CONNECT tunnel failed, response 403` | Domain not on the environment allowlist | Step 1, then start a new session |
| `HTTP 401` | Token missing, wrong, or expired | Regenerate in hPanel, update the environment variable, start a new session |
| `HTTP 403` from the API | Token valid but lacks scope for that resource | Check what the token was issued for |
| Token variable empty in a running session | Variable added after the session started | Start a new session; values are copied once at startup |
| MCP server not listed | `.mcp.json` not committed, or npm unreachable | Commit it; keep the package-manager defaults ticked in step 1 |
| MCP server starts then fails on every call | Server reached, API host blocked | Step 1 — the server is installed from npm but calls `developers.hostinger.com` |

The proxy records its own denials, which is the fastest way to confirm a block:

```bash
curl -sS "$HTTPS_PROXY/__agentproxy/status"
```

Look at `recentRelayFailures` for a `connect_rejected` entry naming the host.

Never work around a proxy denial by disabling TLS verification or unsetting
`HTTPS_PROXY`. Neither will help here — the block is upstream of the session —
and both weaken every other request the session makes.

## Local sessions

Steps 2 and 3 are the same; export the token in your shell profile instead of the
environment dialog. Step 1 doesn't apply — your machine has its own network.

```bash
export HOSTINGER_API_TOKEN="your-token-here"
```

## References

- [Hostinger API docs](https://developers.hostinger.com)
- [What is Hostinger API](https://www.hostinger.com/support/10840865-what-is-hostinger-api/)
- [Hostinger MCP server](https://github.com/hostinger/api-mcp-server)
- [Hostinger API CLI](https://github.com/hostinger/api-cli)
- [Hostinger agent skills](https://github.com/hostinger/hostinger-agent-skills)
- [Configure cloud environments](https://code.claude.com/docs/en/cloud-environments)
- [Claude Code on the web](https://code.claude.com/docs/en/claude-code-on-the-web)
