---
title: ContextLab
slug: context-lab
icon: chip
description: "Agent RAG et banc d'essai qui mesure quelles parties de son contexte servent. La politique prudente envoie 24,1 % de tokens de prompt en moins, à note moyenne égale sur 30 questions."
tags: ["Python", "LangGraph", "RAG", "Langfuse", "GitHub Actions", "Astro"]
githubUrl: https://github.com/mathis-tl/context-lab
liveDemoUrl: https://contextlab-sooty.vercel.app
image: ../../src/assets/projects/context-lab.webp
imageAlt: "Site ContextLab : titre, résumé du projet et schéma en quatre étapes, du règlement au banc d'essai"
highlight: "24,1 %"
video: /media/context-lab.mp4
featured: true
order: 2
---

## Le problème

À chaque étape, un agent qui répond à partir de documents reçoit un paquet de texte : consignes, extraits, résultats d'outils, historique. Chaque token envoyé coûte de l'argent, et du texte hors sujet peut faire dérailler la réponse. La plupart des équipes règlent cela à l'intuition. Ici, on mesure.

## Ce que j'ai fait

- Un agent RAG avec LangGraph sur les Lois du Jeu IFAB 2026/27 (59 chunks) : il planifie, récupère 5 chunks, évalue s'il en sait assez, puis répond en citant ses sources. Chaque appel est tracé dans Langfuse.
- Un jeu de 30 questions qui demandent de croiser au moins deux passages du règlement, dont 15 avec un passage trompeur.
- Un banc d'essai par retrait : le contexte est retiré chunk par chunk, la réponse est rejouée et un juge LLM note la différence.
- Un juge calibré : sur 39 cas aussi notés à la main, il donne la même note que l'humain dans 94,9 % des cas (kappa : 0,809).
- Trois politiques de contexte comparées à l'agent de base sur les mêmes 30 questions.

## Le résultat

Sur 187 retraits mesurés, 20,3 % des tokens retirés étaient utiles, 77,0 % sans effet et 2,7 % gênants.

La note moyenne du juge pour l'agent de base est de 0,700. Les trois politiques, comparées à lui :

- **Le tri** : 14,0 % de tokens de prompt en moins, note de 0,667, 28 notes identiques sur 30.
- **Le raccourci** : 43,7 % de tokens en moins, note de 0,667, 25 notes identiques sur 30.
- **Le raccourci prudent** : 24,1 % de tokens en moins, note de 0,700, 28 notes identiques sur 30.

## Les limites

- 30 questions, un seul corpus, un seul petit modèle : ce sont des mesures, pas une loi générale.
- Deux exécutions complètes de l'agent de base diffèrent déjà sur 9 questions sur 30 : le bruit de mesure est du même ordre que l'écart entre méthodes. Chaque méthode change au plus 5 notes.
- Les économies portent sur les tokens de prompt, pas sur le temps de réponse.

## Les outils

Python, LangGraph, sqlite-vec, Langfuse, Astro, GitHub Actions. Modèle : gemini-3.5-flash-lite. Uniquement des offres gratuites d'API, sans serveur loué.

## Le code

Dépôt GitHub et site des résultats, avec les 150 réponses notées : liens en haut de page.

Source : README github.com/mathis-tl/context-lab.
