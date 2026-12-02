# Statuts de rendez-vous gérés par Mon espace santé - IG Agenda Mon espace santé v0.1.0

## ValueSet: Statuts de rendez-vous gérés par Mon espace santé 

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
  "id" : "mes-appointment-status",
  "url" : "https://fhir.monespacesante.fr/ref/agenda/ValueSet/mes-appointment-status",
  "version" : "0.1.0",
  "name" : "MESAppointmentStatusVS",
  "title" : "Statuts de rendez-vous gérés par Mon espace santé",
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
  "description" : "Sous-ensemble des valeurs de la nomenclature AppointmentStatus gérées par Mon espace santé.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "FR",
      "display" : "France (la)"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://hl7.org/fhir/appointmentstatus",
      "version" : "4.0.1",
      "concept" : [{
        "code" : "booked",
        "display" : "Booked"
      },
      {
        "code" : "fulfilled",
        "display" : "Fulfilled"
      },
      {
        "code" : "noshow",
        "display" : "No Show"
      },
      {
        "code" : "cancelled",
        "display" : "Cancelled"
      },
      {
        "code" : "entered-in-error",
        "display" : "Entered in error"
      }]
    }]
  }
}

```
