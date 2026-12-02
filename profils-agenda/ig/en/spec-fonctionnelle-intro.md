# Introduction - IG Agenda Mon espace santé v0.1.0

## Introduction

 
There is no translation page available for the current page, so it has been rendered in the default language 

**Contenu métier**: cette section s'adresse aux professionnels de santé et aux chefs de projet métier.

### Introduction à la documentation technique d'interopérabilité avec Mon espace santé

La documentation technique de Mon espace santé (MES) ne s'applique qu'aux services ayant ou visant à avoir des échanges de données avec MES.

Avant la lecture du présent guide, il est conseillé de se référer au **Document chapeau des APIs Mon espace santé**, qui fonctionne comme un guide d'introduction à l'interopérabilité Mon espace santé et à la documentation correspondante. Ce document est disponible sur le portail de référencement : [Référencement éditeurs (monespacesante.fr)](https://editeurs.monespacesante.fr/).

Le document chapeau comprend :

* la liste des spécifications détaillant les échanges avec Mon espace santé ;
* une présentation des tests d'interopérabilité requis pour compléter le référencement avec échange de données ;
* un glossaire des spécifications techniques ;
* une présentation du format des profils FHIR Mon espace santé et les liens pour les trouver ;
* un ensemble de bonnes pratiques pour préparer son interopérabilité à Mon espace santé.

### Objectif du document

Les interactions entre les partenaires et Mon espace santé s'organisent en trois phases préliminaires aux échanges :

* une phase administrative de référencement et de contractualisation, couverte par le guide de référencement et le contrat de référencement ;
* une phase de **setup** technique (connectivité, partage de secrets, certificats, etc.) couverte par la spécification sur la configuration technique des échanges ;
* l'appariement initial, pour un patient donné, entre le Service numérique référencé (SNR) et Mon espace santé, avec son consentement à l'échange de données avec le partenaire, décrit dans la spécification « API appariement » (à venir, non publiée lors de la concertation).

Ce guide a pour but la compréhension des modalités d'interaction entre un SNR et l'API Agenda. Il comprend la partie authentification et passage d'identité, commune à toutes les APIs, l'API d'appariement et enfin l'API Agenda, qui permet d'écrire et/ou de lire des données de rendez-vous.

### Documents référencés

| | |
| :--- | :--- |
| Volet Gestion d'agendas partagés – CI-SIS Spécifications Techniques | V2 |
| Volet Gestion d'agendas partagés – CI-SIS Spécifications Fonctionnelles | V2.0 |
| Annexe Transverse – Source des données métier pour les professionnels et les structures | V1.5 |

L'historique des versions du document source est disponible dans la page [Historique des versions](change-log.md).

