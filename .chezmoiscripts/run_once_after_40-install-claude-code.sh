#!/usr/bin/env bash
#
# Install Claude Code via its native installer
#
# Why not Homebrew: the `claude-code` cask tracks the *stable* channel (typically about a
# week behind) and does not auto-update. The native install updates itself in the
# background and follows the `latest` channel by default, which is what we want. See
# https://code.claude.com/docs/en/setup. Do not re-add `cask "claude-code"` to a Brewfile:
# two installs on $PATH is a documented source of confusion.
#
# Where it lands: ~/.local/bin/claude, a symlink into ~/.local/share/claude/versions/.
# ~/.local/bin is on $PATH via dot_zprofile (ahead of Homebrew), and it is deliberately
# NOT an `exact_` directory (R1), so chezmoi will never delete the symlink. chezmoi does
# not manage the binary at all — the updater replaces it freely.
#
# Why `run_once_`: this is a bootstrap. After the first install Claude Code owns its own
# updates, so there is nothing to converge on later applies. Not `run_` (that would break
# `chezmoi verify`; see AGENTS.md).
#
# Why `after_`: nothing here depends on files chezmoi writes, but nothing else depends on
# this either, so it runs after the package install rather than holding up the apply.
#
# Channel: no argument is passed to install.sh, so it installs `latest` — the documented
# default. To change channel later, use `/config` or `autoUpdatesChannel` in
# ~/.claude/settings.json, not this script.

set -euo pipefail

# Guard on the absolute path, not `command -v`: chezmoi runs scripts with its own
# environment, which need not include ~/.local/bin on $PATH. An existing install by any
# method is left alone.
if [ -x "$HOME/.local/bin/claude" ]; then
  echo "==> Claude Code already installed at ~/.local/bin/claude; skipping."
  exit 0
fi

echo "==> Installing Claude Code (native installer, latest channel)..."

# `pipefail` above matters: without it a failed curl would feed an empty script to bash
# and this would "succeed" having installed nothing.
curl -fsSL https://claude.ai/install.sh | bash

echo "==> Claude Code installed: $("$HOME/.local/bin/claude" --version)"
