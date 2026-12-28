---
title: RER B en direct
slug: rerb-live
icon: compass
description: "Carte 3D en ligne qui place les trains du RER B sur leur tracé à partir des horaires temps réel d'Île-de-France Mobilités. La position est estimée, pas mesurée."
tags: ["Python", "deck.gl", "Vercel", "Upstash Redis", "API PRIM"]
githubUrl: https://github.com/mathis-tl/rerb-live
liveDemoUrl: https://rerb-live.vercel.app
image: ../../src/assets/projects/rerb-live.webp
imageAlt: "Carte 3D du RER B : une rame sur la voie au milieu des bâtiments, avec le panneau d'accueil"
imageCredit: "© les contributeurs d'OpenStreetMap, BD TOPO de l'IGN"
highlight: "temps réel"
video: /media/rerb-live.mp4
featured: true
order: 3
---

## Le problème

Où est le RER B que j'attends ? La carte répond en 3D, à partir des horaires temps réel d'Île-de-France Mobilités (PRIM).

## Ce que j'ai fait

- Une carte 3D avec les rames sur le tracé de la ligne et leur état : à quai, en route, terminé, données anciennes ou position inconnue.
- La recherche d'une gare et de ses prochains trains, le suivi d'un train et le filtre par direction.
- L'estimation de la position en Python, avec la seule bibliothèque standard : relevé PRIM toutes les 60 s, lissage des heures pour éviter les sauts, puis interpolation entre deux gares.
- Trois fonctions Vercel qui partagent leur état dans Upstash Redis : jamais plus d'un appel PRIM par minute, même avec plusieurs copies.
- Des garde-fous sur le quota de 1 500 requêtes par jour : plafond de 1 300 appels, pause la nuit et blocage temporaire après une erreur 429, 401 ou 403.

## Le résultat

La carte est en ligne. Le dépôt compte environ 700 tests, qui tournent sans réseau ni clé.

## Les limites

La position est estimée, pas mesurée. PRIM ne publie pas de GPS pour le RER B, seulement les heures de passage prévues et révisées à chaque gare. L'erreur dépend de la précision de ces heures. Un train dont la position n'est pas fiable est signalé comme tel.

## Les outils

Python, deck.gl, fonctions Vercel, Upstash Redis. Données : PRIM, OpenStreetMap et BD TOPO de l'IGN.

## Le code

Dépôt GitHub et carte en ligne : liens en haut de page.

Source : README github.com/mathis-tl/rerb-live.
