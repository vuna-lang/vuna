open Vuna_runtime
type t_TcError = C_TcError_BoolCaseRestriction | C_TcError_CaseBranchTooFewArgs of (string) * (string) | C_TcError_CaptureFuel | C_TcError_CatchAllNotLast | C_TcError_ClauseTooManyPatterns | C_TcError_ClauseUnreachable | C_TcError_DataKindArrows | C_TcError_DefMoreParams | C_TcError_DefParamsMustBeVars | C_TcError_DoUnsupported | C_TcError_FunctionNoClauses | C_TcError_HoleNoExpectedType | C_TcError_ImplicitParamKind | C_TcError_ImpossibleBranchEmptyCtx | C_TcError_ImpossibleBranchIndex | C_TcError_IndexFuel | C_TcError_InstanceHeadNotApp | C_TcError_ConstraintNotDict | C_TcError_InstanceMissingMethod | C_TcError_OrphanInstance | C_TcError_ClassNoParam | C_TcError_NoInstParam | C_TcError_IntStringCaseNeedsFallback | C_TcError_IntStringCaseRestriction | C_TcError_InvalidArrowType | C_TcError_LambdaNoSignature | C_TcError_LambdaTooManyParams | C_TcError_NestedPatterns | C_TcError_NatLiteralOutOfRange | C_TcError_NotInductiveFamily | C_TcError_OnlyCtorPatterns | C_TcError_PatternFuel | C_TcError_RecordsUnsupported | C_TcError_TooManyArgs | C_TcError_TypeLevelArg | C_TcError_TypeMismatchCaseCount | C_TcError_TypeMismatchCtorArity | C_TcError_UniverseLevelNonNegative | C_TcError_AxiomWithDefinition of (string) | C_TcError_BranchTooManyArgs of (string) | C_TcError_CannotProveTermination of (string) | C_TcError_TerminationBudgetExhausted of (string) | C_TcError_CannotRedefineBuiltin of (string) | C_TcError_CannotSolveMetavar of (string) | C_TcError_CannotSolveHigherOrder of (string) | C_TcError_CannotSolveOccurs of (string) | C_TcError_TypeMismatchCaseVars of (string) | C_TcError_DuplicateInstance of (string) | C_TcError_InstanceContextMissing of (string) | C_TcError_SuperclassNotSatisfied of (string) * (string) | C_TcError_OverlappingInstances of (string) | C_TcError_DuplicateSignature of (string) | C_TcError_ExpectedSignature of (string) | C_TcError_ExpectedType of (string) | C_TcError_FfiTypeUnsupported of (string) | C_TcError_EqRequiresEvidence of (string) | C_TcError_InstanceUnknownMethod of (string) | C_TcError_InstanceDuplicateMethod of (string) | C_TcError_NeedsTwoArgs of (string) | C_TcError_NoInstanceFound of (string) | C_TcError_InstanceSearchExhausted of (string) | C_TcError_InterpNoInstance of (string) | C_TcError_NotExhaustive of (string) | C_TcError_SignatureNoDef of (string) | C_TcError_UnknownClass of (string) | C_TcError_UnknownName of (string) | C_TcError_UnsolvedHole of (string) | C_TcError_UnsolvedMetavarInfer of (string) | C_TcError_LinearUnused of (string) | C_TcError_LinearOverused of (string) | C_TcError_ErasedBinderUsed of (string) | C_TcError_MultiplicityImplicit of (string) | C_TcError_MultiplicityTypeDomain of (string) | C_TcError_LinearTypeNeedsOne of (string) | C_TcError_LinearValueNeedsLinearBinder of (string) | C_TcError_LinearTopLevel of (string) | C_TcError_LinearCaptureEscapes of (string) | C_TcError_LinearInNonLinearType of (string) | C_TcError_LinearFieldNeedsLinearFamily of (string) * (string) | C_TcError_UnhandledEffects of (string) | C_TcError_DebugConstructInRelease of (string) | C_TcError_MainArity of (string) | C_TcError_EffResFamilyMissing of (string) | C_TcError_HandleFamilyUnsupported of (string) | C_TcError_AmbiguousCtor of (string) * (string) | C_TcError_AmbiguousName of (string) * (string) | C_TcError_AmbiguousInstance of (string) * (string) | C_TcError_HandleClauseFamilyMismatch of (string) * (string) | C_TcError_AppliedNotType of (string) | C_TcError_CtorDoesNotReturn of (string) * (string) | C_TcError_CtorError of (string) * (string) | C_TcError_CtorWrongIndices of (string) * (string) | C_TcError_CtorNotStrictlyPositive of (string) * (string) | C_TcError_NotClassMethod of (string) * (string) | C_TcError_OpNotDefinedFor of (string) * (string) | C_TcError_OpOnlyIntString of (string) * (string) | C_TcError_UnknownConstructorInCase of (string) * (string) | C_TcError_UnsolvedMetavar of (string) * (string) | C_TcError_TypeMismatch of (string) * (string) | C_TcError_TypeMismatchCaseBranch of (string) * (string) | C_TcError_WhereNeedsSig of (string) * (string) | C_TcError_DerivingViaUnboxedRequired | C_TcError_DerivingViaOnlyNewtype | C_TcError_NewtypeInvalid | C_TcError_RecordDuplicateField | C_TcError_RecordMissingField of (string) | C_TcError_RecordUnknownField of (string) | C_TcError_UnknownRecord of (string) | C_TcError_DeriveCtorFieldCount of (string) | C_TcError_DeriveFieldType of (string) * (string) * (string) | C_TcError_DeriveSingleCtor of (string) | C_TcError_DeriveUnsupportedKind of (string) | C_TcError_DeriveNotEnumerable of (string) | C_TcError_EntryInstanceNotDefault of (string)
and t_TcCode = C_TcCode_TC_uBoolCaseRestriction | C_TcCode_TC_uCaseBranchTooFewArgs | C_TcCode_TC_uCaptureFuel | C_TcCode_TC_uCatchAllNotLast | C_TcCode_TC_uClauseTooManyPatterns | C_TcCode_TC_uClauseUnreachable | C_TcCode_TC_uDataKindArrows | C_TcCode_TC_uDefMoreParams | C_TcCode_TC_uDefParamsMustBeVars | C_TcCode_TC_uDoUnsupported | C_TcCode_TC_uFunctionNoClauses | C_TcCode_TC_uHoleNoExpectedType | C_TcCode_TC_uImplicitParamKind | C_TcCode_TC_uImpossibleBranchEmptyCtx | C_TcCode_TC_uImpossibleBranchIndex | C_TcCode_TC_uIndexFuel | C_TcCode_TC_uInstanceHeadNotApp | C_TcCode_TC_uConstraintNotDict | C_TcCode_TC_uInstanceMissingMethod | C_TcCode_TC_uOrphanInstance | C_TcCode_TC_uClassNoParam | C_TcCode_TC_uNoInstParam | C_TcCode_TC_uIntStringCaseNeedsFallback | C_TcCode_TC_uIntStringCaseRestriction | C_TcCode_TC_uInvalidArrowType | C_TcCode_TC_uLambdaNoSignature | C_TcCode_TC_uLambdaTooManyParams | C_TcCode_TC_uNestedPatterns | C_TcCode_TC_uNatLiteralOutOfRange | C_TcCode_TC_uNotInductiveFamily | C_TcCode_TC_uOnlyCtorPatterns | C_TcCode_TC_uPatternFuel | C_TcCode_TC_uRecordsUnsupported | C_TcCode_TC_uTooManyArgs | C_TcCode_TC_uTypeLevelArg | C_TcCode_TC_uTypeMismatchCaseCount | C_TcCode_TC_uTypeMismatchCtorArity | C_TcCode_TC_uUniverseLevelNonNegative | C_TcCode_TC_uAxiomWithDefinition | C_TcCode_TC_uBranchTooManyArgs | C_TcCode_TC_uCannotProveTermination | C_TcCode_TC_uTerminationBudgetExhausted | C_TcCode_TC_uCannotRedefineBuiltin | C_TcCode_TC_uCannotSolveMetavar | C_TcCode_TC_uCannotSolveHigherOrder | C_TcCode_TC_uCannotSolveOccurs | C_TcCode_TC_uTypeMismatchCaseVars | C_TcCode_TC_uDuplicateInstance | C_TcCode_TC_uInstanceContextMissing | C_TcCode_TC_uSuperclassNotSatisfied | C_TcCode_TC_uOverlappingInstances | C_TcCode_TC_uDuplicateSignature | C_TcCode_TC_uExpectedSignature | C_TcCode_TC_uExpectedType | C_TcCode_TC_uFfiTypeUnsupported | C_TcCode_TC_uEqRequiresEvidence | C_TcCode_TC_uInstanceUnknownMethod | C_TcCode_TC_uInstanceDuplicateMethod | C_TcCode_TC_uNeedsTwoArgs | C_TcCode_TC_uNoInstanceFound | C_TcCode_TC_uInstanceSearchExhausted | C_TcCode_TC_uInterpNoInstance | C_TcCode_TC_uNotExhaustive | C_TcCode_TC_uSignatureNoDef | C_TcCode_TC_uUnknownClass | C_TcCode_TC_uUnknownName | C_TcCode_TC_uUnsolvedHole | C_TcCode_TC_uUnsolvedMetavarInfer | C_TcCode_TC_uLinearUnused | C_TcCode_TC_uLinearOverused | C_TcCode_TC_uErasedBinderUsed | C_TcCode_TC_uMultiplicityImplicit | C_TcCode_TC_uMultiplicityTypeDomain | C_TcCode_TC_uLinearTypeNeedsOne | C_TcCode_TC_uLinearValueNeedsLinearBinder | C_TcCode_TC_uLinearTopLevel | C_TcCode_TC_uLinearCaptureEscapes | C_TcCode_TC_uLinearInNonLinearType | C_TcCode_TC_uLinearFieldNeedsLinearFamily | C_TcCode_TC_uUnhandledEffects | C_TcCode_TC_uDebugConstructInRelease | C_TcCode_TC_uMainArity | C_TcCode_TC_uEffResFamilyMissing | C_TcCode_TC_uHandleFamilyUnsupported | C_TcCode_TC_uAmbiguousCtor | C_TcCode_TC_uAmbiguousName | C_TcCode_TC_uAmbiguousInstance | C_TcCode_TC_uHandleClauseFamilyMismatch | C_TcCode_TC_uAppliedNotType | C_TcCode_TC_uCtorDoesNotReturn | C_TcCode_TC_uCtorError | C_TcCode_TC_uCtorWrongIndices | C_TcCode_TC_uCtorNotStrictlyPositive | C_TcCode_TC_uNotClassMethod | C_TcCode_TC_uOpNotDefinedFor | C_TcCode_TC_uOpOnlyIntString | C_TcCode_TC_uUnknownConstructorInCase | C_TcCode_TC_uUnsolvedMetavar | C_TcCode_TC_uTypeMismatch | C_TcCode_TC_uTypeMismatchCaseBranch | C_TcCode_TC_uWhereNeedsSig | C_TcCode_TC_uDerivingViaUnboxedRequired | C_TcCode_TC_uDerivingViaOnlyNewtype | C_TcCode_TC_uNewtypeInvalid | C_TcCode_TC_uRecordDuplicateField | C_TcCode_TC_uRecordMissingField | C_TcCode_TC_uRecordUnknownField | C_TcCode_TC_uUnknownRecord | C_TcCode_TC_uDeriveCtorFieldCount | C_TcCode_TC_uDeriveFieldType | C_TcCode_TC_uDeriveSingleCtor | C_TcCode_TC_uDeriveUnsupportedKind | C_TcCode_TC_uDeriveNotEnumerable | C_TcCode_TC_uEntryInstanceNotDefault
and t_TcEntry = { f_TcEntry_tcEntryCode : string; f_TcEntry_tcEntryTemplate : string; f_TcEntry_tcEntryDesc : string }

# 165 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Elab_x36_46_x36_TcCode = (B_dClass_dShow.C_Show_Show ((fun sx -> (match sx with
  | C_TcCode_TC_uBoolCaseRestriction -> "TC_BoolCaseRestriction"
  | C_TcCode_TC_uCaseBranchTooFewArgs -> "TC_CaseBranchTooFewArgs"
  | C_TcCode_TC_uCaptureFuel -> "TC_CaptureFuel"
  | C_TcCode_TC_uCatchAllNotLast -> "TC_CatchAllNotLast"
  | C_TcCode_TC_uClauseTooManyPatterns -> "TC_ClauseTooManyPatterns"
  | C_TcCode_TC_uClauseUnreachable -> "TC_ClauseUnreachable"
  | C_TcCode_TC_uDataKindArrows -> "TC_DataKindArrows"
  | C_TcCode_TC_uDefMoreParams -> "TC_DefMoreParams"
  | C_TcCode_TC_uDefParamsMustBeVars -> "TC_DefParamsMustBeVars"
  | C_TcCode_TC_uDoUnsupported -> "TC_DoUnsupported"
  | C_TcCode_TC_uFunctionNoClauses -> "TC_FunctionNoClauses"
  | C_TcCode_TC_uHoleNoExpectedType -> "TC_HoleNoExpectedType"
  | C_TcCode_TC_uImplicitParamKind -> "TC_ImplicitParamKind"
  | C_TcCode_TC_uImpossibleBranchEmptyCtx -> "TC_ImpossibleBranchEmptyCtx"
  | C_TcCode_TC_uImpossibleBranchIndex -> "TC_ImpossibleBranchIndex"
  | C_TcCode_TC_uIndexFuel -> "TC_IndexFuel"
  | C_TcCode_TC_uInstanceHeadNotApp -> "TC_InstanceHeadNotApp"
  | C_TcCode_TC_uConstraintNotDict -> "TC_ConstraintNotDict"
  | C_TcCode_TC_uInstanceMissingMethod -> "TC_InstanceMissingMethod"
  | C_TcCode_TC_uOrphanInstance -> "TC_OrphanInstance"
  | C_TcCode_TC_uClassNoParam -> "TC_ClassNoParam"
  | C_TcCode_TC_uNoInstParam -> "TC_NoInstParam"
  | C_TcCode_TC_uIntStringCaseNeedsFallback -> "TC_IntStringCaseNeedsFallback"
  | C_TcCode_TC_uIntStringCaseRestriction -> "TC_IntStringCaseRestriction"
  | C_TcCode_TC_uInvalidArrowType -> "TC_InvalidArrowType"
  | C_TcCode_TC_uLambdaNoSignature -> "TC_LambdaNoSignature"
  | C_TcCode_TC_uLambdaTooManyParams -> "TC_LambdaTooManyParams"
  | C_TcCode_TC_uNestedPatterns -> "TC_NestedPatterns"
  | C_TcCode_TC_uNatLiteralOutOfRange -> "TC_NatLiteralOutOfRange"
  | C_TcCode_TC_uNotInductiveFamily -> "TC_NotInductiveFamily"
  | C_TcCode_TC_uOnlyCtorPatterns -> "TC_OnlyCtorPatterns"
  | C_TcCode_TC_uPatternFuel -> "TC_PatternFuel"
  | C_TcCode_TC_uRecordsUnsupported -> "TC_RecordsUnsupported"
  | C_TcCode_TC_uTooManyArgs -> "TC_TooManyArgs"
  | C_TcCode_TC_uTypeLevelArg -> "TC_TypeLevelArg"
  | C_TcCode_TC_uTypeMismatchCaseCount -> "TC_TypeMismatchCaseCount"
  | C_TcCode_TC_uTypeMismatchCtorArity -> "TC_TypeMismatchCtorArity"
  | C_TcCode_TC_uUniverseLevelNonNegative -> "TC_UniverseLevelNonNegative"
  | C_TcCode_TC_uAxiomWithDefinition -> "TC_AxiomWithDefinition"
  | C_TcCode_TC_uBranchTooManyArgs -> "TC_BranchTooManyArgs"
  | C_TcCode_TC_uCannotProveTermination -> "TC_CannotProveTermination"
  | C_TcCode_TC_uTerminationBudgetExhausted -> "TC_TerminationBudgetExhausted"
  | C_TcCode_TC_uCannotRedefineBuiltin -> "TC_CannotRedefineBuiltin"
  | C_TcCode_TC_uCannotSolveMetavar -> "TC_CannotSolveMetavar"
  | C_TcCode_TC_uCannotSolveHigherOrder -> "TC_CannotSolveHigherOrder"
  | C_TcCode_TC_uCannotSolveOccurs -> "TC_CannotSolveOccurs"
  | C_TcCode_TC_uTypeMismatchCaseVars -> "TC_TypeMismatchCaseVars"
  | C_TcCode_TC_uDuplicateInstance -> "TC_DuplicateInstance"
  | C_TcCode_TC_uInstanceContextMissing -> "TC_InstanceContextMissing"
  | C_TcCode_TC_uSuperclassNotSatisfied -> "TC_SuperclassNotSatisfied"
  | C_TcCode_TC_uOverlappingInstances -> "TC_OverlappingInstances"
  | C_TcCode_TC_uDuplicateSignature -> "TC_DuplicateSignature"
  | C_TcCode_TC_uExpectedSignature -> "TC_ExpectedSignature"
  | C_TcCode_TC_uExpectedType -> "TC_ExpectedType"
  | C_TcCode_TC_uFfiTypeUnsupported -> "TC_FfiTypeUnsupported"
  | C_TcCode_TC_uEqRequiresEvidence -> "TC_EqRequiresEvidence"
  | C_TcCode_TC_uInstanceUnknownMethod -> "TC_InstanceUnknownMethod"
  | C_TcCode_TC_uInstanceDuplicateMethod -> "TC_InstanceDuplicateMethod"
  | C_TcCode_TC_uNeedsTwoArgs -> "TC_NeedsTwoArgs"
  | C_TcCode_TC_uNoInstanceFound -> "TC_NoInstanceFound"
  | C_TcCode_TC_uInstanceSearchExhausted -> "TC_InstanceSearchExhausted"
  | C_TcCode_TC_uInterpNoInstance -> "TC_InterpNoInstance"
  | C_TcCode_TC_uNotExhaustive -> "TC_NotExhaustive"
  | C_TcCode_TC_uSignatureNoDef -> "TC_SignatureNoDef"
  | C_TcCode_TC_uUnknownClass -> "TC_UnknownClass"
  | C_TcCode_TC_uUnknownName -> "TC_UnknownName"
  | C_TcCode_TC_uUnsolvedHole -> "TC_UnsolvedHole"
  | C_TcCode_TC_uUnsolvedMetavarInfer -> "TC_UnsolvedMetavarInfer"
  | C_TcCode_TC_uLinearUnused -> "TC_LinearUnused"
  | C_TcCode_TC_uLinearOverused -> "TC_LinearOverused"
  | C_TcCode_TC_uErasedBinderUsed -> "TC_ErasedBinderUsed"
  | C_TcCode_TC_uMultiplicityImplicit -> "TC_MultiplicityImplicit"
  | C_TcCode_TC_uMultiplicityTypeDomain -> "TC_MultiplicityTypeDomain"
  | C_TcCode_TC_uLinearTypeNeedsOne -> "TC_LinearTypeNeedsOne"
  | C_TcCode_TC_uLinearValueNeedsLinearBinder -> "TC_LinearValueNeedsLinearBinder"
  | C_TcCode_TC_uLinearTopLevel -> "TC_LinearTopLevel"
  | C_TcCode_TC_uLinearCaptureEscapes -> "TC_LinearCaptureEscapes"
  | C_TcCode_TC_uLinearInNonLinearType -> "TC_LinearInNonLinearType"
  | C_TcCode_TC_uLinearFieldNeedsLinearFamily -> "TC_LinearFieldNeedsLinearFamily"
  | C_TcCode_TC_uUnhandledEffects -> "TC_UnhandledEffects"
  | C_TcCode_TC_uDebugConstructInRelease -> "TC_DebugConstructInRelease"
  | C_TcCode_TC_uMainArity -> "TC_MainArity"
  | C_TcCode_TC_uEffResFamilyMissing -> "TC_EffResFamilyMissing"
  | C_TcCode_TC_uHandleFamilyUnsupported -> "TC_HandleFamilyUnsupported"
  | C_TcCode_TC_uAmbiguousCtor -> "TC_AmbiguousCtor"
  | C_TcCode_TC_uAmbiguousName -> "TC_AmbiguousName"
  | C_TcCode_TC_uAmbiguousInstance -> "TC_AmbiguousInstance"
  | C_TcCode_TC_uHandleClauseFamilyMismatch -> "TC_HandleClauseFamilyMismatch"
  | C_TcCode_TC_uAppliedNotType -> "TC_AppliedNotType"
  | C_TcCode_TC_uCtorDoesNotReturn -> "TC_CtorDoesNotReturn"
  | C_TcCode_TC_uCtorError -> "TC_CtorError"
  | C_TcCode_TC_uCtorWrongIndices -> "TC_CtorWrongIndices"
  | C_TcCode_TC_uCtorNotStrictlyPositive -> "TC_CtorNotStrictlyPositive"
  | C_TcCode_TC_uNotClassMethod -> "TC_NotClassMethod"
  | C_TcCode_TC_uOpNotDefinedFor -> "TC_OpNotDefinedFor"
  | C_TcCode_TC_uOpOnlyIntString -> "TC_OpOnlyIntString"
  | C_TcCode_TC_uUnknownConstructorInCase -> "TC_UnknownConstructorInCase"
  | C_TcCode_TC_uUnsolvedMetavar -> "TC_UnsolvedMetavar"
  | C_TcCode_TC_uTypeMismatch -> "TC_TypeMismatch"
  | C_TcCode_TC_uTypeMismatchCaseBranch -> "TC_TypeMismatchCaseBranch"
  | C_TcCode_TC_uWhereNeedsSig -> "TC_WhereNeedsSig"
  | C_TcCode_TC_uDerivingViaUnboxedRequired -> "TC_DerivingViaUnboxedRequired"
  | C_TcCode_TC_uDerivingViaOnlyNewtype -> "TC_DerivingViaOnlyNewtype"
  | C_TcCode_TC_uNewtypeInvalid -> "TC_NewtypeInvalid"
  | C_TcCode_TC_uRecordDuplicateField -> "TC_RecordDuplicateField"
  | C_TcCode_TC_uRecordMissingField -> "TC_RecordMissingField"
  | C_TcCode_TC_uRecordUnknownField -> "TC_RecordUnknownField"
  | C_TcCode_TC_uUnknownRecord -> "TC_UnknownRecord"
  | C_TcCode_TC_uDeriveCtorFieldCount -> "TC_DeriveCtorFieldCount"
  | C_TcCode_TC_uDeriveFieldType -> "TC_DeriveFieldType"
  | C_TcCode_TC_uDeriveSingleCtor -> "TC_DeriveSingleCtor"
  | C_TcCode_TC_uDeriveUnsupportedKind -> "TC_DeriveUnsupportedKind"
  | C_TcCode_TC_uDeriveNotEnumerable -> "TC_DeriveNotEnumerable"
  | C_TcCode_TC_uEntryInstanceNotDefault -> "TC_EntryInstanceNotDefault"
  | _ -> failwith "DT: impossible branch"
))))

# 165 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Elab_x36_46_x36_TcCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uBoolCaseRestriction, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCaseBranchTooFewArgs, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCaptureFuel, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCatchAllNotLast, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uClauseTooManyPatterns, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uClauseUnreachable, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDataKindArrows, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDefMoreParams, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDefParamsMustBeVars, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDoUnsupported, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uFunctionNoClauses, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uHoleNoExpectedType, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uImplicitParamKind, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uImpossibleBranchEmptyCtx, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uImpossibleBranchIndex, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uIndexFuel, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInstanceHeadNotApp, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uConstraintNotDict, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInstanceMissingMethod, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uOrphanInstance, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uClassNoParam, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNoInstParam, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uIntStringCaseNeedsFallback, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uIntStringCaseRestriction, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInvalidArrowType, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLambdaNoSignature, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLambdaTooManyParams, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNestedPatterns, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNatLiteralOutOfRange, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNotInductiveFamily, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uOnlyCtorPatterns, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uPatternFuel, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uRecordsUnsupported, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTooManyArgs, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTypeLevelArg, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTypeMismatchCaseCount, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTypeMismatchCtorArity, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUniverseLevelNonNegative, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uAxiomWithDefinition, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uBranchTooManyArgs, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCannotProveTermination, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTerminationBudgetExhausted, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCannotRedefineBuiltin, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCannotSolveMetavar, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCannotSolveHigherOrder, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCannotSolveOccurs, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTypeMismatchCaseVars, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDuplicateInstance, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInstanceContextMissing, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uSuperclassNotSatisfied, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uOverlappingInstances, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDuplicateSignature, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uExpectedSignature, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uExpectedType, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uFfiTypeUnsupported, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uEqRequiresEvidence, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInstanceUnknownMethod, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInstanceDuplicateMethod, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNeedsTwoArgs, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNoInstanceFound, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInstanceSearchExhausted, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uInterpNoInstance, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNotExhaustive, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uSignatureNoDef, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnknownClass, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnknownName, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnsolvedHole, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnsolvedMetavarInfer, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearUnused, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearOverused, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uErasedBinderUsed, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uMultiplicityImplicit, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uMultiplicityTypeDomain, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearTypeNeedsOne, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearValueNeedsLinearBinder, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearTopLevel, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearCaptureEscapes, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearInNonLinearType, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uLinearFieldNeedsLinearFamily, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnhandledEffects, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDebugConstructInRelease, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uMainArity, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uEffResFamilyMissing, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uHandleFamilyUnsupported, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uAmbiguousCtor, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uAmbiguousName, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uAmbiguousInstance, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uHandleClauseFamilyMismatch, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uAppliedNotType, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCtorDoesNotReturn, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCtorError, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCtorWrongIndices, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uCtorNotStrictlyPositive, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNotClassMethod, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uOpNotDefinedFor, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uOpOnlyIntString, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnknownConstructorInCase, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnsolvedMetavar, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTypeMismatch, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uTypeMismatchCaseBranch, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uWhereNeedsSig, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDerivingViaUnboxedRequired, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDerivingViaOnlyNewtype, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uNewtypeInvalid, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uRecordDuplicateField, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uRecordMissingField, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uRecordUnknownField, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uUnknownRecord, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDeriveCtorFieldCount, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDeriveFieldType, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDeriveSingleCtor, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDeriveUnsupportedKind, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uDeriveNotEnumerable, (B_dData_dList.C_List__x58__x58_ (C_TcCode_TC_uEntryInstanceNotDefault, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 286 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcCodeText = (fun (c : t_TcCode) -> ((B_dClass_dShow.v_show v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Elab_x36_46_x36_TcCode) c))

# 290 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcCodeOf = (fun (mc0 : t_TcError) -> (match mc0 with
  | C_TcError_EntryInstanceNotDefault (dtb__0) -> C_TcCode_TC_uEntryInstanceNotDefault
  | C_TcError_DeriveNotEnumerable (dtb__1) -> C_TcCode_TC_uDeriveNotEnumerable
  | C_TcError_DeriveUnsupportedKind (dtb__2) -> C_TcCode_TC_uDeriveUnsupportedKind
  | C_TcError_DeriveSingleCtor (dtb__3) -> C_TcCode_TC_uDeriveSingleCtor
  | C_TcError_DeriveFieldType (dtb__4, dtb__5, dtb__6) -> C_TcCode_TC_uDeriveFieldType
  | C_TcError_DeriveCtorFieldCount (dtb__7) -> C_TcCode_TC_uDeriveCtorFieldCount
  | C_TcError_UnknownRecord (dtb__8) -> C_TcCode_TC_uUnknownRecord
  | C_TcError_RecordUnknownField (dtb__9) -> C_TcCode_TC_uRecordUnknownField
  | C_TcError_RecordMissingField (dtb__10) -> C_TcCode_TC_uRecordMissingField
  | C_TcError_RecordDuplicateField -> C_TcCode_TC_uRecordDuplicateField
  | C_TcError_NewtypeInvalid -> C_TcCode_TC_uNewtypeInvalid
  | C_TcError_DerivingViaOnlyNewtype -> C_TcCode_TC_uDerivingViaOnlyNewtype
  | C_TcError_DerivingViaUnboxedRequired -> C_TcCode_TC_uDerivingViaUnboxedRequired
  | C_TcError_WhereNeedsSig (dtb__11, dtb__12) -> C_TcCode_TC_uWhereNeedsSig
  | C_TcError_TypeMismatchCaseBranch (dtb__13, dtb__14) -> C_TcCode_TC_uTypeMismatchCaseBranch
  | C_TcError_TypeMismatch (dtb__15, dtb__16) -> C_TcCode_TC_uTypeMismatch
  | C_TcError_UnsolvedMetavar (dtb__17, dtb__18) -> C_TcCode_TC_uUnsolvedMetavar
  | C_TcError_UnknownConstructorInCase (dtb__19, dtb__20) -> C_TcCode_TC_uUnknownConstructorInCase
  | C_TcError_OpOnlyIntString (dtb__21, dtb__22) -> C_TcCode_TC_uOpOnlyIntString
  | C_TcError_OpNotDefinedFor (dtb__23, dtb__24) -> C_TcCode_TC_uOpNotDefinedFor
  | C_TcError_NotClassMethod (dtb__25, dtb__26) -> C_TcCode_TC_uNotClassMethod
  | C_TcError_CtorNotStrictlyPositive (dtb__27, dtb__28) -> C_TcCode_TC_uCtorNotStrictlyPositive
  | C_TcError_CtorWrongIndices (dtb__29, dtb__30) -> C_TcCode_TC_uCtorWrongIndices
  | C_TcError_CtorError (dtb__31, dtb__32) -> C_TcCode_TC_uCtorError
  | C_TcError_CtorDoesNotReturn (dtb__33, dtb__34) -> C_TcCode_TC_uCtorDoesNotReturn
  | C_TcError_AppliedNotType (dtb__35) -> C_TcCode_TC_uAppliedNotType
  | C_TcError_HandleClauseFamilyMismatch (dtb__36, dtb__37) -> C_TcCode_TC_uHandleClauseFamilyMismatch
  | C_TcError_AmbiguousInstance (dtb__38, dtb__39) -> C_TcCode_TC_uAmbiguousInstance
  | C_TcError_AmbiguousName (dtb__40, dtb__41) -> C_TcCode_TC_uAmbiguousName
  | C_TcError_AmbiguousCtor (dtb__42, dtb__43) -> C_TcCode_TC_uAmbiguousCtor
  | C_TcError_HandleFamilyUnsupported (dtb__44) -> C_TcCode_TC_uHandleFamilyUnsupported
  | C_TcError_EffResFamilyMissing (dtb__45) -> C_TcCode_TC_uEffResFamilyMissing
  | C_TcError_MainArity (dtb__46) -> C_TcCode_TC_uMainArity
  | C_TcError_DebugConstructInRelease (dtb__47) -> C_TcCode_TC_uDebugConstructInRelease
  | C_TcError_UnhandledEffects (dtb__48) -> C_TcCode_TC_uUnhandledEffects
  | C_TcError_LinearFieldNeedsLinearFamily (dtb__49, dtb__50) -> C_TcCode_TC_uLinearFieldNeedsLinearFamily
  | C_TcError_LinearInNonLinearType (dtb__51) -> C_TcCode_TC_uLinearInNonLinearType
  | C_TcError_LinearCaptureEscapes (dtb__52) -> C_TcCode_TC_uLinearCaptureEscapes
  | C_TcError_LinearTopLevel (dtb__53) -> C_TcCode_TC_uLinearTopLevel
  | C_TcError_LinearValueNeedsLinearBinder (dtb__54) -> C_TcCode_TC_uLinearValueNeedsLinearBinder
  | C_TcError_LinearTypeNeedsOne (dtb__55) -> C_TcCode_TC_uLinearTypeNeedsOne
  | C_TcError_MultiplicityTypeDomain (dtb__56) -> C_TcCode_TC_uMultiplicityTypeDomain
  | C_TcError_MultiplicityImplicit (dtb__57) -> C_TcCode_TC_uMultiplicityImplicit
  | C_TcError_ErasedBinderUsed (dtb__58) -> C_TcCode_TC_uErasedBinderUsed
  | C_TcError_LinearOverused (dtb__59) -> C_TcCode_TC_uLinearOverused
  | C_TcError_LinearUnused (dtb__60) -> C_TcCode_TC_uLinearUnused
  | C_TcError_UnsolvedMetavarInfer (dtb__61) -> C_TcCode_TC_uUnsolvedMetavarInfer
  | C_TcError_UnsolvedHole (dtb__62) -> C_TcCode_TC_uUnsolvedHole
  | C_TcError_UnknownName (dtb__63) -> C_TcCode_TC_uUnknownName
  | C_TcError_UnknownClass (dtb__64) -> C_TcCode_TC_uUnknownClass
  | C_TcError_SignatureNoDef (dtb__65) -> C_TcCode_TC_uSignatureNoDef
  | C_TcError_NotExhaustive (dtb__66) -> C_TcCode_TC_uNotExhaustive
  | C_TcError_InterpNoInstance (dtb__67) -> C_TcCode_TC_uInterpNoInstance
  | C_TcError_InstanceSearchExhausted (dtb__68) -> C_TcCode_TC_uInstanceSearchExhausted
  | C_TcError_NoInstanceFound (dtb__69) -> C_TcCode_TC_uNoInstanceFound
  | C_TcError_NeedsTwoArgs (dtb__70) -> C_TcCode_TC_uNeedsTwoArgs
  | C_TcError_InstanceDuplicateMethod (dtb__71) -> C_TcCode_TC_uInstanceDuplicateMethod
  | C_TcError_InstanceUnknownMethod (dtb__72) -> C_TcCode_TC_uInstanceUnknownMethod
  | C_TcError_EqRequiresEvidence (dtb__73) -> C_TcCode_TC_uEqRequiresEvidence
  | C_TcError_FfiTypeUnsupported (dtb__74) -> C_TcCode_TC_uFfiTypeUnsupported
  | C_TcError_ExpectedType (dtb__75) -> C_TcCode_TC_uExpectedType
  | C_TcError_ExpectedSignature (dtb__76) -> C_TcCode_TC_uExpectedSignature
  | C_TcError_DuplicateSignature (dtb__77) -> C_TcCode_TC_uDuplicateSignature
  | C_TcError_OverlappingInstances (dtb__78) -> C_TcCode_TC_uOverlappingInstances
  | C_TcError_SuperclassNotSatisfied (dtb__79, dtb__80) -> C_TcCode_TC_uSuperclassNotSatisfied
  | C_TcError_InstanceContextMissing (dtb__81) -> C_TcCode_TC_uInstanceContextMissing
  | C_TcError_DuplicateInstance (dtb__82) -> C_TcCode_TC_uDuplicateInstance
  | C_TcError_TypeMismatchCaseVars (dtb__83) -> C_TcCode_TC_uTypeMismatchCaseVars
  | C_TcError_CannotSolveOccurs (dtb__84) -> C_TcCode_TC_uCannotSolveOccurs
  | C_TcError_CannotSolveHigherOrder (dtb__85) -> C_TcCode_TC_uCannotSolveHigherOrder
  | C_TcError_CannotSolveMetavar (dtb__86) -> C_TcCode_TC_uCannotSolveMetavar
  | C_TcError_CannotRedefineBuiltin (dtb__87) -> C_TcCode_TC_uCannotRedefineBuiltin
  | C_TcError_TerminationBudgetExhausted (dtb__88) -> C_TcCode_TC_uTerminationBudgetExhausted
  | C_TcError_CannotProveTermination (dtb__89) -> C_TcCode_TC_uCannotProveTermination
  | C_TcError_BranchTooManyArgs (dtb__90) -> C_TcCode_TC_uBranchTooManyArgs
  | C_TcError_AxiomWithDefinition (dtb__91) -> C_TcCode_TC_uAxiomWithDefinition
  | C_TcError_UniverseLevelNonNegative -> C_TcCode_TC_uUniverseLevelNonNegative
  | C_TcError_TypeMismatchCtorArity -> C_TcCode_TC_uTypeMismatchCtorArity
  | C_TcError_TypeMismatchCaseCount -> C_TcCode_TC_uTypeMismatchCaseCount
  | C_TcError_TypeLevelArg -> C_TcCode_TC_uTypeLevelArg
  | C_TcError_TooManyArgs -> C_TcCode_TC_uTooManyArgs
  | C_TcError_RecordsUnsupported -> C_TcCode_TC_uRecordsUnsupported
  | C_TcError_PatternFuel -> C_TcCode_TC_uPatternFuel
  | C_TcError_OnlyCtorPatterns -> C_TcCode_TC_uOnlyCtorPatterns
  | C_TcError_NotInductiveFamily -> C_TcCode_TC_uNotInductiveFamily
  | C_TcError_NatLiteralOutOfRange -> C_TcCode_TC_uNatLiteralOutOfRange
  | C_TcError_NestedPatterns -> C_TcCode_TC_uNestedPatterns
  | C_TcError_LambdaTooManyParams -> C_TcCode_TC_uLambdaTooManyParams
  | C_TcError_LambdaNoSignature -> C_TcCode_TC_uLambdaNoSignature
  | C_TcError_InvalidArrowType -> C_TcCode_TC_uInvalidArrowType
  | C_TcError_IntStringCaseRestriction -> C_TcCode_TC_uIntStringCaseRestriction
  | C_TcError_IntStringCaseNeedsFallback -> C_TcCode_TC_uIntStringCaseNeedsFallback
  | C_TcError_NoInstParam -> C_TcCode_TC_uNoInstParam
  | C_TcError_ClassNoParam -> C_TcCode_TC_uClassNoParam
  | C_TcError_OrphanInstance -> C_TcCode_TC_uOrphanInstance
  | C_TcError_InstanceMissingMethod -> C_TcCode_TC_uInstanceMissingMethod
  | C_TcError_ConstraintNotDict -> C_TcCode_TC_uConstraintNotDict
  | C_TcError_InstanceHeadNotApp -> C_TcCode_TC_uInstanceHeadNotApp
  | C_TcError_IndexFuel -> C_TcCode_TC_uIndexFuel
  | C_TcError_ImpossibleBranchIndex -> C_TcCode_TC_uImpossibleBranchIndex
  | C_TcError_ImpossibleBranchEmptyCtx -> C_TcCode_TC_uImpossibleBranchEmptyCtx
  | C_TcError_ImplicitParamKind -> C_TcCode_TC_uImplicitParamKind
  | C_TcError_HoleNoExpectedType -> C_TcCode_TC_uHoleNoExpectedType
  | C_TcError_FunctionNoClauses -> C_TcCode_TC_uFunctionNoClauses
  | C_TcError_DoUnsupported -> C_TcCode_TC_uDoUnsupported
  | C_TcError_DefParamsMustBeVars -> C_TcCode_TC_uDefParamsMustBeVars
  | C_TcError_DefMoreParams -> C_TcCode_TC_uDefMoreParams
  | C_TcError_DataKindArrows -> C_TcCode_TC_uDataKindArrows
  | C_TcError_ClauseUnreachable -> C_TcCode_TC_uClauseUnreachable
  | C_TcError_ClauseTooManyPatterns -> C_TcCode_TC_uClauseTooManyPatterns
  | C_TcError_CatchAllNotLast -> C_TcCode_TC_uCatchAllNotLast
  | C_TcError_CaptureFuel -> C_TcCode_TC_uCaptureFuel
  | C_TcError_CaseBranchTooFewArgs (dtb__92, dtb__93) -> C_TcCode_TC_uCaseBranchTooFewArgs
  | C_TcError_BoolCaseRestriction -> C_TcCode_TC_uBoolCaseRestriction
  | _ -> failwith "DT: impossible branch"
))

# 407 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcCode = (fun (e : t_TcError) -> (v_tcCodeText (v_tcCodeOf e)))

# 413 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcTemplate = (fun (mc0 : t_TcCode) -> (match mc0 with
  | C_TcCode_TC_uEntryInstanceNotDefault -> "a builtin effect in main's row may only use the default instance (got <0>)"
  | C_TcCode_TC_uMainArity -> "main must not take parameters (got <0>)"
  | C_TcCode_TC_uDebugConstructInRelease -> "<0> is only available in debug builds (remove it before a release build)"
  | C_TcCode_TC_uUnhandledEffects -> "row must be Nil here (the action still has unhandled effects: <0>)"
  | C_TcCode_TC_uLinearFieldNeedsLinearFamily -> "field <0> of non-linear family <1> has a linear type"
  | C_TcCode_TC_uLinearInNonLinearType -> "non-linear type constructor <0> cannot contain a linear value type"
  | C_TcCode_TC_uLinearCaptureEscapes -> "lambda <0> captures a linear value that may escape"
  | C_TcCode_TC_uLinearTopLevel -> "top-level <0> has a linear type (linear values cannot be global)"
  | C_TcCode_TC_uLinearValueNeedsLinearBinder -> "linear value <0> can be bound or passed only at multiplicity 1"
  | C_TcCode_TC_uLinearTypeNeedsOne -> "binder <0> has a linear type (its multiplicity must be 1)"
  | C_TcCode_TC_uMultiplicityTypeDomain -> "binder <0> has a type-level domain, so its multiplicity must be 0"
  | C_TcCode_TC_uMultiplicityImplicit -> "implicit binder <0> must have multiplicity 0"
  | C_TcCode_TC_uErasedBinderUsed -> "binder <0> has multiplicity 0 (it is used at runtime)"
  | C_TcCode_TC_uLinearOverused -> "linear binder <0> must be used exactly once at runtime (it is used more than once)"
  | C_TcCode_TC_uLinearUnused -> "linear binder <0> must be used exactly once at runtime (it is never used)"
  | C_TcCode_TC_uDeriveNotEnumerable -> "cannot derive <0>: type must have no type parameters and only nullary constructors"
  | C_TcCode_TC_uDeriveUnsupportedKind -> "cannot derive <0> (supported: Show, Eq, Ord, Hashable, FromString, FromInt, FromFloat, Enumerate)"
  | C_TcCode_TC_uDeriveSingleCtor -> "cannot derive <0>: type must have exactly one constructor"
  | C_TcCode_TC_uDeriveFieldType -> "cannot derive <0>: field type must be <1> (got <2>)"
  | C_TcCode_TC_uDeriveCtorFieldCount -> "cannot derive <0>: constructor must have exactly one field"
  | C_TcCode_TC_uUnknownRecord -> "unknown record: <0>"
  | C_TcCode_TC_uRecordUnknownField -> "unknown field <0>"
  | C_TcCode_TC_uRecordMissingField -> "missing field <0>"
  | C_TcCode_TC_uRecordDuplicateField -> "duplicate field"
  | C_TcCode_TC_uNewtypeInvalid -> "newtype requires exactly one non-recursive runtime field"
  | C_TcCode_TC_uDerivingViaOnlyNewtype -> "deriving via field is only allowed on newtype declarations"
  | C_TcCode_TC_uDerivingViaUnboxedRequired -> "deriving via field requires a zero-cost single-field wrapper (newtype)"
  | C_TcCode_TC_uWhereNeedsSig -> "where binding <0> needs a type signature (write <1> : <type> before the clause)"
  | C_TcCode_TC_uTypeMismatchCaseBranch -> "type mismatch: case branch <0> vs <1>"
  | C_TcCode_TC_uTypeMismatch -> "type mismatch: expected <0>, got <1>"
  | C_TcCode_TC_uUnsolvedMetavar -> "unsolved metavariable ?<0><1>"
  | C_TcCode_TC_uUnknownConstructorInCase -> "unknown constructor <0> in case <1>"
  | C_TcCode_TC_uOpOnlyIntString -> "<0> is only defined for Int and String (found <1>)"
  | C_TcCode_TC_uOpNotDefinedFor -> "<0> is not defined for <1> (Ord instance required)"
  | C_TcCode_TC_uNotClassMethod -> "<0> is not a method of class <1>"
  | C_TcCode_TC_uCtorNotStrictlyPositive -> "constructor <0> is not strictly positive: <1>"
  | C_TcCode_TC_uCtorWrongIndices -> "constructor <0> has the wrong number of indices for <1>"
  | C_TcCode_TC_uCtorError -> "constructor <0>: <1>"
  | C_TcCode_TC_uCtorDoesNotReturn -> "constructor <0> does not return <1>"
  | C_TcCode_TC_uAppliedNotType -> "expected a type (got <0> applied to these arguments)"
  | C_TcCode_TC_uHandleClauseFamilyMismatch -> "all handle clauses must use constructors of the same operation family (got <0> and <1>)"
  | C_TcCode_TC_uAmbiguousInstance -> "ambiguous instance for <0> (candidates: <1>)"
  | C_TcCode_TC_uAmbiguousName -> "ambiguous name <0> (candidates: <1>)"
  | C_TcCode_TC_uAmbiguousCtor -> "ambiguous constructor <0> (candidates: <1>)"
  | C_TcCode_TC_uHandleFamilyUnsupported -> "effect syntax (perform / handle) supports only op families indexed by their result type (<Op> : params -> Type -> Type with type-valued params); got <0>"
  | C_TcCode_TC_uEffResFamilyMissing -> "cannot find the op family for <0> (expected <Op> : params -> Type -> Type)"
  | C_TcCode_TC_uUnsolvedMetavarInfer -> "cannot infer a type for this expression without an annotation (unsolved metavariable ?<0>)"
  | C_TcCode_TC_uUnsolvedHole -> "unsolved hole <0>"
  | C_TcCode_TC_uUnknownName -> "unknown name <0>"
  | C_TcCode_TC_uUnknownClass -> "unknown class <0> in instance head or constraint"
  | C_TcCode_TC_uSignatureNoDef -> "signature for <0> has no definition"
  | C_TcCode_TC_uNotExhaustive -> "case is not exhaustive: missing <0>"
  | C_TcCode_TC_uInterpNoInstance -> "template interpolation needs an Interp or Show instance for <0> (derive Show, define instance Interp <0>, or convert with show / strFromInt)"
  | C_TcCode_TC_uInstanceSearchExhausted -> "instance search gave up on <0>: recursion budget exhausted (not a missing instance)"
  | C_TcCode_TC_uNoInstanceFound -> "no instance found for <0>"
  | C_TcCode_TC_uNeedsTwoArgs -> "<0> needs exactly two arguments"
  | C_TcCode_TC_uInstanceDuplicateMethod -> "instance declares method <0> more than once (same method, two spellings)"
  | C_TcCode_TC_uInstanceUnknownMethod -> "instance has unknown method <0>"
  | C_TcCode_TC_uEqRequiresEvidence -> "cannot use == or /= on values of type <0> without an Eq instance (derive Eq or bring the Eq class into scope)"
  | C_TcCode_TC_uFfiTypeUnsupported -> "extern type is outside the supported FFI subset: <0>"
  | C_TcCode_TC_uExpectedType -> "expected a type (got <0>)"
  | C_TcCode_TC_uExpectedSignature -> "expected a type signature for <0>"
  | C_TcCode_TC_uDuplicateSignature -> "duplicate signature for <0>"
  | C_TcCode_TC_uOverlappingInstances -> "overlapping instance <0>"
  | C_TcCode_TC_uSuperclassNotSatisfied -> "instance <0> requires superclass instance <1>"
  | C_TcCode_TC_uInstanceContextMissing -> "instance context cannot be satisfied: <0>"
  | C_TcCode_TC_uDuplicateInstance -> "duplicate instance <0>"
  | C_TcCode_TC_uTypeMismatchCaseVars -> "type mismatch: case branch <0> binds a different number of variables"
  | C_TcCode_TC_uCannotSolveOccurs -> "cannot solve metavariable ?<0> (occurs check)"
  | C_TcCode_TC_uCannotSolveHigherOrder -> "cannot solve higher-order metavariable ?<0>"
  | C_TcCode_TC_uCannotSolveMetavar -> "cannot solve metavariable ?<0> (solution would escape its scope)"
  | C_TcCode_TC_uCannotRedefineBuiltin -> "cannot redefine builtin <0>"
  | C_TcCode_TC_uTerminationBudgetExhausted -> "termination analysis gave up on <0>: budget exhausted (not a proof of non-termination)"
  | C_TcCode_TC_uCannotProveTermination -> "cannot prove termination of <0>"
  | C_TcCode_TC_uClauseUnreachable -> "clause is unreachable: the earlier clauses already match every value it matches"
  | C_TcCode_TC_uBranchTooManyArgs -> "branch for constructor <0> has too many arguments"
  | C_TcCode_TC_uAxiomWithDefinition -> "axiom <0> cannot have a definition"
  | C_TcCode_TC_uUniverseLevelNonNegative -> "universe level must be non-negative"
  | C_TcCode_TC_uTypeMismatchCtorArity -> "type mismatch: constructor arguments differ in length"
  | C_TcCode_TC_uTypeMismatchCaseCount -> "type mismatch: case branches differ in number"
  | C_TcCode_TC_uTypeLevelArg -> "Type needs exactly one non-negative level (or none)"
  | C_TcCode_TC_uTooManyArgs -> "too many arguments (not a function)"
  | C_TcCode_TC_uRecordsUnsupported -> "record literal reached elaboration without being lowered to its constructor"
  | C_TcCode_TC_uPatternFuel -> "pattern matrix recursion ran out of fuel"
  | C_TcCode_TC_uOnlyCtorPatterns -> "case supports only constructor patterns"
  | C_TcCode_TC_uNotInductiveFamily -> "case scrutinee is not an inductive family"
  | C_TcCode_TC_uNatLiteralOutOfRange -> "Nat literal is out of range (max is 4611686018427387903)"
  | C_TcCode_TC_uNestedPatterns -> "nested patterns must be constructor patterns"
  | C_TcCode_TC_uLambdaTooManyParams -> "lambda has more parameters than the expected function type"
  | C_TcCode_TC_uLambdaNoSignature -> "cannot infer the type of a lambda without a signature"
  | C_TcCode_TC_uInvalidArrowType -> "invalid arrow type"
  | C_TcCode_TC_uIntStringCaseRestriction -> "case on Int / String accepts only literal or variable patterns"
  | C_TcCode_TC_uIntStringCaseNeedsFallback -> "case on Int / String needs a variable or wildcard fallback branch"
  | C_TcCode_TC_uNoInstParam -> "the @ override requires an implicit String instance parameter"
  | C_TcCode_TC_uClassNoParam -> "classes must have at least one parameter"
  | C_TcCode_TC_uOrphanInstance -> "orphan instance: declare it in the class or head type module"
  | C_TcCode_TC_uInstanceMissingMethod -> "instance is missing a class method implementation"
  | C_TcCode_TC_uConstraintNotDict -> "constraint must be a class application (e.g. Eq a, Convert a b)"
  | C_TcCode_TC_uInstanceHeadNotApp -> "instance head must be a class application (e.g. Show Int)"
  | C_TcCode_TC_uIndexFuel -> "index unification ran out of reduction fuel"
  | C_TcCode_TC_uImpossibleBranchIndex -> "branch is impossible (index constraints are unsatisfiable)"
  | C_TcCode_TC_uImpossibleBranchEmptyCtx -> "branch is impossible (its context contains an empty inductive family)"
  | C_TcCode_TC_uImplicitParamKind -> "implicit parameters must be types or inductive families"
  | C_TcCode_TC_uHoleNoExpectedType -> "cannot infer the type of a hole without an expected type"
  | C_TcCode_TC_uFunctionNoClauses -> "function has no clauses"
  | C_TcCode_TC_uDoUnsupported -> "do block must be lowered to bind applications before elaboration"
  | C_TcCode_TC_uDefParamsMustBeVars -> "definition parameters must be variables"
  | C_TcCode_TC_uDefMoreParams -> "definition has more parameters than its signature"
  | C_TcCode_TC_uDataKindArrows -> "data declaration kind must be a chain of arrows ending in Type"
  | C_TcCode_TC_uClauseTooManyPatterns -> "clause has more patterns than the function arity"
  | C_TcCode_TC_uCatchAllNotLast -> "catch-all branch must come last"
  | C_TcCode_TC_uCaptureFuel -> "linear capture check ran out of reduction fuel (program rejected conservatively)"
  | C_TcCode_TC_uCaseBranchTooFewArgs -> "case branch for constructor <0> is missing fields: <1>"
  | C_TcCode_TC_uBoolCaseRestriction -> "case on Bool accepts only True, False, or variable patterns"
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcDesc = (fun (mc0 : t_TcCode) -> (match mc0 with
  | C_TcCode_TC_uEntryInstanceNotDefault -> "\229\133\165\229\143\163\232\161\140\233\135\140\231\154\132\229\134\133\229\187\186\229\174\191\228\184\187\230\149\136\229\186\148\231\148\168\228\186\134\233\157\158 default \231\154\132\229\174\158\228\190\139\229\144\141\239\188\136entry \229\143\170\233\162\132\232\163\133\233\187\152\232\174\164\229\174\158\228\190\139\239\188\137"
  | C_TcCode_TC_uDeriveNotEnumerable -> "Enumerate \229\143\170\230\142\165\229\143\151\230\151\160\229\143\130\230\149\176\227\128\129\229\133\168\231\169\186\230\158\132\233\128\160\229\173\144\231\154\132 data"
  | C_TcCode_TC_uDeriveUnsupportedKind -> "\228\184\141\230\148\175\230\140\129\232\175\165 deriving \231\177\187\229\158\139"
  | C_TcCode_TC_uDeriveSingleCtor -> "deriving \233\156\128\232\166\129\229\141\149\230\158\132\233\128\160\229\173\144"
  | C_TcCode_TC_uDeriveFieldType -> "deriving \231\154\132\229\173\151\230\174\181\231\177\187\229\158\139\228\184\141\231\172\166"
  | C_TcCode_TC_uDeriveCtorFieldCount -> "deriving \233\156\128\232\166\129\229\141\149\229\173\151\230\174\181\230\158\132\233\128\160\229\173\144"
  | C_TcCode_TC_uUnknownRecord -> "\230\156\170\231\159\165\231\154\132 record"
  | C_TcCode_TC_uRecordUnknownField -> "record \230\156\137\230\156\170\231\159\165\229\173\151\230\174\181"
  | C_TcCode_TC_uRecordMissingField -> "record \231\188\186\229\176\145\229\173\151\230\174\181"
  | C_TcCode_TC_uRecordDuplicateField -> "record \229\173\151\230\174\181\233\135\141\229\164\141"
  | C_TcCode_TC_uNewtypeInvalid -> "newtype \232\166\129\230\177\130\230\147\166\233\153\164\229\144\142\230\129\176\229\165\189\228\184\128\228\184\170\233\157\158\233\128\146\229\189\146\232\191\144\232\161\140\230\151\182\229\173\151\230\174\181"
  | C_TcCode_TC_uDerivingViaOnlyNewtype -> "deriving via field \229\143\170\229\133\129\232\174\184 newtype \229\163\176\230\152\142"
  | C_TcCode_TC_uDerivingViaUnboxedRequired -> "deriving via field \233\156\128\232\166\129\230\152\190\229\188\143\231\154\132\229\141\149\229\173\151\230\174\181 newtype"
  | C_TcCode_TC_uWhereNeedsSig -> "where \231\187\145\229\174\154\231\188\186\229\176\145\231\177\187\229\158\139\231\173\190\229\144\141"
  | C_TcCode_TC_uTypeMismatchCaseBranch -> "\231\177\187\229\158\139\228\184\141\229\140\185\233\133\141\239\188\154case \229\136\134\230\148\175\228\185\139\233\151\180\228\184\141\228\184\128\232\135\180"
  | C_TcCode_TC_uTypeMismatch -> "\231\177\187\229\158\139\228\184\141\229\140\185\233\133\141"
  | C_TcCode_TC_uUnsolvedMetavar -> "\230\156\170\230\177\130\232\167\163\231\154\132\229\133\131\229\143\152\233\135\143"
  | C_TcCode_TC_uUnknownConstructorInCase -> "\229\136\134\230\148\175\231\154\132\230\158\132\233\128\160\229\173\144\228\184\141\229\177\158\228\186\142\232\175\165\230\151\143"
  | C_TcCode_TC_uOpOnlyIntString -> "\232\191\144\231\174\151\231\172\166\229\143\170\229\175\185 Int \229\146\140 String \229\174\154\228\185\137"
  | C_TcCode_TC_uOpNotDefinedFor -> "\232\191\144\231\174\151\231\172\166\230\156\170\229\175\185\232\175\165\231\177\187\229\158\139\229\174\154\228\185\137"
  | C_TcCode_TC_uNotClassMethod -> "\229\144\141\229\173\151\228\184\141\230\152\175\232\175\165\231\177\187\229\158\139\231\177\187\231\154\132\230\150\185\230\179\149"
  | C_TcCode_TC_uCtorNotStrictlyPositive -> "\230\158\132\233\128\160\229\173\144\229\173\151\230\174\181\229\156\168\232\180\159\228\189\141\231\189\174\229\188\149\231\148\168\230\156\172\230\151\143\239\188\136\228\184\141\230\187\161\232\182\179\228\184\165\230\160\188\230\173\163\230\128\167\239\188\137"
  | C_TcCode_TC_uCtorWrongIndices -> "\230\158\132\233\128\160\229\173\144\231\180\162\229\188\149\228\184\170\230\149\176\228\184\141\231\172\166"
  | C_TcCode_TC_uCtorError -> "\230\158\132\233\128\160\229\173\144\229\186\148\231\148\168\229\189\162\230\128\129\228\184\141\229\144\136\230\179\149"
  | C_TcCode_TC_uCtorDoesNotReturn -> "\230\158\132\233\128\160\229\173\144\230\178\161\230\156\137\232\191\148\229\155\158\230\137\128\229\163\176\230\152\142\231\154\132\230\151\143"
  | C_TcCode_TC_uAppliedNotType -> "\229\186\148\231\148\168\231\187\147\230\158\156\228\184\141\230\152\175\231\177\187\229\158\139"
  | C_TcCode_TC_uHandleClauseFamilyMismatch -> "handle \229\173\144\229\143\165\231\154\132\230\158\132\233\128\160\229\173\144\232\183\168 op \230\151\143"
  | C_TcCode_TC_uAmbiguousInstance -> "\229\174\158\228\190\139\230\173\167\228\185\137\239\188\154\229\173\152\229\156\168\229\164\154\228\184\170\229\128\153\233\128\137"
  | C_TcCode_TC_uAmbiguousName -> "\229\144\141\229\173\151\230\173\167\228\185\137\239\188\154\229\173\152\229\156\168\229\164\154\228\184\170\229\128\153\233\128\137"
  | C_TcCode_TC_uAmbiguousCtor -> "\230\158\132\233\128\160\229\173\144\230\173\167\228\185\137\239\188\154\229\173\152\229\156\168\229\164\154\228\184\170\229\128\153\233\128\137"
  | C_TcCode_TC_uHandleFamilyUnsupported -> "handle \232\175\173\230\179\149\228\184\141\230\148\175\230\140\129\232\175\165 op \230\151\143\229\189\162\231\138\182"
  | C_TcCode_TC_uEffResFamilyMissing -> "\230\137\190\228\184\141\229\136\176\230\149\136\229\186\148\231\187\147\230\158\156\230\151\143"
  | C_TcCode_TC_uMainArity -> "main \229\184\166\229\189\162\229\143\130\239\188\136\229\133\165\229\143\163\229\191\133\233\161\187\233\155\182\229\143\130\239\188\137"
  | C_TcCode_TC_uDebugConstructInRelease -> "release \230\158\132\229\187\186\233\135\140\228\189\191\231\148\168 assert\227\128\129todo \231\173\137 debug-only \230\158\132\233\128\160"
  | C_TcCode_TC_uUnhandledEffects -> "\230\149\136\230\158\156\232\191\144\232\161\140\229\133\165\229\143\163\228\187\141\230\156\137\230\156\170\229\164\132\231\144\134\230\149\136\229\186\148\239\188\136\232\161\140\229\191\133\233\161\187\228\184\186 Nil\239\188\137"
  | C_TcCode_TC_uLinearFieldNeedsLinearFamily -> "\233\157\158\231\186\191\230\128\167\230\151\143\231\154\132\229\173\151\230\174\181\228\184\141\232\131\189\230\152\175\231\186\191\230\128\167\231\177\187\229\158\139"
  | C_TcCode_TC_uLinearInNonLinearType -> "\231\186\191\230\128\167\229\128\188\228\184\141\232\131\189\232\191\155\229\133\165\233\157\158\231\186\191\230\128\167\231\177\187\229\158\139\230\158\132\233\128\160\229\173\144"
  | C_TcCode_TC_uLinearCaptureEscapes -> "lambda \230\141\149\232\142\183\231\186\191\230\128\167\229\128\188\228\184\148\229\143\175\232\131\189\233\128\131\233\128\184"
  | C_TcCode_TC_uLinearTopLevel -> "\233\161\182\229\177\130\229\174\154\228\185\137\228\184\141\232\131\189\230\152\175\231\186\191\230\128\167\231\177\187\229\158\139"
  | C_TcCode_TC_uLinearValueNeedsLinearBinder -> "\231\186\191\230\128\167\229\128\188\229\143\170\232\131\189\229\156\168\231\148\168\233\135\143\228\184\186 1 \231\154\132 binder \229\164\132\231\187\145\229\174\154\230\136\150\228\188\160\233\128\146"
  | C_TcCode_TC_uLinearTypeNeedsOne -> "\231\186\191\230\128\167\231\177\187\229\158\139\231\154\132 binder \231\148\168\233\135\143\229\191\133\233\161\187\228\184\186 1"
  | C_TcCode_TC_uMultiplicityTypeDomain -> "\231\177\187\229\158\139\229\177\130 binder \231\154\132\231\148\168\233\135\143\229\191\133\233\161\187\228\184\186 0"
  | C_TcCode_TC_uMultiplicityImplicit -> "\233\154\144\229\188\143 binder \231\154\132\231\148\168\233\135\143\229\191\133\233\161\187\228\184\186 0"
  | C_TcCode_TC_uErasedBinderUsed -> "\231\148\168\233\135\143\228\184\186 0 \231\154\132 binder \229\156\168\232\191\144\232\161\140\230\151\182\232\162\171\228\189\191\231\148\168"
  | C_TcCode_TC_uLinearOverused -> "\231\148\168\233\135\143\228\184\186 1 \231\154\132 binder \229\156\168\232\191\144\232\161\140\230\151\182\228\189\191\231\148\168\229\164\154\228\186\142\228\184\128\230\172\161"
  | C_TcCode_TC_uLinearUnused -> "\231\148\168\233\135\143\228\184\186 1 \231\154\132 binder \229\156\168\232\191\144\232\161\140\230\151\182\230\156\170\228\189\191\231\148\168"
  | C_TcCode_TC_uUnsolvedMetavarInfer -> "\230\151\160\230\179\149\230\142\168\230\150\173\231\177\187\229\158\139\239\188\136\229\173\152\229\156\168\230\156\170\230\177\130\232\167\163\231\154\132\229\133\131\229\143\152\233\135\143\239\188\137"
  | C_TcCode_TC_uUnsolvedHole -> "\230\156\170\229\161\171\229\134\153\231\154\132\230\180\158"
  | C_TcCode_TC_uUnknownName -> "\229\188\149\231\148\168\228\186\134\230\156\170\231\187\145\229\174\154\231\154\132\229\144\141\229\173\151"
  | C_TcCode_TC_uUnknownClass -> "\230\156\170\231\159\165\231\177\187\229\158\139\231\177\187"
  | C_TcCode_TC_uSignatureNoDef -> "\231\173\190\229\144\141\230\178\161\230\156\137\229\175\185\229\186\148\231\154\132\229\174\154\228\185\137"
  | C_TcCode_TC_uNotExhaustive -> "case \232\166\134\231\155\150\230\128\167\228\184\141\232\182\179\239\188\154\231\188\186\229\176\145\229\136\134\230\148\175"
  | C_TcCode_TC_uInterpNoInstance -> "\230\143\146\229\128\188\231\188\186\229\176\145 Interp \230\136\150 Show \229\174\158\228\190\139"
  | C_TcCode_TC_uInstanceSearchExhausted -> "\229\174\158\228\190\139\230\144\156\231\180\162\233\128\146\229\189\146\233\162\132\231\174\151\232\128\151\229\176\189\239\188\140\228\184\141\230\152\175\231\188\186\229\174\158\228\190\139"
  | C_TcCode_TC_uNoInstanceFound -> "\230\137\190\228\184\141\229\136\176\229\174\158\228\190\139"
  | C_TcCode_TC_uNeedsTwoArgs -> "\233\156\128\232\166\129\230\129\176\229\165\189\228\184\164\228\184\170\229\174\158\229\143\130"
  | C_TcCode_TC_uInstanceDuplicateMethod -> "instance \233\135\141\229\164\141\229\163\176\230\152\142\229\144\140\228\184\128\231\177\187\229\158\139\231\177\187\230\150\185\230\179\149\239\188\136\228\184\164\231\167\141\229\134\153\230\179\149\239\188\137"
  | C_TcCode_TC_uInstanceUnknownMethod -> "instance \229\144\171\230\156\170\231\159\165\231\154\132\231\177\187\229\158\139\231\177\187\230\150\185\230\179\149"
  | C_TcCode_TC_uEqRequiresEvidence -> "\231\155\184\231\173\137\230\175\148\232\190\131\233\156\128\232\166\129 Eq \229\174\158\228\190\139\239\188\136\230\178\161\230\156\137\230\179\155\229\158\139\229\133\156\229\186\149\239\188\137"
  | C_TcCode_TC_uFfiTypeUnsupported -> "extern \231\177\187\229\158\139\232\182\133\229\135\186\229\143\151\233\153\144\231\154\132 FFI \229\173\144\233\155\134"
  | C_TcCode_TC_uExpectedType -> "\233\156\128\232\166\129\231\177\187\229\158\139\239\188\136\232\175\165\232\161\168\232\190\190\229\188\143\228\184\141\230\152\175\231\177\187\229\158\139\239\188\137"
  | C_TcCode_TC_uExpectedSignature -> "\231\188\186\229\176\145\231\177\187\229\158\139\231\173\190\229\144\141"
  | C_TcCode_TC_uDuplicateSignature -> "\233\135\141\229\164\141\231\154\132\231\173\190\229\144\141"
  | C_TcCode_TC_uOverlappingInstances -> "\233\135\141\229\143\160\231\154\132\229\174\158\228\190\139"
  | C_TcCode_TC_uSuperclassNotSatisfied -> "\229\174\158\228\190\139\231\188\186\229\176\145\230\137\128\233\156\128\231\154\132\231\136\182\231\177\187\229\174\158\228\190\139"
  | C_TcCode_TC_uInstanceContextMissing -> "\229\174\158\228\190\139\228\184\138\228\184\139\230\150\135\230\151\160\230\179\149\230\187\161\232\182\179"
  | C_TcCode_TC_uDuplicateInstance -> "\233\135\141\229\164\141\231\154\132\229\174\158\228\190\139"
  | C_TcCode_TC_uTypeMismatchCaseVars -> "\231\177\187\229\158\139\228\184\141\229\140\185\233\133\141\239\188\154case \229\136\134\230\148\175\231\187\145\229\174\154\231\154\132\229\143\152\233\135\143\230\149\176\228\184\141\229\144\140"
  | C_TcCode_TC_uCannotSolveOccurs -> "\232\167\163\228\184\173\229\135\186\231\142\176\232\135\170\232\186\171\239\188\136occurs check\239\188\137"
  | C_TcCode_TC_uCannotSolveHigherOrder -> "\233\171\152\233\152\182\229\133\131\229\143\152\233\135\143\230\151\160\230\179\149\230\177\130\232\167\163"
  | C_TcCode_TC_uCannotSolveMetavar -> "\229\133\131\229\143\152\233\135\143\231\154\132\232\167\163\228\188\154\233\128\131\233\128\184\229\133\182\228\189\156\231\148\168\229\159\159"
  | C_TcCode_TC_uCannotRedefineBuiltin -> "\228\184\141\232\131\189\233\135\141\229\174\154\228\185\137\229\134\133\229\187\186\229\144\141"
  | C_TcCode_TC_uTerminationBudgetExhausted -> "\231\187\136\230\173\162\230\128\167\229\136\134\230\158\144\233\162\132\231\174\151\232\128\151\229\176\189\239\188\136\229\164\167\229\176\143\229\143\152\229\140\150\229\155\190\233\151\173\229\140\133\230\156\170\230\148\182\230\149\155\239\188\137\239\188\140\228\184\141\230\152\175\232\175\129\230\152\142\228\184\141\231\187\136\230\173\162"
  | C_TcCode_TC_uCannotProveTermination -> "\230\151\160\230\179\149\232\175\129\230\152\142\231\187\136\230\173\162\230\128\167"
  | C_TcCode_TC_uBranchTooManyArgs -> "\229\136\134\230\148\175\231\154\132\229\174\158\229\143\130\229\164\154\228\186\142\230\158\132\233\128\160\229\173\144\229\173\151\230\174\181"
  | C_TcCode_TC_uAxiomWithDefinition -> "axiom \228\184\141\232\131\189\229\184\166\229\174\154\228\185\137\228\189\147"
  | C_TcCode_TC_uUniverseLevelNonNegative -> "\229\174\135\229\174\153\229\177\130\231\186\167\229\191\133\233\161\187\233\157\158\232\180\159"
  | C_TcCode_TC_uTypeMismatchCtorArity -> "\231\177\187\229\158\139\228\184\141\229\140\185\233\133\141\239\188\154\230\158\132\233\128\160\229\173\144\229\174\158\229\143\130\228\184\170\230\149\176\228\184\141\229\144\140"
  | C_TcCode_TC_uTypeMismatchCaseCount -> "\231\177\187\229\158\139\228\184\141\229\140\185\233\133\141\239\188\154case \229\136\134\230\148\175\230\149\176\233\135\143\228\184\141\229\144\140"
  | C_TcCode_TC_uTypeLevelArg -> "Type \233\156\128\232\166\129\230\129\176\229\165\189\228\184\128\228\184\170\233\157\158\232\180\159\229\177\130\231\186\167\230\136\150\228\184\141\229\184\166\229\177\130\231\186\167"
  | C_TcCode_TC_uTooManyArgs -> "\229\174\158\229\143\130\232\191\135\229\164\154\239\188\136\228\184\141\230\152\175\229\135\189\230\149\176\239\188\137"
  | C_TcCode_TC_uRecordsUnsupported -> "record \229\173\151\233\157\162\233\135\143\230\156\170\233\153\141\231\186\167\228\184\186\230\158\132\233\128\160\229\173\144\229\176\177\232\191\155\229\133\165\231\178\190\229\140\150\239\188\136\229\134\133\233\131\168\228\184\141\229\143\152\233\135\143\239\188\137"
  | C_TcCode_TC_uPatternFuel -> "\230\168\161\229\188\143\231\159\169\233\152\181\233\128\146\229\189\146\232\128\151\229\176\189\231\135\131\230\150\153"
  | C_TcCode_TC_uOnlyCtorPatterns -> "case \229\143\170\230\148\175\230\140\129\230\158\132\233\128\160\229\173\144\230\168\161\229\188\143"
  | C_TcCode_TC_uNotInductiveFamily -> "case \231\154\132\230\163\128\230\159\165\233\161\185\228\184\141\230\152\175\229\189\146\231\186\179\230\151\143"
  | C_TcCode_TC_uNatLiteralOutOfRange -> "Nat \229\173\151\233\157\162\233\135\143\232\182\133\229\135\186\232\140\131\229\155\180"
  | C_TcCode_TC_uNestedPatterns -> "\229\181\140\229\165\151\230\168\161\229\188\143\229\191\133\233\161\187\230\152\175\230\158\132\233\128\160\229\173\144\230\168\161\229\188\143"
  | C_TcCode_TC_uLambdaTooManyParams -> "lambda \231\154\132\229\189\162\229\143\130\229\164\154\228\186\142\230\156\159\230\156\155\231\154\132\229\135\189\230\149\176\231\177\187\229\158\139"
  | C_TcCode_TC_uLambdaNoSignature -> "lambda \231\188\186\229\176\145\231\177\187\229\158\139\231\173\190\229\144\141"
  | C_TcCode_TC_uInvalidArrowType -> "\231\174\173\229\164\180\231\177\187\229\158\139\228\184\141\229\144\136\230\179\149"
  | C_TcCode_TC_uIntStringCaseRestriction -> "Int\227\128\129String\227\128\129Nat \231\154\132 case \229\143\170\230\142\165\229\143\151\229\173\151\233\157\162\233\135\143\230\136\150\229\143\152\233\135\143\230\168\161\229\188\143"
  | C_TcCode_TC_uIntStringCaseNeedsFallback -> "Int\227\128\129String\227\128\129Nat \231\154\132 case \233\156\128\232\166\129\229\143\152\233\135\143\230\136\150\233\128\154\233\133\141\231\172\166\229\133\156\229\186\149\229\136\134\230\148\175"
  | C_TcCode_TC_uNoInstParam -> "@ \232\166\134\231\155\150\233\156\128\232\166\129\233\154\144\229\188\143 String \229\174\158\228\190\139\229\143\130\230\149\176"
  | C_TcCode_TC_uClassNoParam -> "\231\177\187\229\158\139\231\177\187\232\135\179\229\176\145\233\156\128\232\166\129\228\184\128\228\184\170\229\143\130\230\149\176"
  | C_TcCode_TC_uOrphanInstance -> "\229\174\158\228\190\139\229\186\148\229\163\176\230\152\142\229\156\168 class \230\136\150 head \231\177\187\229\158\139\231\154\132\229\174\154\228\185\137\230\168\161\229\157\151"
  | C_TcCode_TC_uInstanceMissingMethod -> "instance \231\188\186\229\176\145\231\177\187\229\158\139\231\177\187\230\150\185\230\179\149\229\174\158\231\142\176"
  | C_TcCode_TC_uConstraintNotDict -> "\231\186\166\230\157\159\229\191\133\233\161\187\230\152\175\231\177\187\229\158\139\231\177\187\229\186\148\231\148\168"
  | C_TcCode_TC_uInstanceHeadNotApp -> "instance \229\164\180\229\191\133\233\161\187\230\152\175\231\177\187\229\158\139\231\177\187\229\186\148\231\148\168"
  | C_TcCode_TC_uIndexFuel -> "\231\180\162\229\188\149\229\189\146\228\184\128\229\140\150\232\128\151\229\176\189\229\189\146\231\186\166\231\135\131\230\150\153"
  | C_TcCode_TC_uImpossibleBranchIndex -> "\229\136\134\230\148\175\228\184\141\229\143\175\232\190\190\239\188\136\231\180\162\229\188\149\231\186\166\230\157\159\228\184\141\229\143\175\230\187\161\232\182\179\239\188\137"
  | C_TcCode_TC_uImpossibleBranchEmptyCtx -> "\229\136\134\230\148\175\228\184\141\229\143\175\232\190\190\239\188\136\228\184\138\228\184\139\230\150\135\229\144\171\231\169\186\229\189\146\231\186\179\230\151\143\239\188\137"
  | C_TcCode_TC_uImplicitParamKind -> "\233\154\144\229\188\143\229\189\162\229\143\130\229\191\133\233\161\187\230\152\175\231\177\187\229\158\139\230\136\150\229\189\146\231\186\179\230\151\143"
  | C_TcCode_TC_uHoleNoExpectedType -> "\230\180\158\231\188\186\229\176\145\230\156\159\230\156\155\231\177\187\229\158\139"
  | C_TcCode_TC_uFunctionNoClauses -> "\229\135\189\230\149\176\230\178\161\230\156\137\229\173\144\229\143\165"
  | C_TcCode_TC_uDoUnsupported -> "do \229\157\151\230\156\170\233\153\141\231\186\167\228\184\186 bind \229\186\148\231\148\168\229\176\177\232\191\155\229\133\165\231\178\190\229\140\150\239\188\136\229\134\133\233\131\168\228\184\141\229\143\152\233\135\143\239\188\137"
  | C_TcCode_TC_uDefParamsMustBeVars -> "\229\174\154\228\185\137\231\154\132\229\189\162\229\143\130\229\191\133\233\161\187\230\152\175\229\143\152\233\135\143"
  | C_TcCode_TC_uDefMoreParams -> "\229\174\154\228\185\137\231\154\132\229\189\162\229\143\130\229\164\154\228\186\142\231\173\190\229\144\141"
  | C_TcCode_TC_uDataKindArrows -> "data \229\163\176\230\152\142\231\154\132 kind \229\191\133\233\161\187\230\152\175\228\187\165 Type \231\187\147\229\176\190\231\154\132\231\174\173\229\164\180\233\147\190"
  | C_TcCode_TC_uClauseUnreachable -> "\229\173\144\229\143\165\232\162\171\229\137\141\233\157\162\231\154\132\229\173\144\229\143\165\229\174\140\229\133\168\232\166\134\231\155\150\239\188\136\228\184\141\229\143\175\232\190\190\239\188\137"
  | C_TcCode_TC_uClauseTooManyPatterns -> "\229\173\144\229\143\165\231\154\132\230\168\161\229\188\143\229\164\154\228\186\142\229\135\189\230\149\176\229\133\131\230\149\176"
  | C_TcCode_TC_uCatchAllNotLast -> "\229\133\156\229\186\149\229\136\134\230\148\175\229\191\133\233\161\187\229\156\168\230\156\128\229\144\142"
  | C_TcCode_TC_uCaptureFuel -> "\231\186\191\230\128\167\230\141\149\232\142\183\230\163\128\230\159\165\232\128\151\229\176\189\229\189\146\231\186\166\231\135\131\230\150\153\239\188\136\228\191\157\229\174\136\230\139\146\231\187\157\239\188\137"
  | C_TcCode_TC_uCaseBranchTooFewArgs -> "case \229\136\134\230\148\175\231\154\132\229\174\158\229\143\130\229\176\145\228\186\142\230\158\132\233\128\160\229\173\144\229\173\151\230\174\181"
  | C_TcCode_TC_uBoolCaseRestriction -> "Bool \231\154\132 case \229\143\170\230\142\165\229\143\151 True\227\128\129False \230\136\150\229\143\152\233\135\143\230\168\161\229\188\143"
  | _ -> failwith "DT: impossible branch"
))

# 689 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_allTcCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Elab_x36_46_x36_TcCode)

# 693 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcAll = ((B_dData_dList.v_map (fun (c : t_TcCode) -> { f_TcEntry_tcEntryCode = (v_tcCodeText c); f_TcEntry_tcEntryTemplate = (v_tcTemplate c); f_TcEntry_tcEntryDesc = (v_tcDesc c) })) v_allTcCodes)

# 700 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcMsg = (fun (e : t_TcError) (args : string B_dData_dVec.t_Vec) -> (let c = (v_tcCodeOf e) in (((((Base_dErrorCatalog_dCatalogSupport.v_mkDiag Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhElab) Base_dDiagnostic.C_Category_CatTypes) (v_tcCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_tcTemplate c)) args))))

# 707 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr = (fun (sp : Base_dLoc.t_Span) (e : t_TcError) (args : string B_dData_dVec.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dCatalogSupport.v_withDiagSpan sp) ((v_tcMsg e) args)))))

# 714 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr0 = (fun (sp : Base_dLoc.t_Span) (e : t_TcError) -> (((v_tcErr sp) e) [||]))

# 718 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr1 = (fun (sp : Base_dLoc.t_Span) (e : t_TcError) (a0 : string) -> (((v_tcErr sp) e) (((dtp_arrayInsertAt [||]) 0) a0)))

# 722 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr2 = (fun (sp : Base_dLoc.t_Span) (e : t_TcError) (a0 : string) (a1 : string) -> (((v_tcErr sp) e) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) a1)) 0) a0)))

# 730 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr0NoLoc = (fun (e : t_TcError) -> (Base_dDiagnostic.C_Check_ErrC (((v_tcMsg e) [||]))))

# 734 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr1NoLoc = (fun (e : t_TcError) (a0 : string) -> (Base_dDiagnostic.C_Check_ErrC (((v_tcMsg e) (((dtp_arrayInsertAt [||]) 0) a0)))))

# 738 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr2NoLoc = (fun (e : t_TcError) (a0 : string) (a1 : string) -> (Base_dDiagnostic.C_Check_ErrC (((v_tcMsg e) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) a1)) 0) a0)))))

# 745 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcTypeMismatch = (fun (sp : Base_dLoc.t_Span) (expected : string) (found : string) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldFound (found))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldExpected (expected))) ((Base_dErrorCatalog_dCatalogSupport.v_withDiagSpan sp) ((Base_dDiagnostic.v_withTrace { Base_dDiagnostic.f_TraceFrame_tracePhase = Base_dDiagnostic.C_Phase_PhUnify; Base_dDiagnostic.f_TraceFrame_traceText = ("unify: expected " ^ expected); Base_dDiagnostic.f_TraceFrame_traceSpan = B_dData_dMaybe.C_Maybe_Nothing; Base_dDiagnostic.f_TraceFrame_traceChildren = B_dData_dList.C_List_Nil }) ((Base_dDiagnostic.v_withTrace { Base_dDiagnostic.f_TraceFrame_tracePhase = Base_dDiagnostic.C_Phase_PhUnify; Base_dDiagnostic.f_TraceFrame_traceText = ("unify: found " ^ found); Base_dDiagnostic.f_TraceFrame_traceSpan = B_dData_dMaybe.C_Maybe_Nothing; Base_dDiagnostic.f_TraceFrame_traceChildren = B_dData_dList.C_List_Nil }) ((v_tcMsg (C_TcError_TypeMismatch (expected, found))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) found)) 0) expected))))))))))

# 751 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcTypeMismatchNoLoc = (fun (expected : string) (found : string) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldFound (found))) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldExpected (expected))) ((Base_dDiagnostic.v_withTrace { Base_dDiagnostic.f_TraceFrame_tracePhase = Base_dDiagnostic.C_Phase_PhUnify; Base_dDiagnostic.f_TraceFrame_traceText = ("unify: expected " ^ expected); Base_dDiagnostic.f_TraceFrame_traceSpan = B_dData_dMaybe.C_Maybe_Nothing; Base_dDiagnostic.f_TraceFrame_traceChildren = B_dData_dList.C_List_Nil }) ((Base_dDiagnostic.v_withTrace { Base_dDiagnostic.f_TraceFrame_tracePhase = Base_dDiagnostic.C_Phase_PhUnify; Base_dDiagnostic.f_TraceFrame_traceText = ("unify: found " ^ found); Base_dDiagnostic.f_TraceFrame_traceSpan = B_dData_dMaybe.C_Maybe_Nothing; Base_dDiagnostic.f_TraceFrame_traceChildren = B_dData_dList.C_List_Nil }) ((v_tcMsg (C_TcError_TypeMismatch (expected, found))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) found)) 0) expected)))))))))

# 757 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcErr3 = (fun (sp : Base_dLoc.t_Span) (e : t_TcError) (a0 : string) (a1 : string) (a2 : string) -> (((v_tcErr sp) e) (((dtp_arrayInsertAt (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) a2)) 0) a1)) 0) a0)))

# 771 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_coverageCandidate = (fun (mc0 : (string, Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__94; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__95 } -> { Base_dDiagnostic.f_Candidate_candidateText = dtb__94; Base_dDiagnostic.f_Candidate_candidateSpan = dtb__95; Base_dDiagnostic.f_Candidate_candidateReason = (B_dData_dMaybe.C_Maybe_Just ("not covered by any branch")) }
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcCoverageMissing = (fun (sp : Base_dLoc.t_Span) (ctors : (string, Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let joined = ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ctors)) in (let cands = ((B_dData_dList.v_map v_coverageCandidate) ctors) in (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldCandidates (cands))) ((Base_dErrorCatalog_dCatalogSupport.v_withDiagSpan sp) ((v_tcMsg (C_TcError_NotExhaustive (joined))) (((dtp_arrayInsertAt [||]) 0) joined)))))))))

# 684 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcEntryCode = (fun (p : t_TcEntry) -> (match p with
  | { f_TcEntry_tcEntryCode = dtb__96; f_TcEntry_tcEntryTemplate = dtb__97; f_TcEntry_tcEntryDesc = dtb__98 } -> dtb__96
  | _ -> failwith "DT: impossible branch"
))

# 685 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcEntryTemplate = (fun (p : t_TcEntry) -> (match p with
  | { f_TcEntry_tcEntryCode = dtb__99; f_TcEntry_tcEntryTemplate = dtb__100; f_TcEntry_tcEntryDesc = dtb__101 } -> dtb__100
  | _ -> failwith "DT: impossible branch"
))

# 686 "Vuna/Compiler/Base/ErrorCatalog/Elab.vuna"
let v_tcEntryDesc = (fun (p : t_TcEntry) -> (match p with
  | { f_TcEntry_tcEntryCode = dtb__102; f_TcEntry_tcEntryTemplate = dtb__103; f_TcEntry_tcEntryDesc = dtb__104 } -> dtb__104
  | _ -> failwith "DT: impossible branch"
))
