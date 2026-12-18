---
topic: ASAScore
---

# Retrieve MedMij Core - ASA score

## Overview
| | |
| --- | --- |
| **Id** | 83 |
| **Data service name without version (English)** | Retrieve MedMij Core - ASA score |
| **Data service name without version (Dutch)** | Verzamelen MedMij Core - ASA-score |
| **Data service version** | 1.0.0 |
| **System role(s)** | MMC-ASR-1.0.0 (PHR) <br/> MMC-ASB-1.0.0 (XIS) |
| **Used in Implementation Guide(s)** | [Dental Care](https://simplifier.net/medmij-r4-dental-care/) |

## Functional model
| | |
| --- | --- |
| **CIM** | ASAScore (based on [this publication](https://journals.lww.com/anesthesiologyopen/fulltext/10.1097/ao9.0000000000000002~american-society-of-anesthesiologists-statement-on-asa) by the American Society of Anesthesiologists (ASA), as well as a [Dutch version](https://anesthesia.help/nl/condition/praktische-anesthesiologie/asa-classificatie/) of the specification) |
| **Functional version** | 1.4.0 |

The Logical Model is included below.

{{page:resource-lm-view-tree, canonical:http://medmij.nl/fhir/StructureDefinition/medmij-core-lm-ASAScore}}

### <a name="SpecificDisplayGuidance"></a> Specific display guidance
#### <a name="PatientFriendlyTerms"></a> Patient-friendly terms
The following table lists patient-friendly terms (in Dutch) that can be used as labels for the concepts in the functional model.

| Concept id | Logical element | Patient-friendly term |
| --- | --- | --- |
| medmij-core-dataelement-1 | ASAScore | Score gezondheid (ASA) |
| medmij-core-dataelement-117 | HealthcareProvider | Zorgorganisatie |
| medmij-core-dataelement-119 | EffectiveDateTime | Datum <br/> Datum en tijd |
| medmij-core-dataelement-3 | ASAScoreValue | Score gezondheid (ASA) |
| medmij-core-dataelement-4 | Performer | Zorgverlener |
| medmij-core-dataelement-5 | Comment | Toelichting <br/> Uitleg |

#### <a name="PatientFriendlyExplanations"></a> Patient-friendly explanations
The following table lists patient-friendly explanations (in Dutch) that can be used to give more guidance on the meaning of the concepts in the functional model.

| Concept id | Logical element | Patient-friendly explanation |
| --- | --- | --- |
| medmij-core-dataelement-1 | ASAScore | De ASA-classificatie is het classificatiesysteem van de American Society of Anesthesiologists voor fysieke status (algehele medische toestand). |

The following table lists patient-friendly explanations (in Dutch) that can be used next to the value of the ASAScoreValue concept (medmij-core-dataelement-3).

| Code | Display | Patient-friendly explanation |
| --- | --- | --- |
| 413495001 | ASA-score 1 | Gezond |
| 413496000 | ASA-score 2 | Lichte ziekte, zonder beperkingen in het dagelijks leven |
| 413497009 | ASA-score 3 | Ernstige ziekte, met beperkingen in het dagelijks leven |
| 413498004 | ASA-score 4 | Ernstige ziekte die het dagelijks leven sterk beperkt en steeds levensbedreigend is |
| 413499007 | ASA-score 5 | Stervend, overlijden binnen 24 uur zonder operatie |
| 413500003 | ASA-score 6 | Hersendood, organen worden gedoneerd |

## Technical specification
| | |
| --- | --- |
| **FHIR profile(s)** | {{pagelink: FHIRProfilesIndex, text:http://medmij.nl/fhir/StructureDefinition/medmij-core-ASAScore, anchor: MedMijCoreASAScore}} |
| **FHIR package** | [medmij.fhir.nl.r4.core](https://simplifier.net/packages/medmij.fhir.nl.r4.core) version 1.4.0 or compatible |
| **FHIR version** | R4 |
| **Search request** | `GET [base]/Observation?code=http://snomed.info/sct|413347006` |
| **Must Support** | <ul> <li> `.identifier` <li> `.subject` <li> `.effectiveDateTime` <li> `.performer` <li> `.valueCodeableConcept` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) |
| **CapabilityStatement(s)** | {{pagelink: CapabilityStatementsIndex, text: ASA Score (Retrieve), anchor: ASAScoreRetrieve}} <br/> {{pagelink: CapabilityStatementsIndex, text: ASA Score (Serve), anchor: ASAScoreServe}} |

The FHIR profile is included below.

{{page:resource-view-tree-no-examples, canonical:http://medmij.nl/fhir/StructureDefinition/medmij-core-ASAScore}}