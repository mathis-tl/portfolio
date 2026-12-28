---
title: PKI orientée services
slug: pki-soa-hsm
icon: key
description: "PKI avec Root CA, CA intermédiaire, CRL et OCSP, et un HSM simulé."
tags: ["Python", "Flask", "Docker"]
githubUrl: https://github.com/mathis-tl/pki-soa-hsm
highlight: "HSM simulé"
image: ../../src/assets/projects/pki.webp
imageAlt: "Terminal : un certificat valide est révoqué, puis OCSP et la CRL le donnent révoqué"
video: /media/pki.mp4
featured: true
order: 6
---

PKI distribuée : HSM simulé, autorité racine, autorité intermédiaire, liste de révocation (CRL) et répondeur OCSP. Les services exposent des API REST et tournent dans des conteneurs Docker. Les clés privées restent dans le HSM simulé.

Source : README github.com/mathis-tl/mathis-tl et README github.com/mathis-tl/pki-soa-hsm.
