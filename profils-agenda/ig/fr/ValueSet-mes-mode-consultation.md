# Modes de consultation gérés par Mon espace santé - IG Agenda Mon espace santé v0.1.0

## ValueSet: Modes de consultation gérés par Mon espace santé 

 **References** 

* [MESFrAppointment](StructureDefinition-mes-appointment.md)

### Définition logique (CLD)

 

### Expansion

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "mes-mode-consultation",
  "url" : "https://fhir.monespacesante.fr/ref/agenda/ValueSet/mes-mode-consultation",
  "version" : "0.1.0",
  "name" : "MESModeConsultationVS",
  "title" : "Modes de consultation gérés par Mon espace santé",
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
  "description" : "Sous-ensemble de la nomenclature ActEncounterCode gérés par Mon espace santé : consultation au cabinet (AMB), à domicile (HH) ou téléconsultation (VR). Un créneau peut porter une combinaison de ces valeurs.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
      "version" : "11.0.0",
      "concept" : [{
        "code" : "AMB",
        "display" : "ambulatory"
      },
      {
        "code" : "HH",
        "display" : "home health"
      },
      {
        "code" : "VR",
        "display" : "virtual"
      }]
    }]
  }
}

```
