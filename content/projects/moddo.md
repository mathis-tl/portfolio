---
title: Moddo
slug: moddo
icon: screen
description: "Agent IA qui répond aux voyageurs du RER B avec les données en direct et transforme les questions répétées en code. Projet personnel, non officiel."
tags: ["Python", "FastAPI", "LangGraph", "Google Cloud Run", "Terraform"]
githubUrl: https://github.com/mathis-tl/moddo-idf
liveDemoUrl: https://moddo-eight.vercel.app/agent.html
image: ../../src/assets/projects/moddo.webp
imageAlt: "Page de questions de Moddo : à « Ça circule de Massy à Châtelet ? », une routine répond sans IA que le trafic est interrompu en partie"
video: /media/moddo.mp4
highlight: "en code"
featured: true
order: 0
---

## Poser une vraie question

Une page en ligne prend une question sur le RER B et répond avec les données du moment d'Île-de-France Mobilités (PRIM) : messages de trafic et passages en temps réel. Elle montre qui a répondu, une routine sans IA ou le modèle, et les étapes suivies.

- [Poser une question à l'agent](https://moddo-eight.vercel.app/agent.html)
- [Voir le site du projet](https://moddo-eight.vercel.app), sur des pannes passées, rejouées
- [Voir la vidéo de démonstration](https://moddo-eight.vercel.app/demo.mp4) (1 min, sans son, tournée avant l'agent en direct)

## Des questions répétées au code

Quand l'agent refait les mêmes actions, du code peut répondre à sa place : une routine, sans IA. En ligne, ces réponses viennent surtout de tournures écrites à l'avance.

## Répondre vite

- Réponses écrites sans IA pour les tournures courantes.
- État du trafic lu par le code avant l'appel au modèle.
- Réflexion cachée du modèle coupée.
- Réponse du modèle relue par le code.

## Mesurer avant de changer

Une batterie de tests hors ligne mesure la vitesse et la justesse avant chaque changement : données PRIM enregistrées, 18 questions, 4 situations de trafic. Elle ne mesure pas le service sur Google Cloud.

- Temps de réponse médian : passé de 18,2 s à 1,4 s. 9 réponses sur 10 arrivent en 4 s environ.
- Appels au modèle par question : de 1,95 à 0,63.
- Réponses avec une faute de fait : 7 sur 216, selon un correcteur automatique, fausses alertes exclues.

Sur les journées rejouées, avant ces changements (26/12/2026) : 96 réponses justes sur les faits sur 109.

## Durée des pannes

Un modèle entraîné sur les incidents passés, comparé à une méthode simple. Erreur médiane sur tout le réseau :

- au premier signalement : 15,2 min, contre 17,5 min pour la méthode simple ;
- en cours de panne : 24,6 min, contre 34,5 min.

## Mise en ligne

Le service (Python, FastAPI, Docker) tourne sur Google Cloud Run, avec une limite de questions par visiteur et par jour. L'infrastructure est décrite en Terraform (Firestore, Secret Manager) et GitHub Actions met en ligne sans clé Google stockée. La page de questions, en JavaScript sans framework, est sur Vercel.

## Les limites

- L'agent se trompe encore, parfois en se contredisant.
- Toutes les réponses ne sont pas rapides : la plus lente de la batterie a pris 31 s.
- Sur le RER B, rien ne prouve que le modèle de durée fasse mieux, et l'agent ne l'utilise pas.

Projet personnel, non officiel : aucun lien avec la RATP, la SNCF ou Île-de-France Mobilités.

## Les outils

Python, FastAPI, LangGraph, Langfuse (traces des rejeux, pas du service en ligne), scikit-learn, LightGBM, MLflow, Docker, Google Cloud Run, Firestore, Secret Manager, Terraform, GitHub Actions, JavaScript, Vercel. Modèle gratuit via Free AI.

## Le code

[Dépôt GitHub mathis-tl/moddo-idf](https://github.com/mathis-tl/moddo-idf)

Source : README github.com/mathis-tl/moddo-idf et mesures de la batterie hors ligne.
