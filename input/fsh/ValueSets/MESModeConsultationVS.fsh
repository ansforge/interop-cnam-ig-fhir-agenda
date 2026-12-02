ValueSet: MESModeConsultationVS
Id: mes-mode-consultation
Title: "Modes de consultation gérés par Mon espace santé"
Description: "Sous-ensemble de la nomenclature ActEncounterCode gérés par Mon espace santé : consultation au cabinet (AMB), à domicile (HH) ou téléconsultation (VR). Un créneau peut porter une combinaison de ces valeurs."
* ^status = #draft
* $v3-ActCode#AMB "ambulatory"
* $v3-ActCode#HH "home health"
* $v3-ActCode#VR "virtual"
