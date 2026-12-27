# Give tokens only to the commands that need them (see bin/secret).
# For anything else: secret run NAME -- command

function bun bunx tmake dagger {
  secret run FONTAWESOME_NPM_AUTH_TOKEN BUF_TOKEN -- "$0" "$@"
}

function docker {
  if [[ $1 == compose ]]; then
    secret run FONTAWESOME_NPM_AUTH_TOKEN BUF_TOKEN -- docker "$@"
  else
    command docker "$@"
  fi
}

# only projects whose MCP config asks for the Grafana key get it
function claude {
  if grep -qs GRAFANA_CLOUD_API_KEY .mcp.json; then
    secret run GRAFANA_CLOUD_API_KEY -- claude "$@"
  else
    command claude "$@"
  fi
}
