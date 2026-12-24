#!/bin/sh
# Contrôle rapide du portfolio (lancé par le hook Stop global). Mêmes commandes que la CI.
cd "$(dirname "$0")/.." || exit 1
pnpm run ci && pnpm check && pnpm build
