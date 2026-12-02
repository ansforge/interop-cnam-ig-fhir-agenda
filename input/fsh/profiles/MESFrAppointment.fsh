Profile: MESFrAppointment
Parent: $FrAppointment
Id: mes-appointment
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-appointment" (exactly)
* contained ^slicing.discriminator.type = #value
* contained ^slicing.discriminator.path = "meta.profile"
* contained ^slicing.rules = #open
* contained 2..3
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
* status from MESAppointmentStatusVS (required)
* serviceType 0..2
* serviceType ^slicing.discriminator.type = #value
* serviceType ^slicing.discriminator.path = "coding.system"
* serviceType ^slicing.rules = #open
* serviceType contains
    motif-rdv 0..1 and
    mode-consultation 0..1
* serviceType[motif-rdv].coding 0..1
* serviceType[motif-rdv].coding.system 0..1
* serviceType[motif-rdv].coding.code 0..1
* serviceType[motif-rdv].coding.display 0..1
* serviceType[motif-rdv].text 0..1
* serviceType[mode-consultation].coding 0..1
* serviceType[mode-consultation] from MESModeConsultationVS (required)
* serviceType[mode-consultation].coding.system = $v3-ActCode (exactly)
* serviceType[mode-consultation].coding.code 0..1
* serviceType[mode-consultation].coding.display 0..1
* serviceType[mode-consultation].text 0..1
* specialty 0..1
* description 0..1
* start 1..1
* end 0..1
* minutesDuration 0..1
* created 0..1
* comment 0..1
* patientInstruction 0..1
* participant 2..3
* participant.actor 1..1