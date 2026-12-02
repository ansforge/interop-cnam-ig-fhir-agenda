ValueSet: MESAppointmentStatusVS
Id: mes-appointment-status
Title: "Statuts de rendez-vous gérés par Mon espace santé"
Description: "Sous-ensemble des valeurs de la nomenclature AppointmentStatus gérées par Mon espace santé."
* ^status = #draft
* $appointmentstatus#booked "Booked"
* $appointmentstatus#fulfilled "Fulfilled"
* $appointmentstatus#noshow "No Show"
* $appointmentstatus#cancelled "Cancelled"
* $appointmentstatus#entered-in-error "Entered in error"
