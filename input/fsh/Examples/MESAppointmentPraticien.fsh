Instance: MESLocationCabinetCareful
InstanceOf: MESFrLocation
Usage: #inline
Title: "Location - Cabinet du docteur Careful"
Description: "Lieu du rendez-vous : cabinet dentaire du docteur Careful."
* id = "location1"
* identifier.type.coding.system = $fr-location-identifier-type
* identifier.type.coding.code = #INTRN
* identifier.system = "http://example.org/sampleappointment-identifier"
* identifier.value = "123"
* name = "Cabinet du docteur Careful"
* description = "Cabinet dentaire du docteur Careful"
* address.line = "12 rue Saint Bernard"
* address.city = "Paris XV"
* address.postalCode = "75015"
* address.country = "FRA"
* telecom.system = #phone
* telecom.value = "01457868729"

Instance: MESPractitionerCareful
InstanceOf: MESFrPractitioner
Usage: #inline
Title: "Practitioner - Dr Adam Careful"
Description: "Praticien auprès duquel le rendez-vous est pris."
* id = "practitioner1"
* identifier[idnps].type.coding.system = $fr-v2-0203
* identifier[idnps].type.coding.code = #IDNPS
* identifier[idnps].system = "urn:oid:1.2.250.1.71.4.2.1"
* identifier[idnps].value = "identifiantPractitioner"
* name.text = "Dr Adam Careful"
* name.family = "Careful"
* name.given = "Adam"
* name.prefix = "DR"

Instance: ExempleMESAppointmentPraticien
InstanceOf: MESFrAppointment
Usage: #example
Title: "Appointment - Rendez-vous auprès d'un praticien"
Description: "Exemple de corps de requête pour l'écriture d'un nouveau rendez-vous confirmé auprès du Dr Adam Careful, exerçant au 12 rue Saint Bernard 75015 Paris (téléphone 01457868729), pour le patient d'idpe « 12345 »."
* identifier.system = "http://example.org/sampleappointment-identifier"
* identifier.value = "123"
* contained[+] = MESLocationCabinetCareful
* contained[+] = MESPractitionerCareful
* status = #booked
* serviceType[mode-consultation].coding.system = $v3-ActCode
* serviceType[mode-consultation].coding.code = #AMB
* created = "2023-09-18T23:56:16+01:00"
* start = "2024-01-12T14:00:00+01:00"
* end = "2024-01-12T15:00:00+01:00"
* comment = "mon commentaire"
* description = "description du rdv"
* participant[+].actor.type = "Patient"
* participant[=].actor.identifier.system = "http://example.org/assigning-authority"
* participant[=].actor.identifier.value = "12345"
* participant[=].status = #accepted
* participant[+].actor = Reference(MESLocationCabinetCareful)
* participant[=].status = #accepted
* participant[+].actor = Reference(MESPractitionerCareful)
* participant[=].status = #accepted
