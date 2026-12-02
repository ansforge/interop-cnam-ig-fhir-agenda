Profile: MESFrOrganization
Parent: $FrOrganization
Id: mes-organization
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-organization" (exactly)
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains idnst 1..1
* identifier[idnst].type 1..1
* identifier[idnst].type.coding 1..1
* identifier[idnst].type.coding.system 1..
* identifier[idnst].type.coding.system = $fr-v2-0203 (exactly)
* identifier[idnst].type.coding.code 1..
* identifier[idnst].type.coding.code = #IDNST (exactly)
* identifier[idnst].system 1..1
* identifier[idnst].system = "urn:oid:1.2.250.1.71.4.2.2" (exactly)
* identifier[idnst].value 1..1
* type 0..1
* type.coding 0..1
* type.coding.system 0..1
* type.coding.code 0..1
* type.coding.display 0..1
* type.text 0..1
* name 1..1
