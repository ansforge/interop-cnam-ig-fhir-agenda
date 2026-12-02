# MESFrOrganization - IG Agenda Mon espace santé v0.1.0

## Profil de ressource: MESFrOrganization 

**Utilisations:**

* Utilise ce/t/te Profil: [MESFrAppointment](StructureDefinition-mes-appointment.md)
* Référence ce Profil: [MESFrHealthcareService](StructureDefinition-mes-healthcare-service.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/cnam.fhir.fr.agenda|current/StructureDefinition/StructureDefinition-mes-organization.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrOrganization](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrOrganization) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrOrganization](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrOrganization) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [FrOrganization](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrOrganization) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [FrOrganization](https://simplifier.net/resolve?scope=hl7.fhir.fr.core@1.1.0&amp;canonical=http://interopsante.org/fhir/StructureDefinition/FrOrganization) 

 

Autres représentations du profil : [CSV](../StructureDefinition-mes-organization.csv), [Excel](../StructureDefinition-mes-organization.xlsx), [Schematron](../StructureDefinition-mes-organization.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mes-organization",
  "url" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization",
  "version" : "0.1.0",
  "name" : "MESFrOrganization",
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
  "type" : "Organization",
  "baseDefinition" : "http://interopsante.org/fhir/StructureDefinition/FrOrganization|1.0.1",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Organization.meta.profile",
      "path" : "Organization.meta.profile",
      "min" : 1,
      "max" : "1",
      "fixedCanonical" : "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization|0.1.0"
    },
    {
      "id" : "Organization.identifier",
      "path" : "Organization.identifier",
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
      "id" : "Organization.identifier:idnst",
      "path" : "Organization.identifier",
      "sliceName" : "idnst",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Organization.identifier:idnst.type.coding",
      "path" : "Organization.identifier.type.coding",
      "min" : 1,
      "max" : "1"
    },
    {
      "id" : "Organization.identifier:idnst.type.coding.system",
      "path" : "Organization.identifier.type.coding.system",
      "min" : 1,
      "fixedUri" : "http://interopsante.org/fhir/CodeSystem/fr-v2-0203"
    },
    {
      "id" : "Organization.identifier:idnst.type.coding.code",
      "path" : "Organization.identifier.type.coding.code",
      "min" : 1,
      "fixedCode" : "IDNST"
    },
    {
      "id" : "Organization.identifier:idnst.system",
      "path" : "Organization.identifier.system",
      "fixedUri" : "urn:oid:1.2.250.1.71.4.2.2"
    },
    {
      "id" : "Organization.type",
      "path" : "Organization.type",
      "max" : "1"
    },
    {
      "id" : "Organization.type.coding",
      "path" : "Organization.type.coding",
      "max" : "1"
    },
    {
      "id" : "Organization.name",
      "path" : "Organization.name",
      "min" : 1
    }]
  }
}

```
