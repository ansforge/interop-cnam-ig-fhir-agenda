# Accueil - IG Agenda Mon espace santé v0.1.0

## Accueil

 
There is no translation page available for the current page, so it has been rendered in the default language 

 **Brief description of this Implementation Guide**
 FHIR Implementation Guide for the agenda in Mon espace santé (CNAM). 

> Cet Implementation Guide n'est pas la version courante, il s'agit de la version en intégration continue soumise à des changements fréquents uniquement destinée à suivre les travaux en cours. La version courante sera accessible via l'URL canonique suite à la première release : https://fhir.monespacesante.fr/ref/agenda

### Introduction

Mon espace santé (MES) propose à chaque usager un agenda de santé. Ce guide d'implémentation décrit l'API Agenda de Mon espace santé, qui permet aux services numériques référencés (SNR) d'alimenter l'agenda MES d'un usager avec ses rendez-vous de santé, de les modifier (annulation, changement de date) et de les consulter, afin de proposer à l'usager une vue à jour de ses rendez-vous.

L'API s'appuie sur le volet **Gestion d'agendas partagés** du CI-SIS publié par l'Agence du Numérique en Santé (ANS) et sur l'API REST FHIR (ressources `Appointment`, `Practitioner`, `HealthcareService`, `Organization` et `Location`). Il reprend le contenu du document « Spécification de l'API Agenda de Mon Espace Santé » version 1.3.3 du 21/07/2023.

Les principales sections de l'IG sont :

* le Volume 1 – Étude fonctionnelle : contexte, objectif, description des flux et ressources exploitées ;
* le Volume 2 – Détail des transactions : ressources FHIR profilées, nomenclatures, flux d'alimentation (création et mise à jour de rendez-vous) et flux de consommation (recherche de rendez-vous) ;
* le Volume 3 – Annexes : sécurité, téléchargements et usage ;
* un onglet « Ressources de conformité » (profils, ValueSets et exemples).

### Périmètre du projet

Le périmètre couvre les interactions entre un SNR et l'agenda MES :

* alimentation : création d'un rendez-vous (`create`, flux 6a du CI-SIS) ;
* mise à jour d'un rendez-vous (`conditional update`, flux 6b) ;
* recherche des rendez-vous d'un usager (`search`, flux 3b et 4b).

Les rendez-vous passés ne sont pas affichés à ce jour dans l'IHM de MES. L'appariement, l'authentification et le passage d'identité sont communs à toutes les APIs MES et décrits dans les autres spécifications Mon espace santé.

### Auteurs et contributeurs (optionnel)

| | | | |
| :--- | :--- | :--- | :--- |
| **Primary Editor** | Prenom Nom | Agence du Numérique en Santé | prenom.nom@address.email |

### Dépendances




### Propriété intellectuelle

This publication includes IP covered under the following statements.

* This material derives from the HL7 Terminology (THO). THO is copyright ©1989+ Health Level Seven International and is made available under the CC0 designation. For more licensing information see: [https://terminology.hl7.org/license.html](https://terminology.hl7.org/license.html)

* [ActCode](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html): [Appointment/ExempleMESAppointmentPraticien](Appointment-ExempleMESAppointmentPraticien.md), [Bundle/7ba6f061-8f93-46ca-a57e-5839ae9f4b0d](Bundle-7ba6f061-8f93-46ca-a57e-5839ae9f4b0d.md), [MESFrAppointment](StructureDefinition-mes-appointment.md) and [MESModeConsultationVS](ValueSet-mes-mode-consultation.md)


