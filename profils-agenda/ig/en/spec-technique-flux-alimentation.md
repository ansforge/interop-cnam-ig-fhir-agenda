# Flux d'alimentation - IG Agenda Mon espace santé v0.1.0

## Flux d'alimentation

 
There is no translation page available for the current page, so it has been rendered in the default language 

**Contenu technique**: requêtes, exemples et réponses des flux de création et de mise à jour de rendez-vous.

### Le flux d'alimentation de rendez-vous de l'API Agenda

Cette interaction s'appuie sur le flux 6a de création de rendez-vous du volet d'agenda partagé du CI-SIS.

Dans le cadre des échanges avec MES, les SNR peuvent créer un rendez-vous via l'interaction [`create`](https://www.hl7.org/fhir/http.html#create) de l'API REST FHIR sur la ressource `Appointment`.

#### Requête d'alimentation de l'API Agenda

Cette interaction est une requête HTTP POST dont le corps contient systématiquement un `Appointment`. Cette ressource `Appointment` contient éventuellement (`Appointment.contained`) :

* une `Location` contenant les informations relatives au lieu du rendez-vous (hors téléconsultation) ;
* et soit un `Practitioner`, soit le couple `HealthcareService` / `Organization` : 
* dans le cas où l'utilisateur a pris rendez-vous directement auprès d'un professionnel de santé, l'`Appointment` contient une référence à la ressource `Practitioner` ;
* à l'inverse, dans le cas où le rendez-vous est pris auprès d'un établissement de santé, ce sont les ressources `HealthcareService` et `Organization` qui sont contenues et référencées dans l'`Appointment`.
 

Ces ressources sont référencées depuis `Appointment.participant.actor`.

Le patient concerné est indiqué dans `Appointment.participant.actor` sous forme d'une référence identifiant l'idpe.

La description des éléments des ressources FHIR profilées et les nomenclatures associées sont présentées dans la [vue d'ensemble](spec-technique-vue-ensemble.md).

#### Exemples d'appel

Les exemples ci-dessous sont également disponibles sous forme de ressources FHIR : [rendez-vous auprès d'un praticien](Appointment-ExempleMESAppointmentPraticien.md) et [rendez-vous auprès d'un établissement de santé](Appointment-ExempleMESAppointmentEtablissement.md). Dans ces instances, les identifiants des ressources `Practitioner` et `Organization` respectent les profils (types `IDNPS` / `IDNST` et OID imposés), et le patient est référencé par son identifiant (idpe) via `participant.actor.identifier`.

##### Rendez-vous auprès d'un praticien

Corps de requête pour l'écriture d'un nouveau rendez-vous confirmé le 25/09/2021 à 14 heures pour le patient portant l'identifiant idpe « 12345 », auprès du praticien Dr Adam Careful, exerçant au 12 rue Saint Bernard 75015 Paris, dont le numéro de téléphone est le 01457868729.

```
{
  "resourceType": "Appointment",
  "identifier": [
    {
      "system": "http://example.org/sampleappointment-identifier",
      "value": "123"
    }
  ],
  "meta": {
    "profile": [
      "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment"
    ]
  },
  "contained": [
    {
      "resourceType": "Location",
      "id": "location1",
      "name": "Cabinet du docteur Careful",
      "description": "Cabinet dentaire du docteur Careful",
      "identifier": [
        {
          "system": "http://example.org/sampleappointment-identifier",
          "value": "123"
        }
      ],
      "meta": {
        "profile": [
          "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-location"
        ]
      },
      "address": {
        "line": [
          "12 rue Saint Bernard"
        ],
        "city": "Paris XV",
        "postalCode": "75015",
        "country": "FRA"
      },
      "telecom": [
        {
          "system": "phone",
          "value": "01457868729"
        }
      ]
    },
    {
      "resourceType": "Practitioner",
      "id": "practioner1",
      "name": [
        {
          "text": "Dr Adam Careful",
          "family": "Careful",
          "given": [
            "Adam"
          ],
          "prefix": [
            "DR"
          ]
        }
      ],
      "meta": {
        "profile": [
          "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner"
        ]
      },
      "identifier": [
        {
          "system": "urn:oid:1.2.250.1.71.4.2.1",
          "value": "identifiantPractioner",
          "type": {
            "coding": [
              {
                "system": "https://mos.esante.gouv.fr/NOS/TRE_G08-TypeIdentifiantPersonne/FHIR/TRE-G08-TypeIdentifiantPersonne",
                "code": "0",
                "display": "N° ADELI"
              }
            ]
          }
        }
      ]
    }
  ],
  "status": "booked",
  "created": "2023-09-18T23:56:16+01:00",
  "start": "2024-01-12T14:00:00+01:00",
  "end": "2024-01-12T15:00:00+01:00",
  "comment": "mon commentaire",
  "description": "description du rdv",
  "specialty": [
    {
      "text": "médecin généraliste"
    }
  ],
  "participant": [
    {
      "actor": {
        "reference": "Patient/"
      },
      "status": "accepted"
    },
    {
      "actor": {
        "reference": "#location1"
      },
      "status": "accepted"
    },
    {
      "actor": {
        "reference": "#practioner1"
      },
      "status": "accepted"
    }
  ]
}

```

##### Rendez-vous auprès d'un établissement de santé

Corps de requête pour écrire un nouveau rendez-vous confirmé le 30/09/2021 à 14 heures 30 minutes pour le patient avec l'idpe « 12345 », dans le « centre de vaccination covid » au 12 rue de la petite France 75011 Paris, dont le numéro de téléphone est le 0126789643.

```
{
  "resourceType": "Appointment",
  "identifier": [
    {
      "system": "http://example.org/sampleappointment-identifier",
      "value": "123"
    }
  ],
  "meta": {
    "profile": [
      "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment"
    ]
  },
  "status": "booked",
  "created": "2021-09-18T23:56:16+01:00",
  "start": "2021-09-09T14:30:00+01:00",
  "end": "2021-09-09T15:30:00+01:00",
  "contained": [
    {
      "resourceType": "Location",
      "id": "location1",
      "name": "Centre de vaccination COVID",
      "description": "Centre de vaccination COVID du 11 ème arrondissement",
      "identifier": [
        {
          "system": "http://example.org/sampleappointment-identifier",
          "value": "123"
        }
      ],
      "meta": {
        "profile": [
          "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-location"
        ]
      },
      "address": {
        "line": [
          "12 rue de la petite France"
        ],
        "city": "Paris",
        "postalCode": "75011",
        "country": "FRA"
      },
      "telecom": [
        {
          "value": "0126789643",
          "system": "phone"
        }
      ]
    },
    {
      "resourceType": "Organization",
      "id": "organization1",
      "meta": {
        "profile": [
          "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization"
        ]
      },
      "type": [
        {
          "text": "typeOrganization"
        }
      ],
      "identifier": [
        {
          "type": {
            "text": "type"
          },
          "system": "http://example.org/sampleappointment-identifier",
          "value": "value"
        }
      ],
      "name": "Hôpital Necker"
    },
    {
      "resourceType": "HealthcareService",
      "identifier": [
        {
          "system": "http://example.org/sampleappointment-identifier",
          "value": "123"
        }
      ],
      "meta": {
        "profile": [
          "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-healthcare-service"
        ]
      },
      "id": "healthcareService1",
      "providedBy": {
        "reference": "#organization1"
      },
      "name": "Service de Cardiologie"
    }
  ],
  "participant": [
    {
      "actor": {
        "reference": "#location1"
      },
      "status": "accepted"
    },
    {
      "actor": {
        "reference": "Patient/"
      },
      "status": "accepted"
    },
    {
      "actor": {
        "reference": "#healthcareService1"
      },
      "status": "accepted"
    }
  ]
}

```

#### Réponse à la requête d'alimentation

* En cas de succès, le code `201 Created` est retourné avec une entête `Location` contenant la localisation de la ressource ([spécification HL7 FHIR `create`](https://www.hl7.org/fhir/http.html#create)).
* Dans le cas d'une erreur rencontrée, un code erreur HTTP est retourné.

En cas d'erreur, le corps de la réponse contient une ressource [`OperationOutcome`](https://www.hl7.org/fhir/operationoutcome.html). Cette ressource contient le détail des erreurs et avertissements résultant du traitement de la requête transmise par MES. Les codes erreurs implémentés sont les suivants :

| | | |
| :--- | :--- | :--- |
| 400 | Bad request | La requête n'a pas pu être traitée ou a échoué en raison de sa non-conformité aux règles de validation de base FHIR |
| 401 | Not Authorized | Le système tiers à l'origine de la requête n'est pas habilité |
| 404 | Not found | Ce type de ressource n'est pas supporté |

Structure de l'`OperationOutcome` :

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| 0 | `OperationOutcome` | 0..1 |   |   |
| 1 | `issue` | 1..* | BackboneElement |   |
| 2 | `issue.severity` | 1..1 | Code | Criticité de l'erreur ([ValueSet issue-severity](http://hl7.org/fhir/ValueSet/issue-severity)) |
| 2 | `issue.code` | 1..1 | Code | Type d'erreur ([ValueSet issue-type](http://www.hl7.org/fhir/valueset-issue-type.html)) |
| 2 | `issue.diagnostics` | 0..1 | String | Informations complémentaires sur l'erreur |

### Le flux de mise à jour de rendez-vous de l'API Agenda

Cette interaction s'appuie sur le flux 6b de mise à jour de rendez-vous du volet d'agenda partagé du CI-SIS.

Dans le cadre des échanges avec MES, les SNR peuvent mettre à jour un rendez-vous préalablement transmis via l'interaction [`conditional update`](https://www.hl7.org/fhir/http.html#update) de l'API REST FHIR sur la ressource `Appointment`.

#### Requête de mise à jour de rendez-vous de l'API Agenda

Il s'agit d'une requête HTTP PUT **conditional update** se basant sur l'identifiant métier unique `Appointment.identifier`. À la réception de la requête, une recherche dans l'agenda MES est effectuée sur la base de cet identifiant. S'il correspond à un rendez-vous existant, alors la ressource est modifiée avec les nouvelles valeurs. Sinon, un code erreur est remonté (voir les [codes erreurs](#réponse-à-la-requête-dalimentation)).

##### Description du contenu du corps de la requête

Comme pour l'API d'écriture, le corps de cette requête contient un `Appointment` avec soit un `Practitioner` si l'utilisateur a pris rendez-vous auprès d'un professionnel de santé, soit un `HealthcareService` dans le cas où le rendez-vous est pris auprès d'un établissement de santé.

De plus, il contient de manière systématique une `Location` contenant les informations relatives au lieu du rendez-vous et aux contacts associés à ce rendez-vous (voir la [requête d'alimentation](#requête-dalimentation-de-lapi-agenda)).

##### Exemple d'appel

Le corps de la requête est identique aux [exemples de la requête d'alimentation](#exemples-dappel).

#### Réponse à la requête de mise à jour

En cas de succès, le code `200 OK` est retourné.

Dans le cas d'une erreur rencontrée, un code erreur HTTP est retourné. En particulier, dans le cas où la requête porte sur une ressource inconnue de MES, le code HTTP `404 Not Found` est retourné.

En cas d'erreur, le corps de la réponse contient une ressource [`OperationOutcome`](https://www.hl7.org/fhir/operationoutcome.html). Cette ressource contient le détail des erreurs et avertissements résultant du traitement de la requête transmise par MES (voir les [codes erreurs](#réponse-à-la-requête-dalimentation)).

