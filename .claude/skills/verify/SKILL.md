---
name: verify
description: Vérifier pour de vrai un changement du portfolio en construisant le site et en le regardant sur mobile et ordinateur. À lancer avant de dire qu'un changement est fini.
---

# Vérifier le portfolio

1. `pnpm run ci && pnpm check && pnpm build`.
2. Lancer `pnpm preview` en arrière-plan (port 4321 ; si la commande en choisit un autre, utiliser celui affiché).
3. Ouvrir la page touchée et l'accueil dans le navigateur de l'app, à 375 px puis 1280 px, en clair et en sombre. Regarder les captures : rien de coupé, pas de défilement horizontal.
4. Cas qui doit échouer : `curl -s -o /dev/null -w '%{http_code}' http://localhost:<port affiché>/page-qui-n-existe-pas` doit répondre 404, et la page 404 du site doit s'afficher.
5. Arrêter le serveur, montrer la sortie et les captures, dire ce qui n'a pas été vérifié.
