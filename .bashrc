#!/usr/bin/env bash

D_MEOW="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

alias meow="godot --headless -s $D_MEOW/cards/run_meow.gd"
alias .code-meow="code $D_MEOW/.vscode/meow.code-workspace"
