<div style="background-color: #e8f4f8; border-left: 4px solid #0077be; padding: 10px 15px; margin-bottom: 15px;">
<b>Contenu métier</b> : cette section s'adresse aux professionnels de santé et aux chefs de projet métier.
</div>

### Introduction à la documentation technique d'interopérabilité avec Mon espace santé

La documentation technique de Mon espace santé (MES) ne s'applique qu'aux services ayant ou visant à avoir des échanges de données avec MES.

Avant la lecture du présent guide, il est conseillé de se référer au *Document chapeau des APIs Mon espace santé*, qui fonctionne comme un guide d'introduction à l'interopérabilité Mon espace santé et à la documentation correspondante. Ce document est disponible sur le portail de référencement : [Référencement éditeurs (monespacesante.fr)](https://editeurs.monespacesante.fr/).

Le document chapeau comprend :

* la liste des spécifications détaillant les échanges avec Mon espace santé ;
* une présentation des tests d'interopérabilité requis pour compléter le référencement avec échange de données ;
* un glossaire des spécifications techniques ;
* une présentation du format des profils FHIR Mon espace santé et les liens pour les trouver ;
* un ensemble de bonnes pratiques pour préparer son interopérabilité à Mon espace santé.

### Objectif du document

Les interactions entre les partenaires et Mon espace santé s'organisent en trois phases préliminaires aux échanges :

* une phase administrative de référencement et de contractualisation, couverte par le guide de référencement et le contrat de référencement ;
* une phase de *setup* technique (connectivité, partage de secrets, certificats, etc.) couverte par la spécification sur la configuration technique des échanges ;
* l'appariement initial, pour un patient donné, entre le Service numérique référencé (SNR) et Mon espace santé, avec son consentement à l'échange de données avec le partenaire, décrit dans la spécification « API appariement » (à venir, non publiée lors de la concertation).

Ce guide a pour but la compréhension des modalités d'interaction entre un SNR et l'API Agenda. Il comprend la partie authentification et passage d'identité, commune à toutes les APIs, l'API d'appariement et enfin l'API Agenda, qui permet d'écrire et/ou de lire des données de rendez-vous.

### Documents référencés

| Nom | Version |
|---|---|
| Volet Gestion d'agendas partagés – CI-SIS Spécifications Techniques | V2 |
| Volet Gestion d'agendas partagés – CI-SIS Spécifications Fonctionnelles | V2.0 |
| Annexe Transverse – Source des données métier pour les professionnels et les structures | V1.5 |

### Historique du document source

Ce guide reprend le contenu du document « Spécification de l'API Agenda de Mon Espace Santé » (série *Spécifications des APIs de Mon espace santé*), version 1.3.3 du 21/07/2023.

| Version | Date | Modifications |
|---|---|---|
| 1 | 04/10/2021 | Initialisation du document : API agenda (lecture et écriture) |
| 1.1 | 03/11/2021 | Relecture et prise en compte des retours de l'ANS |
| 1.2 | 01/12/2021 | Relecture et prise en compte des retours de l'ANS |
| 1.3 | 28/07/2022 | Modifications de forme et harmonisation avec les autres spécifications Mon espace santé |
| 1.3.1 | 13/04/2023 | Modification des URLs canoniques des ressources FHIR de l'API |
| 1.3.2 | 10/05/2023 | Changement du paramètre de recherche via l'idpe de l'usager, de « patient » à « subject.identifier » |
| 1.3.3 | 21/07/2023 | Modification du `subject.identifier` (ajout de l'Assign.Auth récupéré lors de l'appariement) |
