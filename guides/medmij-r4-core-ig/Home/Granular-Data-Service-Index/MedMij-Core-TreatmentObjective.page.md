---
topic: TreatmentObjective
---

# Retrieve MedMij Core - Treatment objective (zib2020/R4)

## Overview
| | |
| --- | --- |
| **Id** | 87 |
| **Data service name without version (English)** | Retrieve MedMij Core - Treatment objective (zib2020/R4) |
| **Data service name without version (Dutch)** | Verzamelen MedMij Core - Behandeldoel (zib2020/R4) |
| **Data service version** | 1.0.0 |
| **System role(s)** | MMC-TOR-zib2020/R4-1.0.0 (PHR) <br/> MMC-TOB-zib2020/R4-1.0.0 (XIS) |
| **Used in Implementation Guide(s)** | [Dental Care](https://simplifier.net/medmij-r4-dental-care/) |

## Functional model
| | |
| --- | --- |
| **CIM** | [zib TreatmentObjective](https://zibs.nl/wiki/TreatmentObjective-v3.2(2020EN)) |
| **Functional version** | 3.2(2020) |

The functional model can be found on [ART-DECOR](https://decor.nictiz.nl/pub/zib2020bbr/zib2020bbr-html-20260901T075704/tr-2.16.840.1.113883.2.4.3.11.60.121.4.2.13.5-2020-09-01T000000.html). Moreover, the following concepts from the {{pagelink: LogicalModelsIndex, text: Base Logical Model, anchor: MedMijCoreLmBase}} are applicable:

| Concept id | Logical element |
| --- | --- |
| medmij-core-dataelement-115 | IdentificationNumber |
| medmij-core-dataelement-116 | Patient |
| medmij-core-dataelement-117 | HealthcareProvider |
| medmij-core-dataelement-119 | EffectiveDateTime |
| medmij-core-dataelement-123 | CareType |

The corresponding mappings to FHIR of these concepts are provided {{pagelink: TreatmentObjective, text: below, anchor: BaseLogicalModelConceptsMapping}}.

Note that the EffectiveDateTime concept (medmij-core-dataelement-119) is considered the _medically relevant time_ of the TreatmentObjective CIM.

### <a name="SpecificDisplayGuidance"></a> Specific display guidance
#### <a name="PatientFriendlyTerms"></a> Patient-friendly terms
The following table lists patient-friendly terms (in Dutch) that can be used as labels for the concepts in the functional model.

| Concept id | Logical element | Patient-friendly term |
| --- | --- | --- |
| NL-CM:13.5.1 | TreatmentObjective | Zorgplan |
| NL-CM:13.5.5 | DesiredHealthcareResult | Doel behandeling |
| NL-CM:13.5.3 | DesiredHealthCondition | Doel behandeling |
| NL-CM:4.26.6 | StatusDate | Einddatum |
| NL-CM:4.26.4 | Comment | Toelichting <br/> Uitleg |
| NL-CM:4.26.5 | MedicalDevice | Hulpmiddel |
| NL-CM:13.5.4 | Problem | Reden doel |
| medmij-core-dataelement-117 | HealthcareProvider | Zorgorganisatie |
| medmij-core-dataelement-119 | EffectiveDateTime | Datum <br/> Datum en tijd |

#### <a name="PatientFriendlyExplanations"></a> Patient-friendly explanations
The following table lists patient-friendly explanations (in Dutch) that can be used to give more guidance on the meaning of the concepts in the functional model.

| Concept id | Logical element | Patient-friendly explanation |
| --- | --- | --- |
| NL-CM:4.26.6 | StatusDate | Dit is de datum waarop het doel behaald moet zijn. |

#### <a name="DesiredHealthcareResultCondition"></a> DesiredHealthcareResult and DesiredHealthCondition
The DesiredHealthcareResult (NL-CM:13.5.5) and DesiredHealthCondition (NL-CM:13.5.3) concepts can both be shown in the same column in the TreatmentObjective overview within the PHR, as only one of these can be populated. In both cases, the FHIR element `Goal.description.text` contains the relevant value. Note that in the latter case, this element should contain the content of (at least) the StatusName (NL-CM:4.26.2) and StatusValue (NL-CM:4.26.3) concepts.

#### <a name="Priority"></a> Priority
In the functional model defined above there is no concept for conveying the priority of a treatment objective (and it was deemed unnecessary to introduce a new CIM based on the zib for only this concept). However, if the priority is present in the source system, the `Goal.priority` MAY be populated accordingly, and a PHR MAY choose to display it.

## Technical specification
| | |
| --- | --- |
| **FHIR profile(s)** | [http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) <br/> [http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) <br/> [http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice.Product](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice.Product&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) |
| **FHIR package** | [nictiz.fhir.nl.r4.nl-core](https://simplifier.net/packages/nictiz.fhir.nl.r4.nl-core/0.12.1-beta.1) version 0.12.1-beta.1 or compatible |
| **FHIR version** | R4 |
| **Search request** | `GET [base]/Goal` <br/> Specific guidance on the response message is provided {{pagelink: TreatmentObjective, text: below, anchor: SpecificXISResponseMessage}}. |
| **Must Support** | Goal <ul> <li> `.identifier` <li> `.priority` <li> `.description.text` <li> `.subject` <li> `.startDate` <li> `.target` <li> `.expressedBy` <li> `.addresses` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) </ul> DeviceUseStatement <ul> <li> `.identifier` <li> `.subject` <li> `.timingPeriod` <li> `.device` <li> `.extension:treatmentObjective` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) </ul> Device <ul> <li> `.identifier` <li> `.patient` <li> `.type` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) |
| **CapabilityStatement(s)** | {{pagelink: CapabilityStatementsIndex, text: Treatment Objective (Retrieve), anchor: TreatmentObjectiveRetrieve}} <br/> {{pagelink: CapabilityStatementsIndex, text: Treatment Objective (Serve), anchor: TreatmentObjectiveServe}} |

The FHIR profiles are included below.

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-TreatmentObjective}}

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice}}

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-MedicalDevice.Product}}

### <a name="SpecificTechnicalSpecifications"></a> Specific technical specifications
#### <a name="BaseLogicalModelConceptsMapping"></a> Base Logical Model concepts
Note that the relevant concepts from the {{pagelink: LogicalModelsIndex, text: Base Logical Model, anchor: MedMijCoreLmBase}} listed above, are mapped as follows to the Goal resource:

| Concept id | Logical element | FHIR element |
| --- | --- | --- |
| medmij-core-dataelement-115 | IdentificationNumber | `.identifier` |
| medmij-core-dataelement-116 | Patient | `.subject` |
| medmij-core-dataelement-117 | HealthcareProvider | `.expressedBy` (via `PractitionerRole.organization`) |
| medmij-core-dataelement-119 | EffectiveDateTime | `.startDate` |
| medmij-core-dataelement-123 | CareType | `.meta.tag` |

#### <a name="SpecificXISResponseMessage"></a> XIS: response message
Even though the PHR only requests the Goal resources corresponding to the TreatmentObjective CIM, the XIS SHALL include all DeviceUseStatement resources corresponding to the MedicalDevice concept (NL-CM:4.26.5) in the Bundle (provided the medical device data is present in the source system). Moreover, the XIS is encouraged to also include the Device resources referenced from these DeviceUseStatement resources via `.device`, but is not required to do so, as these can alternatively be retrieved by the PHR via a `read`.