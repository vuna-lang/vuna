open Vuna_runtime
type t_GiveUp = C_GiveUp_NoGiveUp | C_GiveUp_GaveUp of (string)
and t_Forwarder = { f_Forwarder_fwdCallee : string; f_Forwarder_fwdArity : int; f_Forwarder_fwdParams : string B_dData_dList.t_List; f_Forwarder_fwdCbParam : int; f_Forwarder_fwdChain : string; f_Forwarder_fwdArgs : Frontend_dAst.t_Expr B_dData_dList.t_List }
and t_HofSpec = { f_HofSpec_hofLambdaArity : int; f_HofSpec_hofElemParam : int; f_HofSpec_hofListArg : int }
and t_HofCall = { f_HofCall_hofElemBinder : string; f_HofCall_hofListExpr : Frontend_dAst.t_Expr; f_HofCall_hofSideArgs : Frontend_dAst.t_Expr B_dData_dList.t_List; f_HofCall_hofBody : Frontend_dAst.t_Expr }

# 13 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 16 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> false
  | _ -> true
))

# 20 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_allEqTo = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc0 = dtb__0) then ((v_allEqTo mc0) dtb__1) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_allSame = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> ((v_allEqTo dtb__2) dtb__3)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 29 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_dedup = (fun (names : string B_dData_dList.t_List) -> (B_dData_dList.v_nubNames names))

# 32 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_joinComma = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__5 with
  | B_dData_dList.C_List_Nil -> dtb__4
  | _ -> (String.concat "" [dtb__4; ", "; (v_joinComma dtb__5)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isGaveUp = (fun (mc0 : t_GiveUp) -> (match mc0 with
  | C_GiveUp_GaveUp (dtb__6) -> true
  | C_GiveUp_NoGiveUp -> false
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_gaveUpDetail = (fun (mc0 : t_GiveUp) -> (match mc0 with
  | C_GiveUp_GaveUp (dtb__7) -> dtb__7
  | C_GiveUp_NoGiveUp -> ""
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_mergeGiveUp = (fun (mc0 : t_GiveUp) (mc1 : t_GiveUp) -> (match mc0 with
  | C_GiveUp_NoGiveUp -> mc1
  | _ -> mc0
))

# 57 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posHas = (fun (mc0 : string) (mc1 : int) (mc2 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (match dtb__8 with
  | { B_dData_dPair.f_Pair_first = dtb__10; B_dData_dPair.f_Pair_second = dtb__11 } -> (if (mc0 = dtb__10) then (if (mc1 = dtb__11) then true else (((v_posHas mc0) mc1) dtb__9)) else (((v_posHas mc0) mc1) dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posTblOfGo = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__12 with
  | { B_dData_dPair.f_Pair_first = dtb__14; B_dData_dPair.f_Pair_second = dtb__15 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__14) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> ((v_posTblOfGo dtb__13) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__14) (B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16))) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_posTblOfGo dtb__13) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__14) (B_dData_dList.C_List__x58__x58_ (dtb__15, B_dData_dList.C_List_Nil))) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posTblOf = (fun (xs : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((v_posTblOfGo xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 80 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (mc0 = dtb__17) then true else ((v_memInt mc0) dtb__18))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posHasTbl = (fun (f : string) (i : int) (tbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) f) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> ((v_memInt i) dtb__19)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posAdd = (fun (f : string) (i : int) (facts : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (((v_posHas f) i) facts) then facts else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = f; B_dData_dPair.f_Pair_second = i }, facts))))

# 87 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posSubset = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | { B_dData_dPair.f_Pair_first = dtb__22; B_dData_dPair.f_Pair_second = dtb__23 } -> (if (((v_posHas dtb__22) dtb__23) mc1) then ((v_posSubset dtb__21) mc1) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posSetEq = (fun (a : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (b : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if ((B_dData_dList.v_length a) = (B_dData_dList.v_length b)) then ((v_posSubset a) b) else false))

# 94 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_posFilter = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (match dtb__24 with
  | { B_dData_dPair.f_Pair_first = dtb__26; B_dData_dPair.f_Pair_second = dtb__27 } -> (if (((v_posHas dtb__26) dtb__27) mc1) then ((v_posFilter dtb__25) mc1) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__26; B_dData_dPair.f_Pair_second = dtb__27 }, ((v_posFilter dtb__25) mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posUnion = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = dtb__31 } -> ((v_posUnion dtb__29) (((v_posAdd dtb__30) dtb__31) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_posFilterTbl = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__32 with
  | { B_dData_dPair.f_Pair_first = dtb__34; B_dData_dPair.f_Pair_second = dtb__35 } -> (if (((v_posHasTbl dtb__34) dtb__35) mc1) then ((v_posFilterTbl dtb__33) mc1) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__34; B_dData_dPair.f_Pair_second = dtb__35 }, ((v_posFilterTbl dtb__33) mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posUnionTbl = (fun (facts : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (fresh : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_append fresh) ((v_posFilterTbl facts) (v_posTblOf fresh))))

# 124 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (if ((v_memInt dtb__36) dtb__37) then (v_dedupInts dtb__37) else (B_dData_dList.C_List__x58__x58_ (dtb__36, (v_dedupInts dtb__37))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posEntryPairs = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__38; B_dData_dPair.f_Pair_second = dtb__39 } -> ((B_dData_dList.v_map (fun (i : int) -> { B_dData_dPair.f_Pair_first = dtb__38; B_dData_dPair.f_Pair_second = (Obj.magic i) })) (v_dedupInts dtb__39))
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posTblPairs = (fun (tbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> ((B_dData_dList.v_concatMap v_posEntryPairs) (B_dContainer_dHashMap.v_toList tbl)))

# 115 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posNormalize = (fun (xs : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_posTblPairs (v_posTblOf xs)))

# 128 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_funDeclsOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (let nd_uscrut4 = dtb__40 in (match nd_uscrut4 with
  | Frontend_dAst.C_Decl_DInstance (dtb__42, dtb__43, dtb__44, dtb__45) -> ((B_dData_dList.v_append (v_funDeclsOf dtb__44)) (v_funDeclsOf dtb__41))
  | Frontend_dAst.C_Decl_DTrait (dtb__46, dtb__47, dtb__48, dtb__49, dtb__50) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DRecord (dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56, dtb__57) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DFun (dtb__58, dtb__59, dtb__60, dtb__61) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__58; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__59; B_dData_dPair.f_Pair_second = dtb__60 } }, (v_funDeclsOf dtb__41)))
  | Frontend_dAst.C_Decl_DSig (dtb__62, dtb__63, dtb__64, dtb__65) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DExtern (dtb__66, dtb__67, dtb__68, dtb__69) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DAxiom (dtb__70, dtb__71, dtb__72) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DData (dtb__73, dtb__74, dtb__75, dtb__76, dtb__77, dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> (v_funDeclsOf dtb__41)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lookupGroup = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__83 with
  | { B_dData_dPair.f_Pair_first = dtb__85; B_dData_dPair.f_Pair_second = dtb__86 } -> (if (dtb__85 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__86)) else ((v_lookupGroup mc0) dtb__84))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_replaceGroup = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dPair.f_Pair_first = dtb__89; B_dData_dPair.f_Pair_second = dtb__90 } -> (if (dtb__89 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__89; B_dData_dPair.f_Pair_second = mc1 }, dtb__88)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__89; B_dData_dPair.f_Pair_second = dtb__90 }, (((v_replaceGroup mc0) mc1) dtb__88))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_groupDefsGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) (mc2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dPair.f_Pair_first = dtb__93; B_dData_dPair.f_Pair_second = dtb__94 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__93) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__93) (B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95))) mc0)) mc1) dtb__92)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__93) (B_dData_dList.C_List__x58__x58_ (dtb__94, B_dData_dList.C_List_Nil))) mc0)) (B_dData_dList.C_List__x58__x58_ (dtb__93, mc1))) dtb__92)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_groupDefs = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let stepped = (((v_groupDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) (v_funDeclsOf decls)) in (let tbl = (B_dData_dPair.v_firstOf stepped) in (let order = (B_dData_dPair.v_secondOf stepped) in ((B_dData_dList.v_map (fun (n : string) -> (let cls2 = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (B_dData_dList.v_reverse dtb__96)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = cls2 }))) (B_dData_dList.v_reverse order))))))

# 178 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_defNames = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map B_dData_dPair.v_firstOf) defs))

# 205 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_pvarParamsOf = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | Frontend_dAst.C_Pat_PVar (dtb__99, dtb__100) -> (B_dData_dList.C_List__x58__x58_ (dtb__99, (v_pvarParamsOf dtb__98)))
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_paramPositionOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (if (mc0 = dtb__101) then (B_dData_dMaybe.C_Maybe_Just (0)) else (match ((v_paramPositionOf mc0) dtb__102) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__103 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_spineOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__104, dtb__105, dtb__106) -> (let inner = (v_spineOf dtb__104) in { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf inner); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf inner)) dtb__105) })
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 232 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fwdTmplOk = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__107, dtb__108, dtb__109) -> (if (v_fwdTmplOk dtb__107) then (v_fwdTmplsOk dtb__108) else false)
  | Frontend_dAst.C_Expr_EField (dtb__110, dtb__111, dtb__112) -> (v_fwdTmplOk dtb__110)
  | Frontend_dAst.C_Expr_EFloat (dtb__113, dtb__114) -> true
  | Frontend_dAst.C_Expr_EStr (dtb__115, dtb__116) -> true
  | Frontend_dAst.C_Expr_EInt (dtb__117, dtb__118) -> true
  | Frontend_dAst.C_Expr_EVar (dtb__119, dtb__120) -> true
  | _ -> false
))
# 241 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdTmplsOk = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (if (v_fwdTmplOk dtb__121) then (v_fwdTmplsOk dtb__122) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_mentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EField (dtb__123, dtb__124, dtb__125) -> ((v_mentionsName mc0) dtb__123)
  | Frontend_dAst.C_Expr_EApp (dtb__126, dtb__127, dtb__128) -> (if ((v_mentionsName mc0) dtb__126) then true else ((v_anyMentionsName mc0) dtb__127))
  | Frontend_dAst.C_Expr_EVar (dtb__129, dtb__130) -> (mc0 = dtb__129)
  | _ -> false
))
# 251 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_anyMentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (if ((v_mentionsName mc0) dtb__131) then true else ((v_anyMentionsName mc0) dtb__132))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameFwdVar = (fun (pa : string B_dData_dList.t_List) (n : string) (pb : string B_dData_dList.t_List) (m : string) -> (match ((v_paramPositionOf n) pa) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (dtb__133 = dtb__134)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> (n = m)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sameFwdArg = (fun (fuel : int) (pa : string B_dData_dList.t_List) (a : Frontend_dAst.t_Expr) (pb : string B_dData_dList.t_List) (b : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (let nd_uscrut5 = { B_dData_dPair.f_Pair_first = a; B_dData_dPair.f_Pair_second = b } in (match nd_uscrut5 with
  | { B_dData_dPair.f_Pair_first = dtb__136; B_dData_dPair.f_Pair_second = dtb__137 } -> (match dtb__136 with
  | Frontend_dAst.C_Expr_EApp (dtb__138, dtb__139, dtb__140) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EApp (dtb__141, dtb__142, dtb__143) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__138) pb) dtb__141) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__139) pb) dtb__142) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EField (dtb__144, dtb__145, dtb__146) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EField (dtb__147, dtb__148, dtb__149) -> (if (dtb__145 = dtb__148) then (((((v_sameFwdArg (fuel - 1)) pa) dtb__144) pb) dtb__147) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EFloat (dtb__150, dtb__151) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EFloat (dtb__152, dtb__153) -> (dtb__150 = dtb__152)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EStr (dtb__154, dtb__155) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EStr (dtb__156, dtb__157) -> (dtb__154 = dtb__156)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EInt (dtb__158, dtb__159) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EInt (dtb__160, dtb__161) -> (dtb__158 = dtb__160)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__162, dtb__163) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EVar (dtb__164, dtb__165) -> ((((v_sameFwdVar pa) dtb__162) pb) dtb__164)
  | _ -> false
)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))))
# 316 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_sameFwdArgs = (fun (fuel : int) (pa : string B_dData_dList.t_List) (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) (pb : string B_dData_dList.t_List) (ys : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> (match ys with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match ys with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__166) pb) dtb__168) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__167) pb) dtb__169) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 392 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lookupForwarder = (fun (mc0 : string) (mc1 : t_Forwarder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (if ((dtb__170).f_Forwarder_fwdCallee = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__170)) else ((v_lookupForwarder mc0) dtb__171))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfHit = (fun (fwds : t_Forwarder B_dData_dList.t_List) (name : string) (params : string B_dData_dList.t_List) (h : string) (cargs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((v_paramPositionOf h) params) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = dtb__172; f_Forwarder_fwdChain = ""; f_Forwarder_fwdArgs = cargs }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_lookupForwarder h) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (if ((B_dData_dList.v_length cargs) <= (dtb__173).f_Forwarder_fwdArity) then (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = (-1); f_Forwarder_fwdChain = h; f_Forwarder_fwdArgs = cargs })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfCall = (fun (fwds : t_Forwarder B_dData_dList.t_List) (name : string) (params : string B_dData_dList.t_List) (h : string) (cargs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (if (v_fwdTmplsOk cargs) then (v_notEmpty cargs) else false) then (if ((v_anyMentionsName name) cargs) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_forwarderOfHit fwds) name) params) h) cargs)) else B_dData_dMaybe.C_Maybe_Nothing))

# 255 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfClause = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (match mc2 with
  | { B_dData_dPair.f_Pair_first = dtb__174; B_dData_dPair.f_Pair_second = dtb__175 } -> (let params = (v_pvarParamsOf dtb__174) in (if (if ((B_dData_dList.v_length params) = (B_dData_dList.v_length dtb__174)) then (v_notEmpty params) else false) then (let nd_uscrut8 = (v_spineOf dtb__175) in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__176; B_dData_dPair.f_Pair_second = dtb__177 } -> (match dtb__176 with
  | Frontend_dAst.C_Expr_EVar (dtb__178, dtb__179) -> (((((v_forwarderOfCall mc0) mc1) params) dtb__178) dtb__177)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_takeArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__180, ((v_takeArgs (mc0 - 1)) dtb__181))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_dropArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183)) else ((v_dropArgs (mc0 - 1)) dtb__183))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sumF = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__184, dtb__185) -> (dtb__184 + (v_sumF dtb__185))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_templWeight = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EField (dtb__186, dtb__187, dtb__188) -> (1 + (v_templWeight dtb__186))
  | Frontend_dAst.C_Expr_EApp (dtb__189, dtb__190, dtb__191) -> ((1 + (v_templWeight dtb__189)) + (v_sumF ((B_dData_dList.v_map v_templWeight) dtb__190)))
  | _ -> 1
))

# 336 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_templsWeight = (fun (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (v_sumF ((B_dData_dList.v_map v_templWeight) xs)))

# 339 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameForwarder = (fun (a : t_Forwarder) (b : t_Forwarder) -> (if (if (if ((a).f_Forwarder_fwdArity = (b).f_Forwarder_fwdArity) then ((a).f_Forwarder_fwdCbParam = (b).f_Forwarder_fwdCbParam) else false) then ((a).f_Forwarder_fwdChain = (b).f_Forwarder_fwdChain) else false) then (((((v_sameFwdArgs ((2 + (v_templsWeight (a).f_Forwarder_fwdArgs)) + (v_templsWeight (b).f_Forwarder_fwdArgs))) (a).f_Forwarder_fwdParams) (a).f_Forwarder_fwdArgs) (b).f_Forwarder_fwdParams) (b).f_Forwarder_fwdArgs) else false))

# 354 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_matchForwarders = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : t_Forwarder) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> (match (((v_forwarderOfClause mc0) (mc1).f_Forwarder_fwdCallee) dtb__192) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (if ((v_sameForwarder mc1) dtb__194) then (((v_matchForwarders mc0) mc1) dtb__193) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfGroup = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc1 with
  | { B_dData_dPair.f_Pair_first = dtb__195; B_dData_dPair.f_Pair_second = dtb__196 } -> (match dtb__196 with
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (match (((v_forwarderOfClause mc0) dtb__195) dtb__197) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (if (((v_matchForwarders mc0) dtb__199) dtb__198) then (B_dData_dMaybe.C_Maybe_Just (dtb__199)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_forwardersScan = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : t_Forwarder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (match ((v_forwarderOfGroup mc1) dtb__200) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> (((v_forwardersScan dtb__201) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__202, mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_forwardersScan dtb__201) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_forwardersFix = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) -> (if (fuel <= 0) then fwds else (let fwds2 = (((v_forwardersScan defs) fwds) B_dData_dList.C_List_Nil) in (if ((B_dData_dList.v_length fwds2) = (B_dData_dList.v_length fwds)) then fwds2 else (((v_forwardersFix defs) (fuel - 1)) fwds2)))))

# 386 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwardersOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let defs = (v_groupDefs decls) in (((v_forwardersFix defs) (B_dData_dList.v_length defs)) B_dData_dList.C_List_Nil)))

# 594 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_declFuel = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__203, dtb__204, dtb__205, dtb__206) -> (64 + (v_sumF ((B_dData_dList.v_map v_declFuel) dtb__205)))
  | Frontend_dAst.C_Decl_DFun (dtb__207, dtb__208, dtb__209, dtb__210) -> ((Frontend_dAstQuery.v_exprBudget 64) dtb__209)
  | _ -> 0
))

# 630 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_clausesOfDef = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dPair.f_Pair_first = dtb__213; B_dData_dPair.f_Pair_second = dtb__214 } -> (if (dtb__213 = mc0) then dtb__214 else ((v_clausesOfDef mc0) dtb__212))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_clausesOfDefTbl = (fun (name : string) (tbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> dtb__215
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 641 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_defArity = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> ((v_maxInt (B_dData_dList.v_length (B_dData_dPair.v_firstOf dtb__216))) (v_defArity dtb__217))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_maxArityOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__218, dtb__219) -> ((v_maxInt (v_defArity ((v_clausesOfDefTbl dtb__218) mc1))) ((v_maxArityOf dtb__219) mc1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_ctorNameOf = (fun (mc0 : Frontend_dAst.t_Ctor) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__220; Frontend_dAst.f_Ctor_ctorType = dtb__221; Frontend_dAst.f_Ctor_ctorArity = dtb__222; Frontend_dAst.f_Ctor_ctorRef = dtb__223 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_ctorNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (let nd_uscrut4 = dtb__224 in (match nd_uscrut4 with
  | Frontend_dAst.C_Decl_DInstance (dtb__226, dtb__227, dtb__228, dtb__229) -> (v_ctorNamesOf dtb__225)
  | Frontend_dAst.C_Decl_DTrait (dtb__230, dtb__231, dtb__232, dtb__233, dtb__234) -> (v_ctorNamesOf dtb__225)
  | Frontend_dAst.C_Decl_DRecord (dtb__235, dtb__236, dtb__237, dtb__238, dtb__239, dtb__240, dtb__241) -> (B_dData_dList.C_List__x58__x58_ (dtb__235, (v_ctorNamesOf dtb__225)))
  | Frontend_dAst.C_Decl_DFun (dtb__242, dtb__243, dtb__244, dtb__245) -> (v_ctorNamesOf dtb__225)
  | Frontend_dAst.C_Decl_DSig (dtb__246, dtb__247, dtb__248, dtb__249) -> (v_ctorNamesOf dtb__225)
  | Frontend_dAst.C_Decl_DExtern (dtb__250, dtb__251, dtb__252, dtb__253) -> (v_ctorNamesOf dtb__225)
  | Frontend_dAst.C_Decl_DAxiom (dtb__254, dtb__255, dtb__256) -> (v_ctorNamesOf dtb__225)
  | Frontend_dAst.C_Decl_DData (dtb__257, dtb__258, dtb__259, dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266) -> ((B_dData_dList.v_append ((B_dData_dList.v_map v_ctorNameOf) dtb__260)) (v_ctorNamesOf dtb__225))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_patSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__267, dtb__268, dtb__269) -> (((((v_fieldsSizeStrict dtb__268) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PCon (dtb__270, dtb__271, dtb__272) -> (((((v_patsSizeStrict dtb__271) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PWild (dtb__273) -> mc3
  | Frontend_dAst.C_Pat_PVar (dtb__274, dtb__275) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__274; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_length mc2); B_dData_dPair.f_Pair_second = mc2 } } }, mc3))
  | Frontend_dAst.C_Pat_PAs (dtb__276, dtb__277, dtb__278) -> ((((v_patSizeStrict dtb__277) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__276; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_length mc2); B_dData_dPair.f_Pair_second = mc2 } } }, mc3)))
  | _ -> mc3
))
# 678 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_patsSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : int) (mc4 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280) -> (((((v_patsSizeStrict dtb__280) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__279) mc1) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 683 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fieldsSizeStrict = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : int) (mc4 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (match dtb__281 with
  | { B_dData_dPair.f_Pair_first = dtb__283; B_dData_dPair.f_Pair_second = dtb__284 } -> (((((v_fieldsSizeStrict dtb__282) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__284) mc1) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_strSizeEntriesGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__285, dtb__286) -> ((B_dData_dList.v_append ((((v_patSizeStrict dtb__285) mc1) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil)) ((v_strSizeEntriesGo dtb__286) (mc1 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 688 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_strSizeEntries = (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((v_strSizeEntriesGo pats) 0))

# 744 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sizeOfVarStrict = (fun (mc0 : string) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (match dtb__287 with
  | { B_dData_dPair.f_Pair_first = dtb__289; B_dData_dPair.f_Pair_second = dtb__290 } -> (if (dtb__289 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__290)) else ((v_sizeOfVarStrict mc0) dtb__288))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_cmpOpOf = (fun (mc0 : string) -> (if (mc0 = "bi_le_int") then "le" else (if (mc0 = "bi_ge_int") then "ge" else (if (mc0 = "bi_lt_int") then "lt" else (if (mc0 = "bi_gt_int") then "gt" else mc0)))))

# 777 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_opBaseName = (fun (name : string) -> (B_dData_dPair.v_secondOf (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name))))

# 786 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lastTwoGo = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (((v_lastTwoGo mc1) dtb__291) dtb__292)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_lastTwo = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (match dtb__294 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> (B_dData_dMaybe.C_Maybe_Just ((((v_lastTwoGo dtb__293) dtb__295) dtb__296)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 823 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isNatCoerceName = (fun (name : string) -> (let b = (v_opBaseName name) in (if (if (b = "natToInt") then true else (b = "natFromInt")) then true else (b = "toInt"))))

# 817 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_varOfExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__297, dtb__298, dtb__299) -> (match dtb__297 with
  | Frontend_dAst.C_Expr_EVar (dtb__300, dtb__301) -> (match dtb__298 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (match dtb__303 with
  | B_dData_dList.C_List_Nil -> (if (v_isNatCoerceName dtb__300) then (v_varOfExpr dtb__302) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__304, dtb__305) -> (B_dData_dMaybe.C_Maybe_Just (dtb__304))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 790 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardLE = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (match dtb__306 with
  | { B_dData_dPair.f_Pair_first = dtb__307; B_dData_dPair.f_Pair_second = dtb__308 } -> (match dtb__308 with
  | Frontend_dAst.C_Expr_EInt (dtb__309, dtb__310) -> (if (dtb__309 = 0) then (v_varOfExpr dtb__307) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 799 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardGE = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (match dtb__311 with
  | { B_dData_dPair.f_Pair_first = dtb__312; B_dData_dPair.f_Pair_second = dtb__313 } -> (match dtb__312 with
  | Frontend_dAst.C_Expr_EInt (dtb__314, dtb__315) -> (if (dtb__314 = 0) then (v_varOfExpr dtb__313) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 808 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardLT = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__316) -> (match dtb__316 with
  | { B_dData_dPair.f_Pair_first = dtb__317; B_dData_dPair.f_Pair_second = dtb__318 } -> (match dtb__318 with
  | Frontend_dAst.C_Expr_EInt (dtb__319, dtb__320) -> (if (dtb__319 = 1) then (v_varOfExpr dtb__317) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 751 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardPosVar = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = e in (match nd_uscrut1 with
  | Frontend_dAst.C_Expr_EApp (dtb__321, dtb__322, dtb__323) -> (match dtb__321 with
  | Frontend_dAst.C_Expr_EVar (dtb__324, dtb__325) -> (if ((v_cmpOpOf (v_opBaseName dtb__324)) = "le") then (v_guardLE dtb__322) else (if ((v_cmpOpOf (v_opBaseName dtb__324)) = "ge") then (v_guardGE dtb__322) else (if ((v_cmpOpOf (v_opBaseName dtb__324)) = "lt") then (v_guardLT dtb__322) else (if ((v_cmpOpOf (v_opBaseName dtb__324)) = "<=") then (v_guardLE dtb__322) else (if ((v_cmpOpOf (v_opBaseName dtb__324)) = ">=") then (v_guardGE dtb__322) else (if ((v_cmpOpOf (v_opBaseName dtb__324)) = "<") then (v_guardLT dtb__322) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 831 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardUnion = (fun (a : string B_dData_dList.t_List) (b : string B_dData_dList.t_List) -> (v_dedup ((B_dData_dList.v_append a) b)))

# 834 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_guardInter = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (if ((B_dData_dList.v_memName dtb__326) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__326, ((v_guardInter dtb__327) mc1))) else ((v_guardInter dtb__327) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardThenPosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (match dtb__328 with
  | { B_dData_dPair.f_Pair_first = dtb__329; B_dData_dPair.f_Pair_second = dtb__330 } -> (match dtb__330 with
  | Frontend_dAst.C_Expr_EInt (dtb__331, dtb__332) -> (if (if (op = "gt") then true else (op = ">")) then (if (dtb__331 >= 0) then (v_varOfExpr dtb__329) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__331 >= 1) then (v_varOfExpr dtb__329) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__329 with
  | Frontend_dAst.C_Expr_EInt (dtb__333, dtb__334) -> (if (if (op = "lt") then true else (op = "<")) then (if (dtb__333 >= 0) then (v_varOfExpr dtb__330) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "le") then true else (op = "<=")) then (if (dtb__333 >= 1) then (v_varOfExpr dtb__330) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 865 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardElsePosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> (match dtb__335 with
  | { B_dData_dPair.f_Pair_first = dtb__336; B_dData_dPair.f_Pair_second = dtb__337 } -> (match dtb__337 with
  | Frontend_dAst.C_Expr_EInt (dtb__338, dtb__339) -> (if (if (op = "le") then true else (op = "<=")) then (if (dtb__338 >= 0) then (v_varOfExpr dtb__336) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "lt") then true else (op = "<")) then (if (dtb__338 >= 1) then (v_varOfExpr dtb__336) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__336 with
  | Frontend_dAst.C_Expr_EInt (dtb__340, dtb__341) -> (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__340 >= 0) then (v_varOfExpr dtb__337) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "gt") then true else (op = ">")) then (if (dtb__340 >= 1) then (v_varOfExpr dtb__337) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 935 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isTrueLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__342, dtb__343) -> (dtb__342 <> 0)
  | _ -> false
))

# 915 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_guardElsePosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__344, dtb__345, dtb__346) -> (match dtb__344 with
  | Frontend_dAst.C_Expr_EVar (dtb__347, dtb__348) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__347)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__345 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__350 with
  | B_dData_dList.C_List__x58__x58_ (dtb__351, dtb__352) -> (match dtb__352 with
  | B_dData_dList.C_List_Nil -> ((v_guardInter (v_guardElsePosVars dtb__349)) (v_guardElsePosVars dtb__351))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__345 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__354 with
  | B_dData_dList.C_List__x58__x58_ (dtb__355, dtb__356) -> (match dtb__356 with
  | B_dData_dList.C_List_Nil -> ((v_guardUnion (v_guardElsePosVars dtb__353)) (v_guardElsePosVars dtb__355))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (match ((v_guardElsePosAtom opn) dtb__345) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (B_dData_dList.C_List__x58__x58_ (dtb__357, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__358, dtb__359, dtb__360, dtb__361) -> (if (v_isTrueLit dtb__359) then ((v_guardUnion (v_guardElsePosVars dtb__358)) (v_guardElsePosVars dtb__360)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 939 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isFalseLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__362, dtb__363) -> (dtb__362 = 0)
  | _ -> false
))

# 892 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_guardThenPosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__364, dtb__365, dtb__366) -> (match dtb__364 with
  | Frontend_dAst.C_Expr_EVar (dtb__367, dtb__368) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__367)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__365 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (match dtb__370 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (match dtb__372 with
  | B_dData_dList.C_List_Nil -> ((v_guardUnion (v_guardThenPosVars dtb__369)) (v_guardThenPosVars dtb__371))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__365 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__373, dtb__374) -> (match dtb__374 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__376 with
  | B_dData_dList.C_List_Nil -> ((v_guardInter (v_guardThenPosVars dtb__373)) (v_guardThenPosVars dtb__375))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (match ((v_guardThenPosAtom opn) dtb__365) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__377) -> (B_dData_dList.C_List__x58__x58_ (dtb__377, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__378, dtb__379, dtb__380, dtb__381) -> (if (v_isFalseLit dtb__380) then ((v_guardUnion (v_guardThenPosVars dtb__378)) (v_guardThenPosVars dtb__379)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 980 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_pathInPats = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (match (((v_pathInPat mc0) dtb__382) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (B_dData_dMaybe.C_Maybe_Just (dtb__384))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInPats mc0) dtb__383) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 987 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_pathInFields = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__385 with
  | { B_dData_dPair.f_Pair_first = dtb__387; B_dData_dPair.f_Pair_second = dtb__388 } -> (match (((v_pathInPat mc0) dtb__388) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> (B_dData_dMaybe.C_Maybe_Just (dtb__389))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInFields mc0) dtb__386) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 994 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_pathInPat = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : int B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__390, dtb__391, dtb__392) -> ((((v_pathInFields mc0) dtb__391) mc2) 0)
  | Frontend_dAst.C_Pat_PCon (dtb__393, dtb__394, dtb__395) -> ((((v_pathInPats mc0) dtb__394) mc2) 0)
  | Frontend_dAst.C_Pat_PWild (dtb__396) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Pat_PVar (dtb__397, dtb__398) -> (if (dtb__397 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1001 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_projectionOfDef = (fun (d : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (let nd_uscrut1 = (B_dData_dPair.v_secondOf d) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__399, dtb__400) -> (match dtb__400 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut6 = (B_dData_dPair.v_firstOf dtb__399) in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__401, dtb__402) -> (match dtb__402 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut11 = (B_dData_dPair.v_secondOf dtb__399) in (match nd_uscrut11 with
  | Frontend_dAst.C_Expr_EFloat (dtb__403, dtb__404) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInterp (dtb__405, dtb__406) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EDo (dtb__407, dtb__408) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__409, dtb__410, dtb__411) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecord (dtb__412, dtb__413, dtb__414) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EField (dtb__415, dtb__416, dtb__417) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EIf (dtb__418, dtb__419, dtb__420, dtb__421) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ECase (dtb__422, dtb__423, dtb__424) -> (let nd_uscrut15 = { B_dData_dPair.f_Pair_first = dtb__401; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__422; B_dData_dPair.f_Pair_second = dtb__423 } } in (match nd_uscrut15 with
  | { B_dData_dPair.f_Pair_first = dtb__425; B_dData_dPair.f_Pair_second = dtb__426 } -> (match dtb__425 with
  | Frontend_dAst.C_Pat_PVar (dtb__427, dtb__428) -> (match dtb__426 with
  | { B_dData_dPair.f_Pair_first = dtb__429; B_dData_dPair.f_Pair_second = dtb__430 } -> (match dtb__429 with
  | Frontend_dAst.C_Expr_EVar (dtb__431, dtb__432) -> (match dtb__430 with
  | B_dData_dList.C_List__x58__x58_ (dtb__433, dtb__434) -> (match dtb__434 with
  | B_dData_dList.C_List_Nil -> (if (dtb__427 = dtb__431) then (match (dtb__433).Frontend_dAst.f_Alt_altBody with
  | Frontend_dAst.C_Expr_EVar (dtb__435, dtb__436) -> (match (((v_pathInPat dtb__435) (dtb__433).Frontend_dAst.f_Alt_altPat) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__437) -> (if (v_notEmpty dtb__437) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf d); B_dData_dPair.f_Pair_second = dtb__437 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_ELet (dtb__438, dtb__439, dtb__440, dtb__441) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__442, dtb__443, dtb__444, dtb__445, dtb__446, dtb__447) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EApp (dtb__448, dtb__449, dtb__450) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELam (dtb__451, dtb__452, dtb__453) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EStr (dtb__454, dtb__455) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInt (dtb__456, dtb__457) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EVar (dtb__458, dtb__459) -> (match (((v_pathInPat dtb__458) dtb__401) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> (if (v_notEmpty dtb__460) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf d); B_dData_dPair.f_Pair_second = dtb__460 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1046 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_projectionsOf = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__461, dtb__462) -> (match (v_projectionOfDef dtb__461) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> (B_dData_dList.C_List__x58__x58_ (dtb__463, (v_projectionsOf dtb__462)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionsOf dtb__462)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1058 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldProjPrefix = "$field."

# 1061 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldEntryName = (fun (p : (string, int) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf p))

# 1064 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldEntryIndex = (fun (p : (string, int) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_secondOf p))

# 1067 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldNameOfField = (fun (f : Frontend_dAst.t_Field) -> (f).Frontend_dAst.f_Field_fieldName)

# 1070 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_numberedFieldNames = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__464, dtb__465) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_fieldNameOfField dtb__464); B_dData_dPair.f_Pair_second = mc1 }, ((v_numberedFieldNames dtb__465) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1074 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_recordFieldEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__467) -> (let prev = (v_recordFieldEntries dtb__467) in (match dtb__466 with
  | Frontend_dAst.C_Decl_DRecord (dtb__468, dtb__469, dtb__470, dtb__471, dtb__472, dtb__473, dtb__474) -> { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append ((v_numberedFieldNames dtb__470) 0)) (B_dData_dPair.v_firstOf prev)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf prev) }
  | _ -> prev
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 1084 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldIndexOfEntries = (fun (name : string) (entries : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let nd_uscrut2 = (v_dedupInts ((B_dData_dList.v_map v_fieldEntryIndex) ((B_dData_dList.v_filter (fun (p : (string, int) B_dData_dPair.t_Pair) -> ((v_fieldEntryName p) = name))) entries))) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__475, dtb__476) -> (match dtb__476 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__475))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1098 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fieldProjectionsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__477, dtb__478) -> (if ((B_dData_dList.v_memName dtb__477) mc2) then (((v_fieldProjectionsGo dtb__478) mc1) mc2) else (match ((v_fieldIndexOfEntries dtb__477) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_fieldProjPrefix ^ dtb__477); B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__479, B_dData_dList.C_List_Nil)) }, (((v_fieldProjectionsGo dtb__478) mc1) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_fieldProjectionsGo dtb__478) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1090 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldProjectionsOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let collected = (v_recordFieldEntries decls) in (let entries = (B_dData_dPair.v_firstOf collected) in (let poisoned = (B_dData_dPair.v_secondOf collected) in (((v_fieldProjectionsGo (v_dedup ((B_dData_dList.v_map v_fieldEntryName) entries))) entries) poisoned)))))

# 1118 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fieldProjPath = (fun (mc0 : string) (mc1 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__480, dtb__481) -> (match dtb__480 with
  | { B_dData_dPair.f_Pair_first = dtb__482; B_dData_dPair.f_Pair_second = dtb__483 } -> (if (mc0 = dtb__482) then (B_dData_dMaybe.C_Maybe_Just (dtb__483)) else ((v_fieldProjPath mc0) dtb__481))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1109 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldIndexOf = (fun (f : string) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((v_fieldProjPath (v_fieldProjPrefix ^ f)) projs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__484) -> (let nd_uscrut4 = dtb__484 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__485, dtb__486) -> (match dtb__486 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__485))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sizeOfExpr = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__487, dtb__488, dtb__489) -> (let nd_uscrut6 = (((v_sizeOfExpr mc0) mc1) dtb__487) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (match dtb__490 with
  | { B_dData_dPair.f_Pair_first = dtb__491; B_dData_dPair.f_Pair_second = dtb__492 } -> (match dtb__492 with
  | { B_dData_dPair.f_Pair_first = dtb__493; B_dData_dPair.f_Pair_second = dtb__494 } -> (match ((v_fieldIndexOf dtb__488) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__495) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__491; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (dtb__493 + 1); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__494) (B_dData_dList.C_List__x58__x58_ (dtb__495, B_dData_dList.C_List_Nil))) } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__496, dtb__497) -> ((v_sizeOfVarStrict dtb__496) mc1)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 707 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendSizesStrict = (fun (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (scrut : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (match (((v_sizeOfExpr projs) sizes) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__498) -> (let nd_uscrut6 = dtb__498 in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__499; B_dData_dPair.f_Pair_second = dtb__500 } -> (match dtb__500 with
  | { B_dData_dPair.f_Pair_first = dtb__501; B_dData_dPair.f_Pair_second = dtb__502 } -> (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__503, dtb__504) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__503; B_dData_dPair.f_Pair_second = dtb__498 }, sizes))
  | Frontend_dAst.C_Pat_PAs (dtb__505, dtb__506, dtb__507) -> ((((v_extendSizesStrict projs) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__505; B_dData_dPair.f_Pair_second = dtb__498 }, sizes))) scrut) dtb__506)
  | Frontend_dAst.C_Pat_PCon (dtb__508, dtb__509, dtb__510) -> ((B_dData_dList.v_append sizes) (((((v_patsSizeStrict dtb__509) dtb__499) dtb__502) 0) B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PRecord (dtb__511, dtb__512, dtb__513) -> ((B_dData_dList.v_append sizes) (((((v_fieldsSizeStrict dtb__512) dtb__499) dtb__502) 0) B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__514) -> sizes
  | Frontend_dAst.C_Pat_PInt (dtb__515, dtb__516) -> sizes
  | Frontend_dAst.C_Pat_PStr (dtb__517, dtb__518) -> sizes
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> sizes
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendLocalClauses = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__519, dtb__520) -> (((v_extendLocalClauses mc0) ((((v_extendSizesStrict mc0) mc1) (dtb__519).Frontend_dAst.f_LocalClause_lcBody) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))))) dtb__520)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_extendBindingSizes = (fun (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__521) -> ((((v_extendSizesStrict projs) sizes) dtb__521) (b).Frontend_dAst.f_Binding_bindPat)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__522) -> (((v_extendLocalClauses projs) sizes) dtb__522)
  | _ -> failwith "DT: impossible branch"
))

# 726 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendByBinds = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__523, dtb__524) -> (((v_extendByBinds mc0) dtb__524) (((v_extendBindingSizes mc0) mc2) dtb__523))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1122 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_projHas = (fun (mc0 : string) (mc1 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__525, dtb__526) -> (match dtb__525 with
  | { B_dData_dPair.f_Pair_first = dtb__527; B_dData_dPair.f_Pair_second = dtb__528 } -> (if (mc0 = dtb__527) then true else ((v_projHas mc0) dtb__526))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1131 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sameCtorGo = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530) -> (match dtb__529 with
  | Frontend_dAst.C_Expr_EVar (dtb__531, dtb__532) -> (match ((v_sizeOfVarStrict dtb__531) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__533) -> (let nd_uscrut11 = dtb__533 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__534; B_dData_dPair.f_Pair_second = dtb__535 } -> (match dtb__535 with
  | { B_dData_dPair.f_Pair_first = dtb__536; B_dData_dPair.f_Pair_second = dtb__537 } -> (((((((v_sameCtorField dtb__534) dtb__536) dtb__537) mc0) dtb__530) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (mc3 > 0)
  | _ -> failwith "DT: impossible branch"
))
# 1143 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_sameCtorField = (fun (base : int) (depth : int) (path : int B_dData_dList.t_List) (p : int) (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (k : int) -> (if (base = p) then (if (depth = 1) then (match path with
  | B_dData_dList.C_List__x58__x58_ (dtb__538, dtb__539) -> (match dtb__539 with
  | B_dData_dList.C_List_Nil -> (if (dtb__538 = k) then ((((v_sameCtorGo p) rest) sizes) (k + 1)) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false) else false))

# 1128 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameCtorApp = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((v_sameCtorGo p) args) sizes) 0))

# 1158 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_findWrapField = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__540, dtb__541) -> (match dtb__540 with
  | Frontend_dAst.C_Expr_EVar (dtb__542, dtb__543) -> (match ((v_sizeOfVarStrict dtb__542) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (let nd_uscrut11 = dtb__544 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__545; B_dData_dPair.f_Pair_second = dtb__546 } -> (match dtb__546 with
  | { B_dData_dPair.f_Pair_first = dtb__547; B_dData_dPair.f_Pair_second = dtb__548 } -> (if (dtb__545 = mc0) then ((((((v_wrapCheck mc0) dtb__541) mc2) mc3) dtb__547) dtb__548) else ((((v_findWrapField mc0) dtb__541) mc2) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_findWrapField mc0) dtb__541) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_findWrapField mc0) dtb__541) mc2) (mc3 + 1))
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1176 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_wrapCheck = (fun (p : int) (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (k : int) (depth : int) (path : int B_dData_dList.t_List) -> (if (depth > 0) then (match path with
  | B_dData_dList.C_List__x58__x58_ (dtb__549, dtb__550) -> (if (dtb__549 = k) then (if (v_notEmpty dtb__550) then (B_dData_dMaybe.C_Maybe_Just ((k + 2))) else ((((v_findWrapField p) rest) sizes) (k + 1))) else ((((v_findWrapField p) rest) sizes) (k + 1)))
  | B_dData_dList.C_List_Nil -> ((((v_findWrapField p) rest) sizes) (k + 1))
  | _ -> failwith "DT: impossible branch"
) else ((((v_findWrapField p) rest) sizes) (k + 1))))

# 1189 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posVarIn = (fun (x : string) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (if ((B_dData_dList.v_memName x) region) then true else (((v_posHasTbl caller) p) facts)))

# 1200 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isSubOpName = (fun (op : string) -> (if (if (if (op = "-") then true else (op = "Base.Trait.Num.sub")) then true else (op = "Base.Trait.Num.-")) then true else ((v_opBaseName op) = "natSub")))

# 1205 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isAddOpName = (fun (op : string) -> (if (if (op = "+") then true else (op = "Base.Trait.Num.add")) then true else (op = "Base.Trait.Num.+")))

# 1218 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_natLitOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__551, dtb__552, dtb__553) -> (match dtb__551 with
  | Frontend_dAst.C_Expr_EVar (dtb__554, dtb__555) -> (match dtb__552 with
  | B_dData_dList.C_List__x58__x58_ (dtb__556, dtb__557) -> (match dtb__557 with
  | B_dData_dList.C_List_Nil -> (let b = (v_opBaseName dtb__554) in (if (if (b = "S") then true else (b = "Succ")) then (match (v_natLitOf dtb__556) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__558) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__558 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__559, dtb__560) -> (let b = (v_opBaseName dtb__559) in (if (if (b = "Z") then true else (b = "Zero")) then (B_dData_dMaybe.C_Maybe_Just (0)) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dAst.C_Expr_EInt (dtb__561, dtb__562) -> (if (dtb__561 >= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__561)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1235 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithMinusBase = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : int) (mc3 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : string) (mc5 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__563, dtb__564) -> (match ((v_sizeOfVarStrict dtb__563) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__565) -> (let nd_uscrut11 = dtb__565 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__566; B_dData_dPair.f_Pair_second = dtb__567 } -> (match dtb__567 with
  | { B_dData_dPair.f_Pair_first = dtb__568; B_dData_dPair.f_Pair_second = dtb__569 } -> (if (dtb__566 = mc0) then (if (dtb__568 = 0) then (if (((((v_posVarIn dtb__563) mc0) mc4) mc5) mc6) then (B_dData_dMaybe.C_Maybe_Just (4)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1208 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithMinus = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (let nd_uscrut6 = (v_lastTwo args) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (match dtb__570 with
  | { B_dData_dPair.f_Pair_first = dtb__571; B_dData_dPair.f_Pair_second = dtb__572 } -> (match (v_natLitOf dtb__572) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__573) -> (if (dtb__573 > 0) then (((((((v_arithMinusBase p) dtb__571) dtb__573) sizes) caller) facts) region) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1192 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithRel = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__574, dtb__575, dtb__576) -> (match dtb__574 with
  | Frontend_dAst.C_Expr_EVar (dtb__577, dtb__578) -> (if (v_isSubOpName dtb__577) then ((((((v_arithMinus mc0) dtb__575) mc2) mc3) mc4) mc5) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1266 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lastOf = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__579, dtb__580) -> (match dtb__580 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__579))
  | _ -> (v_lastOf dtb__580)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1252 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_projRel = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (v_lastOf args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__581) -> (match dtb__581 with
  | Frontend_dAst.C_Expr_EVar (dtb__582, dtb__583) -> (match ((v_sizeOfVarStrict dtb__582) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__584) -> (let nd_uscrut9 = dtb__584 in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__585; B_dData_dPair.f_Pair_second = dtb__586 } -> (match dtb__586 with
  | { B_dData_dPair.f_Pair_first = dtb__587; B_dData_dPair.f_Pair_second = dtb__588 } -> (if (dtb__585 = p) then (B_dData_dMaybe.C_Maybe_Just (1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1350 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_groupHead = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__589, dtb__590) -> (if ((B_dData_dList.v_memName dtb__589) mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__589)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1354 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_nthExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__591, dtb__592) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__591)) else ((v_nthExpr dtb__592) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_substFwd = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__593, dtb__594, dtb__595) -> (Frontend_dAst.C_Expr_EField ((((v_substFwd mc0) mc1) dtb__593), dtb__594, dtb__595))
  | Frontend_dAst.C_Expr_EApp (dtb__596, dtb__597, dtb__598) -> (Frontend_dAst.C_Expr_EApp ((((v_substFwd mc0) mc1) dtb__596), ((B_dData_dList.v_map ((v_substFwd mc0) mc1)) dtb__597), dtb__598))
  | Frontend_dAst.C_Expr_EVar (dtb__599, dtb__600) -> (match ((v_paramPositionOf dtb__599) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__601) -> (match ((v_nthExpr mc1) dtb__601) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__602) -> dtb__602
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__599, dtb__600))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__599, dtb__600))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 421 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fwFieldsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__603, dtb__604) -> (match dtb__603 with
  | { B_dData_dPair.f_Pair_first = dtb__605; B_dData_dPair.f_Pair_second = dtb__606 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__605; B_dData_dPair.f_Pair_second = (((v_fwExprF (mc0 - 1)) mc1) dtb__606) }, (((v_fwFieldsF (mc0 - 1)) mc1) dtb__604)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 426 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwBindsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__607, dtb__608) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwBindingF (mc0 - 1)) mc1) dtb__607), (((v_fwBindsF (mc0 - 1)) mc1) dtb__608)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 430 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwBindingF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__610) -> (Frontend_dAst.C_BindingValue_BVal ((((v_fwExprF (fuel - 1)) fwds) dtb__610)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__611) -> (Frontend_dAst.C_BindingValue_BClauses ((((v_fwClausesF (fuel - 1)) fwds) dtb__611)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__609) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__609 with Frontend_dAst.f_BindingSig_sigType = (((v_fwExprF (fuel - 1)) fwds) (dtb__609).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 443 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwAltsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__612, dtb__613) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__612 with Frontend_dAst.f_Alt_altBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__612).Frontend_dAst.f_Alt_altBody) }, (((v_fwAltsF (mc0 - 1)) mc1) dtb__613)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 448 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwClausesF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__614, dtb__615) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__614 with Frontend_dAst.f_LocalClause_lcBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__614).Frontend_dAst.f_LocalClause_lcBody) }, (((v_fwClausesF (mc0 - 1)) mc1) dtb__615)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 453 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwStmtsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__616, dtb__617) -> (match dtb__616 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__618, dtb__619, dtb__620) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__618, (((v_fwExprF (mc0 - 1)) mc1) dtb__619), dtb__620)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__617)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__621, dtb__622) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr ((((v_fwExprF (mc0 - 1)) mc1) dtb__621), dtb__622)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__617)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__623, dtb__624) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet ((((v_fwBindsF (mc0 - 1)) mc1) dtb__623), dtb__624)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__617)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 461 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwPartsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__625, dtb__626) -> (match dtb__625 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__627) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__627)), (((v_fwPartsF (mc0 - 1)) mc1) dtb__626)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__628) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((((v_fwExprF (mc0 - 1)) mc1) dtb__628))), (((v_fwPartsF (mc0 - 1)) mc1) dtb__626)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 468 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwArgsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__629, dtb__630) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwExprF (mc0 - 1)) mc1) dtb__629), (((v_fwArgsF (mc0 - 1)) mc1) dtb__630)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 475 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdReduce = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (headExpr : Frontend_dAst.t_Expr) (spine : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (fuel <= 0) then (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp)) else (let nd_uscrut5 = headExpr in (match nd_uscrut5 with
  | Frontend_dAst.C_Expr_EFloat (dtb__631, dtb__632) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EInterp (dtb__633, dtb__634) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EDo (dtb__635, dtb__636) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__637, dtb__638, dtb__639) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ERecord (dtb__640, dtb__641, dtb__642) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EField (dtb__643, dtb__644, dtb__645) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EIf (dtb__646, dtb__647, dtb__648, dtb__649) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ECase (dtb__650, dtb__651, dtb__652) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ELet (dtb__653, dtb__654, dtb__655, dtb__656) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EPi (dtb__657, dtb__658, dtb__659, dtb__660, dtb__661, dtb__662) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EApp (dtb__663, dtb__664, dtb__665) -> (let flat = (v_spineOf headExpr) in (let innerHead = (B_dData_dPair.v_firstOf flat) in (match innerHead with
  | Frontend_dAst.C_Expr_EVar (dtb__666, dtb__667) -> (match ((v_lookupForwarder dtb__666) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__668) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__668) ((B_dData_dList.v_append (B_dData_dPair.v_secondOf flat)) spine)) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
)))
  | Frontend_dAst.C_Expr_ELam (dtb__669, dtb__670, dtb__671) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EStr (dtb__672, dtb__673) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EInt (dtb__674, dtb__675) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EVar (dtb__676, dtb__677) -> (match ((v_lookupForwarder dtb__676) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__678) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__678) spine) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__676, dtb__677)), spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 512 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdReduceTaken = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (f : t_Forwarder) (spine : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if ((B_dData_dList.v_length spine) >= (f).f_Forwarder_fwdArity) then (let taken = ((v_takeArgs (f).f_Forwarder_fwdArity) spine) in (let rest = ((v_dropArgs (f).f_Forwarder_fwdArity) spine) in (let mapped = (((v_fwArgsF (fuel - 1)) fwds) ((B_dData_dList.v_map ((v_substFwd (f).f_Forwarder_fwdParams) taken)) (f).f_Forwarder_fwdArgs)) in (let whole = ((B_dData_dList.v_append mapped) rest) in (if ((f).f_Forwarder_fwdCbParam >= 0) then (match ((v_nthExpr taken) (f).f_Forwarder_fwdCbParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__679) -> (((((v_fwdReduce (fuel - 1)) fwds) dtb__679) whole) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), whole, sp))
  | _ -> failwith "DT: impossible branch"
) else (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdChain, sp))) whole) sp)))))) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), spine, sp))))
# 529 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwExprF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (let nd_uscrut3 = e in (match nd_uscrut3 with
  | Frontend_dAst.C_Expr_EFloat (dtb__680, dtb__681) -> e
  | Frontend_dAst.C_Expr_EInterp (dtb__682, dtb__683) -> (Frontend_dAst.C_Expr_EInterp ((((v_fwPartsF (fuel - 1)) fwds) dtb__682), dtb__683))
  | Frontend_dAst.C_Expr_EDo (dtb__684, dtb__685) -> (Frontend_dAst.C_Expr_EDo ((((v_fwStmtsF (fuel - 1)) fwds) dtb__684), dtb__685))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__686, dtb__687, dtb__688) -> (Frontend_dAst.C_Expr_ERecUpdate ((((v_fwExprF (fuel - 1)) fwds) dtb__686), (((v_fwFieldsF (fuel - 1)) fwds) dtb__687), dtb__688))
  | Frontend_dAst.C_Expr_ERecord (dtb__689, dtb__690, dtb__691) -> (Frontend_dAst.C_Expr_ERecord (dtb__689, (((v_fwFieldsF (fuel - 1)) fwds) dtb__690), dtb__691))
  | Frontend_dAst.C_Expr_EField (dtb__692, dtb__693, dtb__694) -> (Frontend_dAst.C_Expr_EField ((((v_fwExprF (fuel - 1)) fwds) dtb__692), dtb__693, dtb__694))
  | Frontend_dAst.C_Expr_EIf (dtb__695, dtb__696, dtb__697, dtb__698) -> (Frontend_dAst.C_Expr_EIf ((((v_fwExprF (fuel - 1)) fwds) dtb__695), (((v_fwExprF (fuel - 1)) fwds) dtb__696), (((v_fwExprF (fuel - 1)) fwds) dtb__697), dtb__698))
  | Frontend_dAst.C_Expr_ECase (dtb__699, dtb__700, dtb__701) -> (Frontend_dAst.C_Expr_ECase ((((v_fwExprF (fuel - 1)) fwds) dtb__699), (((v_fwAltsF (fuel - 1)) fwds) dtb__700), dtb__701))
  | Frontend_dAst.C_Expr_ELet (dtb__702, dtb__703, dtb__704, dtb__705) -> (Frontend_dAst.C_Expr_ELet ((((v_fwBindsF (fuel - 1)) fwds) dtb__702), (((v_fwExprF (fuel - 1)) fwds) dtb__703), dtb__704, dtb__705))
  | Frontend_dAst.C_Expr_EPi (dtb__706, dtb__707, dtb__708, dtb__709, dtb__710, dtb__711) -> (Frontend_dAst.C_Expr_EPi (dtb__706, dtb__707, dtb__708, (((v_fwExprF (fuel - 1)) fwds) dtb__709), (((v_fwExprF (fuel - 1)) fwds) dtb__710), dtb__711))
  | Frontend_dAst.C_Expr_EApp (dtb__712, dtb__713, dtb__714) -> (let args2 = (((v_fwArgsF (fuel - 1)) fwds) dtb__713) in (let nd_uscrut8 = dtb__712 in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EFloat (dtb__715, dtb__716) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EInterp (dtb__717, dtb__718) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EDo (dtb__719, dtb__720) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__721, dtb__722, dtb__723) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_ERecord (dtb__724, dtb__725, dtb__726) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EField (dtb__727, dtb__728, dtb__729) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EIf (dtb__730, dtb__731, dtb__732, dtb__733) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_ECase (dtb__734, dtb__735, dtb__736) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_ELet (dtb__737, dtb__738, dtb__739, dtb__740) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EPi (dtb__741, dtb__742, dtb__743, dtb__744, dtb__745, dtb__746) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EApp (dtb__747, dtb__748, dtb__749) -> (let flat = (v_spineOf e) in (match (B_dData_dPair.v_firstOf flat) with
  | Frontend_dAst.C_Expr_EVar (dtb__750, dtb__751) -> (match ((v_lookupForwarder dtb__750) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__752) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__750, dtb__751))) (((v_fwArgsF (fuel - 1)) fwds) (B_dData_dPair.v_secondOf flat))) dtb__714)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
))
  | Frontend_dAst.C_Expr_ELam (dtb__753, dtb__754, dtb__755) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EStr (dtb__756, dtb__757) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EInt (dtb__758, dtb__759) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__712), args2, dtb__714))
  | Frontend_dAst.C_Expr_EVar (dtb__760, dtb__761) -> (match ((v_lookupForwarder dtb__760) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__762) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__760, dtb__761))) args2) dtb__714)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__760, dtb__761)), args2, dtb__714))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ELam (dtb__763, dtb__764, dtb__765) -> (Frontend_dAst.C_Expr_ELam (dtb__763, (((v_fwExprF (fuel - 1)) fwds) dtb__764), dtb__765))
  | Frontend_dAst.C_Expr_EStr (dtb__766, dtb__767) -> e
  | Frontend_dAst.C_Expr_EInt (dtb__768, dtb__769) -> e
  | Frontend_dAst.C_Expr_EVar (dtb__770, dtb__771) -> e
  | _ -> failwith "DT: impossible branch"
))))

# 418 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwFields = (fun (fwds : t_Forwarder B_dData_dList.t_List) (fields : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_fwFieldsF ((Frontend_dAstQuery.v_exprBudget 32) (Frontend_dAst.C_Expr_ERecord ("", fields, Frontend_dAst.v_noNodeRef)))) fwds) fields))

# 606 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fwDeclF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (if (fuel <= 0) then d else (let nd_uscrut3 = d in (match nd_uscrut3 with
  | Frontend_dAst.C_Decl_DInstance (dtb__772, dtb__773, dtb__774, dtb__775) -> (Frontend_dAst.C_Decl_DInstance (dtb__772, dtb__773, ((B_dData_dList.v_map ((v_fwDeclF (fuel - 1)) fwds)) dtb__774), dtb__775))
  | Frontend_dAst.C_Decl_DTrait (dtb__776, dtb__777, dtb__778, dtb__779, dtb__780) -> d
  | Frontend_dAst.C_Decl_DRecord (dtb__781, dtb__782, dtb__783, dtb__784, dtb__785, dtb__786, dtb__787) -> d
  | Frontend_dAst.C_Decl_DFun (dtb__788, dtb__789, dtb__790, dtb__791) -> (Frontend_dAst.C_Decl_DFun (dtb__788, dtb__789, (((v_fwExprF (fuel - 1)) fwds) dtb__790), dtb__791))
  | Frontend_dAst.C_Decl_DSig (dtb__792, dtb__793, dtb__794, dtb__795) -> d
  | Frontend_dAst.C_Decl_DExtern (dtb__796, dtb__797, dtb__798, dtb__799) -> d
  | Frontend_dAst.C_Decl_DAxiom (dtb__800, dtb__801, dtb__802) -> d
  | Frontend_dAst.C_Decl_DData (dtb__803, dtb__804, dtb__805, dtb__806, dtb__807, dtb__808, dtb__809, dtb__810, dtb__811, dtb__812) -> d
  | _ -> failwith "DT: impossible branch"
))))

# 603 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwDecl = (fun (fwds : t_Forwarder B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (((v_fwDeclF (v_declFuel d)) fwds) d))

# 624 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_expandForwarders = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match (v_forwardersOf decls) with
  | B_dData_dList.C_List_Nil -> decls
  | dtb__813 -> ((B_dData_dList.v_map (v_fwDecl dtb__813)) decls)
))

# 944 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argPositive = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (i : int) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (match ((v_nthExpr args) i) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__814) -> (let nd_uscrut8 = dtb__814 in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EFloat (dtb__815, dtb__816) -> false
  | Frontend_dAst.C_Expr_EInterp (dtb__817, dtb__818) -> false
  | Frontend_dAst.C_Expr_EDo (dtb__819, dtb__820) -> false
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__821, dtb__822, dtb__823) -> false
  | Frontend_dAst.C_Expr_ERecord (dtb__824, dtb__825, dtb__826) -> false
  | Frontend_dAst.C_Expr_EField (dtb__827, dtb__828, dtb__829) -> false
  | Frontend_dAst.C_Expr_EIf (dtb__830, dtb__831, dtb__832, dtb__833) -> false
  | Frontend_dAst.C_Expr_ECase (dtb__834, dtb__835, dtb__836) -> false
  | Frontend_dAst.C_Expr_ELet (dtb__837, dtb__838, dtb__839, dtb__840) -> false
  | Frontend_dAst.C_Expr_EPi (dtb__841, dtb__842, dtb__843, dtb__844, dtb__845, dtb__846) -> false
  | Frontend_dAst.C_Expr_EApp (dtb__847, dtb__848, dtb__849) -> false
  | Frontend_dAst.C_Expr_ELam (dtb__850, dtb__851, dtb__852) -> false
  | Frontend_dAst.C_Expr_EStr (dtb__853, dtb__854) -> false
  | Frontend_dAst.C_Expr_EInt (dtb__855, dtb__856) -> (dtb__855 > 0)
  | Frontend_dAst.C_Expr_EVar (dtb__857, dtb__858) -> (if ((B_dData_dList.v_memName dtb__857) region) then true else (match ((v_sizeOfVarStrict dtb__857) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__859) -> (let nd_uscrut13 = dtb__859 in (match nd_uscrut13 with
  | { B_dData_dPair.f_Pair_first = dtb__860; B_dData_dPair.f_Pair_second = dtb__861 } -> (match dtb__861 with
  | { B_dData_dPair.f_Pair_first = dtb__862; B_dData_dPair.f_Pair_second = dtb__863 } -> (if (dtb__862 = 0) then (((v_posHasTbl caller) dtb__860) facts) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1374 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_unaryHofSpec = { f_HofSpec_hofLambdaArity = 1; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 1 }

# 1377 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_foldLHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 1; f_HofSpec_hofListArg = 2 }

# 1380 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_foldRHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 2 }

# 1389 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSpecIn = (fun (m : string) (b : string) -> (if (m = "Base.Data.List") then (if (if (if (if (b = "map") then true else (b = "filter")) then true else (b = "concatMap")) then true else (b = "mapMaybe")) then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else (if (b = "foldl") then (B_dData_dMaybe.C_Maybe_Just (v_foldLHofSpec)) else (if (b = "foldr") then (B_dData_dMaybe.C_Maybe_Just (v_foldRHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing))) else (if (if (m = "Base.Data.Result") then true else (m = "Vuna.Compiler.Base.Common")) then (if (b = "traverse") then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1383 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSpecOf = (fun (name : string) -> (match (Frontend_dName.v_splitGlobalKey name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__864) -> ((v_hofSpecIn (B_dData_dPair.v_firstOf dtb__864)) (B_dData_dPair.v_secondOf dtb__864))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1401 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_nthName = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__865, dtb__866) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__865)) else ((v_nthName dtb__866) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1406 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_peelLam = (fun (n : int) (e : Frontend_dAst.t_Expr) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = e })) else (match e with
  | Frontend_dAst.C_Expr_ELam (dtb__867, dtb__868, dtb__869) -> (if ((B_dData_dList.v_length dtb__867) > n) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((v_peelLam (n - (B_dData_dList.v_length dtb__867))) dtb__868) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__870) -> (match dtb__870 with
  | { B_dData_dPair.f_Pair_first = dtb__871; B_dData_dPair.f_Pair_second = dtb__872 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__867)) dtb__871); B_dData_dPair.f_Pair_second = dtb__872 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1423 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofLambdaCall = (fun (mc0 : t_HofSpec) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__873, dtb__874) -> (let nd_uscrut5 = ((v_peelLam (mc0).f_HofSpec_hofLambdaArity) dtb__873) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__875) -> (match dtb__875 with
  | { B_dData_dPair.f_Pair_first = dtb__876; B_dData_dPair.f_Pair_second = dtb__877 } -> (if ((B_dData_dList.v_length dtb__874) = (mc0).f_HofSpec_hofListArg) then (match ((v_nthExpr dtb__874) ((mc0).f_HofSpec_hofListArg - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__878) -> (match ((v_nthName dtb__876) (mc0).f_HofSpec_hofElemParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__879) -> (B_dData_dMaybe.C_Maybe_Just ({ f_HofCall_hofElemBinder = dtb__879; f_HofCall_hofListExpr = dtb__878; f_HofCall_hofSideArgs = dtb__874; f_HofCall_hofBody = dtb__877 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1439 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_extendElemSizes = (fun (mc0 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : string) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__880, dtb__881) -> (match ((v_sizeOfVarStrict dtb__880) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__882) -> (let nd_uscrut7 = dtb__882 in (match nd_uscrut7 with
  | { B_dData_dPair.f_Pair_first = dtb__883; B_dData_dPair.f_Pair_second = dtb__884 } -> (match dtb__884 with
  | { B_dData_dPair.f_Pair_first = dtb__885; B_dData_dPair.f_Pair_second = dtb__886 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__883; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (dtb__885 + 1); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__886) (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) } } }, mc0))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc0
))

# 1451 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_edgeStrictGo = (fun (mc0 : string) (mc1 : string) (mc2 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : bool) (mc4 : bool) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__887, dtb__888) -> (match dtb__887 with
  | { B_dData_dPair.f_Pair_first = dtb__889; B_dData_dPair.f_Pair_second = dtb__890 } -> (match dtb__889 with
  | { B_dData_dPair.f_Pair_first = dtb__891; B_dData_dPair.f_Pair_second = dtb__892 } -> (match dtb__891 with
  | { B_dData_dPair.f_Pair_first = dtb__893; B_dData_dPair.f_Pair_second = dtb__894 } -> (if (dtb__893 = mc0) then (if (dtb__894 = mc1) then (((((v_edgeStrictGo mc0) mc1) dtb__888) true) (if (dtb__892 > 0) then mc4 else false)) else (((((v_edgeStrictGo mc0) mc1) dtb__888) mc3) mc4)) else (((((v_edgeStrictGo mc0) mc1) dtb__888) mc3) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if mc3 then mc4 else false)
  | _ -> failwith "DT: impossible branch"
))

# 1448 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_edgeStrict = (fun (f : string) (g : string) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_edgeStrictGo f) g) edges) false) true))

# 1465 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_edgeTargetsGo = (fun (mc0 : string) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__895, dtb__896) -> (match dtb__895 with
  | { B_dData_dPair.f_Pair_first = dtb__897; B_dData_dPair.f_Pair_second = dtb__898 } -> (match dtb__897 with
  | { B_dData_dPair.f_Pair_first = dtb__899; B_dData_dPair.f_Pair_second = dtb__900 } -> (match dtb__899 with
  | { B_dData_dPair.f_Pair_first = dtb__901; B_dData_dPair.f_Pair_second = dtb__902 } -> (if (dtb__901 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__902, ((v_edgeTargetsGo mc0) dtb__896))) else ((v_edgeTargetsGo mc0) dtb__896))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1462 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_edgeTargets = (fun (f : string) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_dedup ((v_edgeTargetsGo f) edges)))

# 1474 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_weakAdjGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__903, dtb__904) -> (if (((v_edgeStrict mc2) dtb__903) mc1) then ((((v_weakAdjGo mc0) mc1) mc2) dtb__904) else (B_dData_dList.C_List__x58__x58_ (dtb__903, ((((v_weakAdjGo mc0) mc1) mc2) dtb__904))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1471 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakAdj = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (f : string) -> ((((v_weakAdjGo comp) edges) f) ((v_edgeTargets f) edges)))

# 1481 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakReachBound = 100000

# 1488 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_weakReachFuel = (fun (fuel : int) (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (start : string) (frontier : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_GiveUp_GaveUp ((String.concat "" ["\229\188\177\231\142\175\229\143\175\232\190\190\230\128\167\230\163\128\230\159\165\232\182\133\229\135\186\230\173\165\230\149\176\228\184\138\233\153\144\239\188\136"; (string_of_int v_weakReachBound); "\239\188\137\239\188\140\230\140\137\227\128\140\229\143\175\232\131\189\229\173\152\229\156\168\231\142\175\227\128\141\228\191\157\229\174\136\229\164\132\231\144\134"]))) } else (match frontier with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = C_GiveUp_NoGiveUp }
  | B_dData_dList.C_List__x58__x58_ (dtb__905, dtb__906) -> (if (dtb__905 = start) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_GiveUp_NoGiveUp } else (if ((B_dData_dList.v_memName dtb__905) visited) then ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) dtb__906) visited) else ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) ((B_dData_dList.v_append dtb__906) (((v_weakAdj comp) edges) dtb__905))) (B_dData_dList.C_List__x58__x58_ (dtb__905, visited)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1484 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakReach = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (start : string) (frontier : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) -> ((((((v_weakReachFuel v_weakReachBound) comp) edges) start) frontier) visited))

# 1502 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_hasWeakCycleGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__907, dtb__908) -> (let nd_uscrut6 = (((((v_weakReach mc0) mc1) dtb__907) (((v_weakAdj mc0) mc1) dtb__907)) (B_dData_dList.C_List__x58__x58_ (dtb__907, B_dData_dList.C_List_Nil))) in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__909; B_dData_dPair.f_Pair_second = dtb__910 } -> (if dtb__909 then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__910 } else (let nd_uscrut11 = (((v_hasWeakCycleGo mc0) mc1) dtb__908) in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__911; B_dData_dPair.f_Pair_second = dtb__912 } -> (if dtb__911 then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__912 } else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = ((v_mergeGiveUp dtb__910) dtb__912) })
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = C_GiveUp_NoGiveUp }
  | _ -> failwith "DT: impossible branch"
))

# 1499 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hasWeakCycle = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_hasWeakCycleGo comp) edges) comp))

# 1514 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relEqual = 0

# 1273 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relOfArg = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : string) (mc6 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__913, dtb__914, dtb__915) -> (match dtb__913 with
  | Frontend_dAst.C_Expr_EVar (dtb__916, dtb__917) -> (if ((B_dData_dList.v_memName dtb__916) mc3) then (match ((((v_findWrapField mc0) dtb__914) mc2) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__918) -> (B_dData_dMaybe.C_Maybe_Just (dtb__918))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_sameCtorApp mc0) dtb__914) mc2) then (B_dData_dMaybe.C_Maybe_Just (v_relEqual)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
) else (if ((v_projHas dtb__916) mc4) then (((v_projRel mc0) dtb__914) mc2) else ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)))
  | _ -> ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)
)
  | Frontend_dAst.C_Expr_EField (dtb__919, dtb__920, dtb__921) -> (let nd_uscrut11 = (((v_sizeOfExpr mc4) mc2) (Frontend_dAst.C_Expr_EField (dtb__919, dtb__920, dtb__921))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__922) -> (match dtb__922 with
  | { B_dData_dPair.f_Pair_first = dtb__923; B_dData_dPair.f_Pair_second = dtb__924 } -> (match dtb__924 with
  | { B_dData_dPair.f_Pair_first = dtb__925; B_dData_dPair.f_Pair_second = dtb__926 } -> (if (dtb__923 = mc0) then (if (dtb__925 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__927, dtb__928) -> (match ((v_sizeOfVarStrict dtb__927) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__929) -> (let nd_uscrut12 = dtb__929 in (match nd_uscrut12 with
  | { B_dData_dPair.f_Pair_first = dtb__930; B_dData_dPair.f_Pair_second = dtb__931 } -> (match dtb__931 with
  | { B_dData_dPair.f_Pair_first = dtb__932; B_dData_dPair.f_Pair_second = dtb__933 } -> (if (dtb__930 = mc0) then (if (dtb__932 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1295 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argRel = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__934) -> ((((((((v_relOfArg p) dtb__934) sizes) ctors) projs) caller) facts) region)
  | _ -> failwith "DT: impossible branch"
))

# 1517 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relStrictSub = 1

# 1520 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relStrictMinus = 4

# 1523 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relUnknownSize = (-1)

# 1526 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relMissingGuard = (-2)

# 1529 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relNoRelation = (-3)

# 1532 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relOtherPosition = (-4)

# 1338 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hintArith = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__935, dtb__936) -> (match dtb__935 with
  | Frontend_dAst.C_Expr_EVar (dtb__937, dtb__938) -> (match dtb__936 with
  | B_dData_dList.C_List__x58__x58_ (dtb__939, dtb__940) -> (match dtb__939 with
  | Frontend_dAst.C_Expr_EInt (dtb__941, dtb__942) -> (match dtb__940 with
  | B_dData_dList.C_List_Nil -> (if (dtb__941 <= 0) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__937) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__943) -> (let nd_uscrut17 = dtb__943 in (match nd_uscrut17 with
  | { B_dData_dPair.f_Pair_first = dtb__944; B_dData_dPair.f_Pair_second = dtb__945 } -> (match dtb__945 with
  | { B_dData_dPair.f_Pair_first = dtb__946; B_dData_dPair.f_Pair_second = dtb__947 } -> (if (dtb__944 = mc0) then (if (dtb__946 = 0) then (B_dData_dMaybe.C_Maybe_Just (mc3)) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (v_relUnknownSize))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
))

# 1535 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relAscending = (-5)

# 1303 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argRelHint = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__948) -> (let nd_uscrut6 = dtb__948 in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__949, dtb__950) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EInterp (dtb__951, dtb__952) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EDo (dtb__953, dtb__954) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__955, dtb__956, dtb__957) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ERecord (dtb__958, dtb__959, dtb__960) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EField (dtb__961, dtb__962, dtb__963) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EIf (dtb__964, dtb__965, dtb__966, dtb__967) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ECase (dtb__968, dtb__969, dtb__970) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ELet (dtb__971, dtb__972, dtb__973, dtb__974) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EPi (dtb__975, dtb__976, dtb__977, dtb__978, dtb__979, dtb__980) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EApp (dtb__981, dtb__982, dtb__983) -> (match dtb__981 with
  | Frontend_dAst.C_Expr_EVar (dtb__984, dtb__985) -> (if (v_isSubOpName dtb__984) then ((((v_hintArith p) dtb__982) sizes) v_relMissingGuard) else (if (v_isAddOpName dtb__984) then ((((v_hintArith p) dtb__982) sizes) v_relAscending) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | Frontend_dAst.C_Expr_ELam (dtb__986, dtb__987, dtb__988) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EStr (dtb__989, dtb__990) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EInt (dtb__991, dtb__992) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EVar (dtb__993, dtb__994) -> (if ((B_dData_dList.v_memName dtb__993) ctors) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__993) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__995) -> (let nd_uscrut11 = dtb__995 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__996; B_dData_dPair.f_Pair_second = dtb__997 } -> (match dtb__997 with
  | { B_dData_dPair.f_Pair_first = dtb__998; B_dData_dPair.f_Pair_second = dtb__999 } -> (if (dtb__996 = p) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (v_relUnknownSize))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1539 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relText = (fun (m : int) -> (if (m = v_relStrictSub) then "strict subterm" else (if (m = v_relStrictMinus) then "decreases by a constant, with the non-negativity guard proven" else (if (m = v_relMissingGuard) then "decreases by a constant, but the non-negativity guard is missing" else (if (m = v_relUnknownSize) then "no known size (not a subterm of a parameter)" else (if (m = v_relOtherPosition) then "decreases a different parameter" else (if (m = v_relEqual) then "unchanged" else (if (m = v_relAscending) then "increases instead of decreasing (ascending counters are not supported)" else "no size relation"))))))))

# 1558 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isDescent = (fun (m : int) -> (m > 0))

# 1561 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_filterModes = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1000, dtb__1001) -> (if (v_isDescent dtb__1000) then (B_dData_dList.C_List__x58__x58_ (dtb__1000, (v_filterModes dtb__1001))) else (v_filterModes dtb__1001))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdCallee = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1002; f_Forwarder_fwdArity = dtb__1003; f_Forwarder_fwdParams = dtb__1004; f_Forwarder_fwdCbParam = dtb__1005; f_Forwarder_fwdChain = dtb__1006; f_Forwarder_fwdArgs = dtb__1007 } -> dtb__1002
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdArity = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1008; f_Forwarder_fwdArity = dtb__1009; f_Forwarder_fwdParams = dtb__1010; f_Forwarder_fwdCbParam = dtb__1011; f_Forwarder_fwdChain = dtb__1012; f_Forwarder_fwdArgs = dtb__1013 } -> dtb__1009
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdParams = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1014; f_Forwarder_fwdArity = dtb__1015; f_Forwarder_fwdParams = dtb__1016; f_Forwarder_fwdCbParam = dtb__1017; f_Forwarder_fwdChain = dtb__1018; f_Forwarder_fwdArgs = dtb__1019 } -> dtb__1016
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdCbParam = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1020; f_Forwarder_fwdArity = dtb__1021; f_Forwarder_fwdParams = dtb__1022; f_Forwarder_fwdCbParam = dtb__1023; f_Forwarder_fwdChain = dtb__1024; f_Forwarder_fwdArgs = dtb__1025 } -> dtb__1023
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdChain = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1026; f_Forwarder_fwdArity = dtb__1027; f_Forwarder_fwdParams = dtb__1028; f_Forwarder_fwdCbParam = dtb__1029; f_Forwarder_fwdChain = dtb__1030; f_Forwarder_fwdArgs = dtb__1031 } -> dtb__1030
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdArgs = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1032; f_Forwarder_fwdArity = dtb__1033; f_Forwarder_fwdParams = dtb__1034; f_Forwarder_fwdCbParam = dtb__1035; f_Forwarder_fwdChain = dtb__1036; f_Forwarder_fwdArgs = dtb__1037 } -> dtb__1037
  | _ -> failwith "DT: impossible branch"
))

# 1363 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofLambdaArity = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1038; f_HofSpec_hofElemParam = dtb__1039; f_HofSpec_hofListArg = dtb__1040 } -> dtb__1038
  | _ -> failwith "DT: impossible branch"
))

# 1364 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofElemParam = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1041; f_HofSpec_hofElemParam = dtb__1042; f_HofSpec_hofListArg = dtb__1043 } -> dtb__1042
  | _ -> failwith "DT: impossible branch"
))

# 1365 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofListArg = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1044; f_HofSpec_hofElemParam = dtb__1045; f_HofSpec_hofListArg = dtb__1046 } -> dtb__1046
  | _ -> failwith "DT: impossible branch"
))

# 1368 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofElemBinder = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1047; f_HofCall_hofListExpr = dtb__1048; f_HofCall_hofSideArgs = dtb__1049; f_HofCall_hofBody = dtb__1050 } -> dtb__1047
  | _ -> failwith "DT: impossible branch"
))

# 1369 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofListExpr = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1051; f_HofCall_hofListExpr = dtb__1052; f_HofCall_hofSideArgs = dtb__1053; f_HofCall_hofBody = dtb__1054 } -> dtb__1052
  | _ -> failwith "DT: impossible branch"
))

# 1370 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSideArgs = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1055; f_HofCall_hofListExpr = dtb__1056; f_HofCall_hofSideArgs = dtb__1057; f_HofCall_hofBody = dtb__1058 } -> dtb__1057
  | _ -> failwith "DT: impossible branch"
))

# 1371 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofBody = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1059; f_HofCall_hofListExpr = dtb__1060; f_HofCall_hofSideArgs = dtb__1061; f_HofCall_hofBody = dtb__1062 } -> dtb__1062
  | _ -> failwith "DT: impossible branch"
))
