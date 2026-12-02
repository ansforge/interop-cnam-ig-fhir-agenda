# Appointment - Rendez-vous auprès d'un établissement de santé - IG Agenda Mon espace santé v0.1.0

## Example Appointment: Appointment - Rendez-vous auprès d'un établissement de santé



## Resource Content

```json
{
  "resourceType" : "Appointment",
  "id" : "ExempleMESAppointmentEtablissement",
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
    "name" : "Centre de vaccination COVID",
    "description" : "Centre de vaccination COVID du 11 ème arrondissement",
    "telecom" : [{
      "system" : "phone",
      "value" : "0126789643"
    }],
    "address" : {
      "line" : ["12 rue de la petite France"],
      "city" : "Paris",
      "postalCode" : "75011",
      "country" : "FRA"
    }
  },
  {
    "resourceType" : "Organization",
    "id" : "organization1",
    "meta" : {
      "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization"]
    },
    "identifier" : [{
      "type" : {
        "coding" : [{
          "system" : "http://interopsante.org/fhir/CodeSystem/fr-v2-0203",
          "code" : "IDNST"
        }]
      },
      "system" : "urn:oid:1.2.250.1.71.4.2.2",
      "value" : "identifiantStructure"
    }],
    "type" : [{
      "text" : "typeOrganization"
    }],
    "name" : "Hôpital Necker"
  },
  {
    "resourceType" : "HealthcareService",
    "id" : "healthcareService1",
    "meta" : {
      "profile" : ["https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-healthcare-service"]
    },
    "identifier" : [{
      "system" : "http://example.org/sampleappointment-identifier",
      "value" : "123"
    }],
    "providedBy" : {
      "reference" : "#organization1"
    },
    "name" : "Service de Cardiologie"
  }],
  "identifier" : [{
    "system" : "http://example.org/sampleappointment-identifier",
    "value" : "123"
  }],
  "status" : "booked",
  "start" : "2021-09-09T14:30:00+01:00",
  "end" : "2021-09-09T15:30:00+01:00",
  "created" : "2021-09-18T23:56:16+01:00",
  "participant" : [{
    "actor" : {
      "reference" : "#location1"
    },
    "status" : "accepted"
  },
  {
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
      "reference" : "#healthcareService1"
    },
    "status" : "accepted"
  }]
}

```
