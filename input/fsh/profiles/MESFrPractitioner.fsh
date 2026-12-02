Profile: MESFrPractitioner
Parent: $FrPractitioner
Id: mes-practitioner
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner" (exactly)
* identifier 1..1
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains idnps 0..1
* identifier[idnps].system = "1.2.250.1.215.400.2" (exactly)
* name 1..1
* name.text 1..