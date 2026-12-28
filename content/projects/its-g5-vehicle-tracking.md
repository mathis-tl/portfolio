---
title: Suivi de véhicules ITS-G5
slug: its-g5-vehicle-tracking
icon: car
description: "Suivi temps réel de véhicules V2V sur une carte interactive."
tags: ["Python", "MQTT", "Flask"]
githubUrl: https://github.com/mathis-tl/its-g5-vehicle-tracking
highlight: "temps réel"
image: ../../src/assets/projects/its-g5.webp
imageAlt: "Carte d'un quartier de Turin avec les trajectoires colorées de plusieurs véhicules"
imageCredit: "© les contributeurs d'OpenStreetMap"
video: /media/its-g5.mp4
featured: true
order: 7
---

Visualisation des trajectoires de véhicules à partir de messages CAM (Cooperative Awareness Message) extraits d'une capture PCAP. Un producteur Python publie ces messages en MQTT. Un consommateur Flask les affiche sur une carte.

Source : README github.com/mathis-tl/mathis-tl et README github.com/mathis-tl/its-g5-vehicle-tracking.
