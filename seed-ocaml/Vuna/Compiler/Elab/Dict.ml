open Vuna_runtime
type t_InstMatch = { f_InstMatch_instMatchInst : Elab_dTypes.t_DtInst; f_InstMatch_instMatchTerm : Core_dTerm.t_Term }
and t_InstScan = { f_InstScan_scanMatches : t_InstMatch B_dData_dList.t_List; f_InstScan_scanEc : Elab_dTypes.t_Ec; f_InstScan_scanExhausted : bool }
and t_InstTry = C_InstTry_InstMatched of (Core_dTerm.t_Term) * (Elab_dTypes.t_Ec) | C_InstTry_InstMissed | C_InstTry_InstOutOfFuel
and t_CtxSolve = C_CtxSolve_CtxSolved of ((Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (Elab_dTypes.t_Ec) | C_CtxSolve_CtxUnsolvable | C_CtxSolve_CtxOutOfFuel
and t_RowProofKind = C_RowProofKind_RowProofYes | C_RowProofKind_RowProofNo | C_RowProofKind_RowProofUnknown
and t_MemberLookup = C_MemberLookup_MemberFound of (Core_dTerm.t_Value) * (Elab_dTypes.t_Ec) | C_MemberLookup_MemberAbsent | C_MemberLookup_MemberStuck | C_MemberLookup_MemberAmbiguous of (string B_dData_dList.t_List)
and t_LabelCand = C_LabelCand_MkLabelCand of (string) * (string) * (int)
and t_BuiltinOp = { f_BuiltinOp_boShort : string; f_BuiltinOp_boOp : string; f_BuiltinOp_boRuntime : string }

# 35 "Vuna/Compiler/Elab/Dict.vuna"
let v_isDictFamily = (fun (ec : Elab_dTypes.t_Ec) (g : string) -> ((B_dData_dList.v_memName g) ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtClass) -> (Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName c)))) (Elab_dTypes.v_ecClasses ec))))

# 28 "Vuna/Compiler/Elab/Dict.vuna"
let v_isDictValue = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__0) -> (match dtb__0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__1, dtb__2) -> ((v_isDictFamily mc0) dtb__1)
  | _ -> false
)
  | _ -> false
))

# 25 "Vuna/Compiler/Elab/Dict.vuna"
let v_isDictDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> ((v_isDictValue ec) ((Elab_dTypes.v_forceVal ec) dom)))

# 52 "Vuna/Compiler/Elab/Dict.vuna"
let v_instDepthBound = 16

# 108 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_findClass = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (if ((Elab_dTypes.v_dtClassName dtb__3) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__3)) else ((v_findClass mc0) dtb__4))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Elab/Dict.vuna"
let v_famOfClass = (fun (ec : Elab_dTypes.t_Ec) (cn : string) -> (match ((v_findClass cn) (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__5))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_anyViaClassFam = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (match ((v_famOfClass mc0) dtb__6) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (if (dtb__8 = mc1) then true else (((v_anyViaClassFam mc0) mc1) dtb__7))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_anyViaClassFam mc0) mc1) dtb__7)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Elab/Dict.vuna"
let v_viaAllowsFam = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtData) (fam : string) -> (((v_anyViaClassFam ec) fam) (d).Elab_dTypes.f_DtData_dtDataViaClasses))

# 132 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_applyDataPis = (fun (ec : Elab_dTypes.t_Ec) (n : int) (v : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just (v)) else (match args with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__11, dtb__12, dtb__13, dtb__14, dtb__15) -> ((((v_applyDataPis ec) (n - 1)) ((Core_dEval.v_applyClosure dtb__15) dtb__9)) dtb__10)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 145 "Vuna/Compiler/Elab/Dict.vuna"
let v_viaFieldType = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtData) (c : Elab_dTypes.t_DtCtor) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if ((B_dData_dList.v_length args) <> (B_dData_dList.v_length (d).Elab_dTypes.f_DtData_dtDataParams)) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((v_applyDataPis ec) (B_dData_dList.v_length (d).Elab_dTypes.f_DtData_dtDataParams)) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType c))) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> (match ((Elab_dTypes.v_forceVal ec) dtb__16) with
  | Core_dTerm.C_Value_VPi (dtb__17, dtb__18, dtb__19, dtb__20, dtb__21) -> (B_dData_dMaybe.C_Maybe_Just (dtb__20))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 172 "Vuna/Compiler/Elab/Dict.vuna"
let v_viaWrapperShape = (fun (ec : Elab_dTypes.t_Ec) (d : Elab_dTypes.t_DtData) (wargs : Core_dTerm.t_Value B_dData_dList.t_List) -> (if ((B_dData_dList.v_memName (Elab_dTypes.v_dtDataName d)) (Elab_dRepresentation.v_unboxedFamilySet (Elab_dTypes.v_ecDatas ec))) then (match (Elab_dTypes.v_dtDataCtors d) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> ((((v_viaFieldType ec) d) dtb__22) wargs)
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))

# 165 "Vuna/Compiler/Elab/Dict.vuna"
let v_viaWrapperData = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (w : string) (wargs : Core_dTerm.t_Value B_dData_dList.t_List) -> (match ((Elab_dRepresentation.v_findDtData w) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (if (((v_viaAllowsFam ec) dtb__24) fam) then (((v_viaWrapperShape ec) dtb__24) wargs) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vuna/Compiler/Elab/Dict.vuna"
let v_viaWrapperOf = (fun (ec : Elab_dTypes.t_Ec) (fam : string) (arg : Core_dTerm.t_Value) -> (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) arg) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VNeutral (dtb__25) -> (match dtb__25 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__26, dtb__27) -> ((((v_viaWrapperData ec) fam) dtb__26) dtb__27)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 182 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_anyViaWrapper = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match (((v_viaWrapperOf mc0) mc1) dtb__28) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_anyViaWrapper mc0) mc1) dtb__29)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Elab/Dict.vuna"
let v_viaCandidateExists = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__31) -> (match dtb__31 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__32, dtb__33) -> (((v_anyViaWrapper ec) dtb__32) dtb__33)
  | _ -> false
)
  | _ -> false
)))

# 197 "Vuna/Compiler/Elab/Dict.vuna"
let[@tail_mod_cons] rec v_replaceAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (mc1, dtb__35)) else (B_dData_dList.C_List__x58__x58_ (dtb__34, (((v_replaceAt (mc0 - 1)) mc1) dtb__35))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Elab/Dict.vuna"
let[@tail_mod_cons] rec v_specificInstances = (fun (mc0 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (if (Elab_dMeta.v_isBlanketInst dtb__36) then (v_specificInstances dtb__37) else (B_dData_dList.C_List__x58__x58_ (dtb__36, (v_specificInstances dtb__37))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Elab/Dict.vuna"
let[@tail_mod_cons] rec v_blanketInstances = (fun (mc0 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (Elab_dMeta.v_isBlanketInst dtb__38) then (B_dData_dList.C_List__x58__x58_ (dtb__38, (v_blanketInstances dtb__39))) else (v_blanketInstances dtb__39))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Elab/Dict.vuna"
let v_showResolvedValue = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (Core_dTerm.v_showTerm (((Elab_dMeta.v_zonkTerm ec) 0) ((Core_dEval.v_quote 0) ((Elab_dTypes.v_forceVal ec) v)))))

# 273 "Vuna/Compiler/Elab/Dict.vuna"
let v_exhaustedInstance = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let sd = ((v_showResolvedValue ec) dom) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_InstanceSearchExhausted (sd))) sd)))

# 316 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_localDictLookupGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Elab_dTypes.t_Ec) (mc4 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> (let v = ((Elab_dTypes.v_forceVal mc3) (((Elab_dTypes.v_varTypeValue mc0) mc1) dtb__43)) in (if ((v_isDictValue mc3) v) then (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl mc3)) (Elab_dTypes.v_ecSolsP mc3)) (Elab_dTypes.v_ctxDepth mc0)) v) mc2) with
  | Base_dDiagnostic.C_Check_OkC (dtb__44) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dtb__42, mc1, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = ((Elab_dTypes.v_ecPutSols mc3) (Core_dTerm.v_solsList dtb__44)) }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__45) -> (((((v_localDictLookupGo mc0) (mc1 + 1)) mc2) mc3) dtb__41)
  | _ -> failwith "DT: impossible branch"
) else (((((v_localDictLookupGo mc0) (mc1 + 1)) mc2) mc3) dtb__41)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Elab/Dict.vuna"
let v_localDictLookupExact = (fun (ctx : Elab_dTypes.t_Ctx) (i : int) (dom : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> (match (ctx).Elab_dTypes.f_Ctx_ctxItems with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (((((v_localDictLookupGo ctx) i) dom) ec) (ctx).Elab_dTypes.f_Ctx_ctxItems)
))

# 307 "Vuna/Compiler/Elab/Dict.vuna"
let v_localDictLookup = (fun (ctx : Elab_dTypes.t_Ctx) (i : int) (dom : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> ((((v_localDictLookupExact ctx) i) dom) ec))

# 337 "Vuna/Compiler/Elab/Dict.vuna"
let v_valueDictFamily = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__46) -> (match dtb__46 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__47, dtb__48) -> dtb__47
  | _ -> ""
)
  | _ -> ""
))

# 228 "Vuna/Compiler/Elab/Dict.vuna"
let v_searchCandidates = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let fam = (v_valueDictFamily ((Elab_dTypes.v_forceVal ec) dom)) in (if (fam = "") then (Elab_dTypes.v_ecInstList ec) else ((Elab_dTypes.v_ecInstsFamily ec) fam))))

# 366 "Vuna/Compiler/Elab/Dict.vuna"
let v_termTypeNameOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__49) -> dtb__49
  | _ -> ""
))

# 360 "Vuna/Compiler/Elab/Dict.vuna"
let v_instHeadArgTypeName = (fun (i : Elab_dTypes.t_DtInst) -> (let nd_uscrut1 = (Elab_dTypes.v_flattenTaggedApp (i).Elab_dTypes.f_DtInst_dtInstHead) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__51; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__52 } -> (match dtb__52 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (v_termTypeNameOf (B_dData_dTuple_dOps.v_firstOf dtb__53))
  | _ -> ""
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ""
)))

# 352 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_hasSpecificInterpInstanceGo = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (if (B_dData_dBool.v_not (Elab_dMeta.v_isBlanketInst dtb__55)) then ((v_instHeadArgTypeName dtb__55) = mc0) else false) then true else ((v_hasSpecificInterpInstanceGo mc0) dtb__56))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Elab/Dict.vuna"
let v_hasSpecificInterpInstance = (fun (ec : Elab_dTypes.t_Ec) (tyName : string) -> ((v_hasSpecificInterpInstanceGo tyName) ((Elab_dTypes.v_ecInstsFamily ec) (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_interpTypeName))))

# 370 "Vuna/Compiler/Elab/Dict.vuna"
let v_isMonoInst = (fun (i : Elab_dTypes.t_DtInst) -> (match (i).Elab_dTypes.f_DtInst_dtInstTele with
  | B_dData_dList.C_List_Nil -> (match (i).Elab_dTypes.f_DtInst_dtInstCtx with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> false
))

# 380 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_allInstancesMono = (fun (mc0 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (v_isMonoInst dtb__57) then (v_allInstancesMono dtb__58) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vuna/Compiler/Elab/Dict.vuna"
let v_allocMetaAt = (fun (mc0 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (((Elab_dMetaSpans.v_newMetaAt dtb__59) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_newMeta mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Elab/Dict.vuna"
let v_termMetaId = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TMeta (dtb__60) -> dtb__60
  | _ -> 0
))

# 457 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_allocTeleMetas = (fun (mc0 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (match (((v_allocMetaAt mc0) mc1) mc2) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> (match ((((v_allocTeleMetas mc0) mc1) dtb__64) dtb__62) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((v_termMetaId dtb__63), dtb__65)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_solveTeleMetas = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match ((Core_dTerm.v_metaLookup dtb__67) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (match ((v_solveTeleMetas mc0) dtb__68) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Elab/Dict.vuna"
let v_instOutOfFuelDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> ((d).Base_dDiagnostic.f_Diagnostic_diagCode = (Base_dErrorCatalog_dElab.v_tcCode (Base_dErrorCatalog_dElab.C_TcError_InstanceSearchExhausted ("")))))

# 512 "Vuna/Compiler/Elab/Dict.vuna"
let v_memberDomName = Base_dIntrinsics.v_effMemberFamilyName

# 516 "Vuna/Compiler/Elab/Dict.vuna"
let v_hereCtorName = Base_dIntrinsics.v_effMemberHereCtor

# 520 "Vuna/Compiler/Elab/Dict.vuna"
let v_thereCtorName = Base_dIntrinsics.v_effMemberThereCtor

# 533 "Vuna/Compiler/Elab/Dict.vuna"
let v_isMemberDomain = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__71) -> (match dtb__71 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__72, dtb__73) -> (if (dtb__72 = v_memberDomName) then (let nd_uscrut5 = dtb__73 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
)
  | _ -> false
))

# 543 "Vuna/Compiler/Elab/Dict.vuna"
let v_memberSpine = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__78) -> (match dtb__78 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__79, dtb__80) -> (if (dtb__79 = v_memberDomName) then (let nd_uscrut4 = dtb__80 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__82 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__83 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 553 "Vuna/Compiler/Elab/Dict.vuna"
let v_ctorValue = (fun (ec : Elab_dTypes.t_Ec) (name : string) (vals : Core_dTerm.t_Value B_dData_dList.t_List) -> (match ((Elab_dMeta.v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> (Core_dTerm.C_Value_VCon ((Elab_dTypes.v_dtCtorName dtb__85), vals))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VCon (name, vals))
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Elab/Dict.vuna"
let v_memberProbe = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match ((((Elab_dMeta.v_convEc ec) depth) a) b) with
  | Base_dDiagnostic.C_Check_OkC (dtb__86) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__87) -> false
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Compiler/Elab/Dict.vuna"
let v_memberNameText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VStr (dtb__88) -> dtb__88
  | _ -> ((Core_dEval.v_showValueAt 6) v)
))

# 591 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_labelCandHeadArgs = (fun (mc0 : string) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> ((v_labelCandHeadArgs (String.concat "" [mc0; " "; ((Core_dEval.v_showValueAt 6) dtb__89)])) dtb__90)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Elab/Dict.vuna"
let v_rowLabelCandText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__91) -> (match dtb__91 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__92, dtb__93) -> ((v_labelCandHeadArgs (Base_dLoc.v_lastSeg dtb__92)) dtb__93)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 603 "Vuna/Compiler/Elab/Dict.vuna"
let v_labelCandName = (fun (mc0 : t_LabelCand) -> (match mc0 with
  | C_LabelCand_MkLabelCand (dtb__94, dtb__95, dtb__96) -> dtb__94
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Elab/Dict.vuna"
let v_labelCandFull = (fun (mc0 : t_LabelCand) -> (match mc0 with
  | C_LabelCand_MkLabelCand (dtb__97, dtb__98, dtb__99) -> dtb__98
  | _ -> failwith "DT: impossible branch"
))

# 609 "Vuna/Compiler/Elab/Dict.vuna"
let v_labelCandIdx = (fun (mc0 : t_LabelCand) -> (match mc0 with
  | C_LabelCand_MkLabelCand (dtb__100, dtb__101, dtb__102) -> dtb__102
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vuna/Compiler/Elab/Dict.vuna"
let v_labelCandText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__103) -> (match dtb__103 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__104, dtb__105) -> (if (dtb__104 = Base_dIntrinsics.v_effNamedName) then (match dtb__105 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> ((v_memberNameText ec) dtb__106)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
) else ((Core_dEval.v_showValueAt 6) v))
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 627 "Vuna/Compiler/Elab/Dict.vuna"
let v_labelCandFullText = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__108) -> (match dtb__108 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__109, dtb__110) -> (if (dtb__109 = Base_dIntrinsics.v_effNamedName) then (let nd_uscrut6 = dtb__110 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__112 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (String.concat "" [((v_rowLabelCandText ec) dtb__113); "@"; ((v_memberNameText ec) dtb__111)])
  | _ -> ((v_memberNameText ec) dtb__111)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)) else ((Core_dEval.v_showValueAt 6) v))
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)
  | _ -> ((Core_dEval.v_showValueAt 6) v)
)))

# 649 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_namesAllDistinct = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb__115) dtb__116)) then (v_namesAllDistinct dtb__116) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 642 "Vuna/Compiler/Elab/Dict.vuna"
let v_labelCandTexts = (fun (cands : t_LabelCand B_dData_dList.t_List) -> (if (v_namesAllDistinct ((B_dData_dList.v_map v_labelCandName) cands)) then ((B_dData_dList.v_map v_labelCandName) cands) else ((B_dData_dList.v_map v_labelCandFull) cands)))

# 653 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_labelScan = (fun (fuel : int) (depth : int) (sols : Core_dTerm.t_Sols) (ec : Elab_dTypes.t_Ec) (eF : Core_dTerm.t_Value) (rF : Core_dTerm.t_Value) (idx : int) (acc : t_LabelCand B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) rF) with
  | Core_dTerm.C_Value_VCon (dtb__117, dtb__118) -> (if (dtb__117 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = true })) else (if (dtb__117 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut10 = dtb__118 in (match nd_uscrut10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__120 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue sols) dtb__119) then B_dData_dMaybe.C_Maybe_Nothing else (let matched = ((((v_memberProbe ec) depth) eF) dtb__119) in (let acc2 = (if matched then (B_dData_dList.C_List__x58__x58_ ((C_LabelCand_MkLabelCand (((v_labelCandText ec) dtb__119), ((v_labelCandFullText ec) dtb__119), idx)), acc)) else acc) in ((((((((v_labelScan (fuel - 1)) depth) sols) ec) eF) dtb__121) (idx + 1)) acc2))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | Core_dTerm.C_Value_VNeutral (dtb__123) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | Core_dTerm.C_Value_VType (dtb__124) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VPi (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VLam (dtb__130, dtb__131, dtb__132) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__133, dtb__134) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__135, dtb__136) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__137, dtb__138) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__139, dtb__140, dtb__141, dtb__142, dtb__143) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VInt (dtb__144) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNat (dtb__145) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VStr (dtb__146) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VBool (dtb__147) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__148, dtb__149, dtb__150) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VFloat (dtb__151) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 690 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_memberProofAtLabel = (fun (fuel : int) (depth : int) (ec : Elab_dTypes.t_Ec) (eF : Core_dTerm.t_Value) (rF : Core_dTerm.t_Value) (target : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "member proof") else (match ((Elab_dTypes.v_forceVal ec) rF) with
  | Core_dTerm.C_Value_VCon (dtb__152, dtb__153) -> (if (dtb__152 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut8 = dtb__153 in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (match dtb__155 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> (if (target <= 0) then ((Base_dCommon.v_bind ((((Elab_dMeta.v_convEc ec) depth) eF) dtb__154)) (fun (ec1 : Elab_dTypes.t_Ec) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_ctorValue ec1) v_hereCtorName) (B_dData_dList.C_List__x58__x58_ (eF, (B_dData_dList.C_List__x58__x58_ (dtb__156, B_dData_dList.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 })))) else ((Base_dCommon.v_bind ((((((v_memberProofAtLabel (fuel - 1)) depth) ec) eF) dtb__156) (target - 1))) (fun (p : (Core_dTerm.t_Value, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_ctorValue (B_dData_dTuple_dOps.v_secondOf p)) v_thereCtorName) (B_dData_dList.C_List__x58__x58_ (eF, (B_dData_dList.C_List__x58__x58_ (dtb__154, (B_dData_dList.C_List__x58__x58_ (dtb__156, (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), B_dData_dList.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))
  | _ -> (Base_dDiagnostic.v_icInternal "malformed row in member proof")
)
  | _ -> (Base_dDiagnostic.v_icInternal "malformed row in member proof")
)) else (Base_dDiagnostic.v_icInternal "member proof target out of range"))
  | _ -> (Base_dDiagnostic.v_icInternal "member proof target out of range")
)))

# 705 "Vuna/Compiler/Elab/Dict.vuna"
let v_memberLookupRowLabel = (fun (fuel : int) (depth : int) (ec : Elab_dTypes.t_Ec) (eVal : Core_dTerm.t_Value) (rVal : Core_dTerm.t_Value) -> (if (fuel <= 0) then C_MemberLookup_MemberStuck else (let eF = ((Elab_dTypes.v_forceVal ec) eVal) in (let sols = (Elab_dTypes.v_ecSolsP ec) in (let nd_uscrut7 = ((((((((v_labelScan 64) depth) sols) ec) eF) rVal) 0) B_dData_dList.C_List_Nil) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (match dtb__158 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 } -> (match dtb__159 with
  | B_dData_dList.C_List_Nil -> (if dtb__160 then C_MemberLookup_MemberAbsent else C_MemberLookup_MemberStuck)
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match dtb__162 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut18 = ((((((v_memberProofAtLabel (fuel - 1)) depth) ec) eF) rVal) (v_labelCandIdx dtb__161)) in (match nd_uscrut18 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__163) -> C_MemberLookup_MemberStuck
  | Base_dDiagnostic.C_Check_OkC (dtb__164) -> (match dtb__164 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 } -> (C_MemberLookup_MemberFound (dtb__165, dtb__166))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (if ((Core_dTerm.v_hasUnsolvedMetaValue sols) eF) then (C_MemberLookup_MemberAmbiguous ((v_labelCandTexts dtb__159))) else (let nd_uscrut17 = ((((((v_memberProofAtLabel (fuel - 1)) depth) ec) eF) rVal) (v_labelCandIdx dtb__161)) in (match nd_uscrut17 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__167) -> C_MemberLookup_MemberStuck
  | Base_dDiagnostic.C_Check_OkC (dtb__168) -> (match dtb__168 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 } -> (C_MemberLookup_MemberFound (dtb__169, dtb__170))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_MemberLookup_MemberStuck
  | _ -> failwith "DT: impossible branch"
))))))

# 559 "Vuna/Compiler/Elab/Dict.vuna"
let v_memberLookup = (fun (fuel : int) (depth : int) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if (fuel <= 0) then C_MemberLookup_MemberStuck else (let nd_uscrut4 = (v_memberSpine dom) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (match dtb__171 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__172; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__173 } -> (((((v_memberLookupRowLabel fuel) depth) ec) dtb__172) dtb__173)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_MemberLookup_MemberStuck
  | _ -> failwith "DT: impossible branch"
))))

# 738 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_ctxMemberProofUnifyGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Value) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (let olderDepth = (B_dData_dList.v_length dtb__175) in (let tyVal = ((Core_dEval.v_eval ((B_dData_dList.v_map ((Elab_dTypes.v_refineValue (mc0).Elab_dTypes.f_Ctx_ctxRefVals) Core_dTerm.v_defaultFuel)) (((Elab_dTypes.v_ctxEnvAt dtb__175) 0) olderDepth))) dtb__177) in (match ((((Elab_dMeta.v_convEc mc3) (Elab_dTypes.v_ctxDepth mc0)) tyVal) mc4) with
  | Base_dDiagnostic.C_Check_OkC (dtb__178) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dtb__176, mc2, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__179) -> (((((v_ctxMemberProofUnifyGo mc0) dtb__175) (mc2 + 1)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vuna/Compiler/Elab/Dict.vuna"
let v_ctxMemberProofUnify = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (((((v_ctxMemberProofUnifyGo ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ec) dom))

# 751 "Vuna/Compiler/Elab/Dict.vuna"
let v_solveRowMeta = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (m : int) (v : Core_dTerm.t_Value) -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) m) B_dData_dList.C_List_Nil) v) with
  | Base_dDiagnostic.C_Check_OkC (dtb__180) -> (Base_dDiagnostic.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__180))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__181) -> (Base_dDiagnostic.C_Check_ErrC (dtb__181))
  | _ -> failwith "DT: impossible branch"
))

# 822 "Vuna/Compiler/Elab/Dict.vuna"
let v_pendingBucket = (fun (n : int) -> (if (n <= 0) then "0" else (if (n <= 4) then "1-4" else (if (n <= 16) then "5-16" else (if (n <= 64) then "17-64" else "65+")))))

# 919 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictSolvedAt = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (m : int) -> (match ((Core_dTerm.v_metaLookup m) (Elab_dTypes.v_ecSolTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (let q = (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc ec)) depth) dtb__182) in (if (if ((Core_dTerm.v_hasFreeTermVar depth) q) then true else (Core_dTerm.v_hasNegativeVar q)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q))))
  | _ -> failwith "DT: impossible branch"
))

# 916 "Vuna/Compiler/Elab/Dict.vuna"
let v_substDictTerm = (fun (ec : Elab_dTypes.t_Ec) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas (v_dictSolvedAt ec)) 0) t))

# 932 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_joinRestInstNames = (fun (mc0 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__183, dtb__184) -> (String.concat "" [", "; (Elab_dTypes.v_dtInstName dtb__183); (v_joinRestInstNames dtb__184)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 928 "Vuna/Compiler/Elab/Dict.vuna"
let v_joinInstNames = (fun (mc0 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__185, dtb__186) -> ((Elab_dTypes.v_dtInstName dtb__185) ^ (v_joinRestInstNames dtb__186))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 954 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_ctorParamKindsFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) (lvl : int) (acc : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then (B_dData_dList.v_reverse acc) else (match v with
  | Core_dTerm.C_Value_VPi (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (if dtb__188 then (((((v_ctorParamKindsFuel (fuel - 1)) ec) ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_applyClosure dtb__191) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__187, lvl, B_dData_dList.C_List_Nil))))))) (lvl + 1)) (B_dData_dList.C_List__x58__x58_ (dtb__190, acc))) else (B_dData_dList.v_reverse acc))
  | _ -> (B_dData_dList.v_reverse acc)
)))

# 951 "Vuna/Compiler/Elab/Dict.vuna"
let v_ctorParamKinds = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) (lvl : int) (acc : Core_dTerm.t_Value B_dData_dList.t_List) -> (((((v_ctorParamKindsFuel 64) ec) v) lvl) acc))

# 970 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictFamilyNameOf = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__192) -> (match dtb__192 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__193, dtb__194) -> (B_dData_dMaybe.C_Maybe_Just (dtb__193))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 938 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictArgKinds = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (match ((v_dictFamilyNameOf ec) dom) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__195) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> (match (Elab_dTypes.v_dtDataCtors dtb__196) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (B_dData_dMaybe.C_Maybe_Just (((((v_ctorParamKinds ec) ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__197)))) 0) B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictArgKind = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((v_dictArgKinds ec) dom) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match dtb__199 with
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (B_dData_dMaybe.C_Maybe_Just (dtb__200))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 991 "Vuna/Compiler/Elab/Dict.vuna"
let v_neutralHeadOrSelf = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__202) -> (match dtb__202 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__203, dtb__204) -> (match dtb__204 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__203, B_dData_dList.C_List_Nil))))
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
))

# 978 "Vuna/Compiler/Elab/Dict.vuna"
let v_argHeadMatchesKind = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (forced : Core_dTerm.t_Value) (argKind : Core_dTerm.t_Value) -> (let nd_uscrut5 = (v_neutralHeadOrSelf forced) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VNeutral (dtb__207) -> (match dtb__207 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__208, dtb__209) -> (match dtb__209 with
  | B_dData_dList.C_List_Nil -> (match (((Elab_dMeta.v_typeHeadLookup globals) ec) dtb__208) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (match ((((Elab_dMeta.v_convEc ec) (Elab_dTypes.v_ctxDepth ctx)) argKind) ((Elab_dTypes.v_forceVal ec) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__210))) with
  | Base_dDiagnostic.C_Check_OkC (dtb__211) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__212) -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 997 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictClassArgs = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__213) -> (match dtb__213 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__214, dtb__215) -> dtb__215
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)))

# 1003 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictClassArg = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (match ((v_dictClassArgs ec) dom) with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (B_dData_dMaybe.C_Maybe_Just (dtb__216))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Dict.vuna"
let v_missingInstance = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let forced = ((Elab_dTypes.v_forceVal ec) dom) in (let sd = (Core_dEval.v_showValue forced) in (if ((v_valueDictFamily forced) = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_interpTypeName)) then (let td = (match ((v_dictClassArg ec) forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> ((v_showResolvedValue ec) dtb__218)
  | B_dData_dMaybe.C_Maybe_Nothing -> sd
  | _ -> failwith "DT: impossible branch"
) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_InterpNoInstance (td))) td)) else (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound (sd))) sd)))))

# 289 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedInterpGoalGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> (match dtb__219 with
  | { Elab_dTypes.f_Constraint_conId = dtb__221; Elab_dTypes.f_Constraint_conKind = dtb__222; Elab_dTypes.f_Constraint_conMeta = dtb__223; Elab_dTypes.f_Constraint_conDom = dtb__224; Elab_dTypes.f_Constraint_conSpan = dtb__225; Elab_dTypes.f_Constraint_conDepth = dtb__226 } -> (match ((Core_dTerm.v_metaLookup dtb__223) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> ((v_firstUnsolvedInterpGoalGo mc0) dtb__220)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal mc0) dtb__224) in (if ((v_valueDictFamily forced) = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_interpTypeName)) then (B_dData_dMaybe.C_Maybe_Just ((match ((v_dictClassArg mc0) forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> ((v_showResolvedValue mc0) dtb__228)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_showResolvedValue mc0) forced)
  | _ -> failwith "DT: impossible branch"
))) else ((v_firstUnsolvedInterpGoalGo mc0) dtb__220)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedInterpGoal = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedInterpGoalGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1024 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_valueHasRigidNVar = (fun (ec : Elab_dTypes.t_Ec) (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__229) -> (match dtb__229 with
  | Core_dTerm.C_Neutral_NVar (dtb__230, dtb__231, dtb__232) -> true
  | Core_dTerm.C_Neutral_NGlobal (dtb__233, dtb__234) -> (((v_anyValueHasRigidNVar ec) (fuel - 1)) dtb__234)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__235, dtb__236) -> (((v_anyValueHasRigidNVar ec) (fuel - 1)) dtb__236)
  | Core_dTerm.C_Value_VApp (dtb__237, dtb__238) -> (if (((v_valueHasRigidNVar ec) (fuel - 1)) dtb__237) then true else (((v_valueHasRigidNVar ec) (fuel - 1)) dtb__238))
  | Core_dTerm.C_Value_VCase (dtb__239, dtb__240) -> (((v_valueHasRigidNVar ec) (fuel - 1)) dtb__239)
  | Core_dTerm.C_Value_VIf (dtb__241, dtb__242, dtb__243) -> (if (if (((v_valueHasRigidNVar ec) (fuel - 1)) dtb__241) then true else (((v_valueHasRigidNVar ec) (fuel - 1)) (Core_dEval.v_evalClosure dtb__242))) then true else (((v_valueHasRigidNVar ec) (fuel - 1)) (Core_dEval.v_evalClosure dtb__243)))
  | Core_dTerm.C_Value_VType (dtb__244) -> false
  | Core_dTerm.C_Value_VPi (dtb__245, dtb__246, dtb__247, dtb__248, dtb__249) -> false
  | Core_dTerm.C_Value_VLam (dtb__250, dtb__251, dtb__252) -> false
  | Core_dTerm.C_Value_VMeta (dtb__253, dtb__254) -> false
  | Core_dTerm.C_Value_VProj (dtb__255, dtb__256, dtb__257, dtb__258, dtb__259) -> false
  | Core_dTerm.C_Value_VInt (dtb__260) -> false
  | Core_dTerm.C_Value_VNat (dtb__261) -> false
  | Core_dTerm.C_Value_VStr (dtb__262) -> false
  | Core_dTerm.C_Value_VBool (dtb__263) -> false
  | Core_dTerm.C_Value_VFloat (dtb__264) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 1049 "Vuna/Compiler/Elab/Dict.vuna"
and v_anyValueHasRigidNVar = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : int) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__265, dtb__266) -> (if (((v_valueHasRigidNVar mc0) mc1) dtb__265) then true else (((v_anyValueHasRigidNVar mc0) mc1) dtb__266))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1021 "Vuna/Compiler/Elab/Dict.vuna"
let v_isRigidClassArg = (fun (ec : Elab_dTypes.t_Ec) (arg : Core_dTerm.t_Value) -> (((v_valueHasRigidNVar ec) 64) arg))

# 1016 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_anyRigidClassArg = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__267, dtb__268) -> (if ((v_isRigidClassArg mc0) dtb__267) then true else ((v_anyRigidClassArg mc0) dtb__268))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1013 "Vuna/Compiler/Elab/Dict.vuna"
let v_isRigidDictArg = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> ((v_anyRigidClassArg ec) ((v_dictClassArgs ec) dom)))

# 333 "Vuna/Compiler/Elab/Dict.vuna"
let v_rigidSearchFast = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isRigidDictArg ec) dom) then (v_allInstancesMono ((v_searchCandidates ec) dom)) else false))

# 1055 "Vuna/Compiler/Elab/Dict.vuna"
let v_eqClassName = "Base.Class.Eq.Eq"

# 1058 "Vuna/Compiler/Elab/Dict.vuna"
let v_ordClassName = "Base.Class.Ord.Ord"

# 1061 "Vuna/Compiler/Elab/Dict.vuna"
let v_numClassName = "Base.Class.Num.Num"

# 1067 "Vuna/Compiler/Elab/Dict.vuna"
let v_classHasProjection = (fun (fullClassName : string) (short : string) (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((v_findClass fullClassName) (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (((Elab_dPrelude.v_classMethodProjection (dtb__269).Elab_dTypes.f_DtClass_dtClassMethods) short) = name)
  | _ -> failwith "DT: impossible branch"
))

# 1075 "Vuna/Compiler/Elab/Dict.vuna"
let v_findEqClass = (fun (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((Elab_dMeta.v_findClassByMethod name) (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (B_dData_dMaybe.C_Maybe_Just (dtb__270))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findClass v_eqClassName) (Elab_dTypes.v_ecClasses ec))
  | _ -> failwith "DT: impossible branch"
))

# 1081 "Vuna/Compiler/Elab/Dict.vuna"
let v_findOrdClass = (fun (name : string) (ec : Elab_dTypes.t_Ec) -> (match ((Elab_dMeta.v_findClassByMethod name) (Elab_dTypes.v_ecClasses ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (B_dData_dMaybe.C_Maybe_Just (dtb__271))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findClass v_ordClassName) (Elab_dTypes.v_ecClasses ec))
  | _ -> failwith "DT: impossible branch"
))

# 1088 "Vuna/Compiler/Elab/Dict.vuna"
let v_methodShortOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 1102 "Vuna/Compiler/Elab/Dict.vuna"
let v_builtinOpShort = (fun (mc0 : t_BuiltinOp) -> (match mc0 with
  | { f_BuiltinOp_boShort = dtb__272; f_BuiltinOp_boOp = dtb__273; f_BuiltinOp_boRuntime = dtb__274 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 1105 "Vuna/Compiler/Elab/Dict.vuna"
let v_builtinOpName = (fun (mc0 : t_BuiltinOp) -> (match mc0 with
  | { f_BuiltinOp_boShort = dtb__275; f_BuiltinOp_boOp = dtb__276; f_BuiltinOp_boRuntime = dtb__277 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 1108 "Vuna/Compiler/Elab/Dict.vuna"
let v_builtinOpRuntime = (fun (mc0 : t_BuiltinOp) -> (match mc0 with
  | { f_BuiltinOp_boShort = dtb__278; f_BuiltinOp_boOp = dtb__279; f_BuiltinOp_boRuntime = dtb__280 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 1111 "Vuna/Compiler/Elab/Dict.vuna"
let v_eqMethodOps = (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "=="; f_BuiltinOp_boOp = "=="; f_BuiltinOp_boRuntime = "eq" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "/="; f_BuiltinOp_boOp = "/="; f_BuiltinOp_boRuntime = "neq" }, B_dData_dList.C_List_Nil))))

# 1114 "Vuna/Compiler/Elab/Dict.vuna"
let v_ordMethodOps = (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "<"; f_BuiltinOp_boOp = "<"; f_BuiltinOp_boRuntime = "lt" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "<="; f_BuiltinOp_boOp = "<="; f_BuiltinOp_boRuntime = "le" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = ">"; f_BuiltinOp_boOp = ">"; f_BuiltinOp_boRuntime = "gt" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = ">="; f_BuiltinOp_boOp = ">="; f_BuiltinOp_boRuntime = "ge" }, B_dData_dList.C_List_Nil))))))))

# 1123 "Vuna/Compiler/Elab/Dict.vuna"
let v_numMethodOps = (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "+"; f_BuiltinOp_boOp = "+"; f_BuiltinOp_boRuntime = "add" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "-"; f_BuiltinOp_boOp = "-"; f_BuiltinOp_boRuntime = "sub" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "*"; f_BuiltinOp_boOp = "*"; f_BuiltinOp_boRuntime = "mul" }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinOp_boShort = "/"; f_BuiltinOp_boOp = "/"; f_BuiltinOp_boRuntime = "div" }, B_dData_dList.C_List_Nil))))))))

# 1141 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_lookupBuiltinOpShort = (fun (mc0 : string) (mc1 : t_BuiltinOp B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (if ((v_builtinOpShort dtb__281) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__281)) else ((v_lookupBuiltinOpShort mc0) dtb__282))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1146 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_lookupBuiltinOpProjection = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string) (mc3 : t_BuiltinOp B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (if ((((v_classHasProjection mc1) (v_builtinOpShort dtb__283)) mc2) mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__283)) else ((((v_lookupBuiltinOpProjection mc0) mc1) mc2) dtb__284))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1135 "Vuna/Compiler/Elab/Dict.vuna"
let v_builtinOpOf = (fun (ec : Elab_dTypes.t_Ec) (className : string) (name : string) (ops : t_BuiltinOp B_dData_dList.t_List) -> (match ((v_lookupBuiltinOpShort (v_methodShortOf name)) ops) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (B_dData_dMaybe.C_Maybe_Just (dtb__285))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_lookupBuiltinOpProjection ec) className) name) ops)
  | _ -> failwith "DT: impossible branch"
))

# 1156 "Vuna/Compiler/Elab/Dict.vuna"
let v_isEqMethod = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((v_builtinOpOf ec) v_eqClassName) name) v_eqMethodOps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1162 "Vuna/Compiler/Elab/Dict.vuna"
let v_isCmpMethod = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((v_builtinOpOf ec) v_ordClassName) name) v_ordMethodOps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Elab/Dict.vuna"
let v_numMethodOpName = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((v_builtinOpOf ec) v_numClassName) name) v_numMethodOps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> (B_dData_dMaybe.C_Maybe_Just ((v_builtinOpName dtb__288)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1176 "Vuna/Compiler/Elab/Dict.vuna"
let v_projectionFor = (fun (cls : Elab_dTypes.t_DtClass) (short : string) -> ((Elab_dPrelude.v_classMethodProjection (cls).Elab_dTypes.f_DtClass_dtClassMethods) short))

# 1219 "Vuna/Compiler/Elab/Dict.vuna"
let v_deferEqDict = (fun (_uglobals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (mname : string) (tyTerm : Core_dTerm.t_Term) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) (sp : Base_dLoc.t_Span) (dictTy : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> (let m = (Elab_dTypes.v_ecNext ec) in (match (((Elab_dMetaSpans.v_newMetaAt sp) ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__289; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__290 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__289, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), aTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), bTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ((((((Elab_dTypes.v_ecAddConstraint dtb__290) Elab_dTypes.C_ConstraintKind_CkDict) m) dictTy) (B_dData_dMaybe.C_Maybe_Just (sp))) (Elab_dTypes.v_ctxDepth ctx)) }))))
  | _ -> failwith "DT: impossible branch"
)))

# 1238 "Vuna/Compiler/Elab/Dict.vuna"
let v_cmpTypeTag = (fun (mc0 : string) -> (if (mc0 = "Int") then (B_dData_dMaybe.C_Maybe_Just ("int")) else (if (mc0 = "String") then (B_dData_dMaybe.C_Maybe_Just ("str")) else (if (mc0 = "Float") then (B_dData_dMaybe.C_Maybe_Just ("float")) else (if (Base_dIntrinsics.v_isBoolCanonical mc0) then (B_dData_dMaybe.C_Maybe_Just ("bool")) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 1245 "Vuna/Compiler/Elab/Dict.vuna"
let v_cmpRuntimeName = (fun (sp : Base_dLoc.t_Span) (method_ : string) (tyName : string) -> (match ((v_lookupBuiltinOpShort (v_methodShortOf method_)) v_ordMethodOps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (match (v_cmpTypeTag tyName) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (Base_dDiagnostic.C_Check_OkC ((String.concat "" ["bi_"; (v_builtinOpRuntime dtb__291); "_"; dtb__292])))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_OpNotDefinedFor (method_, tyName))) method_) tyName)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_OpNotDefinedFor (method_, tyName))) method_) tyName)
  | _ -> failwith "DT: impossible branch"
))

# 1264 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_anyUnsolvedMetaArg = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (if ((Core_dTerm.v_hasUnsolvedMetaValue (Elab_dTypes.v_ecSolsP mc0)) ((Elab_dTypes.v_forceVal mc0) dtb__293)) then true else ((v_anyUnsolvedMetaArg mc0) dtb__294))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1258 "Vuna/Compiler/Elab/Dict.vuna"
let v_dictArgUnsolvedMeta = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> ((v_anyUnsolvedMetaArg ec) ((v_dictClassArgs ec) dom)))

# 1302 "Vuna/Compiler/Elab/Dict.vuna"
let v_boolShortCircuit = (fun (name : string) (a : Core_dTerm.t_Term) (b : Core_dTerm.t_Term) -> (if (name = "&&") then (Core_dTerm.C_Term_TIf (a, b, (Core_dTerm.C_Term_TBool (false)))) else (Core_dTerm.C_Term_TIf (a, (Core_dTerm.C_Term_TBool (true)), b))))

# 1309 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedMemberGoalGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> (match dtb__295 with
  | { Elab_dTypes.f_Constraint_conId = dtb__297; Elab_dTypes.f_Constraint_conKind = dtb__298; Elab_dTypes.f_Constraint_conMeta = dtb__299; Elab_dTypes.f_Constraint_conDom = dtb__300; Elab_dTypes.f_Constraint_conSpan = dtb__301; Elab_dTypes.f_Constraint_conDepth = dtb__302 } -> (if ((v_isMemberDomain mc0) dtb__300) then (match ((Core_dTerm.v_metaLookup dtb__299) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((Core_dEval.v_showValue ((Elab_dTypes.v_forceVal mc0) dtb__300))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__303) -> ((v_firstUnsolvedMemberGoalGo mc0) dtb__296)
  | _ -> failwith "DT: impossible branch"
) else ((v_firstUnsolvedMemberGoalGo mc0) dtb__296))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1306 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedMemberGoal = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedMemberGoalGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1328 "Vuna/Compiler/Elab/Dict.vuna"
let v_isLeftoverDictGoal = (fun (ec : Elab_dTypes.t_Ec) (forced : Core_dTerm.t_Value) -> (if ((v_valueDictFamily forced) = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_interpTypeName)) then false else (if ((v_isMemberDomain ec) forced) then false else (if ((v_anyUnsolvedMetaArg ec) ((v_dictClassArgs ec) forced)) then false else (if ((v_isRigidDictArg ec) forced) then false else true)))))

# 1338 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedDictGoalGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__304 with
  | { Elab_dTypes.f_Constraint_conId = dtb__306; Elab_dTypes.f_Constraint_conKind = dtb__307; Elab_dTypes.f_Constraint_conMeta = dtb__308; Elab_dTypes.f_Constraint_conDom = dtb__309; Elab_dTypes.f_Constraint_conSpan = dtb__310; Elab_dTypes.f_Constraint_conDepth = dtb__311 } -> (match ((Core_dTerm.v_metaLookup dtb__308) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> ((v_firstUnsolvedDictGoalGo mc0) dtb__305)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal mc0) dtb__309) in (if ((v_isLeftoverDictGoal mc0) forced) then (B_dData_dMaybe.C_Maybe_Just (((v_showResolvedValue mc0) forced))) else ((v_firstUnsolvedDictGoalGo mc0) dtb__305)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1323 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedDictGoal = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedDictGoalGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1386 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedInterpSpanGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (match dtb__313 with
  | { Elab_dTypes.f_Constraint_conId = dtb__315; Elab_dTypes.f_Constraint_conKind = dtb__316; Elab_dTypes.f_Constraint_conMeta = dtb__317; Elab_dTypes.f_Constraint_conDom = dtb__318; Elab_dTypes.f_Constraint_conSpan = dtb__319; Elab_dTypes.f_Constraint_conDepth = dtb__320 } -> (match ((Core_dTerm.v_metaLookup dtb__317) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__321) -> ((v_firstUnsolvedInterpSpanGo mc0) dtb__314)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal mc0) dtb__318) in (if ((v_valueDictFamily forced) = (Elab_dMeta.v_dictTypeName Base_dIntrinsics.v_interpTypeName)) then dtb__319 else ((v_firstUnsolvedInterpSpanGo mc0) dtb__314)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1382 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedInterpGoalSpan = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedInterpSpanGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1404 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedMemberSpanGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__322, dtb__323) -> (match dtb__322 with
  | { Elab_dTypes.f_Constraint_conId = dtb__324; Elab_dTypes.f_Constraint_conKind = dtb__325; Elab_dTypes.f_Constraint_conMeta = dtb__326; Elab_dTypes.f_Constraint_conDom = dtb__327; Elab_dTypes.f_Constraint_conSpan = dtb__328; Elab_dTypes.f_Constraint_conDepth = dtb__329 } -> (if ((v_isMemberDomain mc0) dtb__327) then (match ((Core_dTerm.v_metaLookup dtb__326) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__328
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> ((v_firstUnsolvedMemberSpanGo mc0) dtb__323)
  | _ -> failwith "DT: impossible branch"
) else ((v_firstUnsolvedMemberSpanGo mc0) dtb__323))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1400 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedMemberGoalSpan = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedMemberSpanGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1419 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedDictSpanGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> (match dtb__331 with
  | { Elab_dTypes.f_Constraint_conId = dtb__333; Elab_dTypes.f_Constraint_conKind = dtb__334; Elab_dTypes.f_Constraint_conMeta = dtb__335; Elab_dTypes.f_Constraint_conDom = dtb__336; Elab_dTypes.f_Constraint_conSpan = dtb__337; Elab_dTypes.f_Constraint_conDepth = dtb__338 } -> (match ((Core_dTerm.v_metaLookup dtb__335) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> ((v_firstUnsolvedDictSpanGo mc0) dtb__332)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal mc0) dtb__336) in (if ((v_isLeftoverDictGoal mc0) forced) then dtb__337 else ((v_firstUnsolvedDictSpanGo mc0) dtb__332)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1415 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedDictGoalSpan = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedDictSpanGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1434 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedDictGoalMetaGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__340, dtb__341) -> (match dtb__340 with
  | { Elab_dTypes.f_Constraint_conId = dtb__342; Elab_dTypes.f_Constraint_conKind = dtb__343; Elab_dTypes.f_Constraint_conMeta = dtb__344; Elab_dTypes.f_Constraint_conDom = dtb__345; Elab_dTypes.f_Constraint_conSpan = dtb__346; Elab_dTypes.f_Constraint_conDepth = dtb__347 } -> (match ((Core_dTerm.v_metaLookup dtb__344) (Elab_dTypes.v_ecSolTbl mc0)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> ((v_firstUnsolvedDictGoalMetaGo mc0) dtb__341)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal mc0) dtb__345) in (if ((v_isLeftoverDictGoal mc0) forced) then (B_dData_dMaybe.C_Maybe_Just (dtb__344)) else ((v_firstUnsolvedDictGoalMetaGo mc0) dtb__341)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1430 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedDictGoalMeta = (fun (ec : Elab_dTypes.t_Ec) -> ((v_firstUnsolvedDictGoalMetaGo ec) (Elab_dTypes.v_ecPendingList ec)))

# 1478 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_memberWeakenProof = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (depth : int) (eGoal : Core_dTerm.t_Value) (rGoal : Core_dTerm.t_Value) (rAssump : Core_dTerm.t_Value) (acc : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((Elab_dMeta.v_convEc ec) depth) rGoal) rAssump) with
  | Base_dDiagnostic.C_Check_OkC (dtb__349) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__349 }))
  | Base_dDiagnostic.C_Check_ErrC (dtb__350) -> (match ((Elab_dTypes.v_forceVal ec) rGoal) with
  | Core_dTerm.C_Value_VCon (dtb__351, dtb__352) -> (if (dtb__351 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut11 = dtb__352 in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__354 with
  | B_dData_dList.C_List__x58__x58_ (dtb__355, dtb__356) -> (let nd_uscrut18 = (((((((v_memberWeakenProof (fuel - 1)) ec) depth) eGoal) dtb__355) rAssump) acc) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (match dtb__357 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__358; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__359 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_ctorValue dtb__359) v_thereCtorName) (B_dData_dList.C_List__x58__x58_ (eGoal, (B_dData_dList.C_List__x58__x58_ (dtb__353, (B_dData_dList.C_List__x58__x58_ (dtb__355, (B_dData_dList.C_List__x58__x58_ (dtb__358, B_dData_dList.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__359 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 1456 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_ctxMemberWeakenGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Value) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__360, dtb__361) -> (match dtb__360 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__362; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__363 } -> (let olderDepth = (B_dData_dList.v_length dtb__361) in (let tyVal = ((Core_dEval.v_eval ((B_dData_dList.v_map ((Elab_dTypes.v_refineValue (mc0).Elab_dTypes.f_Ctx_ctxRefVals) Core_dTerm.v_defaultFuel)) (((Elab_dTypes.v_ctxEnvAt dtb__361) 0) olderDepth))) dtb__363) in (let nd_uscrut14 = (v_memberSpine mc4) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> (match dtb__364 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__366 } -> (let nd_uscrut21 = (v_memberSpine tyVal) in (match nd_uscrut21 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (match dtb__367 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__368; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__369 } -> (match ((((Elab_dMeta.v_convEc mc3) (Elab_dTypes.v_ctxDepth mc0)) dtb__365) dtb__368) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__370) -> (((((v_ctxMemberWeakenGo mc0) dtb__361) (mc2 + 1)) mc3) mc4)
  | Base_dDiagnostic.C_Check_OkC (dtb__371) -> (let nd_uscrut30 = (((((((v_memberWeakenProof 64) dtb__371) (Elab_dTypes.v_ctxDepth mc0)) dtb__365) dtb__366) dtb__369) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__362, mc2, B_dData_dList.C_List_Nil))))) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (match dtb__372 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__373; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__374 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc dtb__374)) (Elab_dTypes.v_ctxDepth mc0)) dtb__373); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__374 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ctxMemberWeakenGo mc0) dtb__361) (mc2 + 1)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ctxMemberWeakenGo mc0) dtb__361) (mc2 + 1)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1453 "Vuna/Compiler/Elab/Dict.vuna"
let v_ctxMemberWeaken = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (((((v_ctxMemberWeakenGo ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0) ec) dom))

# 59 "Vuna/Compiler/Elab/Dict.vuna"
let v_instMatchInst = (fun (p : t_InstMatch) -> (match p with
  | { f_InstMatch_instMatchInst = dtb__375; f_InstMatch_instMatchTerm = dtb__376 } -> dtb__375
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Elab/Dict.vuna"
let v_finishInstanceSearch = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Base_dLoc.t_Span) (mc2 : t_InstMatch B_dData_dList.t_List) (mc3 : Elab_dTypes.t_Ec) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (match dtb__378 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__377).f_InstMatch_instMatchTerm; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }))
  | _ -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Dict") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Dict") (String.concat "" ["search-ambig: dom="; (Core_dEval.v_showValue mc0); " cands="; ((B_dData_dString.v_join ",") ((B_dData_dList.v_map (fun (x : t_InstMatch) -> (Elab_dTypes.v_dtInstName (v_instMatchInst x)))) mc2))])) else 0) in (let sd = (Core_dEval.v_showValue mc0) in (let names = (v_joinInstNames ((B_dData_dList.v_map v_instMatchInst) mc2)) in ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousInstance (sd, names))) sd) names))))
)
  | B_dData_dList.C_List_Nil -> (((v_missingInstance mc3) mc0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_searchInstFuel = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (fuel : int) (ec0 : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let ec = ((Elab_dTypes.v_ecBump ec0) "elab.inst.search") in (if (fuel <= 0) then (((v_exhaustedInstance ec) dom) sp) else (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Dict") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Dict") (String.concat "" ["search: dom="; (Core_dEval.v_showValue dom); " rigid="; (if ((v_rigidSearchFast ec) dom) then "T" else "F"); " insts="; (string_of_int (B_dData_dList.v_length (Elab_dTypes.v_ecInstList ec)))])) else 0) in (match ((((v_localDictLookup ctx) 0) dom) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (Base_dDiagnostic.C_Check_OkC (dtb__379))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((v_rigidSearchFast ec) dom) then (B_dData_dBool.v_not ((v_viaCandidateExists ec) dom)) else false) then (((v_missingInstance ec) dom) sp) else (match ((((((((v_matchInstances globals) ctx) fuel) ec) dom) sp) (v_specificInstances ((v_searchCandidates ec) dom))) B_dData_dList.C_List_Nil) with
  | dtb__380 -> (match (dtb__380).f_InstScan_scanMatches with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut10 = ((((((v_tryViaDict globals) ctx) (fuel - 1)) (dtb__380).f_InstScan_scanEc) dom) sp) in (match nd_uscrut10 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__381) -> (Base_dDiagnostic.C_Check_ErrC (dtb__381))
  | Base_dDiagnostic.C_Check_OkC (dtb__382) -> (match dtb__382 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let blanket = ((((((((v_matchInstances globals) ctx) fuel) (dtb__380).f_InstScan_scanEc) dom) sp) (v_blanketInstances ((v_searchCandidates ec) dom))) B_dData_dList.C_List_Nil) in (match (blanket).f_InstScan_scanMatches with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__380).f_InstScan_scanExhausted then true else (blanket).f_InstScan_scanExhausted) then (((v_exhaustedInstance (dtb__380).f_InstScan_scanEc) dom) sp) else (((v_missingInstance (dtb__380).f_InstScan_scanEc) dom) sp))
  | dtb__383 -> ((((v_finishInstanceSearch dom) sp) dtb__383) (blanket).f_InstScan_scanEc)
))
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (Base_dDiagnostic.C_Check_OkC (dtb__384))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | dtb__385 -> ((((v_finishInstanceSearch dom) sp) dtb__385) (dtb__380).f_InstScan_scanEc)
)
))
  | _ -> failwith "DT: impossible branch"
)))))
# 202 "Vuna/Compiler/Elab/Dict.vuna"
and v_tryViaDict = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (depth : int) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (let nd_uscrut6 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut6 with
  | Core_dTerm.C_Value_VNeutral (dtb__386) -> (match dtb__386 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__387, dtb__388) -> (if ((v_viaCandidateExists ec) dom) then ((((((((v_tryViaArgs globals) ctx) depth) ec) sp) dtb__387) dtb__388) 0) else (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)))
# 213 "Vuna/Compiler/Elab/Dict.vuna"
and v_tryViaArgs = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : Base_dLoc.t_Span) (mc5 : string) (mc6 : Core_dTerm.t_Value B_dData_dList.t_List) (mc7 : int) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__389, dtb__390) -> (match (((v_viaWrapperOf mc3) mc5) dtb__389) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_tryViaArgs mc0) mc1) mc2) mc3) mc4) mc5) dtb__390) (mc7 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> ((Base_dCommon.v_bind ((((((v_searchInstFuel mc0) mc1) (mc2 - 1)) mc3) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (mc5, (((v_replaceAt mc7) dtb__391) (B_dData_dList.C_List__x58__x58_ (dtb__389, dtb__390)))))))) mc4)) (fun (p : (Core_dTerm.t_Term, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (p))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 395 "Vuna/Compiler/Elab/Dict.vuna"
and v_matchInstances = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (fuel : int) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (acc : t_InstMatch B_dData_dList.t_List) -> ((((((((((v_scanInstances globals) ctx) fuel) ec) dom) sp) insts) acc) B_dData_dMaybe.C_Maybe_Nothing) false))
# 399 "Vuna/Compiler/Elab/Dict.vuna"
and v_scanInstances = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : Core_dTerm.t_Value) (mc5 : Base_dLoc.t_Span) (mc6 : Elab_dTypes.t_DtInst B_dData_dList.t_List) (mc7 : t_InstMatch B_dData_dList.t_List) (mc8 : Elab_dTypes.t_Ec B_dData_dMaybe.t_Maybe) (mc9 : bool) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__392, dtb__393) -> (match (((((((v_tryMatchInst mc0) mc1) mc2) mc3) dtb__392) mc4) mc5) with
  | C_InstTry_InstMatched (dtb__394, dtb__395) -> ((((((((((v_scanInstances mc0) mc1) mc2) mc3) mc4) mc5) dtb__393) (B_dData_dList.C_List__x58__x58_ ({ f_InstMatch_instMatchInst = dtb__392; f_InstMatch_instMatchTerm = dtb__394 }, mc7))) (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> (B_dData_dMaybe.C_Maybe_Just (dtb__396))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__395))
  | _ -> failwith "DT: impossible branch"
)) mc9)
  | C_InstTry_InstMissed -> ((((((((((v_scanInstances mc0) mc1) mc2) mc3) mc4) mc5) dtb__393) mc7) mc8) mc9)
  | C_InstTry_InstOutOfFuel -> ((((((((((v_scanInstances mc0) mc1) mc2) mc3) mc4) mc5) dtb__393) mc7) mc8) true)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { f_InstScan_scanMatches = (B_dData_dList.v_reverse mc7); f_InstScan_scanEc = (match mc8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> dtb__397
  | B_dData_dMaybe.C_Maybe_Nothing -> mc3
  | _ -> failwith "DT: impossible branch"
); f_InstScan_scanExhausted = mc9 }
  | _ -> failwith "DT: impossible branch"
))
# 427 "Vuna/Compiler/Elab/Dict.vuna"
and v_tryMatchInst = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (fuel : int) (ec : Elab_dTypes.t_Ec) (inst : Elab_dTypes.t_DtInst) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then C_InstTry_InstOutOfFuel else (match ((((v_allocTeleMetas (inst).Elab_dTypes.f_DtInst_dtInstSpan) ctx) ec) (inst).Elab_dTypes.f_DtInst_dtInstTele) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__398; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__399 } -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Dict") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Dict") (String.concat "" ["inst-try: "; (Elab_dTypes.v_dtInstName inst); " head="; (Core_dTerm.v_showTerm (inst).Elab_dTypes.f_DtInst_dtInstHead); " tele="; (string_of_int (B_dData_dList.v_length (inst).Elab_dTypes.f_DtInst_dtInstTele))])) else 0) in (let hd = ((Core_dEval.v_eval ((B_dData_dList.v_map (fun (m : int) -> (Core_dTerm.C_Value_VMeta (m, B_dData_dList.C_List_Nil)))) dtb__398)) (inst).Elab_dTypes.f_DtInst_dtInstHead) in (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl dtb__399)) (Elab_dTypes.v_ecSolsP dtb__399)) (Elab_dTypes.v_ctxDepth ctx)) dom) hd) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__400) -> (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Elab.Dict") then (((dtp_log_emit 3) "Vuna.Compiler.Elab.Dict") (String.concat "" ["inst-conv-err: "; (Elab_dTypes.v_dtInstName inst); " dom="; (Core_dEval.v_showValue dom); " hd="; (Core_dEval.v_showValue hd)])) else 0) in C_InstTry_InstMissed)
  | Base_dDiagnostic.C_Check_OkC (dtb__401) -> (let ec2 = ((Elab_dTypes.v_ecPutSols dtb__399) (Core_dTerm.v_solsList dtb__401)) in (match ((v_solveTeleMetas ec2) dtb__398) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_InstTry_InstMissed
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (let teleArgs = ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc ec2)) (Elab_dTypes.v_ctxDepth ctx)) ((Elab_dTypes.v_forceVal ec2) v)); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 })) (B_dData_dList.v_reverse dtb__402)) in (let env2 = ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> ((Elab_dTypes.v_forceVal ec2) v))) dtb__402) in (let ctxVals = ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Elab_dTypes.v_forceVal ec2) ((Core_dEval.v_eval env2) t)))) (inst).Elab_dTypes.f_DtInst_dtInstCtx) in (match (((((((v_solveDictCtxs globals) ctx) (fuel - 1)) ec2) sp) ctxVals) B_dData_dList.C_List_Nil) with
  | C_CtxSolve_CtxSolved (dtb__403, dtb__404) -> (C_InstTry_InstMatched (((Elab_dMeta.v_foldAppTerms (Core_dTerm.C_Term_TGlobal ((Elab_dTypes.v_dtInstSym inst)))) ((B_dData_dList.v_append teleArgs) dtb__403)), dtb__404))
  | C_CtxSolve_CtxUnsolvable -> C_InstTry_InstMissed
  | C_CtxSolve_CtxOutOfFuel -> C_InstTry_InstOutOfFuel
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 490 "Vuna/Compiler/Elab/Dict.vuna"
and v_solveDictCtxs = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Elab_dTypes.t_Ec) (mc4 : Base_dLoc.t_Span) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) (mc6 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__405, dtb__406) -> (let nd_uscrut10 = ((((((v_searchInstFuel mc0) mc1) mc2) mc3) dtb__405) mc4) in (match nd_uscrut10 with
  | Base_dDiagnostic.C_Check_OkC (dtb__407) -> (match dtb__407 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__409 } -> (((((((v_solveDictCtxs mc0) mc1) mc2) dtb__409) mc4) dtb__406) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, mc6)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__410) -> (if (v_instOutOfFuelDiag dtb__410) then C_CtxSolve_CtxOutOfFuel else C_CtxSolve_CtxUnsolvable)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (C_CtxSolve_CtxSolved ((B_dData_dList.v_reverse mc6), mc3))
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Elab/Dict.vuna"
let v_searchInstanceIn = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> ((((((v_searchInstFuel globals) ctx) v_instDepthBound) ec) dom) sp))

# 56 "Vuna/Compiler/Elab/Dict.vuna"
let v_searchInstance = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) -> (((((v_searchInstanceIn B_dData_dList.C_List_Nil) Elab_dTypes.v_emptyCtx) ec) dom) sp))

# 760 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_resolveRowGoalsCtxGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Base_dLoc.t_Span) (mc3 : Elab_dTypes.t_Constraint B_dData_dList.t_List) (mc4 : Elab_dTypes.t_Ec) (mc5 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__411, dtb__412) -> (match dtb__411 with
  | { Elab_dTypes.f_Constraint_conId = dtb__413; Elab_dTypes.f_Constraint_conKind = dtb__414; Elab_dTypes.f_Constraint_conMeta = dtb__415; Elab_dTypes.f_Constraint_conDom = dtb__416; Elab_dTypes.f_Constraint_conSpan = dtb__417; Elab_dTypes.f_Constraint_conDepth = dtb__418 } -> (if ((v_isMemberDomain mc4) dtb__416) then (match ((((v_memberLookup 64) (Elab_dTypes.v_ctxDepth mc1)) mc4) dtb__416) with
  | C_MemberLookup_MemberFound (dtb__419, dtb__420) -> (match ((((v_solveRowMeta dtb__420) (Elab_dTypes.v_ctxDepth mc1)) dtb__415) dtb__419) with
  | Base_dDiagnostic.C_Check_OkC (dtb__421) -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) dtb__421) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__422) -> (Base_dDiagnostic.C_Check_ErrC (dtb__422))
  | _ -> failwith "DT: impossible branch"
)
  | C_MemberLookup_MemberAbsent -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound ("row membership"))) "row membership")
  | C_MemberLookup_MemberAmbiguous (dtb__423) -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc2) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousInstance ("effect instance", ((B_dData_dString.v_join ", ") dtb__423)))) "effect instance") ((B_dData_dString.v_join ", ") dtb__423))
  | C_MemberLookup_MemberStuck -> (let nd_uscrut15 = (((v_ctxMemberProofUnify mc1) mc4) dtb__416) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut17 = (((v_ctxMemberWeaken mc1) mc4) dtb__416) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 mc2) (Base_dErrorCatalog_dElab.C_TcError_NoInstanceFound ("row membership"))) "row membership")
  | B_dData_dMaybe.C_Maybe_Just (dtb__424) -> (match dtb__424 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__425; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 } -> (match ((((v_solveRowMeta dtb__426) (Elab_dTypes.v_ctxDepth mc1)) dtb__415) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__425)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__427) -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) dtb__427) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__428) -> (Base_dDiagnostic.C_Check_ErrC (dtb__428))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Just (dtb__429) -> (match dtb__429 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__430; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__431 } -> (match ((((v_solveRowMeta dtb__431) (Elab_dTypes.v_ctxDepth mc1)) dtb__415) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__430)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__432) -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) dtb__432) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__433) -> (Base_dDiagnostic.C_Check_ErrC (dtb__433))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) else (match ((v_dictClassArgs mc4) dtb__416) with
  | B_dData_dList.C_List_Nil -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) mc4) (B_dData_dList.C_List__x58__x58_ (dtb__411, mc5)))
  | dtb__434 -> (if ((v_anyUnsolvedMetaArg mc4) dtb__434) then ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) mc4) (B_dData_dList.C_List__x58__x58_ (dtb__411, mc5))) else (let nd_uscrut16 = (((((v_searchInstanceIn mc0) mc1) mc4) ((Elab_dTypes.v_forceVal mc4) dtb__416)) mc2) in (match nd_uscrut16 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__435) -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) mc4) (B_dData_dList.C_List__x58__x58_ (dtb__411, mc5)))
  | Base_dDiagnostic.C_Check_OkC (dtb__436) -> (match dtb__436 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__438 } -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__438)) (Elab_dTypes.v_ecSolsP dtb__438)) (Elab_dTypes.v_ctxDepth mc1)) dtb__415) B_dData_dList.C_List_Nil) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc1)) dtb__437)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__439) -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) ((Elab_dTypes.v_ecPutSols dtb__438) (Core_dTerm.v_solsList dtb__439))) mc5)
  | Base_dDiagnostic.C_Check_ErrC (dtb__440) -> ((((((v_resolveRowGoalsCtxGo mc0) mc1) mc2) dtb__412) mc4) (B_dData_dList.C_List__x58__x58_ (dtb__411, mc5)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((Elab_dTypes.v_ecPutPending mc4) (B_dData_dList.v_reverse mc5))))
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Elab/Dict.vuna"
let v_resolveRowGoalsCtx = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) -> ((((((v_resolveRowGoalsCtxGo globals) ctx) sp) (Elab_dTypes.v_ecPendingList ec)) ec) B_dData_dList.C_List_Nil))

# 880 "Vuna/Compiler/Elab/Dict.vuna"
let v_tryResolveDictGoal = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Constraint) (mc3 : Core_dTerm.t_Value) -> (match mc2 with
  | { Elab_dTypes.f_Constraint_conId = dtb__441; Elab_dTypes.f_Constraint_conKind = dtb__442; Elab_dTypes.f_Constraint_conMeta = dtb__443; Elab_dTypes.f_Constraint_conDom = dtb__444; Elab_dTypes.f_Constraint_conSpan = dtb__445; Elab_dTypes.f_Constraint_conDepth = dtb__446 } -> (if (dtb__446 > 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((v_isMemberDomain mc1) dtb__444) then (match ((((v_memberLookup 64) 0) mc1) dtb__444) with
  | C_MemberLookup_MemberFound (dtb__447, dtb__448) -> (match ((((v_solveRowMeta dtb__448) dtb__446) dtb__443) dtb__447) with
  | Base_dDiagnostic.C_Check_OkC (dtb__449) -> (B_dData_dMaybe.C_Maybe_Just (dtb__449))
  | Base_dDiagnostic.C_Check_ErrC (dtb__450) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | C_MemberLookup_MemberAbsent -> B_dData_dMaybe.C_Maybe_Nothing
  | C_MemberLookup_MemberAmbiguous (dtb__451) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_MemberLookup_MemberStuck -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (match ((v_dictClassArgs mc1) mc3) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | dtb__452 -> (if ((v_anyUnsolvedMetaArg mc1) dtb__452) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut11 = (((v_searchInstance mc1) mc3) { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }) in (match nd_uscrut11 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__453) -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dDiagnostic.C_Check_OkC (dtb__454) -> (match dtb__454 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__455; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__456 } -> (match ((((((Core_dConv.v_solveMeta (Elab_dTypes.v_ecDefTbl dtb__456)) (Elab_dTypes.v_ecSolsP dtb__456)) dtb__446) dtb__443) B_dData_dList.C_List_Nil) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__455)) with
  | Base_dDiagnostic.C_Check_OkC (dtb__457) -> (B_dData_dMaybe.C_Maybe_Just (((Elab_dTypes.v_ecPutSols dtb__456) (Core_dTerm.v_solsList dtb__457))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__458) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
)))
  | _ -> failwith "DT: impossible branch"
))

# 831 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_resolveDictGoalsFuel = (fun (fuel : int) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec0 : Elab_dTypes.t_Ec) -> (if (fuel <= 0) then ec0 else (let nd_uscrut3 = (Elab_dTypes.v_ecPopPending ec0) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__459) -> (match dtb__459 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__460; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__461 } -> (match dtb__460 with
  | { Elab_dTypes.f_Constraint_conId = dtb__462; Elab_dTypes.f_Constraint_conKind = dtb__463; Elab_dTypes.f_Constraint_conMeta = dtb__464; Elab_dTypes.f_Constraint_conDom = dtb__465; Elab_dTypes.f_Constraint_conSpan = dtb__466; Elab_dTypes.f_Constraint_conDepth = dtb__467 } -> (let ec1 = ((Elab_dTypes.v_ecBump dtb__461) "elab.dict.round") in (match ((Core_dTerm.v_metaLookup dtb__464) (Elab_dTypes.v_ecSolTbl ec1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__468) -> (((v_resolveDictGoalsFuel (fuel - 1)) globals) ec1)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let solsNow = (Elab_dTypes.v_ecSolsCountOf ec1) in (match ((Elab_dTypes.v_ecTriedAt ec1) dtb__462) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__469) -> (if (dtb__469 = solsNow) then (let ec2 = (((v_resolveDictGoalsFuel (fuel - 1)) globals) ec1) in ((Elab_dTypes.v_ecPushPending ec2) dtb__460)) else (let forced = ((Elab_dTypes.v_forceVal ec1) dtb__465) in (let kept = { Elab_dTypes.f_Constraint_conId = dtb__462; Elab_dTypes.f_Constraint_conKind = dtb__463; Elab_dTypes.f_Constraint_conMeta = dtb__464; Elab_dTypes.f_Constraint_conDom = (if ((v_isMemberDomain ec1) dtb__465) then dtb__465 else forced); Elab_dTypes.f_Constraint_conSpan = dtb__466; Elab_dTypes.f_Constraint_conDepth = dtb__467 } in (let solsTried = (Elab_dTypes.v_ecSolsCountOf ec1) in (match ((((v_tryResolveDictGoal globals) ec1) dtb__460) forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__470) -> (((v_resolveDictGoalsFuel (fuel - 1)) globals) dtb__470)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ec2 = (((v_resolveDictGoalsFuel (fuel - 1)) globals) ec1) in (let ec3 = (((Elab_dTypes.v_ecRecordTried ec2) dtb__462) solsTried) in ((Elab_dTypes.v_ecPushPending ec3) kept)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal ec1) dtb__465) in (let kept = { Elab_dTypes.f_Constraint_conId = dtb__462; Elab_dTypes.f_Constraint_conKind = dtb__463; Elab_dTypes.f_Constraint_conMeta = dtb__464; Elab_dTypes.f_Constraint_conDom = (if ((v_isMemberDomain ec1) dtb__465) then dtb__465 else forced); Elab_dTypes.f_Constraint_conSpan = dtb__466; Elab_dTypes.f_Constraint_conDepth = dtb__467 } in (let solsTried = (Elab_dTypes.v_ecSolsCountOf ec1) in (match ((((v_tryResolveDictGoal globals) ec1) dtb__460) forced) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__471) -> (((v_resolveDictGoalsFuel (fuel - 1)) globals) dtb__471)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ec2 = (((v_resolveDictGoalsFuel (fuel - 1)) globals) ec1) in (let ec3 = (((Elab_dTypes.v_ecRecordTried ec2) dtb__462) solsTried) in ((Elab_dTypes.v_ecPushPending ec3) kept)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ec0
  | _ -> failwith "DT: impossible branch"
))))

# 810 "Vuna/Compiler/Elab/Dict.vuna"
let v_resolveDictGoals = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (let n = (Elab_dTypes.v_ecPendingCount ec) in (if (Elab_dTypes.v_ecDictPassIdle ec) then ec else (Elab_dTypes.v_ecPutPassMarker (((v_resolveDictGoalsFuel (n + 1)) globals) ((Elab_dTypes.v_ecBump ec) ("elab.dict.pending.b" ^ (v_pendingBucket n))))))))

# 1189 "Vuna/Compiler/Elab/Dict.vuna"
let v_specializeEqTy = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (name : string) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) (sp : Base_dLoc.t_Span) (aTy : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> (match (Elab_dPrelude.v_builtinEqTyName ((Elab_dTypes.v_forceVal ec) aTy)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> ((Base_dCommon.v_bind ((Elab_dPrelude.v_eqRuntimeName (v_methodShortOf name)) dtb__472)) (fun (rt : string) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (rt)), aTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), bTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_findEqClass name) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let st = (Core_dEval.v_showValue ((Elab_dTypes.v_forceVal ec) aTy)) in (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_EqRequiresEvidence (st))) st))
  | B_dData_dMaybe.C_Maybe_Just (dtb__473) -> (let mname = (if (if (name = "==") then true else (name = "/=")) then ((v_projectionFor dtb__473) (v_methodShortOf name)) else name) in (let tyTerm = (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc ec)) (Elab_dTypes.v_ctxDepth ctx)) aTy) in (let dictTy = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__473)), (B_dData_dList.C_List__x58__x58_ (aTy, B_dData_dList.C_List_Nil)))))) in (if ((v_dictArgUnsolvedMeta ec) dictTy) then (((((((((v_deferEqDict globals) ctx) mname) tyTerm) aTerm) bTerm) sp) dictTy) ec) else (let nd_uscrut14 = (((((v_searchInstanceIn globals) ctx) ec) dictTy) sp) in (match nd_uscrut14 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__474) -> (if ((v_isRigidDictArg ec) dictTy) then (((((((((v_deferEqDict globals) ctx) mname) tyTerm) aTerm) bTerm) sp) dictTy) ec) else (Base_dDiagnostic.C_Check_ErrC (dtb__474)))
  | Base_dDiagnostic.C_Check_OkC (dtb__475) -> (match dtb__475 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__476; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__477 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__476, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), aTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), bTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__477 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1273 "Vuna/Compiler/Elab/Dict.vuna"
let v_specializeCmpTy = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (name : string) (aTerm : Core_dTerm.t_Term) (bTerm : Core_dTerm.t_Term) (sp : Base_dLoc.t_Span) (aTy : Core_dTerm.t_Value) (ec : Elab_dTypes.t_Ec) -> (match (Elab_dPrelude.v_cmpBuiltinTyName ((Elab_dTypes.v_forceVal ec) aTy)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> ((Base_dCommon.v_bind (((v_cmpRuntimeName sp) (v_methodShortOf name)) dtb__478)) (fun (rt : string) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (rt)), aTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), bTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_findOrdClass name) ec) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let st = (Core_dEval.v_showValue ((Elab_dTypes.v_forceVal ec) aTy)) in ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_OpNotDefinedFor ((v_methodShortOf name), st))) (v_methodShortOf name)) st))
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (let mname = (if (if (if (if (name = "<") then true else (name = "<=")) then true else (name = ">")) then true else (name = ">=")) then ((v_projectionFor dtb__479) (v_methodShortOf name)) else name) in (let tyTerm = (((Core_dEval.v_quoteWith (Elab_dMeta.v_argRigsOfEc ec)) (Elab_dTypes.v_ctxDepth ctx)) aTy) in (let dictTy = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ((Elab_dMeta.v_dictTypeName (Elab_dTypes.v_dtClassName dtb__479)), (B_dData_dList.C_List__x58__x58_ (aTy, B_dData_dList.C_List_Nil)))))) in (if ((v_dictArgUnsolvedMeta ec) dictTy) then (((((((((v_deferEqDict globals) ctx) mname) tyTerm) aTerm) bTerm) sp) dictTy) ec) else (let nd_uscrut14 = (((((v_searchInstanceIn globals) ctx) ec) dictTy) sp) in (match nd_uscrut14 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__480) -> (if ((v_isRigidDictArg ec) dictTy) then (((((((((v_deferEqDict globals) ctx) mname) tyTerm) aTerm) bTerm) sp) dictTy) ec) else (Base_dDiagnostic.C_Check_ErrC (dtb__480)))
  | Base_dDiagnostic.C_Check_OkC (dtb__481) -> (match dtb__481 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__482; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__483 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (mname)), tyTerm, Core_dTerm.C_Rig_Rig0, Base_dLoc.v_spanEmpty)), dtb__482, Core_dTerm.C_Rig_RigOmega, Base_dLoc.v_spanEmpty)), aTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)), bTerm, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__483 }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1358 "Vuna/Compiler/Elab/Dict.vuna"
let rec v_firstUnsolvedDictGoalExhaustedGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Constraint B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__484, dtb__485) -> (match dtb__484 with
  | { Elab_dTypes.f_Constraint_conId = dtb__486; Elab_dTypes.f_Constraint_conKind = dtb__487; Elab_dTypes.f_Constraint_conMeta = dtb__488; Elab_dTypes.f_Constraint_conDom = dtb__489; Elab_dTypes.f_Constraint_conSpan = dtb__490; Elab_dTypes.f_Constraint_conDepth = dtb__491 } -> (match ((Core_dTerm.v_metaLookup dtb__488) (Elab_dTypes.v_ecSolTbl mc1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> (((v_firstUnsolvedDictGoalExhaustedGo mc0) mc1) dtb__485)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let forced = ((Elab_dTypes.v_forceVal mc1) dtb__489) in (if ((v_isLeftoverDictGoal mc1) forced) then (let gsp = (match dtb__490 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__495) -> dtb__495
  | B_dData_dMaybe.C_Maybe_Nothing -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
  | _ -> failwith "DT: impossible branch"
) in (match (((((v_searchInstanceIn mc0) Elab_dTypes.v_emptyCtx) mc1) forced) gsp) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__493) -> (if (v_instOutOfFuelDiag dtb__493) then (B_dData_dMaybe.C_Maybe_Just (dtb__493)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Base_dDiagnostic.C_Check_OkC (dtb__494) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (((v_firstUnsolvedDictGoalExhaustedGo mc0) mc1) dtb__485)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1354 "Vuna/Compiler/Elab/Dict.vuna"
let v_firstUnsolvedDictGoalExhausted = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (((v_firstUnsolvedDictGoalExhaustedGo globals) ec) (Elab_dTypes.v_ecPendingList ec)))

# 60 "Vuna/Compiler/Elab/Dict.vuna"
let v_instMatchTerm = (fun (p : t_InstMatch) -> (match p with
  | { f_InstMatch_instMatchInst = dtb__496; f_InstMatch_instMatchTerm = dtb__497 } -> dtb__497
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Elab/Dict.vuna"
let v_scanMatches = (fun (p : t_InstScan) -> (match p with
  | { f_InstScan_scanMatches = dtb__498; f_InstScan_scanEc = dtb__499; f_InstScan_scanExhausted = dtb__500 } -> dtb__498
  | _ -> failwith "DT: impossible branch"
))

# 391 "Vuna/Compiler/Elab/Dict.vuna"
let v_scanEc = (fun (p : t_InstScan) -> (match p with
  | { f_InstScan_scanMatches = dtb__501; f_InstScan_scanEc = dtb__502; f_InstScan_scanExhausted = dtb__503 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Elab/Dict.vuna"
let v_scanExhausted = (fun (p : t_InstScan) -> (match p with
  | { f_InstScan_scanMatches = dtb__504; f_InstScan_scanEc = dtb__505; f_InstScan_scanExhausted = dtb__506 } -> dtb__506
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Elab/Dict.vuna"
let v_boShort = (fun (p : t_BuiltinOp) -> (match p with
  | { f_BuiltinOp_boShort = dtb__507; f_BuiltinOp_boOp = dtb__508; f_BuiltinOp_boRuntime = dtb__509 } -> dtb__507
  | _ -> failwith "DT: impossible branch"
))

# 1098 "Vuna/Compiler/Elab/Dict.vuna"
let v_boOp = (fun (p : t_BuiltinOp) -> (match p with
  | { f_BuiltinOp_boShort = dtb__510; f_BuiltinOp_boOp = dtb__511; f_BuiltinOp_boRuntime = dtb__512 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 1099 "Vuna/Compiler/Elab/Dict.vuna"
let v_boRuntime = (fun (p : t_BuiltinOp) -> (match p with
  | { f_BuiltinOp_boShort = dtb__513; f_BuiltinOp_boOp = dtb__514; f_BuiltinOp_boRuntime = dtb__515 } -> dtb__515
  | _ -> failwith "DT: impossible branch"
))
