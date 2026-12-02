Profile: MESFrPractitioner
Parent: $FrPractitioner
Id: mes-practitioner
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-practitioner" (exactly)
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains idnps 1..1
* identifier[idnps].type 1..1
* identifier[idnps].type.coding 1..1
* identifier[idnps].type.coding.system 1..
* identifier[idnps].type.coding.system = $fr-v2-0203 (exactly)
* identifier[idnps].type.coding.code 1..
* identifier[idnps].type.coding.code = #IDNPS (exactly)
* identifier[idnps].system 1..1
* identifier[idnps].system = "urn:oid:1.2.250.1.71.4.2.1" (exactly)
* identifier[idnps].value 1..1
* name 1..1
* name.text 1..1
* name.family 0..1
* name.given 0..1
* name.prefix 0..1
* name.suffix 0..1
