This provides a list of changes to the CQF US specification since its initial release

### Version 3.0.0 STU 3 Ballot

#### Compatible, Substantive Changes

* [FHIR-60382](https://jira.hl7.org/browse/FHIR-60382): CumulativeMedicationDuration: Corrected the doses per day calculation for timings that specify `dayOfWeek` together with `timeOfDay` (e.g. 9am on Monday, Wednesday, and Friday is now 3 doses per week, rather than 1 per day)
* [FHIR-60382](https://jira.hl7.org/browse/FHIR-60382): CumulativeMedicationDuration: Corrected a potential divide-by-zero (null result) when a timing has no `timeOfDay`, `frequency`, or `period`
* [FHIR-60382](https://jira.hl7.org/browse/FHIR-60382): CumulativeMedicationDuration: Corrected dose quantity extraction from `doseAndRate.dose`, which previously always resulted in null
* [FHIR-60382](https://jira.hl7.org/browse/FHIR-60382): CumulativeMedicationDuration: Added support for `timing.repeat.when` and `timing.code` (including V3 GTSAbbreviation codes such as BID, TID, QID, QOD, and Q4H) when determining doses per day
* [FHIR-60382](https://jira.hl7.org/browse/FHIR-60382): CumulativeMedicationDuration: Added a `dosesPerDay(Timing)` fluent function and test cases covering `dayOfWeek`, `timeOfDay`, `when`, and `timing.code`
* [FHIR-60383](https://jira.hl7.org/browse/FHIR-60383): CumulativeMedicationDuration: Added a `toDays(Quantity)` fluent function and used it to convert `expectedSupplyDuration` and `daysSupply` to days, so supply durations expressed in units other than days (e.g. `4 'wk'`) are calculated correctly (previously the MedicationRequest calculation used the value without regard to its unit)
* [FHIR-60385](https://jira.hl7.org/browse/FHIR-60385): CumulativeMedicationDuration: Corrected the dose calculation for a `doseRange` with no `high` to use `doseRange.high` directly, rather than the end of the range as an interval (which resulted in the maximum quantity value, and an invalid interval error, rather than null)
* [FHIR-60386](https://jira.hl7.org/browse/FHIR-60386): CumulativeMedicationDuration: Corrected `medicationAdministrationPeriod` to use `effective.toInterval()` so that both `effectiveDateTime` and `effectivePeriod` are handled (previously a `dateTime` effective resulted in null), and to subtract `1 day` rather than `1` when calculating the end of the period (which resulted in a runtime error)
* [FHIR-60387](https://jira.hl7.org/browse/FHIR-60387): CumulativeMedicationDuration: Corrected `rolloutIntervals` to sort the intervals by start (and then end) and ignore null intervals before rolling out, so that intervals that are not provided in date order are rolled out correctly, and a null interval no longer prevents the following interval from being rolled out
* [FHIR-60387](https://jira.hl7.org/browse/FHIR-60387): CumulativeMedicationDuration: Corrected `cumulativeMedicationDuration` to use `return all` when calculating the medication periods, so that dispenses with identical periods (the same start date and days supply) are each rolled out, rather than being reduced to a single period
* [FHIR-60388](https://jira.hl7.org/browse/FHIR-60388): CumulativeMedicationDuration: Removed the non-fluent functions that were deprecated in 2.0.0 in favor of their fluent equivalents: `MedicationRequestPeriod`, `MedicationDispensePeriod`, `MedicationAdministrationPeriod`, `CumulativeDuration`, `RolloutIntervals`, `MedicationPeriod`, and `CumulativeMedicationDuration` (use `medicationRequestPeriod()`, `medicationDispensePeriod()`, `medicationAdministrationPeriod()`, `cumulativeDuration()`, `rolloutIntervals()`, `medicationPeriod()`, and `cumulativeMedicationDuration()` respectively)

### Version 2.0.0

#### Non-Compatible Changes

* [FHIR-56952](https://jira.hl7.org/browse/FHIR-56952): Clinical Trial Organization is unconstrained retrieve 
* [FHIR-56946](https://jira.hl7.org/browse/FHIR-56946): consecutively/consecutivelyFrom naming misleading
* [FHIR-56945](https://jira.hl7.org/browse/FHIR-56945): Observation period logic clarification

#### Compatible, Substantive Changes

* [FHIR-57910](https://jira.hl7.org/browse/FHIR-57910): Update dependency to 6.1.0-derived to align with US Quality Core
* [FHIR-57872](https://jira.hl7.org/browse/FHIR-57872): Document effective time vs specimen collection time on lab tests
* [FHIR-57486](https://jira.hl7.org/browse/FHIR-57486): Add a pattern for "electronically transmitted prescription"
* [FHIR-57446](https://jira.hl7.org/browse/FHIR-57446): Document "evidence of diagnosis during an encounter" pattern
* [FHIR-56992](https://jira.hl7.org/browse/FHIR-56992): Provide additional guidance on determining active status for AllergyIntolerance retroactively
* [FHIR-56984](https://jira.hl7.org/browse/FHIR-56984): More improvements for artifact testing
* [FHIR-56951](https://jira.hl7.org/browse/FHIR-56951): EndsWith is birttle throughout
* [FHIR-56944](https://jira.hl7.org/browse/FHIR-56944): Observation timing concern
* [FHIR-56801](https://jira.hl7.org/browse/FHIR-56801): Re-consider or explain inclusion of US Core sex function
* [FHIR-55600](https://jira.hl7.org/browse/FHIR-55600): Consider claim and explanation of benefit patterns
* [FHIR-53941](https://jira.hl7.org/browse/FHIR-53941): Specify primary code path for all profiles
* [FHIR-53940](https://jira.hl7.org/browse/FHIR-53940): Add fluent functions for CMD
* [FHIR-53939](https://jira.hl7.org/browse/FHIR-53939): Missing sex extension function
* [FHIR-53462](https://jira.hl7.org/browse/FHIR-53462): Consider pregnancy status patterns
* [FHIR-53461](https://jira.hl7.org/browse/FHIR-53461): Consider imaging procedures patterns
* [FHIR-53459](https://jira.hl7.org/browse/FHIR-53459): Add observation patterns for 3 concurrent negative stick test
* [FHIR-53458](https://jira.hl7.org/browse/FHIR-53458): Add patient patterns for birthTime and name

#### Non-Substantive Changes

* [FHIR-58212](https://jira.hl7.org/browse/FHIR-58212): Updated CARIN Blue Button Model Information to 2.2
* [FHIR-57162](https://jira.hl7.org/browse/FHIR-57162): Correct usualName and officialName functions
* [FHIR-57160](https://jira.hl7.org/browse/FHIR-57160): Age functions access Patient context expression
* [FHIR-57136](https://jira.hl7.org/browse/FHIR-57136): Removed UPPARF Questionnaire example
* [FHIR-57136](https://jira.hl7.org/browse/FHIR-57136): add CPT to IP statement 
* [FHIR-57135](https://jira.hl7.org/browse/FHIR-57135): add urgent PA flag 
* [FHIR-57133](https://jira.hl7.org/browse/FHIR-57133): comment on downstream IGs
* [FHIR-57132](https://jira.hl7.org/browse/FHIR-57132): Add provider-burden guardrails
* [FHIR-57067](https://jira.hl7.org/browse/FHIR-57067): USCoreElements is Inconsistent with Simplifying Retrieves to the Same Resource
* [FHIR-57000](https://jira.hl7.org/browse/FHIR-57000): Consider including other formats for declaring dependency on IG
* [FHIR-56999](https://jira.hl7.org/browse/FHIR-56999): Patient Patterns should include patterns for sex
* [FHIR-56997](https://jira.hl7.org/browse/FHIR-56997): Typo: avaiable
* [FHIR-56996](https://jira.hl7.org/browse/FHIR-56996): Logic and timing issues in Pregnancy Status approach
* [FHIR-56995](https://jira.hl7.org/browse/FHIR-56995): Typo: daignosis
* [FHIR-56994](https://jira.hl7.org/browse/FHIR-56994): Invalid CQL for checking COVID in last 3 months
* [FHIR-56993](https://jira.hl7.org/browse/FHIR-56993): Provide additional descriptions and/or heading for specific allergy information
* [FHIR-56991](https://jira.hl7.org/browse/FHIR-56991): Typo --> establish
* [FHIR-56988](https://jira.hl7.org/browse/FHIR-56988): Improve naming conventions
* [FHIR-56962](https://jira.hl7.org/browse/FHIR-56962): URL's Correction
* [FHIR-56961](https://jira.hl7.org/browse/FHIR-56961): Fixing Typos in several sections
* [FHIR-56950](https://jira.hl7.org/browse/FHIR-56950): GetServiceRequestReasonCondition appears to use the wrong field
* [FHIR-56949](https://jira.hl7.org/browse/FHIR-56949): Most recent ServiceRequest functions to not actually define 'most recent'
* [FHIR-56948](https://jira.hl7.org/browse/FHIR-56948): No trivial wrapper principle alignment
* [FHIR-56947](https://jira.hl7.org/browse/FHIR-56947): Improve handling of potential duplicate code returns in systolic function
* [FHIR-56943](https://jira.hl7.org/browse/FHIR-56943): TribalAffiliation function inconsistency
* [FHIR-56942](https://jira.hl7.org/browse/FHIR-56942): Broken link
* [FHIR-56940](https://jira.hl7.org/browse/FHIR-56940): "complete" Definition in USCoreCommon Simplification
* [FHIR-56939](https://jira.hl7.org/browse/FHIR-56939): Query Management Page Mostly Empty
* [FHIR-56923](https://jira.hl7.org/browse/FHIR-56923): Clarity needed regarding the Production-use expectations
* [FHIR-56922](https://jira.hl7.org/browse/FHIR-56922): Broken internal links in QA report
* [FHIR-56921](https://jira.hl7.org/browse/FHIR-56921): Inconsistent hyphenation of "prior authorization"
* [FHIR-56920](https://jira.hl7.org/browse/FHIR-56920): Unclear wording: "stable as of publication versions"
* [FHIR-56861](https://jira.hl7.org/browse/FHIR-56861): Incorrect code "Positive" for ObservationInterpretation
* [FHIR-56421](https://jira.hl7.org/browse/FHIR-56421): Missing Hyperlink under Observation Elements in Observation Patterns
* [FHIR-53938](https://jira.hl7.org/browse/FHIR-53938): Version is not declared in CQL content
* [FHIR-53574](https://jira.hl7.org/browse/FHIR-53574): URL of USCore ModelInfo is incorrect
* [FHIR-53485](https://jira.hl7.org/browse/FHIR-53485): Correct frequency result in ToDaily
* [FHIR-53460](https://jira.hl7.org/browse/FHIR-53460): Consider updates to allergies patterns

### Version 2.0.0-ballot

#### Compatible, Substantive Changes

* [FHIR-53462](https://jira.hl7.org/browse/FHIR-53462): Added pregnancy patterns
    * [Pregnancy Status](patterns-observation.html#pregnancy-status)
    * [Pregnancy Intent](patterns-observation.html#pregnancy-intent)
* [FHIR-53461](https://jira.hl7.org/browse/FHIR-53461): Added imaging patterns
    * [Imaging Procedures](patterns-service.html#imaging-procedures)
* [FHIR-53459](https://jira.hl7.org/browse/FHIR-53459): Added observation patterns
    * [Status](patterns-observation.html#status)
    * [Category](patterns-observation.html#category)
    * [Interpretation](patterns-observation.html#interpretation)
    * [Timings](patterns-observation.html#timings)
    * [Consecutive Negative Tests](patterns-observation.html#three-consecutive-negative-stick-tests)
* [FHIR-53458](https://jira.hl7.org/browse/FHIR-53458): Added patient name and age patterns
    * [Patient Name](patterns-patient.html#patient-name)
    * [Patient Birthdate](patterns-patient.html#patient-birthdate)
    * [Patient Age](patterns-patient.html#patient-age)
* [FHIR-53460](https://jira.hl7.org/browse/FHIR-53460): Added allergy patterns
    * [Onset, Abatement, and Prevalence Interval](patterns-allergy.html#onset-abatement-and-prevalence-interval)
    * [Clinical and Verification Status](patterns-allergy.html#clinical-and-verification-status)
* [FHIR-55600](https://jira.hl7.org/browse/FHIR-55600): Added claim and explanation of benefit patterns, and derived model info for USCore 6.1.0, QICore 6.0.0, and CarinBB 2.1.1
    * [Mammography Claim](patterns-claim.html#mammography-claim)
* [FHIR-53941](https://jira.hl7.org/browse/FHIR-53941): Specified primary code path for all profiles in US Core model information
* [FHIR-53940](https://jira.hl7.org/browse/FHIR-53940): Added fluent functions for CumulativeMedicationDuration
* [FHIR-53939](https://jira.hl7.org/browse/FHIR-53939): Added fluent function for accessing sex extension on USCore Patient

#### Non-substantive Changes

* [FHIR-53938](https://jira.hl7.org/browse/FHIR-53938): Declared version in all library content
* [FHIR-53485](https://jira.hl7.org/browse/FHIR-53485): Corrected frequency result in ToDaily

### Version 1.0.0

The following changes were applied as a result of comments received during the 1.0.0 ballot

#### Non-Compatible (Breaking) Changes

* [FHIR-50432](https://jira.hl7.org/browse/FHIR-50432) Improved name handling functions for Patient and Practitioner resources

#### Compatible, Substantive Changes

* [FHIR-50719](https://jira.hl7.org/browse/FHIR-50719) Add slice and extension functions to USCoreCommon
* [FHIR-50718](https://jira.hl7.org/browse/FHIR-50718) Support derived model info
* [FHIR-50505](https://jira.hl7.org/browse/FHIR-50505) Updated US Core reference to version 7 and provided guidance on usage of prior versions

#### Non-Substantive

* [FHIR-50835](https://jira.hl7.org/browse/FHIR-50835) Fixed errors in MDOBA questionnaire example
* [FHIR-50826](https://jira.hl7.org/browse/FHIR-50826) Fixed errors in GMTP test cases
* [FHIR-50823](https://jira.hl7.org/browse/FHIR-50823) Fixed errors in GMTP test cases
* [FHIR-50741](https://jira.hl7.org/browse/FHIR-50741) Restored examples and documented IP concerns
* [FHIR-50722](https://jira.hl7.org/browse/FHIR-50722) Restored examples
* [FHIR-50720](https://jira.hl7.org/browse/FHIR-50720) Condition isActive() should not be used in retrospective use cases
* [FHIR-50684](https://jira.hl7.org/browse/FHIR-50684) Clarified UseContext being Bold (Section 7.1.1)
* [FHIR-50683](https://jira.hl7.org/browse/FHIR-50683) Fixed Typo in section 4.3
* [FHIR-50646](https://jira.hl7.org/browse/FHIR-50646) Emphasize standardized libraries of CQL will reduce burden
* [FHIR-50557](https://jira.hl7.org/browse/FHIR-50557) Corrected Inconsistent references to DTR Implementation Guide
* [FHIR-50556](https://jira.hl7.org/browse/FHIR-50556) Added Link to Clinical Practice Guidelines IG is mis-labeled
* [FHIR-50555](https://jira.hl7.org/browse/FHIR-50555) Change Log is now a top-level menu item
* [FHIR-50554](https://jira.hl7.org/browse/FHIR-50554) Fixed Multiple URLs are not hyperlinks
* [FHIR-50553](https://jira.hl7.org/browse/FHIR-50553) Updated DTR sequence diagram
* [FHIR-50552](https://jira.hl7.org/browse/FHIR-50552) Clarified tooling support
* [FHIR-50551](https://jira.hl7.org/browse/FHIR-50551) Added link to CMS-0057-F
* [FHIR-50550](https://jira.hl7.org/browse/FHIR-50550) Reorganized use cases menu
* [FHIR-50548](https://jira.hl7.org/browse/FHIR-50548) Corrected standards status to 'Informative' throughout
* [FHIR-50507](https://jira.hl7.org/browse/FHIR-50507) Reorganized specification menu
* [FHIR-50506](https://jira.hl7.org/browse/FHIR-50506) Clarified Scope of the IG
* [FHIR-50503](https://jira.hl7.org/browse/FHIR-50503) Expanded examples for other Use Cases
* [FHIR-50502](https://jira.hl7.org/browse/FHIR-50502) Expanded documentation of Testing Scope
* [FHIR-50501](https://jira.hl7.org/browse/FHIR-50501) Expanded documentation on Authoring Common CQL Assets
* [FHIR-50434](https://jira.hl7.org/browse/FHIR-50434) Clarified how test resources can be obtained
* [FHIR-50431](https://jira.hl7.org/browse/FHIR-50431) Corrected standards status to Informative throughout
* [FHIR-50430](https://jira.hl7.org/browse/FHIR-50430) Clarified scope and purpose of the IG
* [FHIR-50244](https://jira.hl7.org/browse/FHIR-50244) Corrected example link
* [FHIR-50226](https://jira.hl7.org/browse/FHIR-50226) Corrected example link

### Version 1.0.0-ballot

This is the initial version of the CQF US implementation guide, based on FHIR version 4.0.1 and US Core 3.1.1.