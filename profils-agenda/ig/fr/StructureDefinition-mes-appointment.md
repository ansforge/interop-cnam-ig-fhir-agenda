# MESFrAppointment - IG Agenda Mon espace santé v0.1.0

## Profil de ressource: MESFrAppointment 

**Utilisations:**

* Exemples pour ce/t/te Profil: [Appointment/ExempleMESAppointmentEtablissement](Appointment-ExempleMESAppointmentEtablissement.md) and [Appointment/ExempleMESAppointmentPraticien](Appointment-ExempleMESAppointmentPraticien.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/cnam.fhir.fr.agenda|current/StructureDefinition/StructureDefinition-mes-appointment.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrAppointment](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrAppointment) 

#### Bindings terminologiques (différentiel)

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrAppointment](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrAppointment) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [FrAppointment](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrAppointment) 

#### Bindings terminologiques (différentiel)

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrAppointment](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrAppointment) 

 

Autres représentations du profil : [CSV](../StructureDefinition-mes-appointment.csv), [Excel](../StructureDefinition-mes-appointment.xlsx), [Schematron](../StructureDefinition-mes-appointment.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mes-appointment",
  "url" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment",
  "version" : "0.1.0",
  "name" : "MESFrAppointment",
  "status" : "draft",
  "date" : "2026-12-02T13:54:29+00:00",
  "publisher" : "Agence du Numérique en Santé (ANS) - 2-10 Rue d'Oradour-sur-Glane, 75015 Paris",
  "contact" : [{
    "name" : "Agence du Numérique en Santé (ANS) - 2-10 Rue d'Oradour-sur-Glane, 75015 Paris",
    "telecom" : [{
      "system" : "url",
      "value" : "https://esante.gouv.fr"
    }]
  }],
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "kind" : "resource",
  "abstract" : false,
  "type" : "Appointment",
  "baseDefinition" : "http://interopsante.org/fhir/StructureDefinition/FrAppointment|1.0.1",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Appointment",
      "path" : "Appointment"
    },
    {
      "id" : "Appointment.meta.profile",
      "path" : "Appointment.meta.profile",
      "min" : 1,
      "max" : "1",
      "fixedCanonical" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment|0.1.0"
    },
    {
      "id" : "Appointment.contained",
      "path" : "Appointment.contained",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "meta.profile"
        }],
        "rules" : "open"
      },
      "min" : 2,
      "max" : "3"
    },
    {
      "id" : "Appointment.contained:sliceLocation",
      "path" : "Appointment.contained",
      "sliceName" : "sliceLocation",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Location",
        "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-location|0.1.0"]
      }]
    },
    {
      "id" : "Appointment.contained:sliceHealthcareService",
      "path" : "Appointment.contained",
      "sliceName" : "sliceHealthcareService",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "HealthcareService",
        "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-healthcare-service|0.1.0"]
      }]
    },
    {
      "id" : "Appointment.contained:sliceOrganization",
      "path" : "Appointment.contained",
      "sliceName" : "sliceOrganization",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Organization",
        "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization|0.1.0"]
      }]
    },
    {
      "id" : "Appointment.contained:slicePractitioner",
      "path" : "Appointment.contained",
      "sliceName" : "slicePractitioner",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Practitioner",
        "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner|0.1.0"]
      }]
    },
    {
      "id" : "Appointment.identifier",
      "path" : "Appointment.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "id"
        }],
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "Appointment.identifier.system",
      "path" : "Appointment.identifier.system",
      "min" : 1
    },
    {
      "id" : "Appointment.identifier.value",
      "path" : "Appointment.identifier.value",
      "min" : 1
    },
    {
      "id" : "Appointment.identifier:identifierLocal",
      "path" : "Appointment.identifier",
      "sliceName" : "identifierLocal",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Appointment.identifier:identifierLocal.id",
      "path" : "Appointment.identifier.id",
      "min" : 1,
      "fixedString" : "identifierLocal"
    },
    {
      "id" : "Appointment.status",
      "path" : "Appointment.status",
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://fhir.monespacesante.fr/ref/agenda/ValueSet/mes-appointment-status|0.1.0"
      }
    },
    {
      "id" : "Appointment.serviceType",
      "path" : "Appointment.serviceType",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "coding.system"
        }],
        "rules" : "open"
      },
      "max" : "2"
    },
    {
      "id" : "Appointment.serviceType:motif-rdv",
      "path" : "Appointment.serviceType",
      "sliceName" : "motif-rdv",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Appointment.serviceType:motif-rdv.coding",
      "path" : "Appointment.serviceType.coding",
      "max" : "1"
    },
    {
      "id" : "Appointment.serviceType:mode-consultation",
      "path" : "Appointment.serviceType",
      "sliceName" : "mode-consultation",
      "min" : 0,
      "max" : "1",
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://fhir.monespacesante.fr/ref/agenda/ValueSet/mes-mode-consultation|0.1.0"
      }
    },
    {
      "id" : "Appointment.serviceType:mode-consultation.coding",
      "path" : "Appointment.serviceType.coding",
      "max" : "1"
    },
    {
      "id" : "Appointment.serviceType:mode-consultation.coding.system",
      "path" : "Appointment.serviceType.coding.system",
      "min" : 1,
      "fixedUri" : "http://terminology.hl7.org/CodeSystem/v3-ActCode"
    },
    {
      "id" : "Appointment.specialty",
      "path" : "Appointment.specialty",
      "max" : "1"
    },
    {
      "id" : "Appointment.start",
      "path" : "Appointment.start",
      "min" : 1
    },
    {
      "id" : "Appointment.participant",
      "path" : "Appointment.participant",
      "min" : 2,
      "max" : "3"
    },
    {
      "id" : "Appointment.participant.actor",
      "path" : "Appointment.participant.actor",
      "min" : 1
    }]
  }
}

```
