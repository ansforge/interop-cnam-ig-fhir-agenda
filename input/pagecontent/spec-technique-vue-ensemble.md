<div style="background-color: #f0f0f0; border-left: 4px solid #666; padding: 10px 15px; margin-bottom: 15px;">
<b>Contenu technique</b> : description des ressources FHIR profilées et des nomenclatures associées.
</div>

### Description des ressources FHIR profilées

Ces tableaux sont repris du document source et formalisés dans les profils : [MES-FrAppointment](StructureDefinition-mes-appointment.html), [MES-FrPractitioner](StructureDefinition-mes-practitioner.html), [MES-FrHealthcareService](StructureDefinition-mes-healthcare-service.html), [MES-FrOrganization](StructureDefinition-mes-organization.html) et [MES-FrLocation](StructureDefinition-mes-location.html). Les nomenclatures `Appointment.status` et mode de consultation sont portées par les ValueSets [MESAppointmentStatusVS](ValueSet-mes-appointment-status.html) et [MESModeConsultationVS](ValueSet-mes-mode-consultation.html).

Les tableaux ci-dessous décrivent les éléments des ressources utilisées par l'API Agenda. La colonne « Niveau » indique la profondeur de l'élément dans la ressource.

#### Appointment

| Niveau | Élément | Card. | Type | Description |
|---|---|---|---|---|
| 0 | `Appointment` | | | |
| 1 | `meta` | 0..1 | Meta | Métadonnées de la ressource |
| 2 | `meta.profile` | 1..* | Canonical | `https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment` |
| 1 | `contained` | 2..3 | Ressource | Contient : <br>• la ressource `Location` apportant des précisions quant au lieu et aux contacts du rendez-vous ;<br>• la ressource `Practitioner` si le rendez-vous a été pris auprès d'un professionnel de santé ;<br>• le couple `HealthcareService` / `Organization` dans le cas où le rendez-vous est pris auprès d'un établissement de santé |
| 1 | `identifier` | 1..* | Identifier | |
| 2 | `identifier.value` | 1..1 | String | ID du rendez-vous (ID local du rendez-vous) |
| 2 | `identifier.system` | 1..1 | Uri | OID du système tiers |
| 1 | `status` | 1..1 | Code | Statut du rendez-vous (<http://hl7.org/fhir/appointmentstatus>) |
| 1 | `serviceType` | 0..2 | CodeableConcept | Motif du rendez-vous et mode de consultation |
| 1 | `serviceType:motif-rdv` | 0..1 | CodeableConcept | Motif du rendez-vous |
| 2 | `coding` | 0..1 | Coding | |
| 3 | `coding.system` | 0..1 | Uri | |
| 3 | `coding.code` | 0..1 | code | Code du motif du rendez-vous |
| 3 | `coding.display` | 0..1 | String | Libellé du motif de rendez-vous |
| 2 | `text` | 0..1 | string | |
| 1 | `serviceType:mode-consultation` | 0..1 | CodeableConcept | Mode de consultation |
| 2 | `coding` | 0..1 | Coding | |
| 3 | `coding.system` | 0..1 | Uri | URI du CodeSystem (voir [nomenclatures](#nomenclatures-associées)) |
| 3 | `coding.code` | 0..1 | code | Code du mode de consultation (voir codes autorisés ci-dessous) |
| 3 | `coding.display` | 0..1 | String | Libellé du mode de consultation |
| 2 | `text` | 0..1 | string | |
| 1 | `specialty` | 0..1 | CodeableConcept | Spécialité requise lors du rendez-vous |
| 2 | `coding` | 0..1 | Coding | |
| 3 | `coding.system` | 0..1 | Uri | URI du CodeSystem (voir [nomenclatures](#nomenclatures-associées)) |
| 3 | `coding.code` | 0..1 | code | Code spécialité du praticien |
| 3 | `coding.display` | 0..1 | String | Libellé de spécialité du praticien |
| 2 | `text` | 0..1 | string | Spécialité requise lors du rendez-vous |
| 1 | `description` | 0..1 | String | Description du rendez-vous |
| 1 | `start` | 1..1 | Instant | Date et heure du début du rendez-vous |
| 1 | `end` | 0..1 | Instant | Date et heure de fin du rendez-vous |
| 1 | `minutesDuration` | 0..1 | positiveInt | Durée du rendez-vous (en minutes) |
| 1 | `created` | 0..1 | DateTime | Date de prise du rendez-vous |
| 1 | `comment` | 0..1 | String | Commentaire, informations supplémentaires (le document source précise : « potentiellement à supprimer du doc car serait illisible en écriture et lecture ») |
| 1 | `patientInstruction` | 0..1 | String | Instructions préalables au rendez-vous à destination du patient |
| 1 | `participant` | 2..3 | BackboneElement | |
| 2 | `participant.actor` | 1..1 | Reference (by fragmented URL) | Référence soit à la ressource `Practitioner`, soit à `HealthcareService` |
| 2 | `participant.actor` | 1..1 | Reference (by identifier) | Référence à l'identifiant patient (idpe du patient) |
| 2 | `participant.actor` | 0..1 | Reference (by fragmented URL) | Référence à la ressource `Location` |

#### Practitioner

| Niveau | Élément | Card. | Type | Description |
|---|---|---|---|---|
| 0 | `Practitioner` | | | |
| 1 | `meta` | 0..1 | Meta | Métadonnées de la ressource |
| 2 | `meta.profile` | 1..* | Canonical | |
| 1 | `identifier` | 1..* | Identifier | |
| 2 | `identifier.type` | 1..1 | CodeableConcept | Type d'identifiant du praticien |
| 3 | `coding` | 1..1 | Coding | |
| 4 | `coding.system` | 1..1 | Uri | Référentiel des types de PS. Valeur obligatoire : `http://interopsante.org/fhir/CodeSystem/fr-v2-0203` |
| 4 | `coding.code` | 1..1 | code | Code du type d'identifiant du praticien. Valeur obligatoire : `IDNPS` |
| 2 | `identifier.system` | 1..1 | Uri | OID de l'autorité d'affectation des identifiants. Valeur obligatoire : `urn:oid:1.2.250.1.71.4.2.1` |
| 2 | `identifier.value` | 1..1 | String | Identifiant national de santé du professionnel (n° RPPS, ADELI, … avec préfixe). Cf. annexe transverse « Source des données métier pour les professionnels et les structures » |
| 1 | `name` | 1..1 | HumanName | |
| 2 | `name.text` | 1..1 | String | Nom complet du praticien |
| 2 | `name.family` | 0..1 | String | Nom de famille du praticien |
| 2 | `name.given` | 0..1 | String | Prénom du praticien |
| 2 | `name.prefix` | 0..1 | String | Civilité du praticien (Dr, …) |
| 2 | `name.suffix` | 0..1 | String | Titre du praticien |

#### HealthcareService

| Niveau | Élément | Card. | Type | Description |
|---|---|---|---|---|
| 0 | `HealthcareService` | | | |
| 1 | `meta` | 0..1 | Meta | Métadonnées de la ressource |
| 2 | `meta.profile` | 1..* | Canonical | |
| 1 | `providedBy` | 0..1 | Reference | Référence à la ressource `Organization` |
| 1 | `name` | 1..1 | String | Nom du service de soins |
| 1 | `comment` | 0..1 | String | Détails additionnels sur le service de soins (« description » dans le document source ; en FHIR R4 cet élément s'appelle `comment`) |

#### Organization

| Niveau | Élément | Card. | Type | Description |
|---|---|---|---|---|
| 0 | `Organization` | | | |
| 1 | `meta` | 0..1 | Meta | Métadonnées de la ressource |
| 2 | `meta.profile` | 1..* | Canonical | |
| 1 | `identifier` | 1..* | Identifier | |
| 2 | `identifier.type` | 1..1 | CodeableConcept | Description des ID de l'établissement |
| 3 | `coding` | 1..1 | Coding | |
| 4 | `coding.system` | 1..1 | Uri | Référentiel des types de PS. Valeur obligatoire : `http://interopsante.org/fhir/CodeSystem/fr-v2-0203` |
| 4 | `coding.code` | 1..1 | code | Code du type d'identifiant de structure. Valeur obligatoire : `IDNST` |
| 2 | `identifier.system` | 1..1 | Uri | Référentiel de l'ID national de structure. Valeur obligatoire : `urn:oid:1.2.250.1.71.4.2.2` |
| 2 | `identifier.value` | 1..1 | String | Identifiant national de structure (n° FINESS, SIRET, … avec préfixe). Cf. annexe transverse « Source des données métier pour les professionnels et les structures » |
| 1 | `type` | 0..1 | CodeableConcept | |
| 2 | `coding` | 0..1 | Coding | |
| 3 | `coding.system` | 0..1 | Uri | URL canonique du CodeSystem du type de l'établissement |
| 3 | `coding.code` | 0..1 | Code | Code du type de l'établissement |
| 3 | `coding.display` | 0..1 | String | Libellé du type de l'établissement |
| 2 | `text` | 0..1 | String | Informations complémentaires à propos du type de l'établissement |
| 1 | `name` | 1..1 | String | Nom de l'établissement de santé |

#### Location

La ressource `Location` est optionnelle (0..1) dans `Appointment.contained`.

| Niveau | Élément | Card. | Type | Description |
|---|---|---|---|---|
| 0 | `Location` | 0..1 | | |
| 1 | `meta` | 0..1 | Meta | Métadonnées de la ressource |
| 2 | `meta.profile` | 1..* | Canonical | |
| 1 | `identifier` | 1..* | Identifier | |
| 2 | `identifier.system` | 1..1 | Uri | Système de la Location |
| 2 | `identifier.value` | 1..1 | String | ID unique de la Location |
| 1 | `name` | 0..1 | String | Libellé de l'adresse |
| 1 | `description` | 0..1 | String | Détails additionnels sur l'adresse |
| 1 | `address` | 1..1 | Address | |
| 2 | `address.type` | 0..1 | Code | Type d'adresse (postale, physique, …) |
| 2 | `address.text` | 0..1 | String | Présentation de l'adresse ou complément |
| 2 | `address.line` | 1..1 | String | Numéro de rue et libellé de la rue |
| 2 | `address.city` | 1..1 | String | Libellé de la ville |
| 2 | `address.postalCode` | 1..1 | String | Code postal |
| 2 | `address.country` | 0..1 | String | Pays |
| 1 | `telecom` | 0..* | ContactPoint | |
| 2 | `telecom.system` | 0..1 | Code | Mode de contact |
| 2 | `telecom.value` | 0..1 | String | Adresse mail, numéro de téléphone, … de contact |

### Nomenclatures associées

* **`Appointment.status`** : l'utilisation de la nomenclature standard AppointmentStatus (URL canonique du CodeSystem : `http://hl7.org/fhir/appointmentstatus`) est attendue. Cependant MES ne gère que 5 de ces valeurs :
  * `booked` : rendez-vous futur pris et confirmé ;
  * `fulfilled` : rendez-vous passé honoré ;
  * `noshow` : rendez-vous passé non honoré ;
  * `cancelled` : rendez-vous annulé ;
  * `entered-in-error` : rendez-vous pris par erreur.
* **`Appointment.serviceType`** (champ multivalué) : ce champ contient deux occurrences distinctes :
  * *le motif du rendez-vous* : MES est en mesure de traiter les types de service transmis sous la forme d'une donnée structurée au sein de l'élément `coding`, ou sous la forme d'un texte libre au niveau de l'élément `text` ;
  * *le mode de consultation* : l'utilisation de la nomenclature standard ActEncounterCode (URL canonique du CodeSystem : `http://terminology.hl7.org/CodeSystem/v3-ActCode`) est attendue. Cette nomenclature contient différentes notions ; cependant MES gère les 3 types de créneaux ci-dessous. Un créneau peut porter une combinaison de ces valeurs :
    * `AMB` : consultation au cabinet ;
    * `HH` : consultation à domicile ;
    * `VR` : téléconsultation.
* **`Appointment.specialty`** : spécialités ou compétences particulières du praticien mises en pratique lors du rendez-vous. Dans le cadre du profil ENS-FrAppointment, l'élément `specialty` est lié à la nomenclature des spécialités ordinales des NOS. MES est cependant en mesure de traiter d'autres compétences ou spécialités transmises sous la forme d'une donnée structurée au sein de l'élément `coding`, ou sous la forme d'un texte libre au niveau de l'élément `text`.
* **`Practitioner.identifier.type`** : type d'identifiant du professionnel. L'utilisation du code `IDNPS` est requise (URL canonique du CodeSystem : `http://interopsante.org/fhir/CodeSystem/fr-v2-0203`).
* **`Organization.identifier.type`** : type d'identifiant de l'établissement de santé. L'utilisation du code `IDNST` est requise (URL canonique du CodeSystem : `http://interopsante.org/CodeSystem/fr-v2-0203`).
* **`Organization.type:organizationType`** : type de l'établissement de santé. L'utilisation de la nomenclature standard (URL canonique du CodeSystem : `http://interopsante.org/fhir/CodeSystem/fr-v2-3307`) est attendue.
* **`Location.telecom.system`** : type du mode de contact. L'utilisation de la nomenclature standard ContactPointSystem (URL canonique du CodeSystem : `http://hl7.org/fhir/contact-point-system`) est attendue.
* **`Location.identifier.type`** : non utilisé par MES à ce jour.
