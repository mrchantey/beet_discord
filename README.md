# beet_discord

Discord as a beet server: each message and slash command the bot is addressed by is a request to the router beneath a `<DiscordServer>`, its response sent back into Discord.

A downstream of [beet](https://github.com/mrchantey/beet), depended on by path: this package's own beet binary (`just cli`) is the stock runner plus `DiscordPlugin`, serving `main.bsx`.

```sh
just cli --help
just test
```

## Examples

Each is a scene, run with `just cli --entry=examples/<name>.bsx`:

| example | what it shows |
| --- | --- |
| `command_demo.bsx` | routes as slash commands and `!` commands, their params the options |
| `chatbot.bsx` | a conversation per channel, each message a turn of a thread whose model the scene authors |
| `chatbot_deploy.bsx` | the chat bot deployed to Lightsail, its token and key the stack's secrets |
| `http_api.bsx` | the rest api as cli commands, no gateway |

## Setup

1. Create an application at <https://discord.com/developers/applications>, then under Bot reset its token and enable the Message Content intent.
2. Invite it with the `bot` and `applications.commands` scopes.
3. Set `DISCORD_TOKEN`, and for the chat bot `OPENAI_API_KEY`, in the environment or the entry's secrets document, `examples/secrets.toml`.
