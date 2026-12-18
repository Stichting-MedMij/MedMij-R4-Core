---
topic: Payer
---

# Retrieve MedMij Core - Payer (zib2020/R4)

## Overview
| | |
| --- | --- |
| **Id** | 86 |
| **Data service name without version (English)** | Retrieve MedMij Core - Payer (zib2020/R4) |
| **Data service name without version (Dutch)** | Verzamelen MedMij Core - Betaler (zib2020/R4) |
| **Data service version** | 1.0.0 |
| **System role(s)** | MMC-PAR-zib2020/R4-1.0.0 (PHR) <br/> MMC-PAB-zib2020/R4-1.0.0 (XIS) |
| **Used in Implementation Guide(s)** | [Dental Care](https://simplifier.net/medmij-r4-dental-care/) |

## Functional model
| | |
| --- | --- |
| **CIM** | [zib Payer](https://zibs.nl/wiki/Payer-v3.1.1(2020EN)) |
| **Functional version** | 3.1.1(2020) |

The functional model can be found on [ART-DECOR](https://decor.nictiz.nl/pub/zib2020bbr/zib2020bbr-html-20260901T075704/tr-2.16.840.1.113883.2.4.3.11.60.121.4.2.1.1-2020-09-01T000000.html). Moreover, the following concepts from the {{pagelink: LogicalModelsIndex, text: Base Logical Model, anchor: MedMijCoreLmBase}} are applicable:

| Concept id | Logical element |
| --- | --- |
| medmij-core-dataelement-115 | IdentificationNumber |
| medmij-core-dataelement-116 | Patient |
| medmij-core-dataelement-123 | CareType |

The corresponding mappings to FHIR of these concepts are provided {{pagelink: Payer, text: below, anchor: BaseLogicalModelConceptsMapping}}.

Note that the StartDateTime (NL-CM:1.1.13) and EndDateTime (NL-CM:1.1.14) concepts are together considered the _medically relevant period_ of the Payer CIM (only in case the CIM represents an InsuranceCompany).

### <a name="SpecificDisplayGuidance"></a> Specific display guidance
#### <a name="PatientFriendlyTerms"></a> Patient-friendly terms
The following table lists patient-friendly terms (in Dutch) that can be used as labels for the concepts in the functional model.

| Concept id | Logical element | Patient-friendly term |
| --- | --- | --- |
| NL-CM:1.1.1 | Payer | Betaler |
| NL-CM:1.1.2 | PayerPerson | Betaler |
| NL-CM:1.1.5 | PayerName | Naam betaler |
| NL-CM:1.1.4 | BankInformation | Bankgegevens |
| NL-CM:1.1.9 | BankName | Naam bank |
| NL-CM:1.1.10 | BankCode | Code bank |
| NL-CM:1.1.11 | AccountNumber | Rekeningnummer |
| NL-CM:1.1.3 | InsuranceCompany | Verzekeraar |
| NL-CM:1.1.8 | Insurance | Verzekering |
| NL-CM:1.1.13 | StartDateTime | Begindatum |
| NL-CM:1.1.14 | EndDateTime | Einddatum |
| NL-CM:1.1.15 | InsuranceType | Soort verzekering |
| NL-CM:1.1.7 | IdentificationNumber | Identificatienummer |
| NL-CM:1.1.16 | OrganizationName | Naam verzekeraar |
| NL-CM:1.1.6 | InsurantNumber | Nummer verzekerde |
| NL-CM:1.1.17 | AddressInformation | Adres betaler |
| NL-CM:1.1.12 | ContactInformation | Contactgegevens betaler |

#### <a name="PatientFriendlyExplanations"></a> Patient-friendly explanations
The following table lists patient-friendly explanations (in Dutch) that can be used to give more guidance on the meaning of the concepts in the functional model.

| Concept id | Logical element | Patient-friendly explanation |
| --- | --- | --- |
| NL-CM:1.1.1 | Payer | Dit is de persoon of verzekeraar die de rekening betaalt. |

## Technical specification
| | |
| --- | --- |
| **FHIR profile(s)** | [http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.PayerPerson](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.PayerPerson&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) <br/> [http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.InsuranceCompany](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.InsuranceCompany&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) <br/> [http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer-Organization](https://simplifier.net/resolve?canonical=http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer-Organization&scope=nictiz.fhir.nl.r4.nl-core@0.12.1-beta.1) |
| **FHIR package** | [nictiz.fhir.nl.r4.nl-core](https://simplifier.net/packages/nictiz.fhir.nl.r4.nl-core/0.12.1-beta.1) version 0.12.1-beta.1 or compatible |
| **FHIR version** | R4 |
| **Search request** | `GET [base]/Coverage` |
| **Must Support** | Coverage <ul> <li> `.identifier` <li> `.beneficiary` <li> `.period` <li> `.payor` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) </ul> Organization <ul> <li> `.identifier` <li> `.name` <li> `.meta.tag` (only the {{pagelink: GranularExchange, text: care type, anchor: CareType}}) |
| **CapabilityStatement(s)** | {{pagelink: CapabilityStatementsIndex, text: Payer (Retrieve), anchor: PayerRetrieve}} <br/> {{pagelink: CapabilityStatementsIndex, text: Payer (Serve), anchor: PayerServe}} |

The FHIR profiles are included below.

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.PayerPerson}}

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer.InsuranceCompany}}

{{page:resource-view-tree-zib-no-examples, canonical:http://nictiz.nl/fhir/StructureDefinition/nl-core-Payer-Organization}}

### <a name="SpecificTechnicalSpecifications"></a> Specific technical specifications
#### <a name="BaseLogicalModelConceptsMapping"></a> Base Logical Model concepts
Note that the relevant concepts from the {{pagelink: LogicalModelsIndex, text: Base Logical Model, anchor: MedMijCoreLmBase}} listed above, are mapped as follows to the Coverage resource:

| Concept id | Logical element | FHIR element |
| --- | --- | --- |
| medmij-core-dataelement-115 | IdentificationNumber | `.identifier` |
| medmij-core-dataelement-116 | Patient | `.beneficiary` |
| medmij-core-dataelement-123 | CareType | `.meta.tag` |