Profile: MESFrOrganization
Parent: $FrOrganization
Id: mes-organization
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization" (exactly)
* identifier 1..1
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains idnst 0..1
* identifier[idnst].type.coding 1..1
* identifier[idnst].type.coding.system 1..
* identifier[idnst].type.coding.system = "http://interopsante.org/fhir/CodeSystem/fr-v2-0203" (exactly)
* identifier[idnst].type.coding.code 1..
* identifier[idnst].system = "1.2.250.1.71.4.2.2" (exactly)
* name 1..