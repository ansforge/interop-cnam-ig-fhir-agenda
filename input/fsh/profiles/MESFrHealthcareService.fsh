Profile: MESFrHealthcareService
Parent: $FrHealthcareService
Id: mes-healthcare-service
* ^status = #draft
* meta.profile 1..1
* meta.profile = "https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-healthcare-service" (exactly)
* providedBy only Reference(MESFrOrganization)
* providedBy 0..1
* name 1..1
* comment 0..1