Instance: ExempleMESBundleRechercheRendezVous
InstanceOf: Bundle
Usage: #example
Title: "Bundle - Réponse à la recherche de rendez-vous"
Description: "Exemple de Bundle de type searchset retourné par l'API Agenda MES en réponse à une recherche de rendez-vous (`fhir/Appointment?subject.identifier=<AssignAuth|idpe>&date=gt<date_debut>&date=lt<date_fin>`)."
* id = "7ba6f061-8f93-46ca-a57e-5839ae9f4b0d"
* meta.lastUpdated = "2022-10-27T14:35:10.859+02:00"
* type = #searchset
* link[+].relation = "self"
* link[=].url = "https://api-agenda-backend-intnext.apps.cne2opsin1clu01.cnam-ens.atos.net/fhir/Appointment?date=gt2000-09-04&date=lt2050-09-12&subject.identifier=idpe-sara-01"
* entry[+].resource = ExempleMESAppointmentEtablissement
* entry[+].resource = ExempleMESAppointmentPraticien
