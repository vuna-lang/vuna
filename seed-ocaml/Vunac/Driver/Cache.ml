open Vuna_runtime
type t_CachedProgram = { f_CachedProgram_cachedDatas : Elab_dTypes.t_DtData Core.t_List; f_CachedProgram_cachedDefs : Elab_dTypes.t_DtDef Core.t_List; f_CachedProgram_cachedGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List; f_CachedProgram_cachedInsts : Elab_dTypes.t_DtInst Core.t_List; f_CachedProgram_cachedClasses : Elab_dTypes.t_DtClass Core.t_List; f_CachedProgram_cachedOpaque : string Core.t_List }

# 39 "Vunac/Driver/Cache.vuna"
let v_cachedOpaqueOf = (fun (mc0 : t_CachedProgram) -> (match mc0 with
  | { f_CachedProgram_cachedDatas = dtb__0; f_CachedProgram_cachedDefs = dtb__1; f_CachedProgram_cachedGlobals = dtb__2; f_CachedProgram_cachedInsts = dtb__3; f_CachedProgram_cachedClasses = dtb__4; f_CachedProgram_cachedOpaque = dtb__5 } -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vunac/Driver/Cache.vuna"
let v_withCachedOpaque = (fun (mc0 : string Core.t_List) (mc1 : t_CachedProgram) -> (match mc1 with
  | { f_CachedProgram_cachedDatas = dtb__6; f_CachedProgram_cachedDefs = dtb__7; f_CachedProgram_cachedGlobals = dtb__8; f_CachedProgram_cachedInsts = dtb__9; f_CachedProgram_cachedClasses = dtb__10; f_CachedProgram_cachedOpaque = dtb__11 } -> { f_CachedProgram_cachedDatas = dtb__6; f_CachedProgram_cachedDefs = dtb__7; f_CachedProgram_cachedGlobals = dtb__8; f_CachedProgram_cachedInsts = dtb__9; f_CachedProgram_cachedClasses = dtb__10; f_CachedProgram_cachedOpaque = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vunac/Driver/Cache.vuna"
let v_fixTerm = (fun (rigs : Core_dTerm.t_ArgRigs) (tbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> ((((Core_dEval.v_substSolvedMetasAtTblWith rigs) tbl) depth) t))

# 52 "Vunac/Driver/Cache.vuna"
let v_fixDef = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtDef) -> (match mc2 with
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__12, dtb__13, dtb__14) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__12, ((((v_fixTerm mc0) mc1) 0) dtb__13), dtb__14))
  | Elab_dTypes.C_DtDef_DtDef (dtb__15, dtb__16, dtb__17, dtb__18) -> (Elab_dTypes.C_DtDef_DtDef (dtb__15, ((((v_fixTerm mc0) mc1) 0) dtb__16), ((((v_fixTerm mc0) mc1) 0) dtb__17), dtb__18))
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vunac/Driver/Cache.vuna"
let v_fixCtor = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtCtor) -> (match mc2 with
  | { Elab_dTypes.f_DtCtor_dtCtorName = dtb__19; Elab_dTypes.f_DtCtor_dtCtorFamily = dtb__20; Elab_dTypes.f_DtCtor_dtCtorTelescope = dtb__21; Elab_dTypes.f_DtCtor_dtCtorType = dtb__22; Elab_dTypes.f_DtCtor_dtCtorSpan = dtb__23 } -> { Elab_dTypes.f_DtCtor_dtCtorName = dtb__19; Elab_dTypes.f_DtCtor_dtCtorFamily = dtb__20; Elab_dTypes.f_DtCtor_dtCtorTelescope = dtb__21; Elab_dTypes.f_DtCtor_dtCtorType = ((((v_fixTerm mc0) mc1) 0) dtb__22); Elab_dTypes.f_DtCtor_dtCtorSpan = dtb__23 }
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Driver/Cache.vuna"
let v_fixFieldMeta = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtFieldMeta) -> (match mc2 with
  | { Elab_dTypes.f_DtFieldMeta_dtFieldName = dtb__24; Elab_dTypes.f_DtFieldMeta_dtFieldIndex = dtb__25; Elab_dTypes.f_DtFieldMeta_dtFieldType = dtb__26 } -> { Elab_dTypes.f_DtFieldMeta_dtFieldName = dtb__24; Elab_dTypes.f_DtFieldMeta_dtFieldIndex = dtb__25; Elab_dTypes.f_DtFieldMeta_dtFieldType = ((((v_fixTerm mc0) mc1) 0) dtb__26) }
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vunac/Driver/Cache.vuna"
let v_fixData = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtData) -> (match mc2 with
  | { Elab_dTypes.f_DtData_dtDataName = dtb__27; Elab_dTypes.f_DtData_dtDataParams = dtb__28; Elab_dTypes.f_DtData_dtDataCtors = dtb__29; Elab_dTypes.f_DtData_dtDataKind = dtb__30; Elab_dTypes.f_DtData_dtDataViaClasses = dtb__31; Elab_dTypes.f_DtData_dtDataLinear = dtb__32; Elab_dTypes.f_DtData_dtDataNewtype = dtb__33; Elab_dTypes.f_DtData_dtDataFields = dtb__34; Elab_dTypes.f_DtData_dtDataIsRecord = dtb__35 } -> { Elab_dTypes.f_DtData_dtDataName = dtb__27; Elab_dTypes.f_DtData_dtDataParams = dtb__28; Elab_dTypes.f_DtData_dtDataCtors = ((B_dData_dList.v_map ((v_fixCtor mc0) mc1)) dtb__29); Elab_dTypes.f_DtData_dtDataKind = ((((v_fixTerm mc0) mc1) 0) dtb__30); Elab_dTypes.f_DtData_dtDataViaClasses = dtb__31; Elab_dTypes.f_DtData_dtDataLinear = dtb__32; Elab_dTypes.f_DtData_dtDataNewtype = dtb__33; Elab_dTypes.f_DtData_dtDataFields = ((B_dData_dList.v_map ((v_fixFieldMeta mc0) mc1)) dtb__34); Elab_dTypes.f_DtData_dtDataIsRecord = dtb__35 }
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Driver/Cache.vuna"
let v_fixClass = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtClass) -> (match mc2 with
  | { Elab_dTypes.f_DtClass_dtClassName = dtb__36; Elab_dTypes.f_DtClass_dtClassParams = dtb__37; Elab_dTypes.f_DtClass_dtClassSupers = dtb__38; Elab_dTypes.f_DtClass_dtClassMethods = dtb__39; Elab_dTypes.f_DtClass_dtClassFieldTys = dtb__40; Elab_dTypes.f_DtClass_dtClassMethodSpans = dtb__41 } -> { Elab_dTypes.f_DtClass_dtClassName = dtb__36; Elab_dTypes.f_DtClass_dtClassParams = dtb__37; Elab_dTypes.f_DtClass_dtClassSupers = ((B_dData_dList.v_map (((v_fixTerm mc0) mc1) (B_dData_dList.v_length dtb__37))) dtb__38); Elab_dTypes.f_DtClass_dtClassMethods = ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_fixTerm mc0) mc1) 0) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__39); Elab_dTypes.f_DtClass_dtClassFieldTys = ((B_dData_dList.v_map (((v_fixTerm mc0) mc1) (B_dData_dList.v_length dtb__37))) dtb__40); Elab_dTypes.f_DtClass_dtClassMethodSpans = dtb__41 }
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vunac/Driver/Cache.vuna"
let[@tail_mod_cons] rec v_fixTele = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : int) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__42, dtb__43) -> (match dtb__42 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__44; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__45 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__44; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_fixTerm mc0) mc1) mc2) dtb__45) }, ((((v_fixTele mc0) mc1) (mc2 + 1)) dtb__43)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vunac/Driver/Cache.vuna"
let v_fixInst = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtInst) -> (match mc2 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__46; Elab_dTypes.f_DtInst_dtInstSym = dtb__47; Elab_dTypes.f_DtInst_dtInstKey = dtb__48; Elab_dTypes.f_DtInst_dtInstTele = dtb__49; Elab_dTypes.f_DtInst_dtInstCtx = dtb__50; Elab_dTypes.f_DtInst_dtInstHead = dtb__51; Elab_dTypes.f_DtInst_dtInstSpan = dtb__52 } -> (let nTele = (B_dData_dList.v_length dtb__49) in { Elab_dTypes.f_DtInst_dtInstName = dtb__46; Elab_dTypes.f_DtInst_dtInstSym = dtb__47; Elab_dTypes.f_DtInst_dtInstKey = dtb__48; Elab_dTypes.f_DtInst_dtInstTele = ((((v_fixTele mc0) mc1) 0) dtb__49); Elab_dTypes.f_DtInst_dtInstCtx = ((B_dData_dList.v_map (((v_fixTerm mc0) mc1) nTele)) dtb__50); Elab_dTypes.f_DtInst_dtInstHead = ((((v_fixTerm mc0) mc1) nTele) dtb__51); Elab_dTypes.f_DtInst_dtInstSpan = dtb__52 })
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vunac/Driver/Cache.vuna"
let v_cachedOfProgramWithRigs = (fun (rigs : Core_dTerm.t_ArgRigs) (tbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (prog : Elab_dTypes.t_DtProgram) -> { f_CachedProgram_cachedDatas = ((B_dData_dList.v_map ((v_fixData rigs) tbl)) (Elab_dTypes.v_dtProgDatas prog)); f_CachedProgram_cachedDefs = ((B_dData_dList.v_map ((v_fixDef rigs) tbl)) (Elab_dTypes.v_dtProgDefs prog)); f_CachedProgram_cachedGlobals = ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_fixTerm rigs) tbl) 0) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) (Elab_dTypes.v_dtProgGlobals prog)); f_CachedProgram_cachedInsts = ((B_dData_dList.v_map ((v_fixInst rigs) tbl)) (Elab_dTypes.v_dtProgInsts prog)); f_CachedProgram_cachedClasses = ((B_dData_dList.v_map ((v_fixClass rigs) tbl)) (Elab_dTypes.v_dtProgClasses prog)); f_CachedProgram_cachedOpaque = Core.C_List_Nil })

# 114 "Vunac/Driver/Cache.vuna"
let v_cachedOfProgramWith = (v_cachedOfProgramWithRigs Core_dTerm.v_noArgRigs)

# 130 "Vunac/Driver/Cache.vuna"
let v_argRigsOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (((Elab_dMeta.v_argRigsOfGlobals (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Elab_dTypes.v_dtProgGlobals prog))) (Elab_dTypes.v_dtProgInsts prog)) (Elab_dTypes.v_dtProgDatas prog)))

# 107 "Vunac/Driver/Cache.vuna"
let v_cachedOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (((v_cachedOfProgramWithRigs (v_argRigsOfProgram prog)) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (Elab_dTypes.v_dtProgSols prog))) prog))

# 139 "Vunac/Driver/Cache.vuna"
let v_termValidAt = (fun (depth : int) (t : Core_dTerm.t_Term) -> (if (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasAll t)) = 0) then (Core.v_not ((Core_dTerm.v_hasFreeTermVar depth) t)) else false) then (Core.v_not (Core_dTerm.v_hasNegativeVar t)) else false))

# 143 "Vunac/Driver/Cache.vuna"
let rec v_ctorsValid = (fun (mc0 : Elab_dTypes.t_DtCtor Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__53, dtb__54) -> (if ((v_termValidAt 0) (Elab_dTypes.v_dtCtorType dtb__53)) then (v_ctorsValid dtb__54) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vunac/Driver/Cache.vuna"
let rec v_fieldsValid = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__55, dtb__56) -> (if ((v_termValidAt mc0) (dtb__55).Elab_dTypes.f_DtFieldMeta_dtFieldType) then ((v_fieldsValid mc0) dtb__56) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vunac/Driver/Cache.vuna"
let rec v_datasValid = (fun (mc0 : Elab_dTypes.t_DtData Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (if (if ((v_termValidAt 0) (Elab_dTypes.v_dtDataKind dtb__57)) then (v_ctorsValid (Elab_dTypes.v_dtDataCtors dtb__57)) else false) then ((v_fieldsValid (B_dData_dList.v_length (dtb__57).Elab_dTypes.f_DtData_dtDataParams)) (Elab_dTypes.v_dtDataFields dtb__57)) else false) then (v_datasValid dtb__58) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vunac/Driver/Cache.vuna"
let v_bodyValid = (fun (t : Core_dTerm.t_Term) -> (if (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasRuntime t)) = 0) then (Core.v_not ((Core_dTerm.v_hasFreeTermVar 0) t)) else false) then (Core.v_not (Core_dTerm.v_hasNegativeVar t)) else false))

# 159 "Vunac/Driver/Cache.vuna"
let rec v_defsValid = (fun (mc0 : Elab_dTypes.t_DtDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__59, dtb__60) -> (match (Elab_dTypes.v_dtDefBody dtb__59) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (if (if ((v_termValidAt 0) (Elab_dTypes.v_dtDefType dtb__59)) then (v_bodyValid dtb__61) else false) then (v_defsValid dtb__60) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_termValidAt 0) (Elab_dTypes.v_dtDefType dtb__59)) then (v_defsValid dtb__60) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vunac/Driver/Cache.vuna"
let rec v_globalsValid = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__62 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 } -> (if ((v_termValidAt 0) dtb__65) then (v_globalsValid dtb__63) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vunac/Driver/Cache.vuna"
let rec v_teleValid = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__66 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__68; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 } -> (if ((v_termValidAt mc0) dtb__69) then ((v_teleValid (mc0 + 1)) dtb__67) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vunac/Driver/Cache.vuna"
let rec v_termsValidAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__70, dtb__71) -> (if ((v_termValidAt mc0) dtb__70) then ((v_termsValidAt mc0) dtb__71) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vunac/Driver/Cache.vuna"
let rec v_instsValid = (fun (mc0 : Elab_dTypes.t_DtInst Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (let nTele = (B_dData_dList.v_length (dtb__72).Elab_dTypes.f_DtInst_dtInstTele) in (if (if (if ((v_teleValid 0) (dtb__72).Elab_dTypes.f_DtInst_dtInstTele) then ((v_termsValidAt nTele) (dtb__72).Elab_dTypes.f_DtInst_dtInstCtx) else false) then ((v_termValidAt nTele) (dtb__72).Elab_dTypes.f_DtInst_dtInstHead) else false) then (v_instsValid dtb__73) else false))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vunac/Driver/Cache.vuna"
let rec v_classesValid = (fun (mc0 : Elab_dTypes.t_DtClass Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (let projs = ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) (dtb__74).Elab_dTypes.f_DtClass_dtClassMethods) in (if (if (if ((v_termsValidAt 0) projs) then ((v_termsValidAt (B_dData_dList.v_length (dtb__74).Elab_dTypes.f_DtClass_dtClassParams)) (dtb__74).Elab_dTypes.f_DtClass_dtClassSupers) else false) then ((v_termsValidAt (B_dData_dList.v_length (dtb__74).Elab_dTypes.f_DtClass_dtClassParams)) (dtb__74).Elab_dTypes.f_DtClass_dtClassFieldTys) else false) then (v_classesValid dtb__75) else false))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vunac/Driver/Cache.vuna"
let v_cachedProgramValid = (fun (mc0 : t_CachedProgram) -> (match mc0 with
  | { f_CachedProgram_cachedDatas = dtb__76; f_CachedProgram_cachedDefs = dtb__77; f_CachedProgram_cachedGlobals = dtb__78; f_CachedProgram_cachedInsts = dtb__79; f_CachedProgram_cachedClasses = dtb__80; f_CachedProgram_cachedOpaque = dtb__81 } -> (if (if (if (if (v_datasValid dtb__76) then (v_defsValid dtb__77) else false) then (v_globalsValid dtb__78) else false) then (v_instsValid dtb__79) else false) then (v_classesValid dtb__80) else false)
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vunac/Driver/Cache.vuna"
let v_termIssueAt = (fun (depth : int) (t : Core_dTerm.t_Term) -> (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasAll t)) > 0) then "meta" else (if (Core_dTerm.v_hasNegativeVar t) then "negative-index" else (if ((Core_dTerm.v_hasFreeTermVar depth) t) then "free-var" else ""))))

# 228 "Vunac/Driver/Cache.vuna"
let rec v_ctorIssues = (fun (mc0 : Elab_dTypes.t_DtCtor Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (let issue = ((v_termIssueAt 0) (Elab_dTypes.v_dtCtorType dtb__82)) in (if (issue = "") then (v_ctorIssues dtb__83) else (String.concat "" [(Elab_dTypes.v_dtCtorName dtb__82); " ctor:"; issue])))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vunac/Driver/Cache.vuna"
let rec v_fieldIssues = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> (let issue = ((v_termIssueAt mc0) (dtb__84).Elab_dTypes.f_DtFieldMeta_dtFieldType) in (if (issue = "") then ((v_fieldIssues mc0) dtb__85) else (String.concat "" [(dtb__84).Elab_dTypes.f_DtFieldMeta_dtFieldName; " field:"; issue])))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Driver/Cache.vuna"
let v_dataIssue = (fun (d : Elab_dTypes.t_DtData) -> (let kindIssue = ((v_termIssueAt 0) (Elab_dTypes.v_dtDataKind d)) in (if (kindIssue = "") then (let ctorResult = (v_ctorIssues (Elab_dTypes.v_dtDataCtors d)) in (if (ctorResult = "") then ((v_fieldIssues (B_dData_dList.v_length (d).Elab_dTypes.f_DtData_dtDataParams)) (Elab_dTypes.v_dtDataFields d)) else ctorResult)) else (String.concat "" [(Elab_dTypes.v_dtDataName d); " kind:"; kindIssue]))))

# 242 "Vunac/Driver/Cache.vuna"
let rec v_datasIssue = (fun (mc0 : Elab_dTypes.t_DtData Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__86, dtb__87) -> (let issue = (v_dataIssue dtb__86) in (if (issue = "") then (v_datasIssue dtb__87) else issue))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vunac/Driver/Cache.vuna"
let v_bodyIssueAt = (fun (t : Core_dTerm.t_Term) -> (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasRuntime t)) > 0) then "meta" else (if (Core_dTerm.v_hasNegativeVar t) then "negative-index" else (if ((Core_dTerm.v_hasFreeTermVar 0) t) then "free-var" else ""))))

# 255 "Vunac/Driver/Cache.vuna"
let v_defIssue = (fun (d : Elab_dTypes.t_DtDef) -> (let typeIssue = ((v_termIssueAt 0) (Elab_dTypes.v_dtDefType d)) in (if (typeIssue = "") then (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (let bodyIssue = (v_bodyIssueAt dtb__88) in (if (bodyIssue = "") then "" else (String.concat "" [(Elab_dTypes.v_dtDefName d); " body:"; bodyIssue])))
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) else (String.concat "" [(Elab_dTypes.v_dtDefName d); " type:"; typeIssue]))))

# 269 "Vunac/Driver/Cache.vuna"
let rec v_defsIssue = (fun (mc0 : Elab_dTypes.t_DtDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (let issue = (v_defIssue dtb__89) in (if (issue = "") then (v_defsIssue dtb__90) else issue))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vunac/Driver/Cache.vuna"
let rec v_globalsIssue = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (let issue = ((v_termIssueAt 0) dtb__94) in (if (issue = "") then (v_globalsIssue dtb__92) else (String.concat "" [dtb__93; ":"; issue])))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vunac/Driver/Cache.vuna"
let rec v_teleIssueGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> (let issue = ((v_termIssueAt mc0) dtb__98) in (if (issue = "") then ((v_teleIssueGo (mc0 + 1)) dtb__96) else (String.concat "" [dtb__97; ":"; issue])))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vunac/Driver/Cache.vuna"
let rec v_ctxIssues = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__99, dtb__100) -> (let issue = ((v_termIssueAt mc0) dtb__99) in (if (issue = "") then ((v_ctxIssues mc0) dtb__100) else issue))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vunac/Driver/Cache.vuna"
let v_instIssue = (fun (i : Elab_dTypes.t_DtInst) -> (let nTele = (B_dData_dList.v_length (i).Elab_dTypes.f_DtInst_dtInstTele) in (let teleIssue = ((v_teleIssueGo 0) (i).Elab_dTypes.f_DtInst_dtInstTele) in (if (teleIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtInstName i); " tele:"; teleIssue]) else (let ctxIssue = ((v_ctxIssues nTele) (i).Elab_dTypes.f_DtInst_dtInstCtx) in (if (ctxIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtInstName i); " ctx:"; ctxIssue]) else (let headIssue = ((v_termIssueAt nTele) (i).Elab_dTypes.f_DtInst_dtInstHead) in (if (headIssue = "") then "" else (String.concat "" [(Elab_dTypes.v_dtInstName i); " head:"; headIssue])))))))))

# 314 "Vunac/Driver/Cache.vuna"
let rec v_instsIssue = (fun (mc0 : Elab_dTypes.t_DtInst Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__101, dtb__102) -> (let issue = (v_instIssue dtb__101) in (if (issue = "") then (v_instsIssue dtb__102) else issue))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vunac/Driver/Cache.vuna"
let v_classIssue = (fun (c : Elab_dTypes.t_DtClass) -> (let projIssue = ((v_ctxIssues 0) ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) (c).Elab_dTypes.f_DtClass_dtClassMethods)) in (if (projIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtClassName c); " proj:"; projIssue]) else (let superIssue = ((v_ctxIssues (B_dData_dList.v_length (c).Elab_dTypes.f_DtClass_dtClassParams)) (c).Elab_dTypes.f_DtClass_dtClassSupers) in (if (superIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtClassName c); " super:"; superIssue]) else (let fieldIssue = ((v_ctxIssues (B_dData_dList.v_length (c).Elab_dTypes.f_DtClass_dtClassParams)) (c).Elab_dTypes.f_DtClass_dtClassFieldTys) in (if (fieldIssue = "") then "" else (String.concat "" [(Elab_dTypes.v_dtClassName c); " field:"; fieldIssue]))))))))

# 337 "Vunac/Driver/Cache.vuna"
let rec v_classesIssue = (fun (mc0 : Elab_dTypes.t_DtClass Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__103, dtb__104) -> (let issue = (v_classIssue dtb__103) in (if (issue = "") then (v_classesIssue dtb__104) else issue))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vunac/Driver/Cache.vuna"
let v_cachedProgramIssue = (fun (mc0 : t_CachedProgram) -> (match mc0 with
  | { f_CachedProgram_cachedDatas = dtb__105; f_CachedProgram_cachedDefs = dtb__106; f_CachedProgram_cachedGlobals = dtb__107; f_CachedProgram_cachedInsts = dtb__108; f_CachedProgram_cachedClasses = dtb__109; f_CachedProgram_cachedOpaque = dtb__110 } -> (let datasI = (v_datasIssue dtb__105) in (let defsI = (v_defsIssue dtb__106) in (let globalsI = (v_globalsIssue dtb__107) in (let instsI = (v_instsIssue dtb__108) in (let classesI = (v_classesIssue dtb__109) in (if (datasI <> "") then ("datas " ^ datasI) else (if (defsI <> "") then ("defs " ^ defsI) else (if (globalsI <> "") then ("globals " ^ globalsI) else (if (instsI <> "") then ("insts " ^ instsI) else (if (classesI <> "") then ("classes " ^ classesI) else ""))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vunac/Driver/Cache.vuna"
let v_frozenMetaStride = 1073741824

# 381 "Vunac/Driver/Cache.vuna"
let v_frozenMetaSalt = (fun (modName : string) -> (
# 382 "Vunac/Driver/Cache.vuna"
try (if v_frozenMetaStride = 0 then failwith "division by zero" else (Base_dHash.v_digestIntOf ("vuna.frozen-erase|" ^ modName)) / v_frozenMetaStride) with dt_at_exn -> dt_at_reraise "Vunac/Driver/Cache.vuna:382:62" dt_at_exn))

# 386 "Vunac/Driver/Cache.vuna"
let v_frozenMetaId = (fun (salt : int) (i : int) -> (0 - (((salt * v_frozenMetaStride) + i) + 1)))

# 390 "Vunac/Driver/Cache.vuna"
let v_isFrozenMeta = (fun (m : int) -> (m < 0))

# 397 "Vunac/Driver/Cache.vuna"
let rec v_frozenTableGo = (fun (mc0 : int) (mc1 : int) (mc2 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc3 : int Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__111, dtb__112) -> (if (if (v_isFrozenMeta dtb__111) then true else ((((B_dContainer_dHashMap.v_member B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) dtb__111) mc2)) then ((((v_frozenTableGo mc0) mc1) mc2) dtb__112) else ((((v_frozenTableGo mc0) (mc1 + 1)) (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) dtb__111) ((v_frozenMetaId mc0) mc1)) mc2)) dtb__112))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vunac/Driver/Cache.vuna"
let v_frozenTable = (fun (modName : string) (ids : int Core.t_List) -> ((((v_frozenTableGo (v_frozenMetaSalt modName)) 0) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) Core.C_List_Nil)) ids))

# 405 "Vunac/Driver/Cache.vuna"
let v_frozenMetaOf = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (m : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Term_TMeta (dtb__113))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vunac/Driver/Cache.vuna"
let v_freezeTerm = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (t : Core_dTerm.t_Term) -> ((((Core_dTerm.v_substMetasFuel ((4 * (Core_dTerm.v_termSize t)) + 64)) (fun (_u : int) (m : int) -> ((v_frozenMetaOf tbl) m))) 0) t))

# 416 "Vunac/Driver/Cache.vuna"
let v_freezeDef = (fun (mc0 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef) -> (match mc1 with
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__114, dtb__115, dtb__116) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__114, ((v_freezeTerm mc0) dtb__115), dtb__116))
  | Elab_dTypes.C_DtDef_DtDef (dtb__117, dtb__118, dtb__119, dtb__120) -> (Elab_dTypes.C_DtDef_DtDef (dtb__117, ((v_freezeTerm mc0) dtb__118), ((v_freezeTerm mc0) dtb__119), dtb__120))
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vunac/Driver/Cache.vuna"
let v_defBodyMetas = (fun (mc0 : Elab_dTypes.t_DtDef) -> (match mc0 with
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__121, dtb__122, dtb__123) -> Core.C_List_Nil
  | Elab_dTypes.C_DtDef_DtDef (dtb__124, dtb__125, dtb__126, dtb__127) -> (Elab_dMeta.v_termMetasAll dtb__126)
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vunac/Driver/Cache.vuna"
let v_defTermMetas = (fun (d : Elab_dTypes.t_DtDef) -> ((B_dData_dList.v_append (Elab_dMeta.v_termMetasAll (Elab_dTypes.v_dtDefType d))) (v_defBodyMetas d)))

# 428 "Vunac/Driver/Cache.vuna"
let v_freezeCachedProgram = (fun (mc0 : string) (mc1 : t_CachedProgram) -> (match mc1 with
  | { f_CachedProgram_cachedDatas = dtb__128; f_CachedProgram_cachedDefs = dtb__129; f_CachedProgram_cachedGlobals = dtb__130; f_CachedProgram_cachedInsts = dtb__131; f_CachedProgram_cachedClasses = dtb__132; f_CachedProgram_cachedOpaque = dtb__133 } -> (let tbl = ((v_frozenTable mc0) ((B_dData_dList.v_concatMap v_defTermMetas) dtb__129)) in { f_CachedProgram_cachedDatas = dtb__128; f_CachedProgram_cachedDefs = ((B_dData_dList.v_map (v_freezeDef tbl)) dtb__129); f_CachedProgram_cachedGlobals = dtb__130; f_CachedProgram_cachedInsts = dtb__131; f_CachedProgram_cachedClasses = dtb__132; f_CachedProgram_cachedOpaque = dtb__133 })
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vunac/Driver/Cache.vuna"
let v_encGlobalPair = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) (mc1 : string Core.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__134; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__135 } -> ((Base_dEncoding.v_encStr dtb__134) ((Core_dCanonical.v_encTerm dtb__135) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vunac/Driver/Cache.vuna"
let v_encCachedProgram = (fun (cp : t_CachedProgram) (acc : string Core.t_List) -> (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtData) (cp).f_CachedProgram_cachedDatas) (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtDef) (cp).f_CachedProgram_cachedDefs) (((Base_dEncoding.v_encList v_encGlobalPair) (cp).f_CachedProgram_cachedGlobals) (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtInst) (cp).f_CachedProgram_cachedInsts) (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtClass) (cp).f_CachedProgram_cachedClasses) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) (cp).f_CachedProgram_cachedOpaque) acc)))))))

# 469 "Vunac/Driver/Cache.vuna"
let v_encDefLoc = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) (mc1 : string Core.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__136; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__137; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__138 } -> ((Base_dEncoding.v_encStr dtb__136) ((Base_dEncoding.v_encStr dtb__137) ((Base_dEncoding.v_encInt dtb__138) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vunac/Driver/Cache.vuna"
let v_decDefLoc = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (file : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (line : int) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = name; B_dData_dTuple.f_Tuple3_t3_u1 = file; B_dData_dTuple.f_Tuple3_t3_u2 = line }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 478 "Vunac/Driver/Cache.vuna"
let v_decGlobalPair = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (n : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Core_dCanonical.v_decTerm (fuel - 1)) b1)) (fun (t : Core_dTerm.t_Term) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = t }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 461 "Vunac/Driver/Cache.vuna"
let v_decCachedProgram = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtData) (fuel - 1)) c)) (fun (datas : Elab_dTypes.t_DtData Core.t_List) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtDef) (fuel - 1)) b1)) (fun (defs : Elab_dTypes.t_DtDef Core.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decGlobalPair) (fuel - 1)) b2)) (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtInst) (fuel - 1)) b3)) (fun (insts : Elab_dTypes.t_DtInst Core.t_List) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtClass) (fuel - 1)) b4)) (fun (classes : Elab_dTypes.t_DtClass Core.t_List) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b5)) (fun (names : string Core.t_List) (b6 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_CachedProgram_cachedDatas = datas; f_CachedProgram_cachedDefs = defs; f_CachedProgram_cachedGlobals = globals; f_CachedProgram_cachedInsts = insts; f_CachedProgram_cachedClasses = classes; f_CachedProgram_cachedOpaque = names }; B_dData_dTuple.f_Tuple2_t2_u1 = b6 })))))))))))))))

# 455 "Vunac/Driver/Cache.vuna"
let v_decCachedProgramComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decCachedProgram (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> (match dtb__139 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__140; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__141 } -> (if (Base_dEncoding.v_curAtEnd dtb__141) then (B_dData_dMaybe.C_Maybe_Just (dtb__140)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 31 "Vunac/Driver/Cache.vuna"
let v_cachedDatas = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__142; f_CachedProgram_cachedDefs = dtb__143; f_CachedProgram_cachedGlobals = dtb__144; f_CachedProgram_cachedInsts = dtb__145; f_CachedProgram_cachedClasses = dtb__146; f_CachedProgram_cachedOpaque = dtb__147 } -> dtb__142
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vunac/Driver/Cache.vuna"
let v_cachedDefs = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__148; f_CachedProgram_cachedDefs = dtb__149; f_CachedProgram_cachedGlobals = dtb__150; f_CachedProgram_cachedInsts = dtb__151; f_CachedProgram_cachedClasses = dtb__152; f_CachedProgram_cachedOpaque = dtb__153 } -> dtb__149
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vunac/Driver/Cache.vuna"
let v_cachedGlobals = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__154; f_CachedProgram_cachedDefs = dtb__155; f_CachedProgram_cachedGlobals = dtb__156; f_CachedProgram_cachedInsts = dtb__157; f_CachedProgram_cachedClasses = dtb__158; f_CachedProgram_cachedOpaque = dtb__159 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vunac/Driver/Cache.vuna"
let v_cachedInsts = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__160; f_CachedProgram_cachedDefs = dtb__161; f_CachedProgram_cachedGlobals = dtb__162; f_CachedProgram_cachedInsts = dtb__163; f_CachedProgram_cachedClasses = dtb__164; f_CachedProgram_cachedOpaque = dtb__165 } -> dtb__163
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vunac/Driver/Cache.vuna"
let v_cachedClasses = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__166; f_CachedProgram_cachedDefs = dtb__167; f_CachedProgram_cachedGlobals = dtb__168; f_CachedProgram_cachedInsts = dtb__169; f_CachedProgram_cachedClasses = dtb__170; f_CachedProgram_cachedOpaque = dtb__171 } -> dtb__170
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vunac/Driver/Cache.vuna"
let v_cachedOpaque = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__172; f_CachedProgram_cachedDefs = dtb__173; f_CachedProgram_cachedGlobals = dtb__174; f_CachedProgram_cachedInsts = dtb__175; f_CachedProgram_cachedClasses = dtb__176; f_CachedProgram_cachedOpaque = dtb__177 } -> dtb__177
  | _ -> failwith "DT: impossible branch"
))
