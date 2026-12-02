# Flux de consommation - IG Agenda Mon espace santé v0.1.0

## Flux de consommation

 
There is no translation page available for the current page, so it has been rendered in the default language 

**Contenu technique**: requête et réponse du flux de recherche de rendez-vous.

### Le flux de recherche de rendez-vous de l'API Agenda

Cette interaction s'appuie sur les flux 3b et 4b de recherche de rendez-vous du volet d'agenda partagé du CI-SIS.

Dans le cadre des échanges avec MES, les SNR peuvent rechercher les rendez-vous dans l'agenda MES d'un usager via l'interaction [`search`](https://www.hl7.org/fhir/appointment.html#search) de l'API REST FHIR sur la ressource `Appointment`.

#### Requête de recherche de rendez-vous de l'API Agenda

Il s'agit d'une requête HTTP GET de l'API REST FHIR sur la ressource `Appointment`, avec les paramètres de recherche listés dans le tableau ci-dessous.

Le header de la requête transmise contient le paramètre `Accept: application/json+fhir` ainsi que l'OID de la plateforme tierce à l'origine de l'appel.

| | | | | | |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Dérivé de l'OID identifiant le patient lors de l'appariement (AssignAuth) + identifiant du patient (idpe) | `subject.identifier` | Reference | R | 1..1 |
| 2 | Date à partir de laquelle on souhaite consulter les rendez-vous | `date` | Date | R | 1..1 |

* R = Requis ; O = Optionnel d'un point de vue technique (si les informations sont présentes, elles doivent être transmises) ; C = Conditionnel.

Exemple :

```
fhir/Appointment?subject.identifier=<AssignAuth|idpe>&date=gt<date_debut>&date=lt<date_fin>

```

**Attention**: si vous effectuez vos tests via Postman, vous devez remplacer le « | » séparant l'AssignAuth et l'idpe par « %7C ».

#### Réponse de la requête

L'API MES renvoie :

* un code HTTP status ;
* une ressource `Bundle` dans le corps de la réponse contenant la liste des `Appointment`.

En cas de succès, le code `200 OK` est retourné avec un Bundle de réponse. En particulier, dans le cas où aucun rendez-vous ne correspond aux critères de recherche, le Bundle retourné est vide.

Dans le cas d'une erreur rencontrée à l'issue du validateur FHIR, une réponse accompagnée du code erreur `422 Unprocessable Entity` et d'une ressource [`OperationOutcome`](https://www.hl7.org/fhir/operationoutcome.html) est retournée. La ressource `OperationOutcome` contient le détail des erreurs et avertissements résultant du traitement de la requête.

##### Description du corps du contenu de la réponse

Dans le cas d'une requête réussie avec résultats, le corps de la réponse contient une ressource `Bundle` de type `searchset` avec, dans chaque `Bundle.entry`, une ressource `Appointment`.

Les ressources `Appointment` sont conformes au profil MES-FrAppointment décrit dans la [vue d'ensemble](spec-technique-vue-ensemble.md).

Les ressources `Practitioner`, `HealthcareService` et `Location` doivent se retrouver dans `Appointment.contained` via des [références internes](https://www.hl7.org/fhir/references.html#contained).

Le corps contient le champ `participant.actor` qui fait référence au patient concerné par le rendez-vous. Cependant, cette référence n'est pas universelle et dépend du SNR, qui peut être différent de celui par lequel le rendez-vous a été pris. Dans la mesure où il s'agit là d'un critère d'interrogation obligatoire, il est primordial que cette référence contienne l'idpe du patient dans le référentiel du partenaire qui fait la requête.

Le mécanisme décrit ci-dessous est implémenté côté MES :

* l'API MES reçoit une requête de type GET, et vérifie que le patient du token et le patient de la requête sont cohérents ;
* l'API MES détermine les divers identifiants internes MES associés au patient en utilisant une table de traduction basée sur un hash (avec sel) de l'« identifiant patient externe ainsi que l'identifiant du service appelant » ;
* l'API MES récupère les rendez-vous qui correspondent aux critères de sélection et qui sont relatifs au patient ;
* l'API MES altère le champ `participant.actor` de chaque rendez-vous en le remplaçant par l'identifiant patient fourni dans la requête.

##### Exemple de Bundle de réponse

Cet exemple est également disponible sous forme de ressource FHIR : [Bundle de réponse](Bundle-7ba6f061-8f93-46ca-a57e-5839ae9f4b0d.md).

```
{
  "resourceType": "Bundle",
  "id": "7ba6f061-8f93-46ca-a57e-5839ae9f4b0d",
  "meta": {
    "lastUpdated": "2022-10-27T14:35:10.859+02:00"
  },
  "type": "searchset",
  "link": [
    {
      "relation": "self",
      "url": "https://api-agenda-backend-intnext.apps.cne2opsin1clu01.cnam-ens.atos.net/fhir/Appointment?date=gt2000-09-04&date=lt2050-09-12&subject.identifier=idpe-sara-01"
    }
  ],
  "entry": [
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
    },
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
              "system": "http://example.org/sampleappointment-identifier",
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
  ]
}

```

