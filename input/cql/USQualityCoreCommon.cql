/*
@description: Common terminologies and functions used in USQualityCore-based CQL artifacts
@comment: The modelinfo included with the published IG is using [derived modelinfo](https://hl7.org/fhir/uv/cql/using-modelinfo.html#derived-modelinfo)
to enable reuse of data elements and libraries defined in the [US Core](https://hl7.org/fhir/us/core)
and [US CQL](https://hl7.org/fhir/us/cql) Common IGs. This library is derived from the QICoreCommon shared library used in FHIR-based
quality measure specifications. However, most of the functionality that was defined in QICoreCommon is now either in [FHIRCommon](https://hl7.org/fhir/uv/cql/Library-FHIRCommon.html)
or [USCoreCommon](https://hl7.org/fhir/us/cql/Library-USCoreCommon.html).

NOTE: This library was originally published in US Quality Core 0.5.0. Subsequent review
as part of measure authoring has identified several issues. To support immediate use of the 
update library, it was released in MADiE as CQMUSQualityCoreCommon. This library is based on
that released version. However, it cannot be included in this IG because the published 0.5.0
already depends on the previous published version of US CQL, so that creates a circular dependency.

So, at least for the 0.5.0 publication, the USQualityCoreCommon library cannot be homed in this IG.
*/
library USQualityCoreCommon version '3.0.0-cibuild'

using USQualityCore version '0.5.0'
using USCore version '6.1.0-derived'
using FHIR version '4.0.1'

include hl7.fhir.uv.cql.FHIRHelpers version '4.0.1'
include hl7.fhir.uv.cql.FHIRCommon version '2.0.0'

codesystem "ActCode": 'http://terminology.hl7.org/CodeSystem/v3-ActCode'
codesystem "TaskCodeSystem": 'http://hl7.org/fhir/CodeSystem/task-code'

// Encounter Class Codes
code "ambulatory": 'AMB' from ActCode display 'ambulatory'
code "emergency": 'EMER' from ActCode display 'emergency'
code "field": 'FLD' from ActCode display 'field'
code "home health": 'HH' from ActCode display 'home health'
code "inpatient encounter": 'IMP' from ActCode display 'inpatient encounter'
code "inpatient acute": 'ACUTE' from ActCode display 'inpatient acute'
code "inpatient non-acute": 'NONAC' from ActCode display 'inpatient non-acute'
code "observation encounter": 'OBSENC' from ActCode display 'observation encounter'
code "pre-admission": 'PRENC' from ActCode display 'pre-admission'
code "short stay": 'SS' from ActCode display 'short stay'
code "virtual": 'VR' from ActCode display 'Virtual'

//Task codes
code "Fulfill": 'fulfill' from "TaskCodeSystem" display 'Fulfill'

context Patient

/*
@description: Returns the value set referenced by the [notDoneValueSet](http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-notDoneValueSet)
extension of the given CodeableConcept, if present
@comment: US Quality Core negation profiles (such as ServiceNotRequested and ProcedureNotDone) use this extension on the code
to indicate that none of the codes in the referenced value set were performed or requested.
*/
define fluent function notDoneValueSet(codeableConcept FHIR.CodeableConcept):
  codeableConcept.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-notDoneValueSet').value as FHIR.canonical

/*
@description: Returns the extent of the activity described by the given CodeableConcept, either the CodeableConcept, or a ValueSet
@comment: If the given CodeableConcept has a [codeOptions](https://hl7.org/fhir/extensions/StructureDefinition-codeOptions.html)
extension, this function returns the value set it references (as a CQL ValueSet), indicating that the activity may be any
of the codes in the value set. Otherwise, if it has a US Quality Core
[notDoneValueSet](http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-notDoneValueSet) extension,
the extension used by the US Quality Core negation profiles, this function returns the value set that extension references.
Otherwise, this function returns the CodeableConcept.
@seealso: [Activity Extent](https://hl7.org/fhir/uv/cql/patterns.html#activity-extent)

NOTE: This function is correcting an issue with the USQualityCoreCommon version.
It will be corrected in the next publication, but until then, do not use USQualityCoreCommon,
use the functions in CQMConcepts.

NOTE: This function has moved to FHIRCommon in the Using CQL With FHIR STU 3 Publication, but this
version does not have the notDoneValueSet fallback. That extension has been replaced in the next
version of US Quality Core with the codeOptions extension, so that part doesn't need to be in the
next version of these libraries.
*/
define fluent function toActivityExtent(codeableConcept FHIR.CodeableConcept):
  // A single if, not a nested one: the translator types `if A then ValueSet else if B then ValueSet else
  // CodeableConcept` as ValueSet, casting the CodeableConcept to null
  if Coalesce(codeableConcept.codeOptions(), codeableConcept.notDoneValueSet()) is not null
    then Coalesce(codeableConcept.codeOptions(), codeableConcept.notDoneValueSet()).toValueSet()
    else codeableConcept

/*
@description: Returns the value of the recorded extension for a Communication Not Done
*/
define fluent function recorded(communicationNotDone USQualityCore.CommunicationNotDone):
  communicationNotDone.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-recorded').value as FHIR.dateTime

/*
@description: Returns the negated activity extent for a Communication Not Done
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function topicExtent(communicationNotDone USQualityCore.CommunicationNotDone):
  communicationNotDone.topic.toActivityExtent()

/*
@description: Returns the value of the doNotPerformReason extension for a Device Not Requested
*/
define fluent function doNotPerformReason(deviceNotRequested USQualityCore.DeviceNotRequested):
  deviceNotRequested.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-doNotPerformReason').value as FHIR.CodeableConcept

/*
@description: Returns the value of the doNotPerform extension for a Device Not Requested
*/
define fluent function doNotPerform(deviceNotRequested USQualityCore.DeviceNotRequested):
  deviceNotRequested.modifierExt('http://hl7.org/fhir/5.0/StructureDefinition/extension-DeviceRequest.doNotPerform').value as FHIR.boolean

/*
@description: Returns the negated activity extent for a Device Not Requested
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function codeExtent(deviceNotRequested USQualityCore.DeviceNotRequested):
  deviceNotRequested.code.toActivityExtent()

/*
@description: Returns the value of the abatement extension for a condition of a FamilyMemberHistory
@comment: The extension is on the condition (FamilyMemberHistory.condition), not on the FamilyMemberHistory itself.
*/
define fluent function abatement(condition USQualityCore.FamilyMemberHistory.Condition):
  condition.ext('http://hl7.org/fhir/StructureDefinition/familymemberhistory-abatement').value as Choice<FHIR.date, FHIR.Age, FHIR.boolean>

/*
@description: Returns the value of the severity extension for a condition of a FamilyMemberHistory
@comment: The extension is on the condition (FamilyMemberHistory.condition), not on the FamilyMemberHistory itself.
*/
define fluent function severity(condition USQualityCore.FamilyMemberHistory.Condition):
  condition.ext('http://hl7.org/fhir/StructureDefinition/familymemberhistory-severity').value as FHIR.CodeableConcept

/*
@description: Returns the negated activity extent for an Immunization Not Done
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function vaccineCodeExtent(immunizationNotDone USQualityCore.ImmunizationNotDone):
  immunizationNotDone.vaccineCode.toActivityExtent()

/*
@description: Returns the value of the recorded extension for a Medication Administration Not Done
*/
define fluent function recorded(medicationAdministrationNotDone USQualityCore.MedicationAdministrationNotDone):
  medicationAdministrationNotDone.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-recorded').value as FHIR.dateTime

/*
@description: Returns the negated activity extent for a Medication Administration Not Done
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function medicationExtent(medicationAdministrationNotDone USQualityCore.MedicationAdministrationNotDone):
  medicationAdministrationNotDone.medication.toActivityExtent()

/*
@description: Returns the value of the recorded extension for a Medication Dispense Declined
*/
define fluent function recorded(medicationDispenseDeclined USQualityCore.MedicationDispenseDeclined):
  medicationDispenseDeclined.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-recorded').value as FHIR.dateTime

/*
@description: Returns the negated activity extent for a Medication Dispense Declined
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function medicationExtent(medicationDispenseDeclined USQualityCore.MedicationDispenseDeclined):
  (medicationDispenseDeclined.medication as FHIR.CodeableConcept).toActivityExtent()

/*
@description: Returns the negated activity extent for a Medication Not Requested
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function medicationExtent(medicationNotRequested USQualityCore.MedicationNotRequested):
  medicationNotRequested.medication.toActivityExtent()

/*
@description: Returns the notDoneReason for an ObservationCancelled
*/
define fluent function notDoneReason(observationCancelled USQualityCore.ObservationCancelled):
  observationCancelled.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-notDoneReason').value as FHIR.CodeableConcept

/*
@description: Returns the negated activity extent for an ObservationCancelled
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function codeExtent(observationCancelled USQualityCore.ObservationCancelled):
  observationCancelled.code.toActivityExtent()

/*
@description: Returns the value of the recorded extension for a Procedure or a Procedure Not Done
@comment: One function for both profiles, not an overload for each: both are FHIR Procedures at run time, so
the Java engine (5.5.0) can't choose between two overloads and fails with "Ambiguous call to operator".
*/
define fluent function recorded(procedure FHIR.Procedure):
  procedure.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-recorded').value as FHIR.dateTime

/*
@description: Returns the negated activity extent for a Procedure Not Done
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function codeExtent(procedureNotDone USQualityCore.ProcedureNotDone):
  procedureNotDone.code.toActivityExtent()

/*
@description: Returns the value of the reasonRefused extension for a Service Not Requested
*/
define fluent function reasonRefused(serviceNotRequested USQualityCore.ServiceNotRequested):
  serviceNotRequested.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-doNotPerformReason').value as FHIR.CodeableConcept

/*
@description: Returns the negated activity extent for a Service Not Requested
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function codeExtent(serviceNotRequested USQualityCore.ServiceNotRequested):
  serviceNotRequested.code.toActivityExtent()

/*
@description: Returns the negated activity extent for a Task Rejected
@seealso: [Negation In US Quality Core](negation.html)
*/
define fluent function codeExtent(taskRejected USQualityCore.TaskRejected):
  taskRejected.code.toActivityExtent()

/*
@description: Returns the value of the presentOnAdmission extension
*/
define fluent function presentOnAdmission(diagnosis USQualityCore.Encounter.Diagnosis):
  diagnosis.ext('http://fhir.org/guides/onc/us-quality-core/StructureDefinition/us-quality-core-encounter-diagnosisPresentOnAdmission').value as FHIR.CodeableConcept
