# project_kiwi

## Hermes Agent (Slack)

This repo controls a [Hermes Agent](https://github.com/NousResearch/hermes-agent)
instance over Slack, using OpenRouter as the model provider.

### 1. Create the Slack app

At https://api.slack.com/apps:

1. Create a new app, then enable **Socket Mode** (Settings > Socket Mode) — this
   generates an App-Level Token with the `connections:write` scope.
2. Under **OAuth & Permissions**, add these Bot Token Scopes:
   `chat:write`, `app_mentions:read`, `channels:history`, `channels:read`,
   `im:history`, `im:read`, `im:write`, `users:read`.
3. Under **Event Subscriptions**, subscribe to bot events: `app_mention`,
   `message.channels`, `message.im`.
4. Install the app to your workspace and copy the **Bot User OAuth Token**
   (`xoxb-...`) and the **App-Level Token** (`xapp-...`).

### 2. Configure secrets

```
cp .env.example .env
```

Fill in `OPENROUTER_API_KEY`, `SLACK_BOT_TOKEN`, `SLACK_APP_TOKEN`, and
optionally `SLACK_ALLOWED_USERS` (comma-separated Slack user IDs to restrict
who can talk to the bot). Never commit `.env`.

### 3. Install and start Hermes

Run this on the machine that will host the agent — it needs outbound network
access to `hermes-agent.nousresearch.com`, Slack, and OpenRouter (not
available from this sandboxed session):

```
./scripts/setup-hermes.sh
hermes gateway start
```

`hermes setup` / `hermes gateway setup` (run by the script) pick up the
tokens from your environment. Once the gateway is running, mention the bot
or DM it in Slack to talk to Hermes.
