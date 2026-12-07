open Vuna_runtime
type t_ProjEntry = { f_ProjEntry_peName : string; f_ProjEntry_peCtor : string; f_ProjEntry_peField : int }
and t_DefShape = { f_DefShape_dsName : string; f_DefShape_dsPrefix : int; f_DefShape_dsArity : int }
and t_ConvTables = { f_ConvTables_ctProjs : (string, t_ProjEntry) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctProjNames : (string, bool) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctDicts : (string, string) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctShapes : (string, t_DefShape) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctClasses : (string, Elab_dTypes.t_DtClass) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctCtors : (string, Elab_dTypes.t_DtClass) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctFields : (string, string Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap }
and t_ConvCtx = { f_ConvCtx_ccTbl : t_ConvTables; f_ConvCtx_ccSpan : Base_dLoc.t_Span }
and t_Group = { f_Group_grName : string; f_Group_grParams : string Vuna_dCore.t_List; f_Group_grBody : Frontend_dAst.t_Expr; f_Group_grSpan : Base_dLoc.t_Span }

# 41 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dictGroupKey = (fun (dictSym : string) (method_ : string) -> (String.concat "" [dictSym; "#"; method_]))

# 55 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_peNameOf = (fun (p : t_ProjEntry) -> (p).f_ProjEntry_peName)

# 100 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_grNameOf = (fun (g : t_Group) -> (g).f_Group_grName)

# 123 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_projPair = (fun (p : t_ProjEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (p).f_ProjEntry_peName; B_dData_dTuple.f_Tuple2_t2_u1 = p })

# 126 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_shapePair = (fun (s : t_DefShape) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (s).f_DefShape_dsName; B_dData_dTuple.f_Tuple2_t2_u1 = s })

# 129 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_classPair = (fun (c : Elab_dTypes.t_DtClass) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtClassName c); B_dData_dTuple.f_Tuple2_t2_u1 = c })

# 132 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctorPair = (fun (c : Elab_dTypes.t_DtClass) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName c)); B_dData_dTuple.f_Tuple2_t2_u1 = c })

# 136 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_tblOfPairs = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf dtb__0)) (B_dData_dTuple_dOps.v_secondOf dtb__0)) (v_tblOfPairs dtb__1))
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_groupToDecl = (fun (g : t_Group) -> (Frontend_dAst.C_Decl_DFun ((g).f_Group_grName, ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Pat_PVar (p, (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))))) (g).f_Group_grParams), (g).f_Group_grBody, (Frontend_dAst.v_detachedNodeRef (g).f_Group_grSpan))))

# 227 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_lookupCtorClass = (fun (mc0 : Elab_dTypes.t_DtClass Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName dtb__2)) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_lookupCtorClass dtb__3) mc1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_lookupDictClass = (fun (cc : t_ConvCtx) (sym : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) sym) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctDicts))

# 250 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_shapeGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8) -> (if dtb__5 then (((v_shapeGo dtb__8) (if (Core_dTerm.v_rigIsErased dtb__6) then mc1 else (mc1 + 1))) mc2) else (((v_shapeGo dtb__8) mc1) (if (Core_dTerm.v_rigIsErased dtb__6) then mc2 else (mc2 + 1))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
))

# 247 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_shapeOfTy = (fun (ty : Core_dTerm.t_Term) -> (((v_shapeGo ty) 0) 0))

# 238 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_defShape = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (let counts = (v_shapeOfTy (Elab_dTypes.v_dtDefType d)) in (B_dData_dMaybe.C_Maybe_Just ({ f_DefShape_dsName = (Elab_dTypes.v_dtDefName d); f_DefShape_dsPrefix = (B_dData_dTuple_dOps.v_firstOf counts); f_DefShape_dsArity = (B_dData_dTuple_dOps.v_secondOf counts) })))
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_stripGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term) (mc2 : string Vuna_dCore.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__10, dtb__11, dtb__12, dtb__13, dtb__14) -> (match mc1 with
  | Core_dTerm.C_Term_TLam (dtb__15, dtb__16, dtb__17, dtb__18, dtb__19) -> (let isParam = (if (if (Vuna_dCore.v_not dtb__11) then (Vuna_dCore.v_not (Core_dTerm.v_rigIsErased dtb__12)) else false) then (Vuna_dCore.v_not (Core_dTerm.v_rigIsErased dtb__16)) else false) in (let acc2 = (if isParam then ((B_dData_dList.v_append mc2) (Vuna_dCore.C_List__x58__x58_ (dtb__15, Vuna_dCore.C_List_Nil))) else mc2) in (((v_stripGo dtb__14) dtb__19) acc2)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 261 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_stripLeading = (fun (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (((v_stripGo ty) body) Vuna_dCore.C_List_Nil))

# 392 "Vuna/Compiler/Elab/Termination/Input.vuna"
let[@tail_mod_cons] rec v_convBinders = (fun (mc0 : Core_dTerm.t_Binder Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | { Core_dTerm.f_Binder_binderName = dtb__22; Core_dTerm.f_Binder_binderRig = dtb__23; Core_dTerm.f_Binder_binderSpan = dtb__24 } -> (if (Core_dTerm.v_rigIsErased dtb__23) then (v_convBinders dtb__21) else (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar (dtb__22, (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))), (v_convBinders dtb__21))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_altPattern = (fun (mc0 : string) (mc1 : Core_dTerm.t_Binder Vuna_dCore.t_List) -> (if (mc0 = "") then (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))) else (Frontend_dAst.C_Pat_PCon (mc0, (v_convBinders mc1), (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty)))))

# 400 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_applyAcc = (fun (mc0 : t_ConvCtx) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> (Frontend_dAst.C_Expr_EApp (mc1, mc2, (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan)))
))

# 404 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_tagApply = (fun (cc : t_ConvCtx) (ctor : string) (vals : Frontend_dAst.t_Expr Vuna_dCore.t_List) (acc : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (((v_applyAcc cc) (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (ctor, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) vals)) acc))

# 451 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_nestApp = (fun (mc0 : t_ConvCtx) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__25, dtb__26) -> (((v_nestApp mc0) (Frontend_dAst.C_Expr_EApp (mc1, (Vuna_dCore.C_List__x58__x58_ (dtb__25, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan)))) dtb__26)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 459 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_fieldMetaName = (fun (m : Elab_dTypes.t_DtFieldMeta) -> (let n = (m).Elab_dTypes.f_DtFieldMeta_dtFieldName in n))

# 465 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_recordFieldTable = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__27, dtb__28) -> (match (Elab_dTypes.v_dtDataFields dtb__27) with
  | Vuna_dCore.C_List_Nil -> (v_recordFieldTable dtb__28)
  | dtb__29 -> (let names = ((B_dData_dList.v_map v_fieldMetaName) dtb__29) in (let entries = ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = names })) (Elab_dTypes.v_dtDataCtors dtb__27)) in ((B_dData_dList.v_append entries) (v_recordFieldTable dtb__28))))
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_peelLams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TLam (dtb__30, dtb__31, dtb__32, dtb__33, dtb__34) -> (v_peelLams dtb__34)
  | _ -> mc0
))

# 172 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dictFieldsOf = (fun (cc : t_ConvCtx) (body : Core_dTerm.t_Term) -> (match (v_peelLams body) with
  | Core_dTerm.C_Term_TCon (dtb__35, dtb__36) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__35) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctCtors) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 214 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dictSymbolOf = (fun (classes : Elab_dTypes.t_DtClass Vuna_dCore.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (match (v_peelLams dtb__38) with
  | Core_dTerm.C_Term_TCon (dtb__39, dtb__40) -> (match ((v_lookupCtorClass classes) dtb__39) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtClassName dtb__41) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dictSymbolsOf = (fun (classes : Elab_dTypes.t_DtClass Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> ((B_dData_dList.v_mapMaybe (v_dictSymbolOf classes)) defs))

# 498 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_nthAt = (fun mc0 (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__42)) else ((v_nthAt dtb__43) (mc1 - 1)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 485 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_teleName = (fun (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (i : int) -> (let nd_uscrut2 = ((v_nthAt tele) i) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (match dtb__44 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__45; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__46 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__45))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 476 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_fieldNameAt = (fun (cc : t_ConvCtx) (ctor : string) (i : int) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ctor) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (match ((v_nthAt dtb__47) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (B_dData_dMaybe.C_Maybe_Just (dtb__48))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_teleName tele) i)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_teleName tele) i)
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Elab/Termination/Input.vuna"
let[@tail_mod_cons] rec v_takeGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ (dtb__49, ((v_takeGo (mc0 - 1)) dtb__50))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_takeCount = (fun (n : int) xs -> (if (n <= 0) then Vuna_dCore.C_List_Nil else ((v_takeGo n) xs)))

# 512 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_dropGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__51, dtb__52) -> (if (mc0 <= 0) then (Vuna_dCore.C_List__x58__x58_ (dtb__51, dtb__52)) else ((v_dropGo (mc0 - 1)) dtb__52))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else ((v_dropGo n) xs)))

# 435 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_applyNamed = (fun (cc : t_ConvCtx) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctShapes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (let valueArgs = ((v_dropCount (dtb__53).f_DefShape_dsPrefix) args) in (let head = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))) in (match valueArgs with
  | Vuna_dCore.C_List_Nil -> head
  | _ -> (((v_nestApp cc) (Frontend_dAst.C_Expr_EApp (head, ((v_takeCount (dtb__53).f_DefShape_dsArity) valueArgs), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) ((v_dropCount (dtb__53).f_DefShape_dsArity) valueArgs))
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) args)
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_appGlobal = (fun (cc : t_ConvCtx) (name : string) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctProjs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (match args with
  | Vuna_dCore.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__55 with
  | Frontend_dAst.C_Expr_EVar (dtb__57, dtb__58) -> (match ((v_lookupDictClass cc) dtb__57) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__59) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctClasses) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (let nd_uscrut14 = ((v_nthAt (dtb__60).Elab_dTypes.f_DtClass_dtClassMethods) (dtb__54).f_ProjEntry_peField) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (match dtb__61 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__62; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__63 } -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (((v_dictGroupKey dtb__57) dtb__62), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) dtb__56)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_applyNamed cc) name) args)
)
  | Vuna_dCore.C_List_Nil -> (((v_applyNamed cc) name) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_convExpr = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) -> (match (Core_dNatView.v_natTermValue t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (Frontend_dAst.C_Expr_EInt (dtb__64, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_convGo cc) t) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))
# 290 "Vuna/Compiler/Elab/Termination/Input.vuna"
and v_convGo = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) (acc : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (let nd_uscrut3 = t in (match nd_uscrut3 with
  | Core_dTerm.C_Term_TRecord (dtb__65, dtb__66) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TFloat (dtb__67) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TIf (dtb__68, dtb__69, dtb__70) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TBool (dtb__71) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TStr (dtb__72) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TNat (dtb__73) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TInt (dtb__74) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TRecUpd (dtb__75, dtb__76, dtb__77, dtb__78, dtb__79) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TProj (dtb__80, dtb__81, dtb__82, dtb__83, dtb__84) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TCase (dtb__85, dtb__86) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TMk (dtb__87, dtb__88) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TCon (dtb__89, dtb__90) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TPi (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TType (dtb__96) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TGlobal (dtb__97) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TMeta (dtb__98) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TVar (dtb__99, dtb__100, dtb__101) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TLam (dtb__102, dtb__103, dtb__104, dtb__105, dtb__106) -> (match acc with
  | Vuna_dCore.C_List__x58__x58_ (dtb__107, dtb__108) -> (if (Core_dTerm.v_rigIsErased dtb__103) then (((v_convGo cc) dtb__106) (Vuna_dCore.C_List__x58__x58_ (dtb__107, dtb__108))) else (Frontend_dAst.C_Expr_ELet ((Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__102, (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (dtb__107)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan) }, Vuna_dCore.C_List_Nil)), (((v_convGo cc) dtb__106) dtb__108), false, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))))
  | Vuna_dCore.C_List_Nil -> (if (Core_dTerm.v_rigIsErased dtb__103) then (((v_convGo cc) dtb__106) Vuna_dCore.C_List_Nil) else (Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__102; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Vuna_dCore.C_List_Nil)), (((v_convGo cc) dtb__106) Vuna_dCore.C_List_Nil), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TApp (dtb__109, dtb__110, dtb__111, dtb__112) -> (match dtb__109 with
  | Core_dTerm.C_Term_TGlobal (dtb__113) -> (if (dtb__113 = Base_dIntrinsics.v_primEraseName) then (((v_convGo cc) dtb__110) acc) else (((v_convGoApp cc) t) acc))
  | _ -> (((v_convGoApp cc) t) acc)
)
  | _ -> failwith "DT: impossible branch"
)))
# 334 "Vuna/Compiler/Elab/Termination/Input.vuna"
and v_convGoApp = (fun (mc0 : t_ConvCtx) (mc1 : Core_dTerm.t_Term) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__114, dtb__115, dtb__116, dtb__117) -> (match dtb__116 with
  | Core_dTerm.C_Rig_Rig0 -> (((v_convGo mc0) dtb__114) mc2)
  | _ -> (((v_convGo mc0) dtb__114) (Vuna_dCore.C_List__x58__x58_ (((v_convExpr mc0) dtb__115), mc2)))
)
  | _ -> (((v_convLeaf mc0) mc1) mc2)
))
# 341 "Vuna/Compiler/Elab/Termination/Input.vuna"
and v_convLeaf = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) (acc : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__118) -> (((v_appGlobal cc) dtb__118) acc)
  | Core_dTerm.C_Term_TVar (dtb__119, dtb__120, dtb__121) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (dtb__119, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TCon (dtb__122, dtb__123) -> ((((v_tagApply cc) dtb__122) ((v_convArgs cc) dtb__123)) acc)
  | Core_dTerm.C_Term_TMk (dtb__124, dtb__125) -> ((((v_tagApply cc) dtb__124) ((v_convArgs cc) dtb__125)) acc)
  | Core_dTerm.C_Term_TRecord (dtb__126, dtb__127) -> ((((v_tagApply cc) dtb__126) ((v_convArgs cc) dtb__127)) acc)
  | Core_dTerm.C_Term_TProj (dtb__128, dtb__129, dtb__130, dtb__131, dtb__132) -> (match ((((v_fieldNameAt cc) dtb__129) dtb__132) dtb__130) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EField (((v_convExpr cc) dtb__128), dtb__133, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyAcc cc) ((v_convExpr cc) dtb__128)) acc)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TRecUpd (dtb__134, dtb__135, dtb__136, dtb__137, dtb__138) -> (((v_applyAcc cc) ((v_convExpr cc) dtb__134)) acc)
  | Core_dTerm.C_Term_TCase (dtb__139, dtb__140) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_ECase (((v_convExpr cc) dtb__139), ((v_convAlts cc) dtb__140), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TIf (dtb__141, dtb__142, dtb__143) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EIf (((v_convExpr cc) dtb__141), ((v_convExpr cc) dtb__142), ((v_convExpr cc) dtb__143), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TInt (dtb__144) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (dtb__144, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TNat (dtb__145) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (dtb__145, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TBool (dtb__146) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt ((if dtb__146 then 1 else 0), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TStr (dtb__147) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EStr (dtb__147, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TFloat (dtb__148) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EStr (dtb__148, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TMeta (dtb__149) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TType (dtb__150) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TPi (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TLam (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TApp (dtb__161, dtb__162, dtb__163, dtb__164) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | _ -> failwith "DT: impossible branch"
))
# 376 "Vuna/Compiler/Elab/Termination/Input.vuna"
and v_convArgs = (fun (mc0 : t_ConvCtx) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__165, dtb__166) -> (match dtb__165 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__167; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__168 } -> (if (Core_dTerm.v_rigIsErased dtb__168) then ((v_convArgs mc0) dtb__166) else (Vuna_dCore.C_List__x58__x58_ (((v_convExpr mc0) dtb__167), ((v_convArgs mc0) dtb__166))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 381 "Vuna/Compiler/Elab/Termination/Input.vuna"
and v_convAlts = (fun (mc0 : t_ConvCtx) (mc1 : Core_dTerm.t_CaseAlt Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__171; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__172; Core_dTerm.f_CaseAlt_caseAltBody = dtb__173 } -> (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = ((v_altPattern dtb__171) dtb__172); Frontend_dAst.f_Alt_altBody = ((v_convExpr mc0) dtb__173); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan) }, ((v_convAlts mc0) dtb__170)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_dictFieldGroupsGo = (fun (mc0 : t_ConvCtx) (mc1 : string) (mc2 : string) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc4 : int) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) mc2) ((mc0).f_ConvCtx_ccTbl).f_ConvTables_ctCtors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__175) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match ((v_nthAt (dtb__178).Elab_dTypes.f_DtClass_dtClassMethods) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__175) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (match ((v_nthAt (dtb__178).Elab_dTypes.f_DtClass_dtClassFieldTys) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__175) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (let mname = (B_dData_dTuple_dOps.v_firstOf dtb__179) in (let stripped = ((v_stripLeading dtb__180) dtb__176) in (let g = { f_Group_grName = ((v_dictGroupKey mc1) mname); f_Group_grParams = (B_dData_dTuple_dOps.v_firstOf stripped); f_Group_grBody = ((v_convExpr mc0) (B_dData_dTuple_dOps.v_secondOf stripped)); f_Group_grSpan = (mc0).f_ConvCtx_ccSpan } in (Vuna_dCore.C_List__x58__x58_ (g, (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__175) (mc4 + 1)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dictFieldGroups = (fun (cc : t_ConvCtx) (dictSym : string) (dictCtor : string) (fields : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (((((v_dictFieldGroupsGo cc) dictSym) dictCtor) fields) 0))

# 155 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_groupsOfDefGo = (fun (cc : t_ConvCtx) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDefName d)) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctProjNames) then Vuna_dCore.C_List_Nil else (let nd_uscrut4 = ((v_dictFieldsOf cc) dtb__181) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let stripped = ((v_stripLeading (Elab_dTypes.v_dtDefType d)) dtb__181) in (Vuna_dCore.C_List__x58__x58_ ({ f_Group_grName = (Elab_dTypes.v_dtDefName d); f_Group_grParams = (B_dData_dTuple_dOps.v_firstOf stripped); f_Group_grBody = ((v_convExpr cc) (B_dData_dTuple_dOps.v_secondOf stripped)); f_Group_grSpan = (cc).f_ConvCtx_ccSpan }, Vuna_dCore.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (match dtb__182 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 } -> ((((v_dictFieldGroups cc) (Elab_dTypes.v_dtDefName d)) dtb__183) dtb__184)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_groupsOfDef = (fun (tbl : t_ConvTables) (d : Elab_dTypes.t_DtDef) -> (let sp = ((B_dData_dMaybe.v_fromMaybe Base_dLoc.v_spanEmpty) (Elab_dTypes.v_dtDefSpan d)) in (let cc = { f_ConvCtx_ccTbl = tbl; f_ConvCtx_ccSpan = sp } in ((v_groupsOfDefGo cc) d))))

# 539 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_peelToCase = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCase (dtb__185, dtb__186) -> (match dtb__186 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__187, dtb__188) -> (match dtb__188 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__187))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Term_TLam (dtb__189, dtb__190, dtb__191, dtb__192, dtb__193) -> (v_peelToCase dtb__193)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 544 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_appHeadVar = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TVar (dtb__194, dtb__195, dtb__196) -> (B_dData_dMaybe.C_Maybe_Just (dtb__194))
  | Core_dTerm.C_Term_TApp (dtb__197, dtb__198, dtb__199, dtb__200) -> (v_appHeadVar dtb__197)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 557 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_fieldVarPrefix = "_f"

# 563 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_parseNatGo = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__201, dtb__202) -> (if (if (dtb__201 >= 48) then (dtb__201 <= 57) else false) then (((v_parseNatGo dtb__202) ((mc1 * 10) + (dtb__201 - 48))) (mc2 + 1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dCore.C_List_Nil -> (if (mc2 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_parseNat = (fun (ds : int Vuna_dCore.t_List) -> (((v_parseNatGo ds) 0) 0))

# 550 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_fieldIndexOfVar = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_fieldVarPrefix) name) then (v_parseNat ((v_dropGo (String.length v_fieldVarPrefix)) (Vuna_dCore.dtp_unpack name))) else B_dData_dMaybe.C_Maybe_Nothing))

# 526 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_projectionShape = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (match (v_peelToCase dtb__203) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (match (v_appHeadVar (Core_dTerm.v_caseAltBody dtb__204)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (match (v_fieldIndexOfVar dtb__205) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__206) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.v_caseAltName dtb__204); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 519 "Vuna/Compiler/Elab/Termination/Input.vuna"
let rec v_projectionTable = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__207, dtb__208) -> (let nd_uscrut4 = (v_projectionShape (Elab_dTypes.v_dtDefBody dtb__207)) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionTable dtb__208)
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (match dtb__209 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> (Vuna_dCore.C_List__x58__x58_ ({ f_ProjEntry_peName = (Elab_dTypes.v_dtDefName dtb__207); f_ProjEntry_peCtor = dtb__210; f_ProjEntry_peField = dtb__211 }, (v_projectionTable dtb__208)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_elabTermInput = (fun (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (classes : Elab_dTypes.t_DtClass Vuna_dCore.t_List) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (let projs = (v_projectionTable defs) in (let dicts = ((v_dictSymbolsOf classes) defs) in (let shapes = ((B_dData_dList.v_mapMaybe v_defShape) defs) in (let fields = (v_recordFieldTable datas) in (let tbl = { f_ConvTables_ctProjs = (v_tblOfPairs ((B_dData_dList.v_map v_projPair) projs)); f_ConvTables_ctProjNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map v_peNameOf) projs)); f_ConvTables_ctDicts = (v_tblOfPairs dicts); f_ConvTables_ctShapes = (v_tblOfPairs ((B_dData_dList.v_map v_shapePair) shapes)); f_ConvTables_ctClasses = (v_tblOfPairs ((B_dData_dList.v_map v_classPair) classes)); f_ConvTables_ctCtors = (v_tblOfPairs ((B_dData_dList.v_map v_ctorPair) classes)); f_ConvTables_ctFields = (v_tblOfPairs fields) } in (let groups = ((B_dData_dList.v_concatMap (v_groupsOfDef tbl)) defs) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map v_grNameOf) groups); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_groupToDecl) groups) })))))))

# 50 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_peName = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__212; f_ProjEntry_peCtor = dtb__213; f_ProjEntry_peField = dtb__214 } -> dtb__212
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_peCtor = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__215; f_ProjEntry_peCtor = dtb__216; f_ProjEntry_peField = dtb__217 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_peField = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__218; f_ProjEntry_peCtor = dtb__219; f_ProjEntry_peField = dtb__220 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dsName = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__221; f_DefShape_dsPrefix = dtb__222; f_DefShape_dsArity = dtb__223 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dsPrefix = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__224; f_DefShape_dsPrefix = dtb__225; f_DefShape_dsArity = dtb__226 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_dsArity = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__227; f_DefShape_dsPrefix = dtb__228; f_DefShape_dsArity = dtb__229 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctProjs = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__230; f_ConvTables_ctProjNames = dtb__231; f_ConvTables_ctDicts = dtb__232; f_ConvTables_ctShapes = dtb__233; f_ConvTables_ctClasses = dtb__234; f_ConvTables_ctCtors = dtb__235; f_ConvTables_ctFields = dtb__236 } -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctProjNames = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__237; f_ConvTables_ctProjNames = dtb__238; f_ConvTables_ctDicts = dtb__239; f_ConvTables_ctShapes = dtb__240; f_ConvTables_ctClasses = dtb__241; f_ConvTables_ctCtors = dtb__242; f_ConvTables_ctFields = dtb__243 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctDicts = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__244; f_ConvTables_ctProjNames = dtb__245; f_ConvTables_ctDicts = dtb__246; f_ConvTables_ctShapes = dtb__247; f_ConvTables_ctClasses = dtb__248; f_ConvTables_ctCtors = dtb__249; f_ConvTables_ctFields = dtb__250 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctShapes = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__251; f_ConvTables_ctProjNames = dtb__252; f_ConvTables_ctDicts = dtb__253; f_ConvTables_ctShapes = dtb__254; f_ConvTables_ctClasses = dtb__255; f_ConvTables_ctCtors = dtb__256; f_ConvTables_ctFields = dtb__257 } -> dtb__254
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctClasses = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__258; f_ConvTables_ctProjNames = dtb__259; f_ConvTables_ctDicts = dtb__260; f_ConvTables_ctShapes = dtb__261; f_ConvTables_ctClasses = dtb__262; f_ConvTables_ctCtors = dtb__263; f_ConvTables_ctFields = dtb__264 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctCtors = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__265; f_ConvTables_ctProjNames = dtb__266; f_ConvTables_ctDicts = dtb__267; f_ConvTables_ctShapes = dtb__268; f_ConvTables_ctClasses = dtb__269; f_ConvTables_ctCtors = dtb__270; f_ConvTables_ctFields = dtb__271 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ctFields = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__272; f_ConvTables_ctProjNames = dtb__273; f_ConvTables_ctDicts = dtb__274; f_ConvTables_ctShapes = dtb__275; f_ConvTables_ctClasses = dtb__276; f_ConvTables_ctCtors = dtb__277; f_ConvTables_ctFields = dtb__278 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ccTbl = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccTbl = dtb__279; f_ConvCtx_ccSpan = dtb__280 } -> dtb__279
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_ccSpan = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccTbl = dtb__281; f_ConvCtx_ccSpan = dtb__282 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_grName = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__283; f_Group_grParams = dtb__284; f_Group_grBody = dtb__285; f_Group_grSpan = dtb__286 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_grParams = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__287; f_Group_grParams = dtb__288; f_Group_grBody = dtb__289; f_Group_grSpan = dtb__290 } -> dtb__288
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_grBody = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__291; f_Group_grParams = dtb__292; f_Group_grBody = dtb__293; f_Group_grSpan = dtb__294 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Elab/Termination/Input.vuna"
let v_grSpan = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__295; f_Group_grParams = dtb__296; f_Group_grBody = dtb__297; f_Group_grSpan = dtb__298 } -> dtb__298
  | _ -> failwith "DT: impossible branch"
))
