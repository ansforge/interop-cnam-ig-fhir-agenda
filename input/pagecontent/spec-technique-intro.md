<div style="background-color: #f0f0f0; border-left: 4px solid #666; padding: 10px 15px; margin-bottom: 15px;">
<b>Contenu technique</b> : cette section s'adresse aux développeurs et aux intégrateurs.
</div>

### Introduction technique

Cette section présente les spécifications techniques de l'API Agenda de Mon espace santé :

* la [vue d'ensemble](spec-technique-vue-ensemble.html) décrit les ressources FHIR profilées (éléments, cardinalités, types) et les nomenclatures associées ;
* le [flux d'alimentation](spec-technique-flux-alimentation.html) décrit la création et la mise à jour de rendez-vous (requêtes, exemples, réponses et codes d'erreur) ;
* le [flux de consommation](spec-technique-flux-consommation.html) décrit la recherche de rendez-vous dans l'agenda MES d'un usager.

Les profils FHIR sont accessibles dans les [ressources de conformité](artifacts.html). Les URLs canoniques des profils sont de la forme `https://fhir.monespacesante.fr/ref/agenda/StructureDefinition/mes-<ressource>`.

Les échanges nécessitent un appariement préalable de l'usager entre le SNR et MES ainsi que l'authentification et le passage d'identité communs à toutes les APIs MES (voir l'[introduction fonctionnelle](spec-fonctionnelle-intro.html)).
