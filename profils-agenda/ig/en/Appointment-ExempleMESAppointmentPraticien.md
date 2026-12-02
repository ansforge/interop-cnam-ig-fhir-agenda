# Appointment - Rendez-vous auprès d'un praticien - IG Agenda Mon espace santé v0.1.0

## Example Appointment: Appointment - Rendez-vous auprès d'un praticien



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
