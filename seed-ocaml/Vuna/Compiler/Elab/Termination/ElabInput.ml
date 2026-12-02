open Vuna_runtime
type t_ProjEntry = { f_ProjEntry_peName : string; f_ProjEntry_peCtor : string; f_ProjEntry_peField : int }
and t_DefShape = { f_DefShape_dsName : string; f_DefShape_dsPrefix : int; f_DefShape_dsArity : int }
and t_ConvTables = { f_ConvTables_ctProjs : (string, t_ProjEntry) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctProjNames : (string, bool) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctDicts : (string, string) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctShapes : (string, t_DefShape) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctClasses : (string, Elab_dTypes.t_DtClass) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctCtors : (string, Elab_dTypes.t_DtClass) B_dContainer_dHashMap.t_HashMap; f_ConvTables_ctFields : (string, string B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap }
and t_ConvCtx = { f_ConvCtx_ccTbl : t_ConvTables; f_ConvCtx_ccSpan : Base_dSource.t_Span }
and t_Group = { f_Group_grName : string; f_Group_grParams : string B_dData_dList.t_List; f_Group_grBody : Frontend_dAst.t_Expr; f_Group_grSpan : Base_dSource.t_Span }

# 40 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictGroupKey = (fun (dictSym : string) (method_ : string) -> (String.concat "" [dictSym; "#"; method_]))

# 54 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peNameOf = (fun (p : t_ProjEntry) -> (p).f_ProjEntry_peName)

# 99 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grNameOf = (fun (g : t_Group) -> (g).f_Group_grName)

# 122 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_projPair = (fun (p : t_ProjEntry) -> { B_dData_dPair.f_Pair_first = (p).f_ProjEntry_peName; B_dData_dPair.f_Pair_second = p })

# 125 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_shapePair = (fun (s : t_DefShape) -> { B_dData_dPair.f_Pair_first = (s).f_DefShape_dsName; B_dData_dPair.f_Pair_second = s })

# 128 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_classPair = (fun (c : Elab_dTypes.t_DtClass) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtClassName c); B_dData_dPair.f_Pair_second = c })

# 131 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctorPair = (fun (c : Elab_dTypes.t_DtClass) -> { B_dData_dPair.f_Pair_first = (Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName c)); B_dData_dPair.f_Pair_second = c })

# 135 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_tblOfPairs = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (B_dData_dPair.v_firstOf dtb__0)) (B_dData_dPair.v_secondOf dtb__0)) (v_tblOfPairs dtb__1))
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_groupToDecl = (fun (g : t_Group) -> (Frontend_dAst.C_Decl_DFun ((g).f_Group_grName, ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Pat_PVar (p, (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))))) (g).f_Group_grParams), (g).f_Group_grBody, (Frontend_dAst.v_detachedNodeRef (g).f_Group_grSpan))))

# 226 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_lookupCtorClass = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName dtb__2)) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_lookupCtorClass dtb__3) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_lookupDictClass = (fun (cc : t_ConvCtx) (sym : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) sym) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctDicts))

# 249 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_shapeGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8) -> (if dtb__5 then (((v_shapeGo dtb__8) (if (Core_dTerm.v_rigIsErased dtb__6) then mc1 else (mc1 + 1))) mc2) else (((v_shapeGo dtb__8) mc1) (if (Core_dTerm.v_rigIsErased dtb__6) then mc2 else (mc2 + 1))))
  | _ -> { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 }
))

# 246 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_shapeOfTy = (fun (ty : Core_dTerm.t_Term) -> (((v_shapeGo ty) 0) 0))

# 237 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_defShape = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (let counts = (v_shapeOfTy (Elab_dTypes.v_dtDefType d)) in (B_dData_dMaybe.C_Maybe_Just ({ f_DefShape_dsName = (Elab_dTypes.v_dtDefName d); f_DefShape_dsPrefix = (B_dData_dPair.v_firstOf counts); f_DefShape_dsArity = (B_dData_dPair.v_secondOf counts) })))
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_stripGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__10, dtb__11, dtb__12, dtb__13, dtb__14) -> (match mc1 with
  | Core_dTerm.C_Term_TLam (dtb__15, dtb__16, dtb__17, dtb__18, dtb__19) -> (let isParam = (if (if (B_dData_dBool.v_not dtb__11) then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__12)) else false) then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__16)) else false) in (let acc2 = (if isParam then ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (dtb__15, B_dData_dList.C_List_Nil))) else mc2) in (((v_stripGo dtb__14) dtb__19) acc2)))
  | _ -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = mc1 }
)
  | _ -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = mc1 }
))

# 260 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_stripLeading = (fun (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (((v_stripGo ty) body) B_dData_dList.C_List_Nil))

# 388 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let[@tail_mod_cons] rec v_convBinders = (fun (mc0 : Core_dTerm.t_Binder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | { Core_dTerm.f_Binder_binderName = dtb__22; Core_dTerm.f_Binder_binderRig = dtb__23; Core_dTerm.f_Binder_binderSpan = dtb__24 } -> (if (Core_dTerm.v_rigIsErased dtb__23) then (v_convBinders dtb__21) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar (dtb__22, (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))), (v_convBinders dtb__21))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_altPattern = (fun (mc0 : string) (mc1 : Core_dTerm.t_Binder B_dData_dList.t_List) -> (if (mc0 = "") then (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))) else (Frontend_dAst.C_Pat_PCon (mc0, (v_convBinders mc1), (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty)))))

# 396 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_applyAcc = (fun (mc0 : t_ConvCtx) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> (Frontend_dAst.C_Expr_EApp (mc1, mc2, (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan)))
))

# 400 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_tagApply = (fun (cc : t_ConvCtx) (ctor : string) (vals : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (((v_applyAcc cc) (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (ctor, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) vals)) acc))

# 447 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_nestApp = (fun (mc0 : t_ConvCtx) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> (((v_nestApp mc0) (Frontend_dAst.C_Expr_EApp (mc1, (B_dData_dList.C_List__x58__x58_ (dtb__25, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan)))) dtb__26)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldMetaName = (fun (m : Elab_dTypes.t_DtFieldMeta) -> (let n = (m).Elab_dTypes.f_DtFieldMeta_dtFieldName in n))

# 461 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_recordFieldTable = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (match (Elab_dTypes.v_dtDataFields dtb__27) with
  | B_dData_dList.C_List_Nil -> (v_recordFieldTable dtb__28)
  | dtb__29 -> (let names = ((B_dData_dList.v_map v_fieldMetaName) dtb__29) in (let entries = ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName c); B_dData_dPair.f_Pair_second = names })) (Elab_dTypes.v_dtDataCtors dtb__27)) in ((B_dData_dList.v_append entries) (v_recordFieldTable dtb__28))))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 490 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_peelLams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TLam (dtb__30, dtb__31, dtb__32, dtb__33, dtb__34) -> (v_peelLams dtb__34)
  | _ -> mc0
))

# 171 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictFieldsOf = (fun (cc : t_ConvCtx) (body : Core_dTerm.t_Term) -> (match (v_peelLams body) with
  | Core_dTerm.C_Term_TCon (dtb__35, dtb__36) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__35) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctCtors) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__35; B_dData_dPair.f_Pair_second = dtb__36 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 213 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictSymbolOf = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (match (v_peelLams dtb__38) with
  | Core_dTerm.C_Term_TCon (dtb__39, dtb__40) -> (match ((v_lookupCtorClass classes) dtb__39) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtClassName dtb__41) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictSymbolsOf = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_mapMaybe (v_dictSymbolOf classes)) defs))

# 494 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_nthAt = (fun mc0 (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__42)) else ((v_nthAt dtb__43) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_teleName = (fun (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (i : int) -> (let nd_uscrut2 = ((v_nthAt tele) i) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (match dtb__44 with
  | { B_dData_dPair.f_Pair_first = dtb__45; B_dData_dPair.f_Pair_second = dtb__46 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__45))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 472 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldNameAt = (fun (cc : t_ConvCtx) (ctor : string) (i : int) (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ctor) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (match ((v_nthAt dtb__47) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (B_dData_dMaybe.C_Maybe_Just (dtb__48))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_teleName tele) i)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_teleName tele) i)
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let[@tail_mod_cons] rec v_takeGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__49, ((v_takeGo (mc0 - 1)) dtb__50))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_takeCount = (fun (n : int) xs -> (if (n <= 0) then B_dData_dList.C_List_Nil else ((v_takeGo n) xs)))

# 508 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_dropGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52)) else ((v_dropGo (mc0 - 1)) dtb__52))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else ((v_dropGo n) xs)))

# 431 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_applyNamed = (fun (cc : t_ConvCtx) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctShapes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (let valueArgs = ((v_dropCount (dtb__53).f_DefShape_dsPrefix) args) in (let head = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))) in (match valueArgs with
  | B_dData_dList.C_List_Nil -> head
  | _ -> (((v_nestApp cc) (Frontend_dAst.C_Expr_EApp (head, ((v_takeCount (dtb__53).f_DefShape_dsArity) valueArgs), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) ((v_dropCount (dtb__53).f_DefShape_dsArity) valueArgs))
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) args)
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_appGlobal = (fun (cc : t_ConvCtx) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctProjs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__55 with
  | Frontend_dAst.C_Expr_EVar (dtb__57, dtb__58) -> (match ((v_lookupDictClass cc) dtb__57) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__59) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctClasses) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (let nd_uscrut14 = ((v_nthAt (dtb__60).Elab_dTypes.f_DtClass_dtClassMethods) (dtb__54).f_ProjEntry_peField) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (match dtb__61 with
  | { B_dData_dPair.f_Pair_first = dtb__62; B_dData_dPair.f_Pair_second = dtb__63 } -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (((v_dictGroupKey dtb__57) dtb__62), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) dtb__56)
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
  | B_dData_dList.C_List_Nil -> (((v_applyNamed cc) name) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_convExpr = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) -> (match (Core_dTerm.v_natChainValue t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (Frontend_dAst.C_Expr_EInt (dtb__64, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_convGo cc) t) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))
# 289 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convGo = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut3 = t in (match nd_uscrut3 with
  | Core_dTerm.C_Term_TRecord (dtb__65, dtb__66) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TFloat (dtb__67) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TIf (dtb__68, dtb__69, dtb__70) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TBool (dtb__71) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TStr (dtb__72) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TInt (dtb__73) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TRecUpd (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TProj (dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TCase (dtb__84, dtb__85) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TMk (dtb__86, dtb__87) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TCon (dtb__88, dtb__89) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TPi (dtb__90, dtb__91, dtb__92, dtb__93, dtb__94) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TType (dtb__95) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TGlobal (dtb__96) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TMeta (dtb__97) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TVar (dtb__98, dtb__99, dtb__100) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TLam (dtb__101, dtb__102, dtb__103, dtb__104, dtb__105) -> (match acc with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (if (Core_dTerm.v_rigIsErased dtb__102) then (((v_convGo cc) dtb__105) (B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107))) else (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__101, (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (dtb__106)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan) }, B_dData_dList.C_List_Nil)), (((v_convGo cc) dtb__105) dtb__107), false, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))))
  | B_dData_dList.C_List_Nil -> (if (Core_dTerm.v_rigIsErased dtb__102) then (((v_convGo cc) dtb__105) B_dData_dList.C_List_Nil) else (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__101; B_dData_dPair.f_Pair_second = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (((v_convGo cc) dtb__105) B_dData_dList.C_List_Nil), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TApp (dtb__108, dtb__109, dtb__110) -> (match dtb__108 with
  | Core_dTerm.C_Term_TGlobal (dtb__111) -> (if (dtb__111 = Base_dIntrinsics.v_primEraseName) then (((v_convGo cc) dtb__109) acc) else (((v_convGoApp cc) t) acc))
  | _ -> (((v_convGoApp cc) t) acc)
)
  | _ -> failwith "DT: impossible branch"
)))
# 331 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convGoApp = (fun (mc0 : t_ConvCtx) (mc1 : Core_dTerm.t_Term) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__112, dtb__113, dtb__114) -> (match dtb__114 with
  | Core_dTerm.C_Rig_Rig0 -> (((v_convGo mc0) dtb__112) mc2)
  | _ -> (((v_convGo mc0) dtb__112) (B_dData_dList.C_List__x58__x58_ (((v_convExpr mc0) dtb__113), mc2)))
)
  | _ -> (((v_convLeaf mc0) mc1) mc2)
))
# 338 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convLeaf = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match t with
  | Core_dTerm.C_Term_TGlobal (dtb__115) -> (((v_appGlobal cc) dtb__115) acc)
  | Core_dTerm.C_Term_TVar (dtb__116, dtb__117, dtb__118) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (dtb__116, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TCon (dtb__119, dtb__120) -> ((((v_tagApply cc) dtb__119) ((v_convArgs cc) dtb__120)) acc)
  | Core_dTerm.C_Term_TMk (dtb__121, dtb__122) -> ((((v_tagApply cc) dtb__121) ((v_convArgs cc) dtb__122)) acc)
  | Core_dTerm.C_Term_TRecord (dtb__123, dtb__124) -> ((((v_tagApply cc) dtb__123) ((v_convArgs cc) dtb__124)) acc)
  | Core_dTerm.C_Term_TProj (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> (match ((((v_fieldNameAt cc) dtb__126) dtb__129) dtb__127) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EField (((v_convExpr cc) dtb__125), dtb__130, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyAcc cc) ((v_convExpr cc) dtb__125)) acc)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TRecUpd (dtb__131, dtb__132, dtb__133, dtb__134, dtb__135) -> (((v_applyAcc cc) ((v_convExpr cc) dtb__131)) acc)
  | Core_dTerm.C_Term_TCase (dtb__136, dtb__137) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_ECase (((v_convExpr cc) dtb__136), ((v_convAlts cc) dtb__137), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TIf (dtb__138, dtb__139, dtb__140) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EIf (((v_convExpr cc) dtb__138), ((v_convExpr cc) dtb__139), ((v_convExpr cc) dtb__140), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TInt (dtb__141) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (dtb__141, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TBool (dtb__142) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt ((if dtb__142 then 1 else 0), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TStr (dtb__143) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EStr (dtb__143, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TFloat (dtb__144) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EStr (dtb__144, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TMeta (dtb__145) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TType (dtb__146) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TPi (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TLam (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TApp (dtb__157, dtb__158, dtb__159) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | _ -> failwith "DT: impossible branch"
))
# 372 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convArgs = (fun (mc0 : t_ConvCtx) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (match dtb__160 with
  | { B_dData_dPair.f_Pair_first = dtb__162; B_dData_dPair.f_Pair_second = dtb__163 } -> (if (Core_dTerm.v_rigIsErased dtb__163) then ((v_convArgs mc0) dtb__161) else (B_dData_dList.C_List__x58__x58_ (((v_convExpr mc0) dtb__162), ((v_convArgs mc0) dtb__161))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 377 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convAlts = (fun (mc0 : t_ConvCtx) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match dtb__164 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__166; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__167; Core_dTerm.f_CaseAlt_caseAltBody = dtb__168 } -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = ((v_altPattern dtb__166) dtb__167); Frontend_dAst.f_Alt_altBody = ((v_convExpr mc0) dtb__168); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan) }, ((v_convAlts mc0) dtb__165)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_dictFieldGroupsGo = (fun (mc0 : t_ConvCtx) (mc1 : string) (mc2 : string) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : int) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dPair.f_Pair_first = dtb__171; B_dData_dPair.f_Pair_second = dtb__172 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) mc2) ((mc0).f_ConvCtx_ccTbl).f_ConvTables_ctCtors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__170) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (match ((v_nthAt (dtb__173).Elab_dTypes.f_DtClass_dtClassMethods) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__170) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (match ((v_nthAt (dtb__173).Elab_dTypes.f_DtClass_dtClassFieldTys) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__170) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (let mname = (B_dData_dPair.v_firstOf dtb__174) in (let stripped = ((v_stripLeading dtb__175) dtb__171) in (let g = { f_Group_grName = ((v_dictGroupKey mc1) mname); f_Group_grParams = (B_dData_dPair.v_firstOf stripped); f_Group_grBody = ((v_convExpr mc0) (B_dData_dPair.v_secondOf stripped)); f_Group_grSpan = (mc0).f_ConvCtx_ccSpan } in (B_dData_dList.C_List__x58__x58_ (g, (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__170) (mc4 + 1)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictFieldGroups = (fun (cc : t_ConvCtx) (dictSym : string) (dictCtor : string) (fields : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_dictFieldGroupsGo cc) dictSym) dictCtor) fields) 0))

# 154 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_groupsOfDefGo = (fun (cc : t_ConvCtx) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (Elab_dTypes.v_dtDefName d)) ((cc).f_ConvCtx_ccTbl).f_ConvTables_ctProjNames) then B_dData_dList.C_List_Nil else (let nd_uscrut4 = ((v_dictFieldsOf cc) dtb__176) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let stripped = ((v_stripLeading (Elab_dTypes.v_dtDefType d)) dtb__176) in (B_dData_dList.C_List__x58__x58_ ({ f_Group_grName = (Elab_dTypes.v_dtDefName d); f_Group_grParams = (B_dData_dPair.v_firstOf stripped); f_Group_grBody = ((v_convExpr cc) (B_dData_dPair.v_secondOf stripped)); f_Group_grSpan = (cc).f_ConvCtx_ccSpan }, B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> (match dtb__177 with
  | { B_dData_dPair.f_Pair_first = dtb__178; B_dData_dPair.f_Pair_second = dtb__179 } -> ((((v_dictFieldGroups cc) (Elab_dTypes.v_dtDefName d)) dtb__178) dtb__179)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_groupsOfDef = (fun (tbl : t_ConvTables) (d : Elab_dTypes.t_DtDef) -> (let sp = ((B_dData_dMaybe.v_fromMaybe Base_dSource.v_spanEmpty) (Elab_dTypes.v_dtDefSpan d)) in (let cc = { f_ConvCtx_ccTbl = tbl; f_ConvCtx_ccSpan = sp } in ((v_groupsOfDefGo cc) d))))

# 535 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_peelToCase = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCase (dtb__180, dtb__181) -> (match dtb__181 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__183 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__182))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Term_TLam (dtb__184, dtb__185, dtb__186, dtb__187, dtb__188) -> (v_peelToCase dtb__188)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 540 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_appHeadVar = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TVar (dtb__189, dtb__190, dtb__191) -> (B_dData_dMaybe.C_Maybe_Just (dtb__189))
  | Core_dTerm.C_Term_TApp (dtb__192, dtb__193, dtb__194) -> (v_appHeadVar dtb__192)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 553 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldVarPrefix = "_f"

# 559 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_parseNatGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> (if (if (dtb__195 >= 48) then (dtb__195 <= 57) else false) then (((v_parseNatGo dtb__196) ((mc1 * 10) + (dtb__195 - 48))) (mc2 + 1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_parseNat = (fun (ds : int B_dData_dList.t_List) -> (((v_parseNatGo ds) 0) 0))

# 546 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldIndexOfVar = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_fieldVarPrefix) name) then (v_parseNat ((v_dropGo (String.length v_fieldVarPrefix)) (B_dData_dList.dtp_unpack name))) else B_dData_dMaybe.C_Maybe_Nothing))

# 522 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_projectionShape = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> (match (v_peelToCase dtb__197) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (match (v_appHeadVar (Core_dTerm.v_caseAltBody dtb__198)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match (v_fieldIndexOfVar dtb__199) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Core_dTerm.v_caseAltName dtb__198); B_dData_dPair.f_Pair_second = dtb__200 }))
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

# 515 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_projectionTable = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (let nd_uscrut4 = (v_projectionShape (Elab_dTypes.v_dtDefBody dtb__201)) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionTable dtb__202)
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (match dtb__203 with
  | { B_dData_dPair.f_Pair_first = dtb__204; B_dData_dPair.f_Pair_second = dtb__205 } -> (B_dData_dList.C_List__x58__x58_ ({ f_ProjEntry_peName = (Elab_dTypes.v_dtDefName dtb__201); f_ProjEntry_peCtor = dtb__204; f_ProjEntry_peField = dtb__205 }, (v_projectionTable dtb__202)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 103 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_elabTermInput = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let projs = (v_projectionTable defs) in (let dicts = ((v_dictSymbolsOf classes) defs) in (let shapes = ((B_dData_dList.v_mapMaybe v_defShape) defs) in (let fields = (v_recordFieldTable datas) in (let tbl = { f_ConvTables_ctProjs = (v_tblOfPairs ((B_dData_dList.v_map v_projPair) projs)); f_ConvTables_ctProjNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map v_peNameOf) projs)); f_ConvTables_ctDicts = (v_tblOfPairs dicts); f_ConvTables_ctShapes = (v_tblOfPairs ((B_dData_dList.v_map v_shapePair) shapes)); f_ConvTables_ctClasses = (v_tblOfPairs ((B_dData_dList.v_map v_classPair) classes)); f_ConvTables_ctCtors = (v_tblOfPairs ((B_dData_dList.v_map v_ctorPair) classes)); f_ConvTables_ctFields = (v_tblOfPairs fields) } in (let groups = ((B_dData_dList.v_concatMap (v_groupsOfDef tbl)) defs) in { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_map v_grNameOf) groups); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map v_groupToDecl) groups) })))))))

# 49 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peName = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__206; f_ProjEntry_peCtor = dtb__207; f_ProjEntry_peField = dtb__208 } -> dtb__206
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peCtor = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__209; f_ProjEntry_peCtor = dtb__210; f_ProjEntry_peField = dtb__211 } -> dtb__210
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peField = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__212; f_ProjEntry_peCtor = dtb__213; f_ProjEntry_peField = dtb__214 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dsName = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__215; f_DefShape_dsPrefix = dtb__216; f_DefShape_dsArity = dtb__217 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dsPrefix = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__218; f_DefShape_dsPrefix = dtb__219; f_DefShape_dsArity = dtb__220 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dsArity = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__221; f_DefShape_dsPrefix = dtb__222; f_DefShape_dsArity = dtb__223 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctProjs = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__224; f_ConvTables_ctProjNames = dtb__225; f_ConvTables_ctDicts = dtb__226; f_ConvTables_ctShapes = dtb__227; f_ConvTables_ctClasses = dtb__228; f_ConvTables_ctCtors = dtb__229; f_ConvTables_ctFields = dtb__230 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctProjNames = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__231; f_ConvTables_ctProjNames = dtb__232; f_ConvTables_ctDicts = dtb__233; f_ConvTables_ctShapes = dtb__234; f_ConvTables_ctClasses = dtb__235; f_ConvTables_ctCtors = dtb__236; f_ConvTables_ctFields = dtb__237 } -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctDicts = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__238; f_ConvTables_ctProjNames = dtb__239; f_ConvTables_ctDicts = dtb__240; f_ConvTables_ctShapes = dtb__241; f_ConvTables_ctClasses = dtb__242; f_ConvTables_ctCtors = dtb__243; f_ConvTables_ctFields = dtb__244 } -> dtb__240
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctShapes = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__245; f_ConvTables_ctProjNames = dtb__246; f_ConvTables_ctDicts = dtb__247; f_ConvTables_ctShapes = dtb__248; f_ConvTables_ctClasses = dtb__249; f_ConvTables_ctCtors = dtb__250; f_ConvTables_ctFields = dtb__251 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctClasses = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__252; f_ConvTables_ctProjNames = dtb__253; f_ConvTables_ctDicts = dtb__254; f_ConvTables_ctShapes = dtb__255; f_ConvTables_ctClasses = dtb__256; f_ConvTables_ctCtors = dtb__257; f_ConvTables_ctFields = dtb__258 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctCtors = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__259; f_ConvTables_ctProjNames = dtb__260; f_ConvTables_ctDicts = dtb__261; f_ConvTables_ctShapes = dtb__262; f_ConvTables_ctClasses = dtb__263; f_ConvTables_ctCtors = dtb__264; f_ConvTables_ctFields = dtb__265 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ctFields = (fun (p : t_ConvTables) -> (match p with
  | { f_ConvTables_ctProjs = dtb__266; f_ConvTables_ctProjNames = dtb__267; f_ConvTables_ctDicts = dtb__268; f_ConvTables_ctShapes = dtb__269; f_ConvTables_ctClasses = dtb__270; f_ConvTables_ctCtors = dtb__271; f_ConvTables_ctFields = dtb__272 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccTbl = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccTbl = dtb__273; f_ConvCtx_ccSpan = dtb__274 } -> dtb__273
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccSpan = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccTbl = dtb__275; f_ConvCtx_ccSpan = dtb__276 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grName = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__277; f_Group_grParams = dtb__278; f_Group_grBody = dtb__279; f_Group_grSpan = dtb__280 } -> dtb__277
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grParams = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__281; f_Group_grParams = dtb__282; f_Group_grBody = dtb__283; f_Group_grSpan = dtb__284 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grBody = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__285; f_Group_grParams = dtb__286; f_Group_grBody = dtb__287; f_Group_grSpan = dtb__288 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grSpan = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__289; f_Group_grParams = dtb__290; f_Group_grBody = dtb__291; f_Group_grSpan = dtb__292 } -> dtb__292
  | _ -> failwith "DT: impossible branch"
))
