# Produit : portfolio

**Pour qui** : un recruteur tech ou un lead data qui lit le site en 30 secondes.
**But** : montrer en un coup d'œil le positionnement « Data | AI » et des projets réels, pour obtenir un échange.
**Ce qu'on refuse** : tracking, script tiers, formulaire, backend, contenu inventé, type de contrat affiché.

## Mesures (relevées le 24/12/2026)
| Mesure | Départ | Cible de départ |
|---|---|---|
| LCP sur mobile (Lighthouse 13.9.1, médiane de 3) | 1,46 s en ligne (1,01 à 1,58), 0,77 s en local | moins de 1,5 s |
| Accessibilité Lighthouse (accueil, mobile) | 100 | 100 |
| HTML de la page d'accueil | 42,8 Ko | ne pas grossir sans raison |
| Site construit (`dist/`) | 516 Ko, 10 pages, aucun fichier JS séparé | idem |
| `pnpm run ci && pnpm check && pnpm build` | 10,6 s | moins de 60 s |

Mesurer (sans l'ajouter au projet) : `npx lighthouse@13.9.1 https://portfolio-mathistelle.netlify.app/ --only-categories=performance,accessibility --view`, dans un dossier vide. Trois passages, garder la médiane ; en local, même commande sur l'adresse affichée par `pnpm preview`.
