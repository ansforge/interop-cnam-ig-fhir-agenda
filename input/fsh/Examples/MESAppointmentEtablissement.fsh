Instance: MESLocationCentreVaccination
InstanceOf: MESFrLocation
Usage: #inline
Title: "Location - Centre de vaccination COVID"
Description: "Lieu du rendez-vous : centre de vaccination COVID du 11e arrondissement."
* id = "location1"
* identifier.type.coding.system = $fr-location-identifier-type
* identifier.type.coding.code = #INTRN
* identifier.system = "http://example.org/sampleappointment-identifier"
* identifier.value = "123"
* name = "Centre de vaccination COVID"
* description = "Centre de vaccination COVID du 11 ème arrondissement"
* address.line = "12 rue de la petite France"
* address.city = "Paris"
* address.postalCode = "75011"
* address.country = "FRA"
* telecom.system = #phone
* telecom.value = "0126789643"

Instance: MESOrganizationNecker
InstanceOf: MESFrOrganization
Usage: #inline
Title: "Organization - Hôpital Necker"
Description: "Établissement de santé auquel est rattaché le service de soins."
* id = "organization1"
* identifier[idnst].type.coding.system = $fr-v2-0203
* identifier[idnst].type.coding.code = #IDNST
* identifier[idnst].system = "urn:oid:1.2.250.1.71.4.2.2"
* identifier[idnst].value = "identifiantStructure"
* type.text = "typeOrganization"
* name = "Hôpital Necker"

Instance: MESHealthcareServiceCardiologie
InstanceOf: MESFrHealthcareService
Usage: #inline
Title: "HealthcareService - Service de Cardiologie"
Description: "Service de soins auprès duquel le rendez-vous est pris."
* id = "healthcareService1"
* identifier.system = "http://example.org/sampleappointment-identifier"
* identifier.value = "123"
* providedBy = Reference(MESOrganizationNecker)
* name = "Service de Cardiologie"

Instance: ExempleMESAppointmentEtablissement
InstanceOf: MESFrAppointment
Usage: #example
Title: "Appointment - Rendez-vous auprès d'un établissement de santé"
Description: "Exemple de corps de requête pour l'écriture d'un nouveau rendez-vous confirmé dans le « centre de vaccination covid » au 12 rue de la petite France 75011 Paris (téléphone 0126789643), pour le patient d'idpe « 12345 »."
* identifier.system = "http://example.org/sampleappointment-identifier"
* identifier.value = "123"
* status = #booked
* created = "2021-09-18T23:56:16+01:00"
* start = "2021-09-09T14:30:00+01:00"
* end = "2021-09-09T15:30:00+01:00"
* contained[+] = MESLocationCentreVaccination
* contained[+] = MESOrganizationNecker
* contained[+] = MESHealthcareServiceCardiologie
* participant[+].actor = Reference(MESLocationCentreVaccination)
* participant[=].status = #accepted
* participant[+].actor.type = "Patient"
* participant[=].actor.identifier.system = "http://example.org/assigning-authority"
* participant[=].actor.identifier.value = "12345"
* participant[=].status = #accepted
* participant[+].actor = Reference(MESHealthcareServiceCardiologie)
* participant[=].status = #accepted
