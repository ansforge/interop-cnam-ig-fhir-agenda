Profile: MESFrLocation
Parent: $FrLocation
Id: mes-location
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-location" (exactly)
* identifier 1..
* identifier.system 1..1
* identifier.value 1..1
* name 0..1
* description 0..1
* address 1..1
* address.type 0..1
* address.text 0..1
* address.line 1..1
* address.city 1..1
* address.postalCode 1..1
* address.country 0..1
* telecom 0..*
* telecom.system 0..1
* telecom.value 0..1