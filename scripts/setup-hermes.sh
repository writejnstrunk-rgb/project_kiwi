#!/usr/bin/env bash
# Installs Hermes Agent and configures the Slack gateway.
# Run this on the machine/container that will actually host Hermes —
# it needs outbound access to hermes-agent.nousresearch.com and to Slack/OpenRouter.
set -euo pipefail

if [ ! -f .env ]; then
  echo "Missing .env — copy .env.example to .env and fill in your tokens first." >&2
  exit 1
fi
set -a
source .env
set +a

for var in OPENROUTER_API_KEY SLACK_BOT_TOKEN SLACK_APP_TOKEN; do
  if [ -z "${!var:-}" ]; then
    echo "Missing required env var: $var" >&2
    exit 1
  fi
done

# The env vars above (SLACK_BOT_TOKEN, SLACK_APP_TOKEN, SLACK_ALLOWED_USERS,
# OPENROUTER_API_KEY) are the names Hermes documents for its own config; the
# install/setup wizard below picks them up from the environment.
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash

hermes setup
hermes gateway setup

echo "Setup complete. Start the gateway with: hermes gateway start"
