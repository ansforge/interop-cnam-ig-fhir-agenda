Profile: MESFrAppointment
Parent: $FrAppointment
Id: mes-appointment
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment" (exactly)
* contained ^slicing.discriminator.type = #value
* contained ^slicing.discriminator.path = "meta.profile"
* contained ^slicing.rules = #open
* contained contains
    sliceLocation 0..1 and
    sliceHealthcareService 0..1 and
    sliceOrganization 0..1 and
    slicePractitioner 0..1
* contained[sliceLocation] only MESFrLocation
* contained[sliceHealthcareService] only MESFrHealthcareService
* contained[sliceOrganization] only MESFrOrganization
* contained[slicePractitioner] only MESFrPractitioner
* identifier 1..
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "id"
* identifier ^slicing.rules = #open
* identifier.system 1..
* identifier.value 1..
* identifier contains identifierLocal 0..1
* identifier[identifierLocal].id = "identifierLocal" (exactly)
* start 1..