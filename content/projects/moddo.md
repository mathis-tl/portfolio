---
title: Moddo
slug: moddo
icon: screen
description: "Agent IA qui répond aux voyageurs du RER B et transforme les questions répétées en code. Voyageurs fictifs, journées passées rejouées. Projet personnel, non officiel."
tags: ["Python", "LangGraph", "Langfuse"]
githubUrl: https://github.com/mathis-tl/moddo-idf
liveDemoUrl: https://moddo-eight.vercel.app
image: ../../src/assets/projects/moddo.webp
imageAlt: "Démo de Moddo en pixel art : une gare du RER B, une rame à quai et la salle de contrôle"
video: /media/moddo.mp4
highlight: "en code"
featured: true
order: 0
---

## Ce que fait le projet

- **L'agent** lit l'état du trafic, publie des annonces et répond aux questions (LangGraph, Langfuse).
- **Les routines** : quand l'agent refait toujours les mêmes actions, du code les essaie à côté de lui, puis répond seul, sans IA. Les phrases et les garde-fous sont écrits à la main.
- **La préparation** (en option) : le code va chercher les informations avant l'appel à l'IA.
- **La durée des pannes** : un modèle entraîné sur les incidents passés du réseau, comparé à une méthode simple.

## Les limites

Les pannes viennent de journées passées, rejouées. Les voyageurs sont fictifs, joués par une IA. Sur le RER B, le modèle de durée ne fait pas mieux que la méthode simple, et l'agent ne l'utilise pas.

Projet personnel, non officiel : aucun lien avec la RATP, la SNCF ou Île-de-France Mobilités.

## Le code

Dépôt GitHub et site de démonstration : liens en haut de page.

Source : README github.com/mathis-tl/moddo-idf.
