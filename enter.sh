#!/usr/bin/env bash

# nvidia etc.
export NIXPKGS_ALLOW_UNFREE=1

# To test changes to a local nix-mrs-overlay checkout, point MRS_OVERLAY_PATH to it:
#   MRS_OVERLAY_PATH=../nix-mrs-overlay ./enter.sh
# 'path:' makes nix use the directory as-is, including uncommitted changes.
if [ -n "$MRS_OVERLAY_PATH" ]; then
  nix develop --impure --accept-flake-config --override-input nix-mrs-overlay "path:$(realpath "$MRS_OVERLAY_PATH")"
else
  nix develop --impure --accept-flake-config
fi
