open Vuna_runtime
type t_CachedProgram = { f_CachedProgram_cachedDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List; f_CachedProgram_cachedDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List; f_CachedProgram_cachedGlobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_CachedProgram_cachedInsts : Elab_dTypes.t_DtInst Vuna_dCore.t_List; f_CachedProgram_cachedClasses : Elab_dTypes.t_DtClass Vuna_dCore.t_List; f_CachedProgram_cachedOpaque : string Vuna_dCore.t_List }

# 38 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedOpaqueOf = (fun (mc0 : t_CachedProgram) -> (match mc0 with
  | { f_CachedProgram_cachedDatas = dtb__0; f_CachedProgram_cachedDefs = dtb__1; f_CachedProgram_cachedGlobals = dtb__2; f_CachedProgram_cachedInsts = dtb__3; f_CachedProgram_cachedClasses = dtb__4; f_CachedProgram_cachedOpaque = dtb__5 } -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Driver/Cache.vuna"
let v_withCachedOpaque = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : t_CachedProgram) -> (match mc1 with
  | { f_CachedProgram_cachedDatas = dtb__6; f_CachedProgram_cachedDefs = dtb__7; f_CachedProgram_cachedGlobals = dtb__8; f_CachedProgram_cachedInsts = dtb__9; f_CachedProgram_cachedClasses = dtb__10; f_CachedProgram_cachedOpaque = dtb__11 } -> { f_CachedProgram_cachedDatas = dtb__6; f_CachedProgram_cachedDefs = dtb__7; f_CachedProgram_cachedGlobals = dtb__8; f_CachedProgram_cachedInsts = dtb__9; f_CachedProgram_cachedClasses = dtb__10; f_CachedProgram_cachedOpaque = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixTerm = (fun (rigs : Core_dTerm.t_ArgRigs) (tbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> ((((Core_dEval.v_substSolvedMetasAtTblWith rigs) tbl) depth) t))

# 51 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixDef = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtDef) -> (match mc2 with
  | Elab_dTypes.C_DtDef_DtExtern (dtb__12, dtb__13, dtb__14, dtb__15) -> (Elab_dTypes.C_DtDef_DtExtern (dtb__12, ((((v_fixTerm mc0) mc1) 0) dtb__13), dtb__14, dtb__15))
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__16, dtb__17, dtb__18) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__16, ((((v_fixTerm mc0) mc1) 0) dtb__17), dtb__18))
  | Elab_dTypes.C_DtDef_DtDef (dtb__19, dtb__20, dtb__21, dtb__22) -> (Elab_dTypes.C_DtDef_DtDef (dtb__19, ((((v_fixTerm mc0) mc1) 0) dtb__20), ((((v_fixTerm mc0) mc1) 0) dtb__21), dtb__22))
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixCtor = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtCtor) -> (match mc2 with
  | { Elab_dTypes.f_DtCtor_dtCtorName = dtb__23; Elab_dTypes.f_DtCtor_dtCtorFamily = dtb__24; Elab_dTypes.f_DtCtor_dtCtorTelescope = dtb__25; Elab_dTypes.f_DtCtor_dtCtorType = dtb__26; Elab_dTypes.f_DtCtor_dtCtorSpan = dtb__27 } -> { Elab_dTypes.f_DtCtor_dtCtorName = dtb__23; Elab_dTypes.f_DtCtor_dtCtorFamily = dtb__24; Elab_dTypes.f_DtCtor_dtCtorTelescope = dtb__25; Elab_dTypes.f_DtCtor_dtCtorType = ((((v_fixTerm mc0) mc1) 0) dtb__26); Elab_dTypes.f_DtCtor_dtCtorSpan = dtb__27 }
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixFieldMeta = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtFieldMeta) -> (match mc2 with
  | { Elab_dTypes.f_DtFieldMeta_dtFieldName = dtb__28; Elab_dTypes.f_DtFieldMeta_dtFieldIndex = dtb__29; Elab_dTypes.f_DtFieldMeta_dtFieldType = dtb__30 } -> { Elab_dTypes.f_DtFieldMeta_dtFieldName = dtb__28; Elab_dTypes.f_DtFieldMeta_dtFieldIndex = dtb__29; Elab_dTypes.f_DtFieldMeta_dtFieldType = ((((v_fixTerm mc0) mc1) 0) dtb__30) }
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixData = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtData) -> (match mc2 with
  | { Elab_dTypes.f_DtData_dtDataName = dtb__31; Elab_dTypes.f_DtData_dtDataParams = dtb__32; Elab_dTypes.f_DtData_dtDataCtors = dtb__33; Elab_dTypes.f_DtData_dtDataKind = dtb__34; Elab_dTypes.f_DtData_dtDataViaClasses = dtb__35; Elab_dTypes.f_DtData_dtDataLinear = dtb__36; Elab_dTypes.f_DtData_dtDataNewtype = dtb__37; Elab_dTypes.f_DtData_dtDataFields = dtb__38; Elab_dTypes.f_DtData_dtDataIsRecord = dtb__39 } -> { Elab_dTypes.f_DtData_dtDataName = dtb__31; Elab_dTypes.f_DtData_dtDataParams = dtb__32; Elab_dTypes.f_DtData_dtDataCtors = ((B_dData_dList.v_map ((v_fixCtor mc0) mc1)) dtb__33); Elab_dTypes.f_DtData_dtDataKind = ((((v_fixTerm mc0) mc1) 0) dtb__34); Elab_dTypes.f_DtData_dtDataViaClasses = dtb__35; Elab_dTypes.f_DtData_dtDataLinear = dtb__36; Elab_dTypes.f_DtData_dtDataNewtype = dtb__37; Elab_dTypes.f_DtData_dtDataFields = ((B_dData_dList.v_map ((v_fixFieldMeta mc0) mc1)) dtb__38); Elab_dTypes.f_DtData_dtDataIsRecord = dtb__39 }
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixClass = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtClass) -> (match mc2 with
  | { Elab_dTypes.f_DtClass_dtClassName = dtb__40; Elab_dTypes.f_DtClass_dtClassParams = dtb__41; Elab_dTypes.f_DtClass_dtClassSupers = dtb__42; Elab_dTypes.f_DtClass_dtClassMethods = dtb__43; Elab_dTypes.f_DtClass_dtClassFieldTys = dtb__44; Elab_dTypes.f_DtClass_dtClassMethodSpans = dtb__45 } -> { Elab_dTypes.f_DtClass_dtClassName = dtb__40; Elab_dTypes.f_DtClass_dtClassParams = dtb__41; Elab_dTypes.f_DtClass_dtClassSupers = ((B_dData_dList.v_map (((v_fixTerm mc0) mc1) (B_dData_dList.v_length dtb__41))) dtb__42); Elab_dTypes.f_DtClass_dtClassMethods = ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_fixTerm mc0) mc1) 0) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__43); Elab_dTypes.f_DtClass_dtClassFieldTys = ((B_dData_dList.v_map (((v_fixTerm mc0) mc1) (B_dData_dList.v_length dtb__41))) dtb__44); Elab_dTypes.f_DtClass_dtClassMethodSpans = dtb__45 }
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/Cache.vuna"
let[@tail_mod_cons] rec v_fixTele = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : int) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__46, dtb__47) -> (match dtb__46 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_fixTerm mc0) mc1) mc2) dtb__49) }, ((((v_fixTele mc0) mc1) (mc2 + 1)) dtb__47)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Driver/Cache.vuna"
let v_fixInst = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtInst) -> (match mc2 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__50; Elab_dTypes.f_DtInst_dtInstSym = dtb__51; Elab_dTypes.f_DtInst_dtInstKey = dtb__52; Elab_dTypes.f_DtInst_dtInstTele = dtb__53; Elab_dTypes.f_DtInst_dtInstCtx = dtb__54; Elab_dTypes.f_DtInst_dtInstHead = dtb__55; Elab_dTypes.f_DtInst_dtInstSpan = dtb__56 } -> (let nTele = (B_dData_dList.v_length dtb__53) in { Elab_dTypes.f_DtInst_dtInstName = dtb__50; Elab_dTypes.f_DtInst_dtInstSym = dtb__51; Elab_dTypes.f_DtInst_dtInstKey = dtb__52; Elab_dTypes.f_DtInst_dtInstTele = ((((v_fixTele mc0) mc1) 0) dtb__53); Elab_dTypes.f_DtInst_dtInstCtx = ((B_dData_dList.v_map (((v_fixTerm mc0) mc1) nTele)) dtb__54); Elab_dTypes.f_DtInst_dtInstHead = ((((v_fixTerm mc0) mc1) nTele) dtb__55); Elab_dTypes.f_DtInst_dtInstSpan = dtb__56 })
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedOfProgramWithRigs = (fun (rigs : Core_dTerm.t_ArgRigs) (tbl : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (prog : Elab_dTypes.t_DtProgram) -> { f_CachedProgram_cachedDatas = ((B_dData_dList.v_map ((v_fixData rigs) tbl)) (Elab_dTypes.v_dtProgDatas prog)); f_CachedProgram_cachedDefs = ((B_dData_dList.v_map ((v_fixDef rigs) tbl)) (Elab_dTypes.v_dtProgDefs prog)); f_CachedProgram_cachedGlobals = ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_fixTerm rigs) tbl) 0) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) (Elab_dTypes.v_dtProgGlobals prog)); f_CachedProgram_cachedInsts = ((B_dData_dList.v_map ((v_fixInst rigs) tbl)) (Elab_dTypes.v_dtProgInsts prog)); f_CachedProgram_cachedClasses = ((B_dData_dList.v_map ((v_fixClass rigs) tbl)) (Elab_dTypes.v_dtProgClasses prog)); f_CachedProgram_cachedOpaque = Vuna_dCore.C_List_Nil })

# 114 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedOfProgramWith = (v_cachedOfProgramWithRigs Core_dTerm.v_noArgRigs)

# 130 "Vuna/Compiler/Driver/Cache.vuna"
let v_argRigsOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (((Elab_dMeta.v_argRigsOfGlobals (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtProgGlobals prog))) (Elab_dTypes.v_dtProgInsts prog)) (Elab_dTypes.v_dtProgDatas prog)))

# 107 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedOfProgram = (fun (prog : Elab_dTypes.t_DtProgram) -> (((v_cachedOfProgramWithRigs (v_argRigsOfProgram prog)) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) (Elab_dTypes.v_dtProgSols prog))) prog))

# 139 "Vuna/Compiler/Driver/Cache.vuna"
let v_termValidAt = (fun (depth : int) (t : Core_dTerm.t_Term) -> (if (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasAll t)) = 0) then (Vuna_dCore.v_not ((Core_dTerm.v_hasFreeTermVar depth) t)) else false) then (Vuna_dCore.v_not (Core_dTerm.v_hasNegativeVar t)) else false))

# 143 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_ctorsValid = (fun (mc0 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__57, dtb__58) -> (if ((v_termValidAt 0) (Elab_dTypes.v_dtCtorType dtb__57)) then (v_ctorsValid dtb__58) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_fieldsValid = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__59, dtb__60) -> (if ((v_termValidAt mc0) (dtb__59).Elab_dTypes.f_DtFieldMeta_dtFieldType) then ((v_fieldsValid mc0) dtb__60) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_datasValid = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__61, dtb__62) -> (if (if (if ((v_termValidAt 0) (Elab_dTypes.v_dtDataKind dtb__61)) then (v_ctorsValid (Elab_dTypes.v_dtDataCtors dtb__61)) else false) then ((v_fieldsValid (B_dData_dList.v_length (dtb__61).Elab_dTypes.f_DtData_dtDataParams)) (Elab_dTypes.v_dtDataFields dtb__61)) else false) then (v_datasValid dtb__62) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Driver/Cache.vuna"
let v_bodyValid = (fun (t : Core_dTerm.t_Term) -> (if (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasRuntime t)) = 0) then (Vuna_dCore.v_not ((Core_dTerm.v_hasFreeTermVar 0) t)) else false) then (Vuna_dCore.v_not (Core_dTerm.v_hasNegativeVar t)) else false))

# 159 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_defsValid = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__63, dtb__64) -> (match (Elab_dTypes.v_dtDefBody dtb__63) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (if (if ((v_termValidAt 0) (Elab_dTypes.v_dtDefType dtb__63)) then (v_bodyValid dtb__65) else false) then (v_defsValid dtb__64) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_termValidAt 0) (Elab_dTypes.v_dtDefType dtb__63)) then (v_defsValid dtb__64) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_globalsValid = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__66 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__68; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 } -> (if ((v_termValidAt 0) dtb__69) then (v_globalsValid dtb__67) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_teleValid = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__70 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__72; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 } -> (if ((v_termValidAt mc0) dtb__73) then ((v_teleValid (mc0 + 1)) dtb__71) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_termsValidAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__74, dtb__75) -> (if ((v_termValidAt mc0) dtb__74) then ((v_termsValidAt mc0) dtb__75) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_instsValid = (fun (mc0 : Elab_dTypes.t_DtInst Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__76, dtb__77) -> (let nTele = (B_dData_dList.v_length (dtb__76).Elab_dTypes.f_DtInst_dtInstTele) in (if (if (if ((v_teleValid 0) (dtb__76).Elab_dTypes.f_DtInst_dtInstTele) then ((v_termsValidAt nTele) (dtb__76).Elab_dTypes.f_DtInst_dtInstCtx) else false) then ((v_termValidAt nTele) (dtb__76).Elab_dTypes.f_DtInst_dtInstHead) else false) then (v_instsValid dtb__77) else false))
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_classesValid = (fun (mc0 : Elab_dTypes.t_DtClass Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__78, dtb__79) -> (let projs = ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) (dtb__78).Elab_dTypes.f_DtClass_dtClassMethods) in (if (if (if ((v_termsValidAt 0) projs) then ((v_termsValidAt (B_dData_dList.v_length (dtb__78).Elab_dTypes.f_DtClass_dtClassParams)) (dtb__78).Elab_dTypes.f_DtClass_dtClassSupers) else false) then ((v_termsValidAt (B_dData_dList.v_length (dtb__78).Elab_dTypes.f_DtClass_dtClassParams)) (dtb__78).Elab_dTypes.f_DtClass_dtClassFieldTys) else false) then (v_classesValid dtb__79) else false))
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedProgramValid = (fun (mc0 : t_CachedProgram) -> (match mc0 with
  | { f_CachedProgram_cachedDatas = dtb__80; f_CachedProgram_cachedDefs = dtb__81; f_CachedProgram_cachedGlobals = dtb__82; f_CachedProgram_cachedInsts = dtb__83; f_CachedProgram_cachedClasses = dtb__84; f_CachedProgram_cachedOpaque = dtb__85 } -> (if (if (if (if (v_datasValid dtb__80) then (v_defsValid dtb__81) else false) then (v_globalsValid dtb__82) else false) then (v_instsValid dtb__83) else false) then (v_classesValid dtb__84) else false)
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Driver/Cache.vuna"
let v_termIssueAt = (fun (depth : int) (t : Core_dTerm.t_Term) -> (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasAll t)) > 0) then "meta" else (if (Core_dTerm.v_hasNegativeVar t) then "negative-index" else (if ((Core_dTerm.v_hasFreeTermVar depth) t) then "free-var" else ""))))

# 228 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_ctorIssues = (fun (mc0 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__86, dtb__87) -> (let issue = ((v_termIssueAt 0) (Elab_dTypes.v_dtCtorType dtb__86)) in (if (issue = "") then (v_ctorIssues dtb__87) else (String.concat "" [(Elab_dTypes.v_dtCtorName dtb__86); " ctor:"; issue])))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_fieldIssues = (fun (mc0 : int) (mc1 : Elab_dTypes.t_DtFieldMeta Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__88, dtb__89) -> (let issue = ((v_termIssueAt mc0) (dtb__88).Elab_dTypes.f_DtFieldMeta_dtFieldType) in (if (issue = "") then ((v_fieldIssues mc0) dtb__89) else (String.concat "" [(dtb__88).Elab_dTypes.f_DtFieldMeta_dtFieldName; " field:"; issue])))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Driver/Cache.vuna"
let v_dataIssue = (fun (d : Elab_dTypes.t_DtData) -> (let kindIssue = ((v_termIssueAt 0) (Elab_dTypes.v_dtDataKind d)) in (if (kindIssue = "") then (let ctorResult = (v_ctorIssues (Elab_dTypes.v_dtDataCtors d)) in (if (ctorResult = "") then ((v_fieldIssues (B_dData_dList.v_length (d).Elab_dTypes.f_DtData_dtDataParams)) (Elab_dTypes.v_dtDataFields d)) else ctorResult)) else (String.concat "" [(Elab_dTypes.v_dtDataName d); " kind:"; kindIssue]))))

# 242 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_datasIssue = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__90, dtb__91) -> (let issue = (v_dataIssue dtb__90) in (if (issue = "") then (v_datasIssue dtb__91) else issue))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Driver/Cache.vuna"
let v_bodyIssueAt = (fun (t : Core_dTerm.t_Term) -> (if ((B_dData_dList.v_length (Elab_dMeta.v_termMetasRuntime t)) > 0) then "meta" else (if (Core_dTerm.v_hasNegativeVar t) then "negative-index" else (if ((Core_dTerm.v_hasFreeTermVar 0) t) then "free-var" else ""))))

# 255 "Vuna/Compiler/Driver/Cache.vuna"
let v_defIssue = (fun (d : Elab_dTypes.t_DtDef) -> (let typeIssue = ((v_termIssueAt 0) (Elab_dTypes.v_dtDefType d)) in (if (typeIssue = "") then (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (let bodyIssue = (v_bodyIssueAt dtb__92) in (if (bodyIssue = "") then "" else (String.concat "" [(Elab_dTypes.v_dtDefName d); " body:"; bodyIssue])))
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) else (String.concat "" [(Elab_dTypes.v_dtDefName d); " type:"; typeIssue]))))

# 269 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_defsIssue = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__93, dtb__94) -> (let issue = (v_defIssue dtb__93) in (if (issue = "") then (v_defsIssue dtb__94) else issue))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_globalsIssue = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> (let issue = ((v_termIssueAt 0) dtb__98) in (if (issue = "") then (v_globalsIssue dtb__96) else (String.concat "" [dtb__97; ":"; issue])))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_teleIssueGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__99, dtb__100) -> (match dtb__99 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__102 } -> (let issue = ((v_termIssueAt mc0) dtb__102) in (if (issue = "") then ((v_teleIssueGo (mc0 + 1)) dtb__100) else (String.concat "" [dtb__101; ":"; issue])))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_ctxIssues = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__103, dtb__104) -> (let issue = ((v_termIssueAt mc0) dtb__103) in (if (issue = "") then ((v_ctxIssues mc0) dtb__104) else issue))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Driver/Cache.vuna"
let v_instIssue = (fun (i : Elab_dTypes.t_DtInst) -> (let nTele = (B_dData_dList.v_length (i).Elab_dTypes.f_DtInst_dtInstTele) in (let teleIssue = ((v_teleIssueGo 0) (i).Elab_dTypes.f_DtInst_dtInstTele) in (if (teleIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtInstName i); " tele:"; teleIssue]) else (let ctxIssue = ((v_ctxIssues nTele) (i).Elab_dTypes.f_DtInst_dtInstCtx) in (if (ctxIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtInstName i); " ctx:"; ctxIssue]) else (let headIssue = ((v_termIssueAt nTele) (i).Elab_dTypes.f_DtInst_dtInstHead) in (if (headIssue = "") then "" else (String.concat "" [(Elab_dTypes.v_dtInstName i); " head:"; headIssue])))))))))

# 314 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_instsIssue = (fun (mc0 : Elab_dTypes.t_DtInst Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__105, dtb__106) -> (let issue = (v_instIssue dtb__105) in (if (issue = "") then (v_instsIssue dtb__106) else issue))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Driver/Cache.vuna"
let v_classIssue = (fun (c : Elab_dTypes.t_DtClass) -> (let projIssue = ((v_ctxIssues 0) ((B_dData_dList.v_map (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))) (c).Elab_dTypes.f_DtClass_dtClassMethods)) in (if (projIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtClassName c); " proj:"; projIssue]) else (let superIssue = ((v_ctxIssues (B_dData_dList.v_length (c).Elab_dTypes.f_DtClass_dtClassParams)) (c).Elab_dTypes.f_DtClass_dtClassSupers) in (if (superIssue <> "") then (String.concat "" [(Elab_dTypes.v_dtClassName c); " super:"; superIssue]) else (let fieldIssue = ((v_ctxIssues (B_dData_dList.v_length (c).Elab_dTypes.f_DtClass_dtClassParams)) (c).Elab_dTypes.f_DtClass_dtClassFieldTys) in (if (fieldIssue = "") then "" else (String.concat "" [(Elab_dTypes.v_dtClassName c); " field:"; fieldIssue]))))))))

# 337 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_classesIssue = (fun (mc0 : Elab_dTypes.t_DtClass Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__107, dtb__108) -> (let issue = (v_classIssue dtb__107) in (if (issue = "") then (v_classesIssue dtb__108) else issue))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedProgramIssue = (fun (mc0 : t_CachedProgram) -> (match mc0 with
  | { f_CachedProgram_cachedDatas = dtb__109; f_CachedProgram_cachedDefs = dtb__110; f_CachedProgram_cachedGlobals = dtb__111; f_CachedProgram_cachedInsts = dtb__112; f_CachedProgram_cachedClasses = dtb__113; f_CachedProgram_cachedOpaque = dtb__114 } -> (let datasI = (v_datasIssue dtb__109) in (let defsI = (v_defsIssue dtb__110) in (let globalsI = (v_globalsIssue dtb__111) in (let instsI = (v_instsIssue dtb__112) in (let classesI = (v_classesIssue dtb__113) in (if (datasI <> "") then ("datas " ^ datasI) else (if (defsI <> "") then ("defs " ^ defsI) else (if (globalsI <> "") then ("globals " ^ globalsI) else (if (instsI <> "") then ("insts " ^ instsI) else (if (classesI <> "") then ("classes " ^ classesI) else ""))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Driver/Cache.vuna"
let v_frozenMetaStride = 1073741824

# 381 "Vuna/Compiler/Driver/Cache.vuna"
let v_frozenMetaSalt = (fun (modName : string) -> (
# 382 "Vuna/Compiler/Driver/Cache.vuna"
try (if v_frozenMetaStride = 0 then failwith "division by zero" else (Base_dHash.v_digestIntOf ("vuna.frozen-erase|" ^ modName)) / v_frozenMetaStride) with dt_at_exn -> dt_at_reraise "Vuna/Compiler/Driver/Cache.vuna:382:70" dt_at_exn))

# 386 "Vuna/Compiler/Driver/Cache.vuna"
let v_frozenMetaId = (fun (salt : int) (i : int) -> (0 - (((salt * v_frozenMetaStride) + i) + 1)))

# 390 "Vuna/Compiler/Driver/Cache.vuna"
let v_isFrozenMeta = (fun (m : int) -> (m < 0))

# 397 "Vuna/Compiler/Driver/Cache.vuna"
let rec v_frozenTableGo = (fun (mc0 : int) (mc1 : int) (mc2 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc3 : int Vuna_dCore.t_List) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__115, dtb__116) -> (if (if (v_isFrozenMeta dtb__115) then true else ((((B_dContainer_dHashMap.v_member B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) dtb__115) mc2)) then ((((v_frozenTableGo mc0) mc1) mc2) dtb__116) else ((((v_frozenTableGo mc0) (mc1 + 1)) (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) dtb__115) ((v_frozenMetaId mc0) mc1)) mc2)) dtb__116))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Driver/Cache.vuna"
let v_frozenTable = (fun (modName : string) (ids : int Vuna_dCore.t_List) -> ((((v_frozenTableGo (v_frozenMetaSalt modName)) 0) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.C_List_Nil)) ids))

# 405 "Vuna/Compiler/Driver/Cache.vuna"
let v_frozenMetaOf = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (m : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Term_TMeta (dtb__117))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Compiler/Driver/Cache.vuna"
let v_freezeTerm = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (t : Core_dTerm.t_Term) -> ((((Core_dTerm.v_substMetasFuel ((4 * (Core_dTerm.v_termSize t)) + 64)) (fun (_u : int) (m : int) -> ((v_frozenMetaOf tbl) m))) 0) t))

# 416 "Vuna/Compiler/Driver/Cache.vuna"
let v_freezeDef = (fun (mc0 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef) -> (match mc1 with
  | Elab_dTypes.C_DtDef_DtExtern (dtb__118, dtb__119, dtb__120, dtb__121) -> (Elab_dTypes.C_DtDef_DtExtern (dtb__118, ((v_freezeTerm mc0) dtb__119), dtb__120, dtb__121))
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__122, dtb__123, dtb__124) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__122, ((v_freezeTerm mc0) dtb__123), dtb__124))
  | Elab_dTypes.C_DtDef_DtDef (dtb__125, dtb__126, dtb__127, dtb__128) -> (Elab_dTypes.C_DtDef_DtDef (dtb__125, ((v_freezeTerm mc0) dtb__126), ((v_freezeTerm mc0) dtb__127), dtb__128))
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Driver/Cache.vuna"
let v_defBodyMetas = (fun (mc0 : Elab_dTypes.t_DtDef) -> (match mc0 with
  | Elab_dTypes.C_DtDef_DtExtern (dtb__129, dtb__130, dtb__131, dtb__132) -> Vuna_dCore.C_List_Nil
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__133, dtb__134, dtb__135) -> Vuna_dCore.C_List_Nil
  | Elab_dTypes.C_DtDef_DtDef (dtb__136, dtb__137, dtb__138, dtb__139) -> (Elab_dMeta.v_termMetasAll dtb__138)
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Compiler/Driver/Cache.vuna"
let v_defTermMetas = (fun (d : Elab_dTypes.t_DtDef) -> ((B_dData_dList.v_append (Elab_dMeta.v_termMetasAll (Elab_dTypes.v_dtDefType d))) (v_defBodyMetas d)))

# 430 "Vuna/Compiler/Driver/Cache.vuna"
let v_freezeCachedProgram = (fun (mc0 : string) (mc1 : t_CachedProgram) -> (match mc1 with
  | { f_CachedProgram_cachedDatas = dtb__140; f_CachedProgram_cachedDefs = dtb__141; f_CachedProgram_cachedGlobals = dtb__142; f_CachedProgram_cachedInsts = dtb__143; f_CachedProgram_cachedClasses = dtb__144; f_CachedProgram_cachedOpaque = dtb__145 } -> (let tbl = ((v_frozenTable mc0) ((B_dData_dList.v_concatMap v_defTermMetas) dtb__141)) in { f_CachedProgram_cachedDatas = dtb__140; f_CachedProgram_cachedDefs = ((B_dData_dList.v_map (v_freezeDef tbl)) dtb__141); f_CachedProgram_cachedGlobals = dtb__142; f_CachedProgram_cachedInsts = dtb__143; f_CachedProgram_cachedClasses = dtb__144; f_CachedProgram_cachedOpaque = dtb__145 })
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Driver/Cache.vuna"
let v_encGlobalPair = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__146; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__147 } -> ((Base_dEncoding.v_encStr dtb__146) ((Core_dCanonical.v_encTerm dtb__147) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Driver/Cache.vuna"
let v_encCachedProgram = (fun (cp : t_CachedProgram) (acc : string Vuna_dCore.t_List) -> (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtData) (cp).f_CachedProgram_cachedDatas) (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtDef) (cp).f_CachedProgram_cachedDefs) (((Base_dEncoding.v_encList v_encGlobalPair) (cp).f_CachedProgram_cachedGlobals) (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtInst) (cp).f_CachedProgram_cachedInsts) (((Base_dEncoding.v_encList Elab_dCanonical.v_encDtClass) (cp).f_CachedProgram_cachedClasses) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) (cp).f_CachedProgram_cachedOpaque) acc)))))))

# 471 "Vuna/Compiler/Driver/Cache.vuna"
let v_encDefLoc = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__148; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__149; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__150 } -> ((Base_dEncoding.v_encStr dtb__148) ((Base_dEncoding.v_encStr dtb__149) ((Base_dEncoding.v_encInt dtb__150) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vuna/Compiler/Driver/Cache.vuna"
let v_decDefLoc = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (file : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (line : int) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = name; B_dData_dTuple.f_Tuple3_t3_u1 = file; B_dData_dTuple.f_Tuple3_t3_u2 = line }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 480 "Vuna/Compiler/Driver/Cache.vuna"
let v_decGlobalPair = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (n : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Core_dCanonical.v_decTerm (fuel - 1)) b1)) (fun (t : Core_dTerm.t_Term) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = t }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 463 "Vuna/Compiler/Driver/Cache.vuna"
let v_decCachedProgram = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtData) (fuel - 1)) c)) (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtDef) (fuel - 1)) b1)) (fun (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decGlobalPair) (fuel - 1)) b2)) (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtInst) (fuel - 1)) b3)) (fun (insts : Elab_dTypes.t_DtInst Vuna_dCore.t_List) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Elab_dCanonical.v_decDtClass) (fuel - 1)) b4)) (fun (classes : Elab_dTypes.t_DtClass Vuna_dCore.t_List) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b5)) (fun (names : string Vuna_dCore.t_List) (b6 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_CachedProgram_cachedDatas = datas; f_CachedProgram_cachedDefs = defs; f_CachedProgram_cachedGlobals = globals; f_CachedProgram_cachedInsts = insts; f_CachedProgram_cachedClasses = classes; f_CachedProgram_cachedOpaque = names }; B_dData_dTuple.f_Tuple2_t2_u1 = b6 })))))))))))))))

# 457 "Vuna/Compiler/Driver/Cache.vuna"
let v_decCachedProgramComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decCachedProgram (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> (match dtb__151 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 } -> (if (Base_dEncoding.v_curAtEnd dtb__153) then (B_dData_dMaybe.C_Maybe_Just (dtb__152)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 30 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedDatas = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__154; f_CachedProgram_cachedDefs = dtb__155; f_CachedProgram_cachedGlobals = dtb__156; f_CachedProgram_cachedInsts = dtb__157; f_CachedProgram_cachedClasses = dtb__158; f_CachedProgram_cachedOpaque = dtb__159 } -> dtb__154
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedDefs = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__160; f_CachedProgram_cachedDefs = dtb__161; f_CachedProgram_cachedGlobals = dtb__162; f_CachedProgram_cachedInsts = dtb__163; f_CachedProgram_cachedClasses = dtb__164; f_CachedProgram_cachedOpaque = dtb__165 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedGlobals = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__166; f_CachedProgram_cachedDefs = dtb__167; f_CachedProgram_cachedGlobals = dtb__168; f_CachedProgram_cachedInsts = dtb__169; f_CachedProgram_cachedClasses = dtb__170; f_CachedProgram_cachedOpaque = dtb__171 } -> dtb__168
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedInsts = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__172; f_CachedProgram_cachedDefs = dtb__173; f_CachedProgram_cachedGlobals = dtb__174; f_CachedProgram_cachedInsts = dtb__175; f_CachedProgram_cachedClasses = dtb__176; f_CachedProgram_cachedOpaque = dtb__177 } -> dtb__175
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedClasses = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__178; f_CachedProgram_cachedDefs = dtb__179; f_CachedProgram_cachedGlobals = dtb__180; f_CachedProgram_cachedInsts = dtb__181; f_CachedProgram_cachedClasses = dtb__182; f_CachedProgram_cachedOpaque = dtb__183 } -> dtb__182
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Driver/Cache.vuna"
let v_cachedOpaque = (fun (p : t_CachedProgram) -> (match p with
  | { f_CachedProgram_cachedDatas = dtb__184; f_CachedProgram_cachedDefs = dtb__185; f_CachedProgram_cachedGlobals = dtb__186; f_CachedProgram_cachedInsts = dtb__187; f_CachedProgram_cachedClasses = dtb__188; f_CachedProgram_cachedOpaque = dtb__189 } -> dtb__189
  | _ -> failwith "DT: impossible branch"
))
