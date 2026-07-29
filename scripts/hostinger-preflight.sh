#!/usr/bin/env bash
#
# Preflight check for Hostinger API access from a Claude Code session.
#
# Checks the three things that must be true, in order, and names which one
# failed instead of collapsing them into a single unhelpful error:
#
#   1. HOSTINGER_API_TOKEN is set
#   2. developers.hostinger.com is reachable through the session's egress proxy
#   3. the token is accepted by the API
#
# Setup instructions: docs/hostinger-api-cloud-setup.md

set -uo pipefail

API_HOST="developers.hostinger.com"
API_BASE="https://${API_HOST}"
PROBE_PATH="/api/domains/v1/portfolio"

pass() { printf '  \033[32mok\033[0m    %s\n' "$1"; }
fail() { printf '  \033[31mFAIL\033[0m  %s\n' "$1"; }
info() { printf '        %s\n' "$1"; }

echo
echo "Hostinger API preflight"
echo

# --- 1. token present ------------------------------------------------------

if [ -z "${HOSTINGER_API_TOKEN:-}" ]; then
  fail "HOSTINGER_API_TOKEN is not set"
  info "Generate one at https://hpanel.hostinger.com/profile/api"
  if [ "${CLAUDE_CODE_REMOTE:-}" = "true" ]; then
    info "Add it to this cloud environment's variables at https://claude.ai/code"
    info "(cloud icon above the message box -> gear -> Environment variables),"
    info "then start a new session. Running sessions copy values once, at startup."
  else
    info "export HOSTINGER_API_TOKEN=\"...\" in your shell profile."
  fi
  echo
  exit 1
fi
pass "HOSTINGER_API_TOKEN is set (${#HOSTINGER_API_TOKEN} chars)"

# --- 2. host reachable through the proxy -----------------------------------

connect_err="$(curl -sS -o /dev/null --max-time 20 "${API_BASE}/" 2>&1)"
connect_rc=$?

if [ $connect_rc -eq 56 ] || printf '%s' "$connect_err" | grep -qi 'CONNECT tunnel failed'; then
  fail "${API_HOST} is blocked by the environment's network policy"
  info "$connect_err"
  echo
  info "Set Network access to Custom for this cloud environment and add:"
  info "    ${API_HOST}"
  info "Keep 'Also include default list of common package managers' ticked."
  info "The change applies to new sessions only, so start a fresh one after saving."
  info "See docs/hostinger-api-cloud-setup.md, step 1."
  echo
  exit 1
elif [ $connect_rc -ne 0 ]; then
  fail "could not reach ${API_HOST} (curl exit ${connect_rc})"
  info "$connect_err"
  echo
  exit 1
fi
pass "${API_HOST} is reachable"

# --- 3. token accepted -----------------------------------------------------

status="$(curl -sS -o /dev/null -w '%{http_code}' --max-time 30 \
  "${API_BASE}${PROBE_PATH}" \
  -H "Authorization: Bearer ${HOSTINGER_API_TOKEN}" \
  -H "Accept: application/json" 2>/dev/null)"

case "$status" in
  2*)
    pass "API accepted the token (HTTP ${status})"
    echo
    echo "Ready. Base URL: ${API_BASE}"
    echo
    exit 0
    ;;
  401)
    fail "HTTP 401 — token rejected"
    info "It is missing, malformed, or expired. Regenerate it at"
    info "https://hpanel.hostinger.com/profile/api, update the environment"
    info "variable, and start a new session."
    ;;
  403)
    fail "HTTP 403 — token valid but not permitted for ${PROBE_PATH}"
    info "Check the scope the token was issued with."
    ;;
  429)
    fail "HTTP 429 — rate limited"
    info "Wait and retry."
    ;;
  000)
    fail "no HTTP response"
    info "The request did not complete. Re-run to confirm it is not transient."
    ;;
  *)
    fail "unexpected HTTP ${status} from ${PROBE_PATH}"
    ;;
esac

echo
exit 1
