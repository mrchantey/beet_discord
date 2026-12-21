# beet_discord

Discord as a beet server, each message and slash command a request to a router: `README.md`.

## Context

This repository builds on Beet, which sits beside it at `../beet`. Before working here, read `../beet/AGENTS.md` whole and the descriptions of Beet's skills, `../beet/.agents/skills/*/SKILL.md`, and follow them, and every skill that applies, as if working in Beet, as Beet's own instructions build on the global ones. This file holds only what differs here, and wins where the two conflict.

What differs from Beet's conventions:

- Depend on the `beet` facade, never the individual crates: external `#[action]`/`#[template]` macro expansions emit `beet::` paths, which only resolve against the facade. Direct bevy paths go through `beet::exports::bevy`.
- Tests use `#[beet::test]` and `beet::test_main!()`, the facade re-exports of the beet_core harness; the `test_main!` invocation is `#[cfg(test)]` gated so a plain build does not need the facade's `testing` feature.
- A downstream need alone is no reason to add to beet: upstream only what beet's existing model already wants, saying which concept it extends, in `../beet`, left unstaged there for review.
- Discord's wire types are `twilight-model`'s, imported from it directly. Only the gateway and rest client live here (`src/discord_io`), never a twilight client crate, which would bring tokio.
- Every example is a scene in `examples/`, loaded by `src/plugin.rs`'s tests; a route only an example uses lives in `src/extra`.

## Commands

- `just cli <args>`: this repo's beet binary, the stock runner plus `DiscordPlugin`, serving `main.bsx`
- `just cli --entry=examples/<name>.bsx`: run an example
- `just test`: the native suite, with the `deploy` feature so the deploy example loads too
- `just fmt`: the pinned nightly format, never `cargo fmt`

A live run needs a bot token, `DISCORD_TOKEN`, and the chat bot an `OPENAI_API_KEY`, each in the environment or the secrets document `<Secrets/>` loads.
