# Appointment - Rendez-vous auprès d'un praticien - IG Agenda Mon espace santé v0.1.0

## Exemple Appointment: Appointment - Rendez-vous auprès d'un praticien

-------

**French**

-------

Profil: [MESFrAppointment](StructureDefinition-mes-appointment.md)

**identifier**: `http://example.org/sampleappointment-identifier`/123

**status**: Booked

**serviceType**: ambulatory

**description**: description du rdv

**start**: 2024-01-12 14:00:00+0100

**end**: 2024-01-12 15:00:00+0100

**created**: 2023-09-18 23:56:16+0100

**comment**: mon commentaire

> **participant****actor**: Identifier: `http://example.org/assigning-authority`/12345**status**: Accepted

> **participant****actor**: [Cabinet du docteur Careful (Identifiant interne: 123)](#hcExempleMESAppointmentPraticien/location1)**status**: Accepted

> **participant****actor**: [Dr Adam Careful (Identifiant National de Professionnel de Santé: identifiantPractitioner)](#hcExempleMESAppointmentPraticien/practitioner1)**status**: Accepted

-------

> **Narratif généré : Localisation #location1**  

Profil: [MESFrLocation](StructureDefinition-mes-location.md)

Cabinet du docteur Careful (Identifiant interne: 123)
-------

| | |
| :--- | :--- |
| Description: | Cabinet dentaire du docteur Careful |
| Address: | 12 rue Saint Bernard Paris XV 75015 FRA |
| Coordonnées | ph: 01457868729 |


-------

> **Narratif généré : Praticien #practitioner1**  

Profil: [MESFrPractitioner](StructureDefinition-mes-practitioner.md)

Dr Adam Careful (Identifiant National de Professionnel de Santé: identifiantPractitioner)
-------



## Resource Content

```json
{
  "resourceType" : "Appointment",
  "id" : "ExempleMESAppointmentPraticien",
  "meta" : {
    "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment"]
  },
  "contained" : [{
    "resourceType" : "Location",
    "id" : "location1",
    "meta" : {
      "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-location"]
    },
    "identifier" : [{
      "type" : {
        "coding" : [{
          "system" : "http://interopsante.org/fhir/CodeSystem/fr-location-identifier-type",
          "code" : "INTRN"
        }]
      },
      "system" : "http://example.org/sampleappointment-identifier",
      "value" : "123"
    }],
    "name" : "Cabinet du docteur Careful",
    "description" : "Cabinet dentaire du docteur Careful",
    "telecom" : [{
      "system" : "phone",
      "value" : "01457868729"
    }],
    "address" : {
      "line" : ["12 rue Saint Bernard"],
      "city" : "Paris XV",
      "postalCode" : "75015",
      "country" : "FRA"
    }
  },
  {
    "resourceType" : "Practitioner",
    "id" : "practitioner1",
    "meta" : {
      "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner"]
    },
    "identifier" : [{
      "type" : {
        "coding" : [{
          "system" : "http://interopsante.org/fhir/CodeSystem/fr-v2-0203",
          "code" : "IDNPS"
        }]
      },
      "system" : "urn:oid:1.2.250.1.71.4.2.1",
      "value" : "identifiantPractitioner"
    }],
    "name" : [{
      "text" : "Dr Adam Careful",
      "family" : "Careful",
      "given" : ["Adam"],
      "prefix" : ["DR"]
    }]
  }],
  "identifier" : [{
    "system" : "http://example.org/sampleappointment-identifier",
    "value" : "123"
  }],
  "status" : "booked",
  "serviceType" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
      "code" : "AMB"
    }]
  }],
  "description" : "description du rdv",
  "start" : "2024-01-12T14:00:00+01:00",
  "end" : "2024-01-12T15:00:00+01:00",
  "created" : "2023-09-18T23:56:16+01:00",
  "comment" : "mon commentaire",
  "participant" : [{
    "actor" : {
      "type" : "Patient",
      "identifier" : {
        "system" : "http://example.org/assigning-authority",
        "value" : "12345"
      }
    },
    "status" : "accepted"
  },
  {
    "actor" : {
      "reference" : "#location1"
    },
    "status" : "accepted"
  },
  {
    "actor" : {
      "reference" : "#practitioner1"
    },
    "status" : "accepted"
  }]
}

```
