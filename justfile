# beet_discord workflows.

# `rustfmt.toml` uses nightly-only options, so formatting needs a nightly
# toolchain. Pinned to match `../beet` so both trees format identically;
# bump the two together.
fmt-toolchain := 'nightly-2026-07-02'

# List recipes.
default:
	@just --list

#     just cli --help
#     just cli --entry=examples/command_demo.bsx
#
# This repo's beet cli: the stock runner plus `DiscordPlugin`, serving `main.bsx`.
cli *args:
	cargo run --features=cli -- {{args}}

# Format with the pinned nightly. Never `cargo fmt`.
fmt *args:
	#!/usr/bin/env bash
	set -euo pipefail
	# bare `cargo fmt` on stable silently drops every nightly-only option in
	# `rustfmt.toml`, reformatting the whole tree into a huge bogus diff.
	rustup toolchain list | grep -q '^{{ fmt-toolchain }}' \
		|| rustup toolchain install {{ fmt-toolchain }} --profile minimal --component rustfmt
	# `-p`, not `--all`: `--all` also formats path dependencies, ie `../beet`
	cargo +{{ fmt-toolchain }} fmt -p beet_discord {{ args }}

# The native suite, every example scene loaded under `DiscordPlugin` among it,
# the deploy's too (pass `--snap` to update snapshots).
test *args:
	cargo test --features=deploy {{args}}
