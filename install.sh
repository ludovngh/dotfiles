#!/usr/bin/env bash
# Builds and activates this machine's Home Manager config. Coder runs it on every
# workspace start, so it must stay safe to run twice.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if ! command -v nix >/dev/null; then
  echo "Nix is not installed, so nothing was changed. See README.md." >&2
  exit 1
fi

case "$(uname -s)" in
  Darwin) target=mac ;;
  *) target=coder ;;
esac

# Conveo OS already enables these; a fresh Nix on the Mac doesn't.
export NIX_CONFIG="extra-experimental-features = nix-command flakes"
nix run --inputs-from . home-manager -- switch --flake ".#$target" -b hm-bak
