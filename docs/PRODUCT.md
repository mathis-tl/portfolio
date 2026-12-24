# Produit : portfolio

**Pour qui** : un recruteur tech ou un lead data qui lit le site en 30 secondes.
**But** : montrer en un coup d'œil le positionnement « Data | AI » et des projets réels, pour obtenir un échange.
**Ce qu'on refuse** : tracking, script tiers, formulaire, backend, contenu inventé, type de contrat affiché.

## Mesures (relevées le 24/12/2026)
| Mesure | Départ | Cible de départ |
|---|---|---|
| LCP sur mobile | non mesuré (Lighthouse non installé) | moins de 1,5 s |
| Accessibilité Lighthouse | non mesuré | 100 |
| HTML de la page d'accueil | 42,8 Ko | ne pas grossir sans raison |
| Site construit (`dist/`) | 516 Ko, 10 pages, aucun fichier JS séparé | idem |
| `pnpm run ci && pnpm check && pnpm build` | 10,6 s | moins de 60 s |
