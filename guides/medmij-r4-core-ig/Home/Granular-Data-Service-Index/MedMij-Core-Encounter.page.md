---
topic: Encounter
---

# Retrieve MedMij Core - Encounter (zib2020/R4)

## Overview
| | |
| --- | --- |
| **Id** | 84 |
| **Data service name without version (English)** | Retrieve MedMij Core - Encounter (zib2020/R4) |
| **Data service name without version (Dutch)** | Verzamelen MedMij Core - Contact (zib2020/R4) |
| **Data service version** | 1.0.0 |
| **System role(s)** | MMC-ENR-zib2020/R4-1.0.0 (PHR) <br/> MMC-ENB-zib2020/R4-1.0.0 (XIS) |
| **Used in Implementation Guide(s)** | [Dental Care](https://simplifier.net/medmij-r4-dental-care/) |

## Functional model
| | |
| --- | --- |
| **CIM** | [zib Encounter](https://zibs.nl/wiki/Encounter-v4.0.1(2020EN)) |
| **Functional version** | 4.0.1(2020) |

The functional model can be found on [ART-DECOR](https://decor.nictiz.nl/pub/zib2020bbr/zib2020bbr-html-20260901T075704/tr-2.16.840.1.113883.2.4.3.11.60.121.4.2.15.1-2020-09-01T000000.html). Moreover, the following concepts from the {{pagelink: LogicalModelsIndex, text: Base Logical Model, anchor: MedMijCoreLmBase}} are applicable:

| Concept id | Logical element |
| --- | --- |
| medmij-core-dataelement-115 | IdentificationNumber |
| medmij-core-dataelement-116 | Patient |
| medmij-core-dataelement-117 | HealthcareProvider |
| medmij-core-dataelement-123 | CareType |

The corresponding mappings to FHIR of these concepts are provided {{pagelink: Encounter, text: below, anchor: BaseLogicalModelConceptsMapping}}.

Note that the StartDateTime (NL-CM:15.1.3) and EndDateTime (NL-CM:15.1.4) concepts are together considered the _medically relevant period_ of the Encounter CIM.

### <a name="SpecificDisplayGuidance"></a> Specific display guidance
#### <a name="PatientFriendlyTerms"></a> Patient-friendly terms
The following table lists patient-friendly terms (in Dutch) that can be used as labels for the concepts in the functional model.

| Concept id | Logical element | Patient-friendly term |
| --- | --- | --- |
| NL-CM:15.1.1 | Encounter | Contact |
| NL-CM:15.1.2 | ContactType | Type contact |
| NL-CM:15.1.7 | ContactWith | Contact met <br/> Zorgverlener |
| NL-CM:15.1.8 | Location | Locatie |
| NL-CM:15.1.3 | StartDateTime | Begindatum <br/> Begindatum en -tijd |
| NL-CM:15.1.4 | EndDateTime | Einddatum <br/> Einddatum en -tijd |
| NL-CM:15.1.13 | ContactReason | Reden contact |
| NL-CM:15.1.6 | Problem | Reden contact |
| NL-CM:15.1.11 | Procedure | Reden contact |
| NL-CM:15.1.12 | DeviatingResult | Reden contact |
| NL-CM:15.1.17 | CommentContactReason | Toelichting reden contact <br/> Uitleg reden contact |
| NL-CM:15.1.14 | Origin | Herkomst |
| NL-CM:15.1.16 | Destination | Bestemming |
| medmij-core-dataelement-117 | HealthcareProvider | Zorgorganisatie |

## Technical specification
| | |
| --- | --- |
| **FHIR profile(s)** | [http://nictiz.nl/fhir/StructureDefinition/nl-core-Encounter](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-Encounter&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) |
| **FHIR package** | [nictiz.fhir.nl.r4.nl-core](https://simplifier.net/packages/nictiz.fhir.nl.r4.nl-core/0.12.1-beta.1) version 0.12.1-beta.1 or compatible |
| **FHIR version** | R4 |
| **Search request** | `GET [base]/Encounter` |
| **Must Support** | <ul> <li> `.identifier` <li> `.subject` <li> `.participant.individual` <li> `.period` <li> `.reasonReference` <li> `.location.location` <li> `.serviceProvider` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) |
| **CapabilityStatement(s)** | {{pagelink: CapabilityStatementsIndex, text: Encounter (Retrieve), anchor: EncounterRetrieve}} <br/> {{pagelink: CapabilityStatementsIndex, text: Encounter (Serve), anchor: EncounterServe}} |

The FHIR profile is included below.

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-Encounter}}

### <a name="SpecificTechnicalSpecifications"></a> Specific technical specifications
#### <a name="BaseLogicalModelConceptsMapping"></a> Base Logical Model concepts
Note that the relevant concepts from the {{pagelink: LogicalModelsIndex, text: Base Logical Model, anchor: MedMijCoreLmBase}} listed above, are mapped as follows to the Encounter resource:

| Concept id | Logical element | FHIR element |
| --- | --- | --- |
| medmij-core-dataelement-115 | IdentificationNumber | `.identifier` |
| medmij-core-dataelement-116 | Patient | `.subject` |
| medmij-core-dataelement-117 | HealthcareProvider | `.serviceProvider` |
| medmij-core-dataelement-123 | CareType | `.meta.tag` |

#### <a name="ContactType"></a> ContactType
The zib Encounter contains the ContactType concept (NL-CM:15.1.2), for which the NullFlavor _OTH_ is a possible value. Usually, zib concepts of data type CD are mapped on FHIR elements of data type CodeableConcept, in which case the more specific description corresponding to the _OTH_ code can be exchanged via `.text`. However, the ContactType concept is mapped on `Encounter.class`, which has data type Coding. Therefore, it is expected that the specific ContactType descriptions corresponding to the _OTH_ code are exchanged via `Encounter.type(.text)`.