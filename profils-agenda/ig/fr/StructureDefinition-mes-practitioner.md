# MESFrPractitioner - IG Agenda Mon espace santé v0.1.0

## Profil de ressource: MESFrPractitioner 

**Utilisations:**

* Utilise ce/t/te Profil: [MESFrAppointment](StructureDefinition-mes-appointment.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/cnam.fhir.fr.agenda|current/StructureDefinition/StructureDefinition-mes-practitioner.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrPractitioner](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrPractitioner) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrPractitioner](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrPractitioner) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [FrPractitioner](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrPractitioner) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrPractitioner](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrPractitioner) 

 

Autres représentations du profil : [CSV](../StructureDefinition-mes-practitioner.csv), [Excel](../StructureDefinition-mes-practitioner.xlsx), [Schematron](../StructureDefinition-mes-practitioner.sch) 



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
