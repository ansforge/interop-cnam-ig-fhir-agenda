window.artifactsTableData = {
  "fr": {
    "labels": {
      "type":        "Type",
      "category":    "Catégorie",
      "useGrouping": "Utiliser le regroupement",
      "clearAll":      "Tout effacer",
      "linkToSection": "Lien vers cette section",
      "headings":      "En-têtes",
      "headingsFull":  "Complets",
      "headingsTitle": "Titre",
      "headingsNone":  "Aucun"
    },
    "groupDescriptions": {
      "-str-profile": "<p>Ils définissent les contraintes sur les ressources FHIR pour les systèmes conformes à ce guide d'implémentation.</p>\n"
      ,"-term-valueset": "<p>Ils définissent des ensembles de codes utilisés par les systèmes conformes au présent guide d'implémentation.</p>\n"
      ,"-ex-example": "<p>Il s'agit d'exemples d'instances qui montrent à quoi peuvent ressembler les données produites et consommées par des systèmes conformes au présent guide d'implémentation.</p>\n"
    },
    "rows": [
      { "p":1, "gid":"-str-profile", "g":"Structures: Profils de ressources", "n":"MESFrAppointment", "i":"mes-appointment", "t":"StructureDefinition", "u":"StructureDefinition-mes-appointment.html", "r":"StructureDefinition/mes-appointment", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Profils de ressources", "n":"MESFrHealthcareService", "i":"mes-healthcare-service", "t":"StructureDefinition", "u":"StructureDefinition-mes-healthcare-service.html", "r":"StructureDefinition/mes-healthcare-service", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Profils de ressources", "n":"MESFrLocation", "i":"mes-location", "t":"StructureDefinition", "u":"StructureDefinition-mes-location.html", "r":"StructureDefinition/mes-location", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Profils de ressources", "n":"MESFrOrganization", "i":"mes-organization", "t":"StructureDefinition", "u":"StructureDefinition-mes-organization.html", "r":"StructureDefinition/mes-organization", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Profils de ressources", "n":"MESFrPractitioner", "i":"mes-practitioner", "t":"StructureDefinition", "u":"StructureDefinition-mes-practitioner.html", "r":"StructureDefinition/mes-practitioner", "d":"" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Modes de consultation gérés par Mon espace santé", "i":"mes-mode-consultation", "t":"ValueSet", "u":"ValueSet-mes-mode-consultation.html", "r":"ValueSet/mes-mode-consultation", "d":"<p>Sous-ensemble de la nomenclature ActEncounterCode gérés par Mon espace santé : consultation au cabinet (AMB), à domicile (HH) ou téléconsultation (VR). Un créneau peut porter une combinaison de ces valeurs.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminologie: Jeux de valeurs (ValueSets)", "n":"Statuts de rendez-vous gérés par Mon espace santé", "i":"mes-appointment-status", "t":"ValueSet", "u":"ValueSet-mes-appointment-status.html", "r":"ValueSet/mes-appointment-status", "d":"<p>Sous-ensemble des valeurs de la nomenclature AppointmentStatus gérées par Mon espace santé.</p>" },
      { "p":3, "gid":"-ex-example", "g":"Exemple: Exemples d'instances", "n":"Appointment - Rendez-vous auprès d'un praticien", "i":"ExempleMESAppointmentPraticien", "t":"Appointment", "u":"Appointment-ExempleMESAppointmentPraticien.html", "r":"Appointment/ExempleMESAppointmentPraticien", "d":"<p>Exemple de corps de requête pour l'écriture d'un nouveau rendez-vous confirmé auprès du Dr Adam Careful, exerçant au 12 rue Saint Bernard 75015 Paris (téléphone 01457868729), pour le patient d'idpe « 12345 ».</p>" },
      { "p":3, "gid":"-ex-example", "g":"Exemple: Exemples d'instances", "n":"Appointment - Rendez-vous auprès d'un établissement de santé", "i":"ExempleMESAppointmentEtablissement", "t":"Appointment", "u":"Appointment-ExempleMESAppointmentEtablissement.html", "r":"Appointment/ExempleMESAppointmentEtablissement", "d":"<p>Exemple de corps de requête pour l'écriture d'un nouveau rendez-vous confirmé dans le « centre de vaccination covid » au 12 rue de la petite France 75011 Paris (téléphone 0126789643), pour le patient d'idpe « 12345 ».</p>" },
      { "p":3, "gid":"-ex-example", "g":"Exemple: Exemples d'instances", "n":"Bundle - Réponse à la recherche de rendez-vous", "i":"7ba6f061-8f93-46ca-a57e-5839ae9f4b0d", "t":"Bundle", "u":"Bundle-7ba6f061-8f93-46ca-a57e-5839ae9f4b0d.html", "r":"Bundle/7ba6f061-8f93-46ca-a57e-5839ae9f4b0d", "d":"<p>Exemple de Bundle de type searchset retourné par l'API Agenda MES en réponse à une recherche de rendez-vous (<code class=\"language-plaintext highlighter-rouge\">fhir/Appointment?subject.identifier=&lt;AssignAuth|idpe&gt;&amp;date=gt&lt;date_debut&gt;&amp;date=lt&lt;date_fin&gt;</code>).</p>" }
    ]
  },
  "en": {
    "labels": {
      "type":        "Type",
      "category":    "Category",
      "useGrouping": "Use grouping",
      "clearAll":      "Clear all",
      "linkToSection": "Link to this section",
      "headings":      "Headings",
      "headingsFull":  "Full",
      "headingsTitle": "Title",
      "headingsNone":  "None"
    },
    "groupDescriptions": {
      "-str-profile": "<p>These define constraints on FHIR resources for systems conforming to this implementation guide.</p>\n"
      ,"-term-valueset": "<p>These define sets of codes used by systems conforming to this implementation guide.</p>\n"
      ,"-ex-example": "<p>These are example instances that show what data produced and consumed by systems conforming with this implementation guide might look like.</p>\n"
    },
    "rows": [
      { "p":1, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"MESFrAppointment", "i":"mes-appointment", "t":"StructureDefinition", "u":"StructureDefinition-mes-appointment.html", "r":"StructureDefinition/mes-appointment", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"MESFrHealthcareService", "i":"mes-healthcare-service", "t":"StructureDefinition", "u":"StructureDefinition-mes-healthcare-service.html", "r":"StructureDefinition/mes-healthcare-service", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"MESFrLocation", "i":"mes-location", "t":"StructureDefinition", "u":"StructureDefinition-mes-location.html", "r":"StructureDefinition/mes-location", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"MESFrOrganization", "i":"mes-organization", "t":"StructureDefinition", "u":"StructureDefinition-mes-organization.html", "r":"StructureDefinition/mes-organization", "d":"" },
      { "p":1, "gid":"-str-profile", "g":"Structures: Resource Profiles", "n":"MESFrPractitioner", "i":"mes-practitioner", "t":"StructureDefinition", "u":"StructureDefinition-mes-practitioner.html", "r":"StructureDefinition/mes-practitioner", "d":"" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Modes de consultation gérés par Mon espace santé", "i":"mes-mode-consultation", "t":"ValueSet", "u":"ValueSet-mes-mode-consultation.html", "r":"ValueSet/mes-mode-consultation", "d":"<p>Sous-ensemble de la nomenclature ActEncounterCode gérés par Mon espace santé : consultation au cabinet (AMB), à domicile (HH) ou téléconsultation (VR). Un créneau peut porter une combinaison de ces valeurs.</p>" },
      { "p":2, "gid":"-term-valueset", "g":"Terminology: Value Sets", "n":"Statuts de rendez-vous gérés par Mon espace santé", "i":"mes-appointment-status", "t":"ValueSet", "u":"ValueSet-mes-appointment-status.html", "r":"ValueSet/mes-appointment-status", "d":"<p>Sous-ensemble des valeurs de la nomenclature AppointmentStatus gérées par Mon espace santé.</p>" },
      { "p":3, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Appointment - Rendez-vous auprès d'un praticien", "i":"ExempleMESAppointmentPraticien", "t":"Appointment", "u":"Appointment-ExempleMESAppointmentPraticien.html", "r":"Appointment/ExempleMESAppointmentPraticien", "d":"<p>Exemple de corps de requête pour l'écriture d'un nouveau rendez-vous confirmé auprès du Dr Adam Careful, exerçant au 12 rue Saint Bernard 75015 Paris (téléphone 01457868729), pour le patient d'idpe « 12345 ».</p>" },
      { "p":3, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Appointment - Rendez-vous auprès d'un établissement de santé", "i":"ExempleMESAppointmentEtablissement", "t":"Appointment", "u":"Appointment-ExempleMESAppointmentEtablissement.html", "r":"Appointment/ExempleMESAppointmentEtablissement", "d":"<p>Exemple de corps de requête pour l'écriture d'un nouveau rendez-vous confirmé dans le « centre de vaccination covid » au 12 rue de la petite France 75011 Paris (téléphone 0126789643), pour le patient d'idpe « 12345 ».</p>" },
      { "p":3, "gid":"-ex-example", "g":"Example: Example Instances", "n":"Bundle - Réponse à la recherche de rendez-vous", "i":"7ba6f061-8f93-46ca-a57e-5839ae9f4b0d", "t":"Bundle", "u":"Bundle-7ba6f061-8f93-46ca-a57e-5839ae9f4b0d.html", "r":"Bundle/7ba6f061-8f93-46ca-a57e-5839ae9f4b0d", "d":"<p>Exemple de Bundle de type searchset retourné par l'API Agenda MES en réponse à une recherche de rendez-vous (<code class=\"language-plaintext highlighter-rouge\">fhir/Appointment?subject.identifier=&lt;AssignAuth|idpe&gt;&amp;date=gt&lt;date_debut&gt;&amp;date=lt&lt;date_fin&gt;</code>).</p>" }
    ]
  }
};
