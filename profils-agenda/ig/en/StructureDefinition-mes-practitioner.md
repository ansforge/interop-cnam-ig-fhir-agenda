# MESFrPractitioner - IG Agenda Mon espace santé v0.1.0

## Resource Profile: MESFrPractitioner 

**Usages:**

* Use this Profile: [MESFrAppointment](StructureDefinition-mes-appointment.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/cnam.fhir.fr.agenda|current/StructureDefinition/StructureDefinition-mes-practitioner.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-mes-practitioner.csv), [Excel](../StructureDefinition-mes-practitioner.xlsx), [Schematron](../StructureDefinition-mes-practitioner.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mes-practitioner",
  "url" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner",
  "version" : "0.1.0",
  "name" : "MESFrPractitioner",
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
  "type" : "Practitioner",
  "baseDefinition" : "http://interopsante.org/fhir/StructureDefinition/FrPractitioner|1.0.1",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Practitioner.meta.profile",
      "path" : "Practitioner.meta.profile",
      "min" : 1,
      "max" : "1",
      "fixedCanonical" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner|0.1.0"
    },
    {
      "id" : "Practitioner.identifier",
      "path" : "Practitioner.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "rules" : "open"
      },
      "min" : 1
    },
    {
      "id" : "Practitioner.identifier:idnps",
      "path" : "Practitioner.identifier",
      "sliceName" : "idnps",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Practitioner.identifier:idnps.type.coding",
      "path" : "Practitioner.identifier.type.coding",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Practitioner.identifier:idnps.type.coding.system",
      "path" : "Practitioner.identifier.type.coding.system",
      "min" : 1,
      "fixedUri" : "http://interopsante.org/fhir/CodeSystem/fr-v2-0203"
    },
    {
      "id" : "Practitioner.identifier:idnps.type.coding.code",
      "path" : "Practitioner.identifier.type.coding.code",
      "min" : 1,
      "fixedCode" : "IDNPS"
    },
    {
      "id" : "Practitioner.identifier:idnps.system",
      "path" : "Practitioner.identifier.system",
      "fixedUri" : "urn:oid:1.2.250.1.71.4.2.1"
    },
    {
      "id" : "Practitioner.name",
      "path" : "Practitioner.name",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Practitioner.name.text",
      "path" : "Practitioner.name.text",
      "min" : 1
    },
    {
      "id" : "Practitioner.name.given",
      "path" : "Practitioner.name.given",
      "max" : "1"
    },
    {
      "id" : "Practitioner.name.suffix",
      "path" : "Practitioner.name.suffix",
      "max" : "1"
    }]
  }
}

```
