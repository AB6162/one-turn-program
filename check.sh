#!/usr/bin/env bash
# Standard verification: fetch the Mathlib cache at the pinned commit and build.
set -euo pipefail
lake exe cache get
lake build
