# MESFrHealthcareService - IG Agenda Mon espace santé v0.1.0

## Resource Profile: MESFrHealthcareService 

**Usages:**

* Use this Profile: [MESFrAppointment](StructureDefinition-mes-appointment.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/cnam.fhir.fr.agenda|current/StructureDefinition/StructureDefinition-mes-healthcare-service.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-mes-healthcare-service.csv), [Excel](../StructureDefinition-mes-healthcare-service.xlsx), [Schematron](../StructureDefinition-mes-healthcare-service.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mes-healthcare-service",
  "url" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-healthcare-service",
  "version" : "0.1.0",
  "name" : "MESFrHealthcareService",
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
  "type" : "HealthcareService",
  "baseDefinition" : "http://interopsante.org/fhir/StructureDefinition/FrHealthcareService|1.0.1",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "HealthcareService.meta.profile",
      "path" : "HealthcareService.meta.profile",
      "min" : 1,
      "max" : "1",
      "fixedCanonical" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-healthcare-service|0.1.0"
    },
    {
      "id" : "HealthcareService.providedBy",
      "path" : "HealthcareService.providedBy",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization|0.1.0"]
      }]
    },
    {
      "id" : "HealthcareService.name",
      "path" : "HealthcareService.name",
      "min" : 1
    }]
  }
}

```
