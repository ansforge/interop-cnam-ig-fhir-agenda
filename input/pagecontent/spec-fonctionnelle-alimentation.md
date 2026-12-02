<div style="background-color: #e8f4f8; border-left: 4px solid #0077be; padding: 10px 15px; margin-bottom: 15px;">
<b>Contenu métier</b> : cette section décrit les flux de l'API Agenda et les ressources exploitées, sans entrer dans le détail technique des transactions (voir le Volume 2).
</div>

### Description des flux agenda

L'objectif de l'API Agenda est de permettre aux systèmes numériques interfacés avec Mon espace santé (MES) de consulter l'agenda MES d'un utilisateur ou d'écrire dans celui-ci, afin de proposer à l'utilisateur une vue à jour de ses rendez-vous de santé.

Les flux décrits permettent :

* l'alimentation de l'agenda MES avec des rendez-vous pris via des SNR (services numériques référencés) ;
* la modification des rendez-vous (par exemple : annulation, modification de date) ;
* la consultation des rendez-vous de l'agenda MES (créés par des services tiers ou saisis manuellement via l'IHM de MES).

Les spécifications de l'API Agenda de MES se basent sur le volet *Gestion d'agendas partagés* publié par l'Agence du Numérique en Santé (ANS) (voir les documents référencés dans l'[introduction](spec-fonctionnelle-intro.html)).

Comme pour toute API métier de MES, le succès d'un appel à l'API dépend du succès de l'appariement, tel qu'il est décrit dans les documents *Spec Appariement* et *Spec Sécurisation*.

| Flux | Interaction FHIR | Flux du volet CI-SIS | Détail |
|---|---|---|---|
| Alimentation de rendez-vous | `create` (HTTP POST) sur `Appointment` | 6a – création de rendez-vous | [Flux d'alimentation](spec-technique-flux-alimentation.html) |
| Mise à jour de rendez-vous | `conditional update` (HTTP PUT) sur `Appointment` | 6b – mise à jour de rendez-vous | [Flux d'alimentation](spec-technique-flux-alimentation.html) |
| Recherche de rendez-vous | `search` (HTTP GET) sur `Appointment` | 3b et 4b – recherche de rendez-vous | [Flux de consommation](spec-technique-flux-consommation.html) |

### Ressources exploitées

Le schéma ci-dessous présente les ressources utilisées par l'API Agenda MES : `Appointment`, `Practitioner`, `HealthcareService`, `Organization` et `Location`.

<div class="figure">
  <img src="vue-ensemble-ressources.png" alt="Vue d'ensemble des ressources exploitées par le volet d'agenda partagé de MES" style="width:80%;">
  <p class="caption">Illustration 1 – Vue d'ensemble des ressources exploitées par le volet d'agenda partagé de MES</p>
</div>

Légende :

* rouge : objets d'agenda exploités par l'interface ;
* bleu : ressources d'agenda exploitées par l'interface.

#### Appointment (profil MES-FrAppointment)

Cette ressource porte les informations relatives à un rendez-vous planifié, passé ou futur. Ces rendez-vous peuvent être de natures diverses : par exemple un acte de chirurgie programmé, un acte de suivi pour une visite clinique, etc. Le rendez-vous peut avoir lieu physiquement ou par téléconsultation.

À ce jour, les rendez-vous passés ne sont pas affichés sur l'IHM.

#### Practitioner (profil MES-FrPractitioner)

Cette ressource porte les informations relatives au professionnel auprès duquel le rendez-vous a été pris. Le terme de professionnel représente ici toutes les personnes engagées dans le processus de soins. En particulier, cette ressource est utilisée pour l'attribution d'activités à ces personnes.

Dans le cadre des échanges avec MES, il est souhaité que la ressource `Practitioner` associée à la ressource `Appointment` (`Appointment.participant.actor`) soit contenue (`Appointment.contained`) dans cette ressource lorsque le rendez-vous a été pris auprès d'un professionnel de santé.

#### HealthcareService (profil MES-FrHealthcareService) et Organization (profil MES-FrOrganization)

Ces ressources permettent d'exposer les attributs relatifs à un service de soins auprès duquel le rendez-vous a été pris, ainsi qu'à l'établissement de santé auquel est rattaché ce service. Le terme d'établissement de santé représente une organisation ou un groupement d'organisations engagés dans le processus de soins. La référence `HealthcareService.providedBy` permet de faire le lien entre ces deux ressources.

Dans le cadre des échanges MES, il est souhaité que la ressource `HealthcareService` associée à la ressource `Appointment` (`Appointment.participant.actor`), ainsi que la ressource `Organization`, soient contenues dans la ressource `Appointment` (`Appointment.contained`) lorsque le rendez-vous a été pris auprès d'un établissement de santé.

#### Location (profil MES-FrLocation)

Cette ressource représente le lieu du rendez-vous (par exemple : l'adresse du cabinet dentaire) ainsi que les informations de contact relatives à ce lieu. Dans le cadre des échanges MES, il est souhaité que la ressource `Location` associée à la ressource `Appointment` soit contenue dans `Appointment` (`Appointment.contained`).

Cette ressource ne sera disponible que dans un second temps.
