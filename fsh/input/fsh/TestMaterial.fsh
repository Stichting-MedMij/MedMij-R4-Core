// FHIR test instances in FSH format for MedMij Core

Instance: MedMijCore-ASAScore-1-Jansen
InstanceOf: http://medmij.nl/fhir/StructureDefinition/medmij-core-ASAScore
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Observatie: ASA-score<br/>Patiënt: Anita Jansen-van Dijk<br/>Datum/Tijd: 2022-02-11 10:43<br/>Score: ASA-score 2<br/>Uitgevoerd door: D. de Ruiter, Tandarts</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "96da11cb-5072-4365-9ff2-9133ab95904e"
* status = #final
* code = $SCT#413347006 "bevinding betreffende lichamelijke toestand volgens classificatie van American Society of Anesthesiologists"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* effectiveDateTime = "2022-02-11T10:43:00+01:00"
* performer = Reference(MedMijCore-PractitionerRole-De-Ruiter) "D. de Ruiter, Tandarts"
  * type = "PractitionerRole"
* valueCodeableConcept = $SCT#413496000 "ASA-score 2"
* note
  * text = "Allergisch voor hooikoorts, rookt 12 sigaretten per dag, gebruikt medicatie Cetirizine"

Instance: MedMijCore-ASAScore-2-Jansen
InstanceOf: http://medmij.nl/fhir/StructureDefinition/medmij-core-ASAScore
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Observatie: ASA-score<br/>Patiënt: Anita Jansen-van Dijk<br/>Datum/Tijd: 2022-04-11 09:15<br/>Score: ASA-score 3<br/>Uitgevoerd door: D. de Ruiter, Tandarts</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "d290cecc-5e93-4e71-939f-7cf60f52ab1b"
* status = #final
* code = $SCT#413347006 "bevinding betreffende lichamelijke toestand volgens classificatie van American Society of Anesthesiologists"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* effectiveDateTime = "2022-04-11T09:15:00+02:00"
* performer = Reference(MedMijCore-PractitionerRole-De-Ruiter) "D. de Ruiter, Tandarts"
  * type = "PractitionerRole"
* valueCodeableConcept = $SCT#413497009 "ASA-score 3"
* note
  * text = "Acute luchtwegklachten bij hooikoorts; rookt nog; Cetirizine onvoldoende werkzaam. Extra voorzichtigheid bij lokale anesthesie."

Instance: MedMijCore-ASAScore-3-Jansen
InstanceOf: http://medmij.nl/fhir/StructureDefinition/medmij-core-ASAScore
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Observatie: ASA-score<br/>Patiënt: Anita Jansen-van Dijk<br/>Datum/Tijd: 2015-01-01<br/>Score: ASA-score 1</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "ce68e627-ef88-411d-9401-d7f6fd751c34"
* status = #final
* code = $SCT#413347006 "bevinding betreffende lichamelijke toestand volgens classificatie van American Society of Anesthesiologists"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* effectiveDateTime = "2015-01-01"
* valueCodeableConcept = $SCT#413495001 "ASA-score 1"

Instance: MedMijCore-Encounter-1-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Encounter
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Type contact: Second opinion<br/>Patiënt: Anita Jansen-van Dijk<br/>Begindatum: 2023-07-22 09:00<br/>Einddatum: 2023-07-22 09:30<br/>Status: Afgerond<br/>Locatie: Praktijklocatie Lindenhof</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "8f52785b-73e4-432d-9732-812c458da947"
* status = #finished
* class = $NullFlavor#OTH "Anders"
* type
  * text = "Second opinion"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* participant
  * individual = Reference(MedMijCore-PractitionerRole-De-Ruiter) "D. de Ruiter, Tandarts"
    * type = "PractitionerRole"
* period
  * start = "2023-07-22T09:00:00+02:00"
  * end = "2023-07-22T09:30:00+02:00"
* reasonReference[problem] = Reference(MedMijCore-Problem-1-Jansen) "Cariës rechterkies"
  * type = "Condition"
  * extension[commentContactReason]
    * valueString = "Second opinion vanwege aanhoudende klachten en afwijkende parodontale screening"
* hospitalization
  * dischargeDisposition = $SCT#264362003 "thuis"  
* location
  * location = Reference(MedMijCore-Location-Praktijklocatie-Lindenhof) "Praktijklocatie Lindenhof"
    * type = "Location"
* serviceProvider = Reference(MedMijCore-Organization-Mondzorgcentrum-Lindenhof) "Mondzorgcentrum Lindenhof"
  * type = "Organization"

Instance: MedMijCore-Encounter-2-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Encounter
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Type contact: Restauratieve behandeling<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Afgerond<br/>Locatie: Praktijklocatie Lindenhof</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "78527342-6a1c-4a33-a3c8-3b33a8a6051a"
* status = #finished
* class = $NullFlavor#OTH "Anders"
* type
  * text = "Restauratieve behandeling"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* location
  * location = Reference(MedMijCore-Location-Praktijklocatie-Lindenhof) "Praktijklocatie Lindenhof"
    * type = "Location"

Instance: MedMijCore-Payer-InsuranceCompany-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.InsuranceCompany
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Verzekering: Horizon<br/>Patiënt: Anita Jansen-van Dijk<br/>Begindatum: 2022-01-01<br/>Einddatum: 2024-01-01<br/>Status: Actief<br/>Betaler: Zorgverzekeraar Horizon N.V.</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "d8000838-3aa4-4afc-8db7-e16ba12a67d9"
* status = #active
* type = $Verzekeringssoort#AT "Aanvullend + tand"
* subscriberId = "01234567"
* beneficiary = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* period
  * start = "2022-01-01"
  * end = "2024-01-01"
* payor = Reference(MedMijCore-Organization-Horizon) "Zorgverzekeraar Horizon N.V."
  * type = "Organization"

Instance: MedMijCore-Payer-Person-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.PayerPerson
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Verzekering: zelf betalen<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Actief<br/>Betaler: Anita Jansen-van Dijk</div>"
* extension[bankInformation]
  * extension[bankName]
    * valueString = "RABO"
  * extension[bankCode]
    * valueString = "RABO21NL"
  * extension[accountNumber]
    * valueString = "NL21RABO0001234567"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "93578ded-469a-4b02-9835-88f949f04b32"
* status = #active
* type = $Verzekeringstype#pay "Pay"
* beneficiary = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* payor = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"

Instance: MedMijCore-Organization-Horizon
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer-Organization
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Organisatie: Zorgverzekeraar Horizon<br/>Adres: Dennenlaan 40, 9993 XX Arnhem</div>"
* identifier[uzovi]
  * system = "http://fhir.nl/fhir/NamingSystem/uzovi"
  * value = "9911"
* name = "Zorgverzekeraar Horizon N.V."
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Dennenlaan 40"
    * extension[streetName]
      * valueString = "Dennenlaan"
    * extension[houseNumber]
      * valueString = "40"
  * city = "Arnhem"
  * postalCode = "9993 XX"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"

Instance: MedMijCore-TreatmentObjective-1-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Behandeldoel: Gewenste gezondheidstoestand: gaatje in je tand of kies, specifiek doel: normaal<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Actief<br/>Prioriteit: Hoog</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "dcc5a61e-c302-4aa3-acc3-837c0edb8882"
* lifecycleStatus = #active
* priority = $GoalPriority#high-priority "High Priority"
* description
  * text = "Gewenste gezondheidstoestand: gaatje in je tand of kies, specifiek doel: normaal"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* target
  * measure = $SCT#80967001 "gaatje in je tand of kies"
  * detailCodeableConcept = $SCT#17621005 "normaal"
  * dueDate = "2022-04-11"
* addresses = Reference(MedMijCore-Problem-1-Jansen) "Cariës rechterkies"
  * type = "Condition"
* note
  * text = "Caviteiten in de rechterkies restaureren met composiet."

Instance: MedMijCore-TreatmentObjective-2-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective
Usage: #example
* meta
  * tag = $VektisAGB#8700 "Mondhygiënisten"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Behandeldoel: Verbeteren mondhygiëne en tandsteenreductie<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Actief<br/>Prioriteit: Laag</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "7ea2de10-5d3f-4d7a-a4e5-1eb786ff212c"
* lifecycleStatus = #active
* priority = $GoalPriority#low-priority "Low Priority"
* description
  * text = "Verbeteren mondhygiëne en tandsteenreductie"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"

Instance: MedMijCore-TreatmentObjective-3-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Behandeldoel: Gewenste gezondheidstoestand: kan kauwen, specifiek doel: geen probleem met kauwen<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Actief<br/>Prioriteit: Hoog<br/>Probleem: Cariës rechterkies<br/>Toelichting: Na restauratie van de cariës in de rechterkies moet kauwen weer klachtenvrij zijn.</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "fa269297-4e4b-44b7-bff2-a83530298981"
* lifecycleStatus = #active
* description
  * text = "Gewenste gezondheidstoestand: kan kauwen, specifiek doel: geen probleem met kauwen"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* target
  * measure = $SCT#288919008 "kan kauwen"
  * detailCodeableConcept = $SCT#162019007 "geen probleem met kauwen"
  * dueDate = "2022-04-11"
* addresses = Reference(MedMijCore-Problem-1-Jansen) "Cariës rechterkies"
  * type = "Condition"
* note
  * text = "Na restauratie van de cariës in de rechterkies moet kauwen weer klachtenvrij zijn."

Instance: MedMijCore-TreatmentObjective-4-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Behandeldoel: Gewenste gezondheidstoestand: kan kauwen, specifiek doel: geen probleem met kauwen<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Actief<br/>Prioriteit: Hoog<br/>Probleem: Malocclusie met scheefstand van de snijtand linksboven<br/>Toelichting: Na extractie snijtand linksboven en orthodontische behandeling met vaste beugel moet het kauwen weer klachtenvrij zijn.</div>"
* identifier
  * system = "https://orthodontiepraktijk-dijkstra.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "9fe343ae-b170-4a5f-9491-9fb9eaebca23"
* lifecycleStatus = #active
* priority = $GoalPriority#high-priority "High Priority"
* description
  * text = "Gewenste gezondheidstoestand: kan kauwen, specifiek doel: geen probleem met kauwen"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* target
  * measure = $SCT#288919008 "kan kauwen"
  * detailCodeableConcept = $SCT#162019007 "geen probleem met kauwen"
  * dueDate = "2025-08-01"
* addresses = Reference(MedMijCore-Problem-2-Jansen) "Malocclusie met scheefstand van de snijtand linksboven"
  * type = "Condition"
* note
  * text = "Na extractie snijtand linksboven en orthodontische behandeling met vaste beugel moet het kauwen weer klachtenvrij zijn."

Instance: MedMijCore-MedicalDevice-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Medisch hulpmiddel: Vaste multibracket-beugel bovenboog<br/>Patiënt: Anita Jansen-van Dijk<br/>Status: Actief<br/>Begindatum: 2024-02-01<br/>Einddatum: 2025-08-01<br/>Anatomische locatie: Bovenste tandboog<br/>Indicatie: Malocclusie met scheefstand van de snijtand linksboven<br/>Zorgverlener: B. Dijkstra, Orthodontist<br/>Locatie: Orthodontiepraktijk Dijkstra</div>"
* extension[healthProfessional]
  * valueReference = Reference(MedMijCore-PractitionerRole-Dijkstra) "B. Dijkstra, Orthodontist"
    * type = "PractitionerRole"
* extension[location]
  * valueReference = Reference(MedMijCore-Location-Orthodontiepraktijk-Dijkstra) "Orthodontiepraktijk Dijkstra"
    * type = "Location"
* extension[treatmentObjective]
  * valueReference = Reference(MedMijCore-TreatmentObjective-4-Jansen) "Behandeldoel: Gewenste gezondheidstoestand: kan kauwen, specifiek doel: geen probleem met kauwen"
    * type = "Goal"
* identifier
  * system = "https://orthodontiepraktijk-dijkstra.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "5912d4cf-3d7e-4d8c-8b01-b787c42c98db"
* status = #active
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* timingPeriod
  * start = "2024-02-01"
  * end = "2025-08-01"
* device = Reference(MedMijCore-MedicalDevice-Product-Jansen) "Vaste multibracket-beugel bovenboog"
  * type = "Device"
* reasonReference[indication] = Reference(MedMijCore-Problem-2-Jansen) "Malocclusie met scheefstand van de snijtand linksboven"
  * type = "Condition"
* bodySite = $SCT#39481002 "bovenste tandboog"
* note
  * text = "Vaste multibracket-beugel in de bovenboog geplaatst na paro-stabilisatie en extractie; controle elke zes weken."

Instance: MedMijCore-MedicalDevice-Product-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice.Product
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Product: Vaste multibracket-beugel bovenboog<br/>Patiënt: Anita Jansen-van Dijk<br/>Producttype: Orthodontische apparatuur<br/>ProductID: (01)08712345678906(11)240115(17)290115(10)ORTHO24A(21)BVDS0001</div>"
* identifier[gs1ProductID]
  * system = $GS1GTIN
  * value = "08712345678906"
* udiCarrier[gs1UdiCarrier]
  * deviceIdentifier = "08712345678906"
  * issuer = $GS1GTIN
  * carrierHRF = "(01)08712345678906(11)240115(17)290115(10)ORTHO24A(21)BVDS0001"
* manufactureDate = "2024-01-15"
* expirationDate = "2029-01-15"
* lotNumber = "ORTHO24A"
* serialNumber = "BVDS0001"
* type = $SCT#25742001 "orthodontische apparatuur"
* patient = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* note
  * text = "Vaste multibracket-beugel voor de bovenboog"

Instance: MedMijCore-Problem-1-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Problem
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Probleem: Cariës rechterkies<br/>Patiënt: Anita Jansen-van Dijk<br/>Begindatum: 2022-02-11<br/>Klinische status: Actief<br/>Verificatiestatus: Bevestigd<br/>Vastgesteld door: D. de Ruiter, Tandarts</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "1ef15a8a-317e-47b4-81bc-107b276d7617"
* clinicalStatus = $ConditionClinicalStatusCodes#active "Active"
* verificationStatus
  * coding = $ConditionVerificationStatus#confirmed "Confirmed"
  * coding[verificationStatusCodelist] = $SCT#410605003 "aanwezigheid bevestigd"
* category[problemType] = $SCT#282291009 "interpretatie van diagnose"
* code
  * coding = $SCT#80967001 "gaatje in je tand of kies"
  * text = "Cariës rechterkies"
* bodySite = $SCT#38199008 "tand en/of kies"
  * extension[laterality]
    * valueCodeableConcept = $SCT#24028007 "rechts"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* onsetDateTime = "2022-02-11"
* recordedDate = "2022-02-11"
* asserter = Reference(MedMijCore-PractitionerRole-De-Ruiter) "D. de Ruiter, Tandarts"
  * type = "PractitionerRole"
* note
  * text = "Caviteiten in de rechterkies op röntgenfoto; restauratieve behandeling gepland."

Instance: MedMijCore-Problem-2-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Problem
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Probleem: Malocclusie met scheefstand van de snijtand linksboven<br/>Patiënt: Anita Jansen-van Dijk<br/>Begindatum: 2023-11-15<br/>Klinische status: Actief<br/>Verificatiestatus: Bevestigd<br/>Vastgesteld door: B. Dijkstra, Orthodontist</div>"
* identifier
  * system = "https://orthodontiepraktijk-dijkstra.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "bc1d99b2-ec22-4ba7-a111-49741b584f03"
* clinicalStatus = $ConditionClinicalStatusCodes#active "Active"
* verificationStatus
  * coding = $ConditionVerificationStatus#confirmed "Confirmed"
  * coding[verificationStatusCodelist] = $SCT#410605003 "aanwezigheid bevestigd"
* category[problemType] = $SCT#282291009 "interpretatie van diagnose"
* code
  * coding = $SCT#47944004 "malocclusie van tanden en/of kiezen"
  * text = "Malocclusie met scheefstand van de snijtand linksboven"
* bodySite = $SCT#39481002 "bovenste tandboog"
* subject = Reference(MedMijCore-Patient-Jansen) "Anita Jansen-van Dijk"
  * type = "Patient"
* onsetDateTime = "2023-11-15"
* recordedDate = "2024-01-01T10:43:00+01:00"
* asserter = Reference(MedMijCore-PractitionerRole-Dijkstra) "B. Dijkstra, Orthodontist"
  * type = "PractitionerRole"
* note
  * text = "Malocclusie met scheefstand van de snijtand linksboven; orthodontische behandeling met vaste beugel gepland na paro-stabilisatie en extractie."

Instance: MedMijCore-Patient-Jansen
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-Patient
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Patiënt: Anita Jansen-van Dijk<br/>Geboortedatum: 2010-03-15<br/>Geslacht: Vrouw<br/>Adres: Achillesstraat 12, 1234 AA Amsterdam, Nederland<br/>Telefoon: +31612345678<br/>E-mail: anitajansen@icloud.com</div>"
* identifier[bsn]
  * system = "http://fhir.nl/fhir/NamingSystem/bsn"
  * value
    * extension[http://hl7.org/fhir/StructureDefinition/data-absent-reason]
      * valueCode = #masked // gemaskeerd BSN
* identifier[1]
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "bb41e5f9-c87b-43ed-91e2-7b74671fb47f"
* name[nameInformation]
  * extension[nameUsage]
    * valueCode = $HumanNameAssemblyOrder#NL4
  * use = #official
  * text = "drs. Anita Jansen-van Dijk"
  * family = "Jansen-van Dijk"
    * extension[lastName]
      * valueString = "Jansen"
    * extension[partnerPrefix]
      * valueString = "van"
    * extension[partnerLastName]
      * valueString = "Dijk"
  * given = "Anita"
    * extension[givenOrInitial]
      * valueCode = #BR
  * prefix = "drs."
* name[nameInformation-GivenName]
  * use = #usual
  * given = "Anita"
* telecom[telephoneNumbers]
  * system = #phone
    * extension[telecomType]
      * valueCodeableConcept = $AddressUse#MC "mobile contact"
  * value = "+31612345678"
  * use = #home
  * extension[comment]
    * valueString = "Bereikbaar na 16.00 uur"
* telecom[emailAddresses]
  * system = #email
  * value = "anitajansen@icloud.com"
  * use = #home
* gender = #female
  * extension[genderCodelist]
    * valueCodeableConcept = $AdministrativeGender#F "Vrouw"
* birthDate = "2010-03-15"
* deceasedBoolean = false
* multipleBirthBoolean = false
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#HP "primary home"
  * use = #home
  * type = #both
  * line = "t/o Achillesstraat 12"
    * extension[streetName]
      * valueString = "Achillesstraat"
    * extension[houseNumber]
      * valueString = "12"
    * extension[houseNumberIndication]
      * valueString = "to"
    * extension[additionalInformation]
      * valueString = "2 hoog achter"
  * city = "Weesp"
  * district = "Amsterdam"
  * postalCode = "1234 AA"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"
* contact
  * relationship[role]
    * coding = $VektisCOD472#24 "Wettelijke vertegenwoordiger"
  * name
    * use = #official
    * text = "J.M. Curator"
    * family = "Curator"
      * extension[lastName]
        * valueString = "Curator"
    * given[0] = "J."
      * extension[givenOrInitial]
        * valueCode = #IN
    * given[1] = "M."
      * extension[givenOrInitial]
        * valueCode = #IN

Instance: MedMijCore-PractitionerRole-De-Ruiter
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthProfessional-PractitionerRole
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Specialisme: Tandartsen, algemeen practicus<br/>Zorgverlener: Ruiter, de<br/>Organisatie: Mondzorgcentrum Lindenhof</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "2837d249-8b89-45fe-a462-c6f6c617a0db"
* practitioner = Reference(MedMijCore-Practitioner-De-Ruiter) "D. de Ruiter"
  * type = "Practitioner"
* organization = Reference(MedMijCore-Organization-Mondzorgcentrum-Lindenhof) "Mondzorgcentrum Lindenhof"
  * type = "Organization"
* specialty[specialty] = $VektisAGB#1200 "Tandartsen, algemeen practicus"

Instance: MedMijCore-Practitioner-De-Ruiter
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthProfessional-Practitioner
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Zorgverlener: D. de Ruiter<br/>BIG-nummer: 12101002<br/>Telefoon: +31612345678<br/>E-mail: deruiter@tandarts.nl<br/>Adres: Simon Smitweg 1, 2353 GA Leiderdorp, Nederland</div>"
* identifier[big]
  * system = "http://fhir.nl/fhir/NamingSystem/big"
  * value = "12101002"
* name[nameInformation]
  * use = #official
  * text = "D. de Ruiter"
  * family = "de Ruiter"
    * extension[prefix]
      * valueString = "de"
    * extension[lastName]
      * valueString = "Ruiter"
  * given = "D."
    * extension[givenOrInitial]
      * valueCode = #IN
* telecom[telephoneNumbers]
  * system = #phone
  * value = "+31612345678"
  * use = #work
* telecom[emailAddresses]
  * system = #email
  * value = "deruiter@tandarts.nl"
  * use = #work
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Simon Smitweg 1"
    * extension[streetName]
      * valueString = "Simon Smitweg"
    * extension[houseNumber]
      * valueString = "1"
  * city = "Leiderdorp"
  * postalCode = "2353 GA"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"

Instance: MedMijCore-Organization-Mondzorgcentrum-Lindenhof
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthcareProvider-Organization
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Organisatie: Mondzorgcentrum Lindenhof<br/>AGB-code: 12999001<br/>Telefoon: +31612345602<br/>E-mail: info@lindenhof-mondzorg.nl<br/>Adres: Meidoornlaan 15, 9991 XX Leiderdorp</div>"
* identifier[agb]
  * system = "http://fhir.nl/fhir/NamingSystem/agb-z"
  * value = "12999001"
* type = $VektisAGB#1200 "Tandartsen"
* name = "Mondzorgcentrum Lindenhof"
* telecom[telephoneNumbers]
  * system = #phone
  * value = "+31612345602"
  * use = #work
* telecom[emailAddresses]
  * system = #email
  * value = "info@lindenhof-mondzorg.nl"
  * use = #work
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Meidoornlaan 15"
    * extension[streetName]
      * valueString = "Meidoornlaan"
    * extension[houseNumber]
      * valueString = "15"
  * city = "Leiderdorp"
  * postalCode = "9991 XX"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"

Instance: MedMijCore-Location-Praktijklocatie-Lindenhof
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthcareProvider
Usage: #example
* meta
  * tag = $VektisAGB#1200 "Tandartsen"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Locatie: Praktijklocatie Lindenhof<br/>Telefoon: 0881234567<br/>Adres: Heideweg 3, 9992 XX Leiderdorp<br/>Beherende organisatie: Mondzorgcentrum Lindenhof</div>"
* identifier
  * system = "https://mondzorgcentrum-lindenhof.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "775c8df3-dab4-4059-a7b4-ae4ad9ae99e6"
* name = "Praktijklocatie Lindenhof"
* telecom[telephoneNumbers]
  * system = #phone
  * value = "0881234567"
  * use = #work
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Heideweg 3"
    * extension[streetName]
      * valueString = "Heideweg"
    * extension[houseNumber]
      * valueString = "3"
  * city = "Leiderdorp"
  * postalCode = "9992 XX"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"
* managingOrganization = Reference(MedMijCore-Organization-Mondzorgcentrum-Lindenhof) "Mondzorgcentrum Lindenhof"
  * type = "Organization"

Instance: MedMijCore-PractitionerRole-Dijkstra
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthProfessional-PractitionerRole
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Specialisme: Tandartsspecialisten dentomaxillaire orthopaedie<br/>Zorgverlener: Dijkstra<br/>Organisatie: Orthodontiepraktijk Dijkstra</div>"
* identifier
  * system = "https://orthodontiepraktijk-dijkstra.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "39f7b813-6618-4a2a-aa74-adfc2af9ac69"
* practitioner = Reference(MedMijCore-Practitioner-Dijkstra) "B. Dijkstra"
  * type = "Practitioner"
* organization = Reference(MedMijCore-Organization-Orthodontiepraktijk-Dijkstra) "Orthodontiepraktijk Dijkstra"
  * type = "Organization"
* specialty[specialty] = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"

Instance: MedMijCore-Practitioner-Dijkstra
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthProfessional-Practitioner
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Zorgverlener: B. Dijkstra<br/>BIG-nummer: 12000003<br/>Telefoon: +31612345604<br/>E-mail: dijkstra@orthodontiedijkstra.nl<br/>Adres: Stationsstraat 18, 4611 XX Bergen op Zoom, Nederland</div>"
* identifier[big]
  * system = "http://fhir.nl/fhir/NamingSystem/big"
  * value = "12000003"
* name[nameInformation]
  * use = #official
  * text = "B. Dijkstra"
  * family = "Dijkstra"
    * extension[lastName]
      * valueString = "Dijkstra"
  * given = "B."
    * extension[givenOrInitial]
      * valueCode = #IN
* telecom[telephoneNumbers]
  * system = #phone
  * value = "+31612345604"
  * use = #work
* telecom[emailAddresses]
  * system = #email
  * value = "dijkstra@orthodontiedijkstra.nl"
  * use = #work
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Stationsstraat 18"
    * extension[streetName]
      * valueString = "Stationsstraat"
    * extension[houseNumber]
      * valueString = "18"
  * city = "Bergen op Zoom"
  * postalCode = "4611 XX"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"

Instance: MedMijCore-Organization-Orthodontiepraktijk-Dijkstra
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthcareProvider-Organization
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Organisatie: Orthodontiepraktijk Dijkstra<br/>AGB-code: 13004567<br/>Telefoon: 0164123456<br/>E-mail: info@orthodontiedijkstra.nl<br/>Adres: Stationsstraat 18, 4611 XX Bergen op Zoom</div>"
* identifier[agb]
  * system = "http://fhir.nl/fhir/NamingSystem/agb-z"
  * value = "13004567"
* type = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* name = "Orthodontiepraktijk Dijkstra"
* telecom[telephoneNumbers]
  * system = #phone
  * value = "0164123456"
  * use = #work
* telecom[emailAddresses]
  * system = #email
  * value = "info@orthodontiedijkstra.nl"
  * use = #work
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Stationsstraat 18"
    * extension[streetName]
      * valueString = "Stationsstraat"
    * extension[houseNumber]
      * valueString = "18"
  * city = "Bergen op Zoom"
  * postalCode = "4611 XX"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"

Instance: MedMijCore-Location-Orthodontiepraktijk-Dijkstra
InstanceOf: http://nictiz.nl/fhir/StructureDefinition/nl-core-HealthcareProvider
Usage: #example
* meta
  * tag = $VektisAGB#1300 "Tandartsspecialisten dentomaxillaire orthopaedie"
* text
  * status = #generated
  * div = "<div xmlns='http://www.w3.org/1999/xhtml'>Locatie: Orthodontiepraktijk Dijkstra<br/>Telefoon: 0164123456<br/>Adres: Stationsstraat 18, 4611 XX Bergen op Zoom<br/>Beherende organisatie: Orthodontiepraktijk Dijkstra</div>"
* identifier
  * system = "https://orthodontiepraktijk-dijkstra.nl/fhir/NamingSystem/resource-business-identifier"
  * value = "7daa381e-1572-4ca9-b01b-478075bacc42"
* name = "Orthodontiepraktijk Dijkstra"
* telecom[telephoneNumbers]
  * system = #phone
  * value = "0164123456"
  * use = #work
* address
  * extension[addressType]
    * valueCodeableConcept = $AddressUse#WP "work place"
  * use = #work
  * line = "Stationsstraat 18"
    * extension[streetName]
      * valueString = "Stationsstraat"
    * extension[houseNumber]
      * valueString = "18"
  * city = "Bergen op Zoom"
  * postalCode = "4611 XX"
  * country = "Nederland"
    * extension[countryCode]
      * valueCodeableConcept = $ISO3166#NL "Netherlands"
* managingOrganization = Reference(MedMijCore-Organization-Orthodontiepraktijk-Dijkstra) "Orthodontiepraktijk Dijkstra"
  * type = "Organization"