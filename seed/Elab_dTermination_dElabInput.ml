open Vuna_runtime
type t_ProjEntry = { f_ProjEntry_peName : string; f_ProjEntry_peCtor : string; f_ProjEntry_peField : int }
and t_DefShape = { f_DefShape_dsName : string; f_DefShape_dsPrefix : int; f_DefShape_dsArity : int }
and t_ConvCtx = { f_ConvCtx_ccProjs : t_ProjEntry B_dData_dList.t_List; f_ConvCtx_ccDicts : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ConvCtx_ccShapes : t_DefShape B_dData_dList.t_List; f_ConvCtx_ccClasses : Elab_dTypes.t_DtClass B_dData_dList.t_List; f_ConvCtx_ccFields : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ConvCtx_ccSpan : Base_dSource.t_Span }
and t_Group = { f_Group_grName : string; f_Group_grParams : string B_dData_dList.t_List; f_Group_grBody : Frontend_dAst.t_Expr; f_Group_grSpan : Base_dSource.t_Span }

# 39 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictGroupKey = (fun (dictSym : string) (method_ : string) -> (String.concat "" [dictSym; "#"; method_]))

# 53 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peNameOf = (fun (p : t_ProjEntry) -> (p).f_ProjEntry_peName)

# 87 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grNameOf = (fun (g : t_Group) -> (g).f_Group_grName)

# 101 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_groupToDecl = (fun (g : t_Group) -> (Frontend_dAst.C_Decl_DFun ((g).f_Group_grName, ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Pat_PVar (p, (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))))) (g).f_Group_grParams), (g).f_Group_grBody, (Frontend_dAst.v_detachedNodeRef (g).f_Group_grSpan))))

# 187 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_lookupDictCtor = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((Elab_dMeta.v_dictCtorName (Elab_dTypes.v_dtClassName dtb__0)) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_lookupDictCtor dtb__1) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_lookupCtorClass = v_lookupDictCtor

# 195 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_lookupDictClass = (fun (cc : t_ConvCtx) (sym : string) -> (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dPair.t_Pair) -> ((B_dData_dPair.v_firstOf (Obj.magic p)) = sym))) (cc).f_ConvCtx_ccDicts) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | { B_dData_dPair.f_Pair_first = dtb__4; B_dData_dPair.f_Pair_second = dtb__5 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__5))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 201 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_lookupClassByName = (fun (mc0 : Elab_dTypes.t_DtClass B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (if ((Elab_dTypes.v_dtClassName dtb__6) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__6)) else ((v_lookupClassByName dtb__7) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_lookupProjEntry = (fun (mc0 : string) (mc1 : t_ProjEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if ((dtb__8).f_ProjEntry_peName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__8)) else ((v_lookupProjEntry mc0) dtb__9))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_shapeGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__10, dtb__11, dtb__12, dtb__13, dtb__14) -> (if dtb__11 then (((v_shapeGo dtb__14) (if (Core_dTerm.v_rigIsErased dtb__12) then mc1 else (mc1 + 1))) mc2) else (((v_shapeGo dtb__14) mc1) (if (Core_dTerm.v_rigIsErased dtb__12) then mc2 else (mc2 + 1))))
  | _ -> { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 }
))

# 222 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_shapeOfTy = (fun (ty : Core_dTerm.t_Term) -> (((v_shapeGo ty) 0) 0))

# 213 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_defShape = (fun (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (let counts = (v_shapeOfTy (Elab_dTypes.v_dtDefType d)) in (B_dData_dMaybe.C_Maybe_Just ({ f_DefShape_dsName = (Elab_dTypes.v_dtDefName d); f_DefShape_dsPrefix = (B_dData_dPair.v_firstOf counts); f_DefShape_dsArity = (B_dData_dPair.v_secondOf counts) })))
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_lookupShape = (fun (mc0 : string) (mc1 : t_DefShape B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (if ((dtb__16).f_DefShape_dsName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__16)) else ((v_lookupShape mc0) dtb__17))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 243 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_stripGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__18, dtb__19, dtb__20, dtb__21, dtb__22) -> (match mc1 with
  | Core_dTerm.C_Term_TLam (dtb__23, dtb__24, dtb__25, dtb__26, dtb__27) -> (let isParam = (if (if (B_dData_dBool.v_not dtb__19) then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__20)) else false) then (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__24)) else false) in (let acc2 = (if isParam then ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (dtb__23, B_dData_dList.C_List_Nil))) else mc2) in (((v_stripGo dtb__22) dtb__27) acc2)))
  | _ -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = mc1 }
)
  | _ -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = mc1 }
))

# 240 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_stripLeading = (fun (ty : Core_dTerm.t_Term) (body : Core_dTerm.t_Term) -> (((v_stripGo ty) body) B_dData_dList.C_List_Nil))

# 383 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let[@tail_mod_cons] rec v_convBinders = (fun (mc0 : Core_dTerm.t_Binder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { Core_dTerm.f_Binder_binderName = dtb__30; Core_dTerm.f_Binder_binderRig = dtb__31; Core_dTerm.f_Binder_binderSpan = dtb__32 } -> (if (Core_dTerm.v_rigIsErased dtb__31) then (v_convBinders dtb__29) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar (dtb__30, (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))), (v_convBinders dtb__29))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_altPattern = (fun (mc0 : string) (mc1 : Core_dTerm.t_Binder B_dData_dList.t_List) -> (if (mc0 = "") then (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))) else (Frontend_dAst.C_Pat_PCon (mc0, (v_convBinders mc1), (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty)))))

# 391 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_applyAcc = (fun (mc0 : t_ConvCtx) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> (Frontend_dAst.C_Expr_EApp (mc1, mc2, (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan)))
))

# 395 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_tagApply = (fun (cc : t_ConvCtx) (ctor : string) (vals : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (((v_applyAcc cc) (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (ctor, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) vals)) acc))

# 442 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_nestApp = (fun (mc0 : t_ConvCtx) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (((v_nestApp mc0) (Frontend_dAst.C_Expr_EApp (mc1, (B_dData_dList.C_List__x58__x58_ (dtb__33, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan)))) dtb__34)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldMetaName = (fun (m : Elab_dTypes.t_DtFieldMeta) -> (let n = (m).Elab_dTypes.f_DtFieldMeta_dtFieldName in n))

# 456 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_recordFieldTable = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (match (Elab_dTypes.v_dtDataFields dtb__35) with
  | B_dData_dList.C_List_Nil -> (v_recordFieldTable dtb__36)
  | dtb__37 -> (let names = ((B_dData_dList.v_map v_fieldMetaName) dtb__37) in (let entries = ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName c); B_dData_dPair.f_Pair_second = names })) (Elab_dTypes.v_dtDataCtors dtb__35)) in ((B_dData_dList.v_append entries) (v_recordFieldTable dtb__36))))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_lookupFieldNames = (fun (mc0 : string) (mc1 : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__38 with
  | { B_dData_dPair.f_Pair_first = dtb__40; B_dData_dPair.f_Pair_second = dtb__41 } -> (if (dtb__40 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__41)) else ((v_lookupFieldNames mc0) dtb__39))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 490 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_peelLams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TLam (dtb__42, dtb__43, dtb__44, dtb__45, dtb__46) -> (v_peelLams dtb__46)
  | _ -> mc0
))

# 133 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictFieldsOf = (fun (cc : t_ConvCtx) (body : Core_dTerm.t_Term) -> (match (v_peelLams body) with
  | Core_dTerm.C_Term_TCon (dtb__47, dtb__48) -> (match ((v_lookupDictCtor (cc).f_ConvCtx_ccClasses) dtb__47) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__47; B_dData_dPair.f_Pair_second = dtb__48 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 175 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictSymbolOf = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> (match (v_peelLams dtb__50) with
  | Core_dTerm.C_Term_TCon (dtb__51, dtb__52) -> (match ((v_lookupCtorClass classes) dtb__51) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtClassName dtb__53) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictSymbolsOf = (fun (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dList.v_mapMaybe (v_dictSymbolOf classes)) defs))

# 494 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_nthAt = (fun mc0 (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__54)) else ((v_nthAt dtb__55) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_teleName = (fun (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (i : int) -> (let nd_uscrut2 = ((v_nthAt tele) i) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match dtb__56 with
  | { B_dData_dPair.f_Pair_first = dtb__57; B_dData_dPair.f_Pair_second = dtb__58 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__57))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 467 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldNameAt = (fun (cc : t_ConvCtx) (ctor : string) (i : int) (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((v_lookupFieldNames ctor) (cc).f_ConvCtx_ccFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match ((v_nthAt dtb__59) i) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dMaybe.C_Maybe_Just (dtb__60))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_teleName tele) i)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_teleName tele) i)
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let[@tail_mod_cons] rec v_takeGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__61, ((v_takeGo (mc0 - 1)) dtb__62))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_takeCount = (fun (n : int) xs -> (if (n <= 0) then B_dData_dList.C_List_Nil else ((v_takeGo n) xs)))

# 508 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_dropGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64)) else ((v_dropGo (mc0 - 1)) dtb__64))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else ((v_dropGo n) xs)))

# 426 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_applyNamed = (fun (cc : t_ConvCtx) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((v_lookupShape name) (cc).f_ConvCtx_ccShapes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (let valueArgs = ((v_dropCount (dtb__65).f_DefShape_dsPrefix) args) in (let head = (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))) in (match valueArgs with
  | B_dData_dList.C_List_Nil -> head
  | _ -> (((v_nestApp cc) (Frontend_dAst.C_Expr_EApp (head, ((v_takeCount (dtb__65).f_DefShape_dsArity) valueArgs), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) ((v_dropCount (dtb__65).f_DefShape_dsArity) valueArgs))
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (name, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) args)
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_appGlobal = (fun (cc : t_ConvCtx) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((v_lookupProjEntry name) (cc).f_ConvCtx_ccProjs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (match args with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | Frontend_dAst.C_Expr_EVar (dtb__69, dtb__70) -> (match ((v_lookupDictClass cc) dtb__69) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (match ((v_lookupClassByName (cc).f_ConvCtx_ccClasses) dtb__71) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (let nd_uscrut14 = ((v_nthAt (dtb__72).Elab_dTypes.f_DtClass_dtClassMethods) (dtb__66).f_ProjEntry_peField) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyNamed cc) name) args)
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (match dtb__73 with
  | { B_dData_dPair.f_Pair_first = dtb__74; B_dData_dPair.f_Pair_second = dtb__75 } -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (((v_dictGroupKey dtb__69) dtb__74), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) dtb__68)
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

# 260 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_convExpr = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) -> (match (Core_dTerm.v_natChainValue t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__76) -> (Frontend_dAst.C_Expr_EInt (dtb__76, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_convGo cc) t) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))
# 269 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convGo = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut3 = t in (match nd_uscrut3 with
  | Core_dTerm.C_Term_TRecord (dtb__77, dtb__78) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TFloat (dtb__79) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TIf (dtb__80, dtb__81, dtb__82) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TBool (dtb__83) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TStr (dtb__84) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TInt (dtb__85) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TRecUpd (dtb__86, dtb__87, dtb__88, dtb__89, dtb__90) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TProj (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TCase (dtb__96, dtb__97) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TMk (dtb__98, dtb__99) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TCon (dtb__100, dtb__101) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TApp (dtb__102, dtb__103, dtb__104) -> (match dtb__102 with
  | Core_dTerm.C_Term_TGlobal (dtb__105) -> (if (dtb__105 = Base_dIntrinsics.v_primEraseName) then (((v_convGo cc) dtb__103) acc) else (((v_convGoApp cc) t) acc))
  | _ -> (((v_convGoApp cc) t) acc)
)
  | Core_dTerm.C_Term_TLam (dtb__106, dtb__107, dtb__108, dtb__109, dtb__110) -> (match acc with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (if (Core_dTerm.v_rigIsErased dtb__107) then (((v_convGo cc) dtb__110) (B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112))) else (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__106, (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (dtb__111)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan) }, B_dData_dList.C_List_Nil)), (((v_convGo cc) dtb__110) dtb__112), false, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))))
  | B_dData_dList.C_List_Nil -> (if (Core_dTerm.v_rigIsErased dtb__107) then (((v_convGo cc) dtb__110) B_dData_dList.C_List_Nil) else (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__106; B_dData_dPair.f_Pair_second = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), (((v_convGo cc) dtb__110) B_dData_dList.C_List_Nil), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TPi (dtb__113, dtb__114, dtb__115, dtb__116, dtb__117) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TType (dtb__118) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TGlobal (dtb__119) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TMeta (dtb__120) -> (((v_convLeaf cc) t) acc)
  | Core_dTerm.C_Term_TVar (dtb__121, dtb__122, dtb__123) -> (((v_convLeaf cc) t) acc)
  | _ -> failwith "DT: impossible branch"
)))
# 313 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convGoApp = (fun (mc0 : t_ConvCtx) (mc1 : Core_dTerm.t_Term) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TApp (dtb__124, dtb__125, dtb__126) -> (match dtb__126 with
  | Core_dTerm.C_Rig_Rig0 -> (((v_convGo mc0) dtb__124) mc2)
  | _ -> (((v_convGo mc0) dtb__124) (B_dData_dList.C_List__x58__x58_ (((v_convExpr mc0) dtb__125), mc2)))
)
  | _ -> (((v_convLeaf mc0) mc1) mc2)
))
# 320 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convLeaf = (fun (cc : t_ConvCtx) (t : Core_dTerm.t_Term) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut3 = t in (match nd_uscrut3 with
  | Core_dTerm.C_Term_TRecord (dtb__127, dtb__128) -> ((((v_tagApply cc) dtb__127) ((v_convArgs cc) dtb__128)) acc)
  | Core_dTerm.C_Term_TFloat (dtb__129) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EStr (dtb__129, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TIf (dtb__130, dtb__131, dtb__132) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EIf (((v_convExpr cc) dtb__130), ((v_convExpr cc) dtb__131), ((v_convExpr cc) dtb__132), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TBool (dtb__133) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt ((if dtb__133 then 1 else 0), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TStr (dtb__134) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EStr (dtb__134, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TInt (dtb__135) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (dtb__135, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TRecUpd (dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> (((v_applyAcc cc) ((v_convExpr cc) dtb__136)) acc)
  | Core_dTerm.C_Term_TProj (dtb__141, dtb__142, dtb__143, dtb__144, dtb__145) -> (match ((((v_fieldNameAt cc) dtb__142) dtb__145) dtb__143) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EField (((v_convExpr cc) dtb__141), dtb__146, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_applyAcc cc) ((v_convExpr cc) dtb__141)) acc)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TCase (dtb__147, dtb__148) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_ECase (((v_convExpr cc) dtb__147), ((v_convAlts cc) dtb__148), (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TMk (dtb__149, dtb__150) -> ((((v_tagApply cc) dtb__149) ((v_convArgs cc) dtb__150)) acc)
  | Core_dTerm.C_Term_TCon (dtb__151, dtb__152) -> ((((v_tagApply cc) dtb__151) ((v_convArgs cc) dtb__152)) acc)
  | Core_dTerm.C_Term_TApp (dtb__153, dtb__154, dtb__155) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TLam (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TPi (dtb__161, dtb__162, dtb__163, dtb__164, dtb__165) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TType (dtb__166) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TGlobal (dtb__167) -> (((v_appGlobal cc) dtb__167) acc)
  | Core_dTerm.C_Term_TMeta (dtb__168) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | Core_dTerm.C_Term_TVar (dtb__169, dtb__170, dtb__171) -> (((v_applyAcc cc) (Frontend_dAst.C_Expr_EVar (dtb__169, (Frontend_dAst.v_detachedNodeRef (cc).f_ConvCtx_ccSpan)))) acc)
  | _ -> failwith "DT: impossible branch"
)))
# 367 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convArgs = (fun (mc0 : t_ConvCtx) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (match dtb__172 with
  | { B_dData_dPair.f_Pair_first = dtb__174; B_dData_dPair.f_Pair_second = dtb__175 } -> (if (Core_dTerm.v_rigIsErased dtb__175) then ((v_convArgs mc0) dtb__173) else (B_dData_dList.C_List__x58__x58_ (((v_convExpr mc0) dtb__174), ((v_convArgs mc0) dtb__173))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 372 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
and v_convAlts = (fun (mc0 : t_ConvCtx) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (match dtb__176 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__178; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__179; Core_dTerm.f_CaseAlt_caseAltBody = dtb__180 } -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = ((v_altPattern dtb__178) dtb__179); Frontend_dAst.f_Alt_altBody = ((v_convExpr mc0) dtb__180); Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef (mc0).f_ConvCtx_ccSpan) }, ((v_convAlts mc0) dtb__177)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_dictFieldGroupsGo = (fun (mc0 : t_ConvCtx) (mc1 : string) (mc2 : string) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : int) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (match dtb__181 with
  | { B_dData_dPair.f_Pair_first = dtb__183; B_dData_dPair.f_Pair_second = dtb__184 } -> (match ((v_lookupCtorClass (mc0).f_ConvCtx_ccClasses) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__182) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (match ((v_nthAt (dtb__185).Elab_dTypes.f_DtClass_dtClassMethods) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__182) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (match ((v_nthAt (dtb__185).Elab_dTypes.f_DtClass_dtClassFieldTys) mc4) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__182) (mc4 + 1))
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> (let mname = (B_dData_dPair.v_firstOf dtb__186) in (let stripped = ((v_stripLeading dtb__187) dtb__183) in (let g = { f_Group_grName = ((v_dictGroupKey mc1) mname); f_Group_grParams = (B_dData_dPair.v_firstOf stripped); f_Group_grBody = ((v_convExpr mc0) (B_dData_dPair.v_secondOf stripped)); f_Group_grSpan = (mc0).f_ConvCtx_ccSpan } in (B_dData_dList.C_List__x58__x58_ (g, (((((v_dictFieldGroupsGo mc0) mc1) mc2) dtb__182) (mc4 + 1)))))))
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

# 142 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dictFieldGroups = (fun (cc : t_ConvCtx) (dictSym : string) (dictCtor : string) (fields : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_dictFieldGroupsGo cc) dictSym) dictCtor) fields) 0))

# 116 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_groupsOfDefGo = (fun (cc : t_ConvCtx) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (if ((B_dData_dList.v_memName (Elab_dTypes.v_dtDefName d)) ((B_dData_dList.v_map v_peNameOf) (cc).f_ConvCtx_ccProjs)) then B_dData_dList.C_List_Nil else (let nd_uscrut4 = ((v_dictFieldsOf cc) dtb__188) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let stripped = ((v_stripLeading (Elab_dTypes.v_dtDefType d)) dtb__188) in (B_dData_dList.C_List__x58__x58_ ({ f_Group_grName = (Elab_dTypes.v_dtDefName d); f_Group_grParams = (B_dData_dPair.v_firstOf stripped); f_Group_grBody = ((v_convExpr cc) (B_dData_dPair.v_secondOf stripped)); f_Group_grSpan = (cc).f_ConvCtx_ccSpan }, B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (match dtb__189 with
  | { B_dData_dPair.f_Pair_first = dtb__190; B_dData_dPair.f_Pair_second = dtb__191 } -> ((((v_dictFieldGroups cc) (Elab_dTypes.v_dtDefName d)) dtb__190) dtb__191)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_groupsOfDef = (fun (projs : t_ProjEntry B_dData_dList.t_List) (dicts : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (shapes : t_DefShape B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (fields : (string, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (let sp = ((B_dData_dMaybe.v_fromMaybe Base_dSource.v_spanEmpty) (Elab_dTypes.v_dtDefSpan d)) in (let cc = { f_ConvCtx_ccProjs = projs; f_ConvCtx_ccDicts = dicts; f_ConvCtx_ccShapes = shapes; f_ConvCtx_ccClasses = classes; f_ConvCtx_ccFields = fields; f_ConvCtx_ccSpan = sp } in ((v_groupsOfDefGo cc) d))))

# 535 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_peelToCase = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCase (dtb__192, dtb__193) -> (match dtb__193 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__195 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__194))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Term_TLam (dtb__196, dtb__197, dtb__198, dtb__199, dtb__200) -> (v_peelToCase dtb__200)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 540 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_appHeadVar = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TVar (dtb__201, dtb__202, dtb__203) -> (B_dData_dMaybe.C_Maybe_Just (dtb__201))
  | Core_dTerm.C_Term_TApp (dtb__204, dtb__205, dtb__206) -> (v_appHeadVar dtb__204)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 553 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldVarPrefix = "_f"

# 559 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let rec v_parseNatGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__207, dtb__208) -> (if (if (dtb__207 >= 48) then (dtb__207 <= 57) else false) then (((v_parseNatGo dtb__208) ((mc1 * 10) + (dtb__207 - 48))) (mc2 + 1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_parseNat = (fun (ds : int B_dData_dList.t_List) -> (((v_parseNatGo ds) 0) 0))

# 546 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_fieldIndexOfVar = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_fieldVarPrefix) name) then (v_parseNat ((v_dropGo (String.length v_fieldVarPrefix)) (B_dData_dList.dtp_unpack name))) else B_dData_dMaybe.C_Maybe_Nothing))

# 522 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_projectionShape = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (match (v_peelToCase dtb__209) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (match (v_appHeadVar (Core_dTerm.v_caseAltBody dtb__210)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (match (v_fieldIndexOfVar dtb__211) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Core_dTerm.v_caseAltName dtb__210); B_dData_dPair.f_Pair_second = dtb__212 }))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__213, dtb__214) -> (let nd_uscrut4 = (v_projectionShape (Elab_dTypes.v_dtDefBody dtb__213)) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionTable dtb__214)
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (match dtb__215 with
  | { B_dData_dPair.f_Pair_first = dtb__216; B_dData_dPair.f_Pair_second = dtb__217 } -> (B_dData_dList.C_List__x58__x58_ ({ f_ProjEntry_peName = (Elab_dTypes.v_dtDefName dtb__213); f_ProjEntry_peCtor = dtb__216; f_ProjEntry_peField = dtb__217 }, (v_projectionTable dtb__214)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_elabTermInput = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (classes : Elab_dTypes.t_DtClass B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let projs = (v_projectionTable defs) in (let dicts = ((v_dictSymbolsOf classes) defs) in (let shapes = ((B_dData_dList.v_mapMaybe v_defShape) defs) in (let fields = (v_recordFieldTable datas) in (let groups = ((B_dData_dList.v_concatMap (((((v_groupsOfDef projs) dicts) shapes) classes) fields)) defs) in { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_map v_grNameOf) groups); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map v_groupToDecl) groups) }))))))

# 48 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peName = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__218; f_ProjEntry_peCtor = dtb__219; f_ProjEntry_peField = dtb__220 } -> dtb__218
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peCtor = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__221; f_ProjEntry_peCtor = dtb__222; f_ProjEntry_peField = dtb__223 } -> dtb__222
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_peField = (fun (p : t_ProjEntry) -> (match p with
  | { f_ProjEntry_peName = dtb__224; f_ProjEntry_peCtor = dtb__225; f_ProjEntry_peField = dtb__226 } -> dtb__226
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dsName = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__227; f_DefShape_dsPrefix = dtb__228; f_DefShape_dsArity = dtb__229 } -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dsPrefix = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__230; f_DefShape_dsPrefix = dtb__231; f_DefShape_dsArity = dtb__232 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_dsArity = (fun (p : t_DefShape) -> (match p with
  | { f_DefShape_dsName = dtb__233; f_DefShape_dsPrefix = dtb__234; f_DefShape_dsArity = dtb__235 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccProjs = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccProjs = dtb__236; f_ConvCtx_ccDicts = dtb__237; f_ConvCtx_ccShapes = dtb__238; f_ConvCtx_ccClasses = dtb__239; f_ConvCtx_ccFields = dtb__240; f_ConvCtx_ccSpan = dtb__241 } -> dtb__236
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccDicts = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccProjs = dtb__242; f_ConvCtx_ccDicts = dtb__243; f_ConvCtx_ccShapes = dtb__244; f_ConvCtx_ccClasses = dtb__245; f_ConvCtx_ccFields = dtb__246; f_ConvCtx_ccSpan = dtb__247 } -> dtb__243
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccShapes = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccProjs = dtb__248; f_ConvCtx_ccDicts = dtb__249; f_ConvCtx_ccShapes = dtb__250; f_ConvCtx_ccClasses = dtb__251; f_ConvCtx_ccFields = dtb__252; f_ConvCtx_ccSpan = dtb__253 } -> dtb__250
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccClasses = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccProjs = dtb__254; f_ConvCtx_ccDicts = dtb__255; f_ConvCtx_ccShapes = dtb__256; f_ConvCtx_ccClasses = dtb__257; f_ConvCtx_ccFields = dtb__258; f_ConvCtx_ccSpan = dtb__259 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccFields = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccProjs = dtb__260; f_ConvCtx_ccDicts = dtb__261; f_ConvCtx_ccShapes = dtb__262; f_ConvCtx_ccClasses = dtb__263; f_ConvCtx_ccFields = dtb__264; f_ConvCtx_ccSpan = dtb__265 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_ccSpan = (fun (p : t_ConvCtx) -> (match p with
  | { f_ConvCtx_ccProjs = dtb__266; f_ConvCtx_ccDicts = dtb__267; f_ConvCtx_ccShapes = dtb__268; f_ConvCtx_ccClasses = dtb__269; f_ConvCtx_ccFields = dtb__270; f_ConvCtx_ccSpan = dtb__271 } -> dtb__271
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grName = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__272; f_Group_grParams = dtb__273; f_Group_grBody = dtb__274; f_Group_grSpan = dtb__275 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grParams = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__276; f_Group_grParams = dtb__277; f_Group_grBody = dtb__278; f_Group_grSpan = dtb__279 } -> dtb__277
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grBody = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__280; f_Group_grParams = dtb__281; f_Group_grBody = dtb__282; f_Group_grSpan = dtb__283 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Termination/ElabInput.vuna"
let v_grSpan = (fun (p : t_Group) -> (match p with
  | { f_Group_grName = dtb__284; f_Group_grParams = dtb__285; f_Group_grBody = dtb__286; f_Group_grSpan = dtb__287 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))
