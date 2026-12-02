# Vue d'ensemble - IG Agenda Mon espace santé v0.1.0

## Vue d'ensemble

 
There is no translation page available for the current page, so it has been rendered in the default language 

**Contenu technique**: description des ressources FHIR profilées et des nomenclatures associées.

### Ressources FHIR profilées

Les éléments, cardinalités et types de chaque ressource sont décrits dans les profils (voir les [ressources de conformité](artifacts.md)) :

| | |
| :--- | :--- |
| `Appointment` | [MES-FrAppointment](StructureDefinition-mes-appointment.md) |
| `Practitioner` | [MES-FrPractitioner](StructureDefinition-mes-practitioner.md) |
| `HealthcareService` | [MES-FrHealthcareService](StructureDefinition-mes-healthcare-service.md) |
| `Organization` | [MES-FrOrganization](StructureDefinition-mes-organization.md) |
| `Location` | [MES-FrLocation](StructureDefinition-mes-location.md) |

Les nomenclatures `Appointment.status` et mode de consultation sont portées par les ValueSets [MESAppointmentStatusVS](ValueSet-mes-appointment-status.md) et [MESModeConsultationVS](ValueSet-mes-mode-consultation.md).

### Nomenclatures associées

* **`Appointment.status`** : l'utilisation de la nomenclature standard AppointmentStatus (URL canonique du CodeSystem : `http://hl7.org/fhir/appointmentstatus`) est attendue. Cependant MES ne gère que 5 de ces valeurs : 
* `booked` : rendez-vous futur pris et confirmé ;
* `fulfilled` : rendez-vous passé honoré ;
* `noshow` : rendez-vous passé non honoré ;
* `cancelled` : rendez-vous annulé ;
* `entered-in-error` : rendez-vous pris par erreur.
 
* **`Appointment.serviceType`** (champ multivalué) : ce champ contient deux occurrences distinctes : 
* **le motif du rendez-vous** : MES est en mesure de traiter les types de service transmis sous la forme d'une donnée structurée au sein de l'élément `coding`, ou sous la forme d'un texte libre au niveau de l'élément `text` ;
* **le mode de consultation** : l'utilisation de la nomenclature standard ActEncounterCode (URL canonique du CodeSystem : `http://terminology.hl7.org/CodeSystem/v3-ActCode`) est attendue. Cette nomenclature contient différentes notions ; cependant MES gère les 3 types de créneaux ci-dessous. Un créneau peut porter une combinaison de ces valeurs : 
* `AMB` : consultation au cabinet ;
* `HH` : consultation à domicile ;
* `VR` : téléconsultation.
 
 
* **`Appointment.specialty`** : spécialités ou compétences particulières du praticien mises en pratique lors du rendez-vous. Dans le cadre du profil ENS-FrAppointment, l'élément `specialty` est lié à la nomenclature des spécialités ordinales des NOS. MES est cependant en mesure de traiter d'autres compétences ou spécialités transmises sous la forme d'une donnée structurée au sein de l'élément `coding`, ou sous la forme d'un texte libre au niveau de l'élément `text`.
* **`Practitioner.identifier.type`** : type d'identifiant du professionnel. L'utilisation du code `IDNPS` est requise (URL canonique du CodeSystem : `http://interopsante.org/fhir/CodeSystem/fr-v2-0203`).
* **`Organization.identifier.type`** : type d'identifiant de l'établissement de santé. L'utilisation du code `IDNST` est requise (URL canonique du CodeSystem : `http://interopsante.org/CodeSystem/fr-v2-0203`).
* **`Organization.type:organizationType`** : type de l'établissement de santé. L'utilisation de la nomenclature standard (URL canonique du CodeSystem : `http://interopsante.org/fhir/CodeSystem/fr-v2-3307`) est attendue.
* **`Location.telecom.system`** : type du mode de contact. L'utilisation de la nomenclature standard ContactPointSystem (URL canonique du CodeSystem : `http://hl7.org/fhir/contact-point-system`) est attendue.
* **`Location.identifier.type`** : non utilisé par MES à ce jour.

