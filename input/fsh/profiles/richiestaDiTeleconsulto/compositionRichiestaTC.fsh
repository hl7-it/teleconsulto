Profile: CompositionRichiestaTeleconsulto
Parent: Composition
Id: CompositionRichiestaTeleconsulto
Description: "Profilo della Composition utilizzata nel contesto della Richiesta di Teleconsulto"
* ^status = #draft
* ^version = "1.0.0"
* ^experimental = true

* identifier 1..
* identifier ^short = "Identificatore indipendente dalla versione."

* status ^short = "Stato di completezza della risorsa Composition. Lo stato della risorsa rappresenta anche lo stato del documento."
* status ^definition = "Lo stato della Composition si sviluppa generalmente solo attraverso questo elenco: passa da preliminary a final e poi può passare a amended (ovvero modificato)."

* type from vsTipologiaDocumentale (required)
* type ^short = "Tipo di Composition."

* date ^short = "Data di modifica del documento."

* author only Reference(PractitionerRoleTeleconsulto or PractitionerTeleconsulto)
* author ^short = "Autore della Composition (Medico Richiedente)."

* title ^short = "Titolo del documento"
* title 1..1
* title = "Richiesta di Teleconsulto" (exactly)

* attester ^slicing.discriminator.type = #value
* attester ^slicing.discriminator.path = "mode"
* attester ^slicing.rules = #open
* attester ^short = "Professionisti che attestano la validità del documento. Se la risorsa è creata a fine documentale uno degli attester dovrebbe essere il firmatario, ovvero chi allega la firma digitale al documento."
* attester contains legalAuthenticator 1..1
* attester[legalAuthenticator].mode = #legal (exactly)
* attester[legalAuthenticator].time 1..
* attester[legalAuthenticator].time ^short = "Data e ora della firma del referto."
* attester[legalAuthenticator].party 1..
* attester[legalAuthenticator].party only Reference(PractitionerRoleTeleconsulto or PractitionerTeleconsulto)

* relatesTo ^short = "Ulteriori documenti correlati"

* section.title ^short = "Titolo della sezione."
* section.code ^short = "Codice della sezione."

* type = http://loinc.org#85208-7 (exactly)

// Slicing delle sezioni interne
* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.rules = #open
* section ^slicing.ordered = false
* section contains
    richiestaTeleconsulto 1..1 and
    diagnosi 0..1 // la diagnosi potrebbe non essere presente al momento della richiesta di teleconsulto

* section.entry 1..

* section[richiestaTeleconsulto] ^sliceName = "richiestaTeleconsulto"
* section[richiestaTeleconsulto].entry only Reference(ServiceRequestRichiestaTeleconsulto)
* section[richiestaTeleconsulto].entry 1..*
* section[richiestaTeleconsulto].code = $loinc#11488-4

* section[diagnosi] ^sliceName = "diagnosi"
* section[diagnosi].entry only Reference(ObservationTeleconsulto)
* section[diagnosi].entry ^short = "Diagnosi o sospetto diagnostico che ha portato alla richiesta di teleconsulto"
* section[diagnosi].entry 1..*
* section[diagnosi].code = $loinc#29299-5

