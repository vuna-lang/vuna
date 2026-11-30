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
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | Frontend_dAst.C_Decl_DFun (dtb__42, dtb__43, dtb__44, dtb__45) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__43; B_dData_dPair.f_Pair_second = dtb__44 } }, (v_funDeclsOf dtb__41)))
  | Frontend_dAst.C_Decl_DInstance (dtb__46, dtb__47, dtb__48, dtb__49) -> ((B_dData_dList.v_append (v_funDeclsOf dtb__48)) (v_funDeclsOf dtb__41))
  | _ -> (v_funDeclsOf dtb__41)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lookupGroup = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { B_dData_dPair.f_Pair_first = dtb__52; B_dData_dPair.f_Pair_second = dtb__53 } -> (if (dtb__52 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_lookupGroup mc0) dtb__51))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_replaceGroup = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dPair.f_Pair_first = dtb__56; B_dData_dPair.f_Pair_second = dtb__57 } -> (if (dtb__56 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__56; B_dData_dPair.f_Pair_second = mc1 }, dtb__55)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__56; B_dData_dPair.f_Pair_second = dtb__57 }, (((v_replaceGroup mc0) mc1) dtb__55))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_groupDefsGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) (mc2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
  | { B_dData_dPair.f_Pair_first = dtb__60; B_dData_dPair.f_Pair_second = dtb__61 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__60) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__60) (B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62))) mc0)) mc1) dtb__59)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__60) (B_dData_dList.C_List__x58__x58_ (dtb__61, B_dData_dList.C_List_Nil))) mc0)) (B_dData_dList.C_List__x58__x58_ (dtb__60, mc1))) dtb__59)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_groupDefs = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let stepped = (((v_groupDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) (v_funDeclsOf decls)) in (let tbl = (B_dData_dPair.v_firstOf stepped) in (let order = (B_dData_dPair.v_secondOf stepped) in ((B_dData_dList.v_map (fun (n : string) -> (let cls2 = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (B_dData_dList.v_reverse dtb__63)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = cls2 }))) (B_dData_dList.v_reverse order))))))

# 171 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_defNames = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map B_dData_dPair.v_firstOf) defs))

# 198 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_pvarParamsOf = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__64 with
  | Frontend_dAst.C_Pat_PVar (dtb__66, dtb__67) -> (B_dData_dList.C_List__x58__x58_ (dtb__66, (v_pvarParamsOf dtb__65)))
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_paramPositionOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (if (mc0 = dtb__68) then (B_dData_dMaybe.C_Maybe_Just (0)) else (match ((v_paramPositionOf mc0) dtb__69) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__70 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_spineOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__71, dtb__72, dtb__73) -> (let inner = (v_spineOf dtb__71) in { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf inner); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf inner)) dtb__72) })
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 225 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fwdTmplOk = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__74, dtb__75, dtb__76) -> (if (v_fwdTmplOk dtb__74) then (v_fwdTmplsOk dtb__75) else false)
  | Frontend_dAst.C_Expr_EField (dtb__77, dtb__78, dtb__79) -> (v_fwdTmplOk dtb__77)
  | Frontend_dAst.C_Expr_EFloat (dtb__80, dtb__81) -> true
  | Frontend_dAst.C_Expr_EStr (dtb__82, dtb__83) -> true
  | Frontend_dAst.C_Expr_EInt (dtb__84, dtb__85) -> true
  | Frontend_dAst.C_Expr_EVar (dtb__86, dtb__87) -> true
  | _ -> false
))
# 234 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdTmplsOk = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (if (v_fwdTmplOk dtb__88) then (v_fwdTmplsOk dtb__89) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_mentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EField (dtb__90, dtb__91, dtb__92) -> ((v_mentionsName mc0) dtb__90)
  | Frontend_dAst.C_Expr_EApp (dtb__93, dtb__94, dtb__95) -> (if ((v_mentionsName mc0) dtb__93) then true else ((v_anyMentionsName mc0) dtb__94))
  | Frontend_dAst.C_Expr_EVar (dtb__96, dtb__97) -> (mc0 = dtb__96)
  | _ -> false
))
# 244 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_anyMentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (if ((v_mentionsName mc0) dtb__98) then true else ((v_anyMentionsName mc0) dtb__99))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameFwdVar = (fun (pa : string B_dData_dList.t_List) (n : string) (pb : string B_dData_dList.t_List) (m : string) -> (match ((v_paramPositionOf n) pa) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> (dtb__100 = dtb__101)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> (n = m)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sameFwdArg = (fun (fuel : int) (pa : string B_dData_dList.t_List) (a : Frontend_dAst.t_Expr) (pb : string B_dData_dList.t_List) (b : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (let nd_uscrut5 = { B_dData_dPair.f_Pair_first = a; B_dData_dPair.f_Pair_second = b } in (match nd_uscrut5 with
  | { B_dData_dPair.f_Pair_first = dtb__103; B_dData_dPair.f_Pair_second = dtb__104 } -> (match dtb__103 with
  | Frontend_dAst.C_Expr_EApp (dtb__105, dtb__106, dtb__107) -> (match dtb__104 with
  | Frontend_dAst.C_Expr_EApp (dtb__108, dtb__109, dtb__110) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__105) pb) dtb__108) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__106) pb) dtb__109) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EField (dtb__111, dtb__112, dtb__113) -> (match dtb__104 with
  | Frontend_dAst.C_Expr_EField (dtb__114, dtb__115, dtb__116) -> (if (dtb__112 = dtb__115) then (((((v_sameFwdArg (fuel - 1)) pa) dtb__111) pb) dtb__114) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EFloat (dtb__117, dtb__118) -> (match dtb__104 with
  | Frontend_dAst.C_Expr_EFloat (dtb__119, dtb__120) -> (dtb__117 = dtb__119)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EStr (dtb__121, dtb__122) -> (match dtb__104 with
  | Frontend_dAst.C_Expr_EStr (dtb__123, dtb__124) -> (dtb__121 = dtb__123)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EInt (dtb__125, dtb__126) -> (match dtb__104 with
  | Frontend_dAst.C_Expr_EInt (dtb__127, dtb__128) -> (dtb__125 = dtb__127)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__129, dtb__130) -> (match dtb__104 with
  | Frontend_dAst.C_Expr_EVar (dtb__131, dtb__132) -> ((((v_sameFwdVar pa) dtb__129) pb) dtb__131)
  | _ -> false
)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))))
# 309 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_sameFwdArgs = (fun (fuel : int) (pa : string B_dData_dList.t_List) (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) (pb : string B_dData_dList.t_List) (ys : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> (match ys with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (match ys with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__133) pb) dtb__135) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__134) pb) dtb__136) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 385 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lookupForwarder = (fun (mc0 : string) (mc1 : t_Forwarder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (if ((dtb__137).f_Forwarder_fwdCallee = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__137)) else ((v_lookupForwarder mc0) dtb__138))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfHit = (fun (fwds : t_Forwarder B_dData_dList.t_List) (name : string) (params : string B_dData_dList.t_List) (h : string) (cargs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((v_paramPositionOf h) params) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = dtb__139; f_Forwarder_fwdChain = ""; f_Forwarder_fwdArgs = cargs }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_lookupForwarder h) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> (if ((B_dData_dList.v_length cargs) <= (dtb__140).f_Forwarder_fwdArity) then (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = (-1); f_Forwarder_fwdChain = h; f_Forwarder_fwdArgs = cargs })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfCall = (fun (fwds : t_Forwarder B_dData_dList.t_List) (name : string) (params : string B_dData_dList.t_List) (h : string) (cargs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (if (v_fwdTmplsOk cargs) then (v_notEmpty cargs) else false) then (if ((v_anyMentionsName name) cargs) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_forwarderOfHit fwds) name) params) h) cargs)) else B_dData_dMaybe.C_Maybe_Nothing))

# 248 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfClause = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (match mc2 with
  | { B_dData_dPair.f_Pair_first = dtb__141; B_dData_dPair.f_Pair_second = dtb__142 } -> (let params = (v_pvarParamsOf dtb__141) in (if (if ((B_dData_dList.v_length params) = (B_dData_dList.v_length dtb__141)) then (v_notEmpty params) else false) then (let nd_uscrut8 = (v_spineOf dtb__142) in (match nd_uscrut8 with
  | { B_dData_dPair.f_Pair_first = dtb__143; B_dData_dPair.f_Pair_second = dtb__144 } -> (match dtb__143 with
  | Frontend_dAst.C_Expr_EVar (dtb__145, dtb__146) -> (((((v_forwarderOfCall mc0) mc1) params) dtb__145) dtb__144)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_takeArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__147, ((v_takeArgs (mc0 - 1)) dtb__148))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 407 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_dropArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150)) else ((v_dropArgs (mc0 - 1)) dtb__150))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sumF = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (dtb__151 + (v_sumF dtb__152))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_templWeight = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EField (dtb__153, dtb__154, dtb__155) -> (1 + (v_templWeight dtb__153))
  | Frontend_dAst.C_Expr_EApp (dtb__156, dtb__157, dtb__158) -> ((1 + (v_templWeight dtb__156)) + (v_sumF ((B_dData_dList.v_map v_templWeight) dtb__157)))
  | _ -> 1
))

# 329 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_templsWeight = (fun (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (v_sumF ((B_dData_dList.v_map v_templWeight) xs)))

# 332 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameForwarder = (fun (a : t_Forwarder) (b : t_Forwarder) -> (if (if (if ((a).f_Forwarder_fwdArity = (b).f_Forwarder_fwdArity) then ((a).f_Forwarder_fwdCbParam = (b).f_Forwarder_fwdCbParam) else false) then ((a).f_Forwarder_fwdChain = (b).f_Forwarder_fwdChain) else false) then (((((v_sameFwdArgs ((2 + (v_templsWeight (a).f_Forwarder_fwdArgs)) + (v_templsWeight (b).f_Forwarder_fwdArgs))) (a).f_Forwarder_fwdParams) (a).f_Forwarder_fwdArgs) (b).f_Forwarder_fwdParams) (b).f_Forwarder_fwdArgs) else false))

# 347 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_matchForwarders = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : t_Forwarder) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (match (((v_forwarderOfClause mc0) (mc1).f_Forwarder_fwdCallee) dtb__159) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (if ((v_sameForwarder mc1) dtb__161) then (((v_matchForwarders mc0) mc1) dtb__160) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfGroup = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc1 with
  | { B_dData_dPair.f_Pair_first = dtb__162; B_dData_dPair.f_Pair_second = dtb__163 } -> (match dtb__163 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match (((v_forwarderOfClause mc0) dtb__162) dtb__164) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (if (((v_matchForwarders mc0) dtb__166) dtb__165) then (B_dData_dMaybe.C_Maybe_Just (dtb__166)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_forwardersScan = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : t_Forwarder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match ((v_forwarderOfGroup mc1) dtb__167) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> (((v_forwardersScan dtb__168) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__169, mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_forwardersScan dtb__168) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_forwardersFix = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) -> (if (fuel <= 0) then fwds else (let fwds2 = (((v_forwardersScan defs) fwds) B_dData_dList.C_List_Nil) in (if ((B_dData_dList.v_length fwds2) = (B_dData_dList.v_length fwds)) then fwds2 else (((v_forwardersFix defs) (fuel - 1)) fwds2)))))

# 379 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwardersOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let defs = (v_groupDefs decls) in (((v_forwardersFix defs) (B_dData_dList.v_length defs)) B_dData_dList.C_List_Nil)))

# 545 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_declFuel = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__170, dtb__171, dtb__172, dtb__173) -> (64 + (v_sumF ((B_dData_dList.v_map v_declFuel) dtb__172)))
  | Frontend_dAst.C_Decl_DFun (dtb__174, dtb__175, dtb__176, dtb__177) -> ((Frontend_dAstQuery.v_exprBudget 64) dtb__176)
  | _ -> 0
))

# 574 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_clausesOfDef = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__178 with
  | { B_dData_dPair.f_Pair_first = dtb__180; B_dData_dPair.f_Pair_second = dtb__181 } -> (if (dtb__180 = mc0) then dtb__181 else ((v_clausesOfDef mc0) dtb__179))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 579 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_clausesOfDefTbl = (fun (name : string) (tbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> dtb__182
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_defArity = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__183, dtb__184) -> ((v_maxInt (B_dData_dList.v_length (B_dData_dPair.v_firstOf dtb__183))) (v_defArity dtb__184))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_maxArityOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__185, dtb__186) -> ((v_maxInt (v_defArity ((v_clausesOfDefTbl dtb__185) mc1))) ((v_maxArityOf dtb__186) mc1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_ctorNameOf = (fun (mc0 : Frontend_dAst.t_Ctor) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__187; Frontend_dAst.f_Ctor_ctorType = dtb__188; Frontend_dAst.f_Ctor_ctorArity = dtb__189; Frontend_dAst.f_Ctor_ctorRef = dtb__190 } -> dtb__187
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_ctorNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (match dtb__191 with
  | Frontend_dAst.C_Decl_DData (dtb__193, dtb__194, dtb__195, dtb__196, dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> ((B_dData_dList.v_append ((B_dData_dList.v_map v_ctorNameOf) dtb__196)) (v_ctorNamesOf dtb__192))
  | Frontend_dAst.C_Decl_DRecord (dtb__202, dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208, dtb__209) -> (B_dData_dList.C_List__x58__x58_ (dtb__202, (v_ctorNamesOf dtb__192)))
  | _ -> (v_ctorNamesOf dtb__192)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_patSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__210, dtb__211, dtb__212) -> (((((v_fieldsSizeStrict dtb__211) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PCon (dtb__213, dtb__214, dtb__215) -> (((((v_patsSizeStrict dtb__214) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PWild (dtb__216) -> mc3
  | Frontend_dAst.C_Pat_PVar (dtb__217, dtb__218) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__217; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_length mc2); B_dData_dPair.f_Pair_second = mc2 } } }, mc3))
  | Frontend_dAst.C_Pat_PAs (dtb__219, dtb__220, dtb__221) -> ((((v_patSizeStrict dtb__220) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__219; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_length mc2); B_dData_dPair.f_Pair_second = mc2 } } }, mc3)))
  | _ -> mc3
))
# 615 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_patsSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : int) (mc4 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (((((v_patsSizeStrict dtb__223) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__222) mc1) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 620 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fieldsSizeStrict = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : int) (mc4 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (match dtb__224 with
  | { B_dData_dPair.f_Pair_first = dtb__226; B_dData_dPair.f_Pair_second = dtb__227 } -> (((((v_fieldsSizeStrict dtb__225) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__227) mc1) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_strSizeEntriesGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> ((B_dData_dList.v_append ((((v_patSizeStrict dtb__228) mc1) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil)) ((v_strSizeEntriesGo dtb__229) (mc1 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_strSizeEntries = (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((v_strSizeEntriesGo pats) 0))

# 682 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sizeOfVarStrict = (fun (mc0 : string) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> (match dtb__230 with
  | { B_dData_dPair.f_Pair_first = dtb__232; B_dData_dPair.f_Pair_second = dtb__233 } -> (if (dtb__232 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__233)) else ((v_sizeOfVarStrict mc0) dtb__231))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 707 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_cmpOpOf = (fun (mc0 : string) -> (if (mc0 = "bi_le_int") then "le" else (if (mc0 = "bi_ge_int") then "ge" else (if (mc0 = "bi_lt_int") then "lt" else (if (mc0 = "bi_gt_int") then "gt" else mc0)))))

# 715 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_opBaseName = (fun (name : string) -> (B_dData_dPair.v_secondOf (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name))))

# 724 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lastTwoGo = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (((v_lastTwoGo mc1) dtb__234) dtb__235)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 720 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_lastTwo = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__236, dtb__237) -> (match dtb__237 with
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> (B_dData_dMaybe.C_Maybe_Just ((((v_lastTwoGo dtb__236) dtb__238) dtb__239)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 761 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isNatCoerceName = (fun (name : string) -> (let b = (v_opBaseName name) in (if (if (b = "natToInt") then true else (b = "natFromInt")) then true else (b = "toInt"))))

# 755 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_varOfExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__240, dtb__241, dtb__242) -> (match dtb__240 with
  | Frontend_dAst.C_Expr_EVar (dtb__243, dtb__244) -> (match dtb__241 with
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> (match dtb__246 with
  | B_dData_dList.C_List_Nil -> (if (v_isNatCoerceName dtb__243) then (v_varOfExpr dtb__245) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__247, dtb__248) -> (B_dData_dMaybe.C_Maybe_Just (dtb__247))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 728 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardLE = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> (match dtb__249 with
  | { B_dData_dPair.f_Pair_first = dtb__250; B_dData_dPair.f_Pair_second = dtb__251 } -> (match dtb__251 with
  | Frontend_dAst.C_Expr_EInt (dtb__252, dtb__253) -> (if (dtb__252 = 0) then (v_varOfExpr dtb__250) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 737 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardGE = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__254) -> (match dtb__254 with
  | { B_dData_dPair.f_Pair_first = dtb__255; B_dData_dPair.f_Pair_second = dtb__256 } -> (match dtb__255 with
  | Frontend_dAst.C_Expr_EInt (dtb__257, dtb__258) -> (if (dtb__257 = 0) then (v_varOfExpr dtb__256) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 746 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardLT = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (match dtb__259 with
  | { B_dData_dPair.f_Pair_first = dtb__260; B_dData_dPair.f_Pair_second = dtb__261 } -> (match dtb__261 with
  | Frontend_dAst.C_Expr_EInt (dtb__262, dtb__263) -> (if (dtb__262 = 1) then (v_varOfExpr dtb__260) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 689 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardPosVar = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = e in (match nd_uscrut1 with
  | Frontend_dAst.C_Expr_EApp (dtb__264, dtb__265, dtb__266) -> (match dtb__264 with
  | Frontend_dAst.C_Expr_EVar (dtb__267, dtb__268) -> (if ((v_cmpOpOf (v_opBaseName dtb__267)) = "le") then (v_guardLE dtb__265) else (if ((v_cmpOpOf (v_opBaseName dtb__267)) = "ge") then (v_guardGE dtb__265) else (if ((v_cmpOpOf (v_opBaseName dtb__267)) = "lt") then (v_guardLT dtb__265) else (if ((v_cmpOpOf (v_opBaseName dtb__267)) = "<=") then (v_guardLE dtb__265) else (if ((v_cmpOpOf (v_opBaseName dtb__267)) = ">=") then (v_guardGE dtb__265) else (if ((v_cmpOpOf (v_opBaseName dtb__267)) = "<") then (v_guardLT dtb__265) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 769 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardUnion = (fun (a : string B_dData_dList.t_List) (b : string B_dData_dList.t_List) -> (v_dedup ((B_dData_dList.v_append a) b)))

# 772 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_guardInter = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__269, dtb__270) -> (if ((B_dData_dList.v_memName dtb__269) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__269, ((v_guardInter dtb__270) mc1))) else ((v_guardInter dtb__270) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardThenPosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (match dtb__271 with
  | { B_dData_dPair.f_Pair_first = dtb__272; B_dData_dPair.f_Pair_second = dtb__273 } -> (match dtb__273 with
  | Frontend_dAst.C_Expr_EInt (dtb__274, dtb__275) -> (if (if (op = "gt") then true else (op = ">")) then (if (dtb__274 >= 0) then (v_varOfExpr dtb__272) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__274 >= 1) then (v_varOfExpr dtb__272) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__272 with
  | Frontend_dAst.C_Expr_EInt (dtb__276, dtb__277) -> (if (if (op = "lt") then true else (op = "<")) then (if (dtb__276 >= 0) then (v_varOfExpr dtb__273) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "le") then true else (op = "<=")) then (if (dtb__276 >= 1) then (v_varOfExpr dtb__273) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 803 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardElsePosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match dtb__278 with
  | { B_dData_dPair.f_Pair_first = dtb__279; B_dData_dPair.f_Pair_second = dtb__280 } -> (match dtb__280 with
  | Frontend_dAst.C_Expr_EInt (dtb__281, dtb__282) -> (if (if (op = "le") then true else (op = "<=")) then (if (dtb__281 >= 0) then (v_varOfExpr dtb__279) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "lt") then true else (op = "<")) then (if (dtb__281 >= 1) then (v_varOfExpr dtb__279) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__279 with
  | Frontend_dAst.C_Expr_EInt (dtb__283, dtb__284) -> (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__283 >= 0) then (v_varOfExpr dtb__280) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "gt") then true else (op = ">")) then (if (dtb__283 >= 1) then (v_varOfExpr dtb__280) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 873 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isTrueLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__285, dtb__286) -> (dtb__285 <> 0)
  | _ -> false
))

# 853 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_guardElsePosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__287, dtb__288, dtb__289) -> (match dtb__287 with
  | Frontend_dAst.C_Expr_EVar (dtb__290, dtb__291) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__290)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__288 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (match dtb__293 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> (match dtb__295 with
  | B_dData_dList.C_List_Nil -> ((v_guardInter (v_guardElsePosVars dtb__292)) (v_guardElsePosVars dtb__294))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__288 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> (match dtb__297 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (match dtb__299 with
  | B_dData_dList.C_List_Nil -> ((v_guardUnion (v_guardElsePosVars dtb__296)) (v_guardElsePosVars dtb__298))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (match ((v_guardElsePosAtom opn) dtb__288) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> (B_dData_dList.C_List__x58__x58_ (dtb__300, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__301, dtb__302, dtb__303, dtb__304) -> (if (v_isTrueLit dtb__302) then ((v_guardUnion (v_guardElsePosVars dtb__301)) (v_guardElsePosVars dtb__303)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 877 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isFalseLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__305, dtb__306) -> (dtb__305 = 0)
  | _ -> false
))

# 830 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_guardThenPosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__307, dtb__308, dtb__309) -> (match dtb__307 with
  | Frontend_dAst.C_Expr_EVar (dtb__310, dtb__311) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__310)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__308 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313) -> (match dtb__313 with
  | B_dData_dList.C_List__x58__x58_ (dtb__314, dtb__315) -> (match dtb__315 with
  | B_dData_dList.C_List_Nil -> ((v_guardUnion (v_guardThenPosVars dtb__312)) (v_guardThenPosVars dtb__314))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__308 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__317 with
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (match dtb__319 with
  | B_dData_dList.C_List_Nil -> ((v_guardInter (v_guardThenPosVars dtb__316)) (v_guardThenPosVars dtb__318))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (match ((v_guardThenPosAtom opn) dtb__308) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__320) -> (B_dData_dList.C_List__x58__x58_ (dtb__320, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__321, dtb__322, dtb__323, dtb__324) -> (if (v_isFalseLit dtb__323) then ((v_guardUnion (v_guardThenPosVars dtb__321)) (v_guardThenPosVars dtb__322)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 904 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_pathInPats = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__325, dtb__326) -> (match (((v_pathInPat mc0) dtb__325) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> (B_dData_dMaybe.C_Maybe_Just (dtb__327))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInPats mc0) dtb__326) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 911 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_pathInFields = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (match dtb__328 with
  | { B_dData_dPair.f_Pair_first = dtb__330; B_dData_dPair.f_Pair_second = dtb__331 } -> (match (((v_pathInPat mc0) dtb__331) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (B_dData_dMaybe.C_Maybe_Just (dtb__332))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInFields mc0) dtb__329) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 918 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_pathInPat = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : int B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__333, dtb__334, dtb__335) -> ((((v_pathInFields mc0) dtb__334) mc2) 0)
  | Frontend_dAst.C_Pat_PCon (dtb__336, dtb__337, dtb__338) -> ((((v_pathInPats mc0) dtb__337) mc2) 0)
  | Frontend_dAst.C_Pat_PWild (dtb__339) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Pat_PVar (dtb__340, dtb__341) -> (if (dtb__340 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 925 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_projectionOfDef = (fun (d : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (let nd_uscrut1 = (B_dData_dPair.v_secondOf d) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__342, dtb__343) -> (match dtb__343 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut6 = (B_dData_dPair.v_firstOf dtb__342) in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (match dtb__345 with
  | B_dData_dList.C_List_Nil -> (match (B_dData_dPair.v_secondOf dtb__342) with
  | Frontend_dAst.C_Expr_EVar (dtb__346, dtb__347) -> (match (((v_pathInPat dtb__346) dtb__344) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> (if (v_notEmpty dtb__348) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf d); B_dData_dPair.f_Pair_second = dtb__348 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ECase (dtb__349, dtb__350, dtb__351) -> (let nd_uscrut14 = { B_dData_dPair.f_Pair_first = dtb__344; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__349; B_dData_dPair.f_Pair_second = dtb__350 } } in (match nd_uscrut14 with
  | { B_dData_dPair.f_Pair_first = dtb__352; B_dData_dPair.f_Pair_second = dtb__353 } -> (match dtb__352 with
  | Frontend_dAst.C_Pat_PVar (dtb__354, dtb__355) -> (match dtb__353 with
  | { B_dData_dPair.f_Pair_first = dtb__356; B_dData_dPair.f_Pair_second = dtb__357 } -> (match dtb__356 with
  | Frontend_dAst.C_Expr_EVar (dtb__358, dtb__359) -> (match dtb__357 with
  | B_dData_dList.C_List__x58__x58_ (dtb__360, dtb__361) -> (match dtb__361 with
  | B_dData_dList.C_List_Nil -> (if (dtb__354 = dtb__358) then (match (dtb__360).Frontend_dAst.f_Alt_altBody with
  | Frontend_dAst.C_Expr_EVar (dtb__362, dtb__363) -> (match (((v_pathInPat dtb__362) (dtb__360).Frontend_dAst.f_Alt_altPat) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> (if (v_notEmpty dtb__364) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf d); B_dData_dPair.f_Pair_second = dtb__364 })) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 956 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_projectionsOf = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__365, dtb__366) -> (match (v_projectionOfDef dtb__365) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (B_dData_dList.C_List__x58__x58_ (dtb__367, (v_projectionsOf dtb__366)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionsOf dtb__366)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldProjPrefix = "$field."

# 971 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldEntryName = (fun (p : (string, int) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf p))

# 974 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldEntryIndex = (fun (p : (string, int) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_secondOf p))

# 977 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldNameOfField = (fun (f : Frontend_dAst.t_Field) -> (f).Frontend_dAst.f_Field_fieldName)

# 980 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_numberedFieldNames = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_fieldNameOfField dtb__368); B_dData_dPair.f_Pair_second = mc1 }, ((v_numberedFieldNames dtb__369) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 997 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_reprAlias = (fun (mc0 : Frontend_dAst.t_ReprTier) -> (match mc0 with
  | Frontend_dAst.C_ReprTier_ReprAlias -> true
  | _ -> false
))

# 984 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_recordFieldEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__370, dtb__371) -> (let prev = (v_recordFieldEntries dtb__371) in (match dtb__370 with
  | Frontend_dAst.C_Decl_DRecord (dtb__372, dtb__373, dtb__374, dtb__375, dtb__376, dtb__377, dtb__378, dtb__379) -> (if (v_reprAlias dtb__377) then { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf prev); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append ((B_dData_dList.v_map v_fieldNameOfField) dtb__374)) (B_dData_dPair.v_secondOf prev)) } else { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append ((v_numberedFieldNames dtb__374) 0)) (B_dData_dPair.v_firstOf prev)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf prev) })
  | _ -> prev
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldIndexOfEntries = (fun (name : string) (entries : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let nd_uscrut2 = (v_dedupInts ((B_dData_dList.v_map v_fieldEntryIndex) ((B_dData_dList.v_filter (fun (p : (string, int) B_dData_dPair.t_Pair) -> ((v_fieldEntryName p) = name))) entries))) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (match dtb__381 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__380))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1015 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fieldProjectionsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (if ((B_dData_dList.v_memName dtb__382) mc2) then (((v_fieldProjectionsGo dtb__383) mc1) mc2) else (match ((v_fieldIndexOfEntries dtb__382) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_fieldProjPrefix ^ dtb__382); B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__384, B_dData_dList.C_List_Nil)) }, (((v_fieldProjectionsGo dtb__383) mc1) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_fieldProjectionsGo dtb__383) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1007 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldProjectionsOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let collected = (v_recordFieldEntries decls) in (let entries = (B_dData_dPair.v_firstOf collected) in (let poisoned = (B_dData_dPair.v_secondOf collected) in (((v_fieldProjectionsGo (v_dedup ((B_dData_dList.v_map v_fieldEntryName) entries))) entries) poisoned)))))

# 1035 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fieldProjPath = (fun (mc0 : string) (mc1 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__385 with
  | { B_dData_dPair.f_Pair_first = dtb__387; B_dData_dPair.f_Pair_second = dtb__388 } -> (if (mc0 = dtb__387) then (B_dData_dMaybe.C_Maybe_Just (dtb__388)) else ((v_fieldProjPath mc0) dtb__386))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldIndexOf = (fun (f : string) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((v_fieldProjPath (v_fieldProjPrefix ^ f)) projs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> (let nd_uscrut4 = dtb__389 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (match dtb__391 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__390))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sizeOfExpr = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__392, dtb__393, dtb__394) -> (let nd_uscrut6 = (((v_sizeOfExpr mc0) mc1) dtb__392) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> (match dtb__395 with
  | { B_dData_dPair.f_Pair_first = dtb__396; B_dData_dPair.f_Pair_second = dtb__397 } -> (match dtb__397 with
  | { B_dData_dPair.f_Pair_first = dtb__398; B_dData_dPair.f_Pair_second = dtb__399 } -> (match ((v_fieldIndexOf dtb__393) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__396; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (dtb__398 + 1); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__399) (B_dData_dList.C_List__x58__x58_ (dtb__400, B_dData_dList.C_List_Nil))) } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__401, dtb__402) -> ((v_sizeOfVarStrict dtb__401) mc1)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 645 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendSizesStrict = (fun (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (scrut : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (match (((v_sizeOfExpr projs) sizes) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (let nd_uscrut6 = dtb__403 in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__404; B_dData_dPair.f_Pair_second = dtb__405 } -> (match dtb__405 with
  | { B_dData_dPair.f_Pair_first = dtb__406; B_dData_dPair.f_Pair_second = dtb__407 } -> (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__408, dtb__409) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__408; B_dData_dPair.f_Pair_second = dtb__403 }, sizes))
  | Frontend_dAst.C_Pat_PAs (dtb__410, dtb__411, dtb__412) -> ((((v_extendSizesStrict projs) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__410; B_dData_dPair.f_Pair_second = dtb__403 }, sizes))) scrut) dtb__411)
  | Frontend_dAst.C_Pat_PCon (dtb__413, dtb__414, dtb__415) -> ((B_dData_dList.v_append sizes) (((((v_patsSizeStrict dtb__414) dtb__404) dtb__407) 0) B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PRecord (dtb__416, dtb__417, dtb__418) -> ((B_dData_dList.v_append sizes) (((((v_fieldsSizeStrict dtb__417) dtb__404) dtb__407) 0) B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__419) -> sizes
  | Frontend_dAst.C_Pat_PInt (dtb__420, dtb__421) -> sizes
  | Frontend_dAst.C_Pat_PStr (dtb__422, dtb__423) -> sizes
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> sizes
  | _ -> failwith "DT: impossible branch"
))

# 674 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendLocalClauses = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__424, dtb__425) -> (((v_extendLocalClauses mc0) ((((v_extendSizesStrict mc0) mc1) (dtb__424).Frontend_dAst.f_LocalClause_lcBody) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty))))) dtb__425)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_extendBindingSizes = (fun (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__426) -> ((((v_extendSizesStrict projs) sizes) dtb__426) (b).Frontend_dAst.f_Binding_bindPat)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__427) -> (((v_extendLocalClauses projs) sizes) dtb__427)
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendByBinds = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (((v_extendByBinds mc0) dtb__429) (((v_extendBindingSizes mc0) mc2) dtb__428))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_projHas = (fun (mc0 : string) (mc1 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__430, dtb__431) -> (match dtb__430 with
  | { B_dData_dPair.f_Pair_first = dtb__432; B_dData_dPair.f_Pair_second = dtb__433 } -> (if (mc0 = dtb__432) then true else ((v_projHas mc0) dtb__431))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1048 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sameCtorGo = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__434, dtb__435) -> (match dtb__434 with
  | Frontend_dAst.C_Expr_EVar (dtb__436, dtb__437) -> (match ((v_sizeOfVarStrict dtb__436) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__438) -> (let nd_uscrut11 = dtb__438 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__439; B_dData_dPair.f_Pair_second = dtb__440 } -> (match dtb__440 with
  | { B_dData_dPair.f_Pair_first = dtb__441; B_dData_dPair.f_Pair_second = dtb__442 } -> (((((((v_sameCtorField dtb__439) dtb__441) dtb__442) mc0) dtb__435) mc2) mc3)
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
# 1060 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_sameCtorField = (fun (base : int) (depth : int) (path : int B_dData_dList.t_List) (p : int) (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (k : int) -> (if (base = p) then (if (depth = 1) then (match path with
  | B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__444 with
  | B_dData_dList.C_List_Nil -> (if (dtb__443 = k) then ((((v_sameCtorGo p) rest) sizes) (k + 1)) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false) else false))

# 1045 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameCtorApp = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((v_sameCtorGo p) args) sizes) 0))

# 1075 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_findWrapField = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__445, dtb__446) -> (match dtb__445 with
  | Frontend_dAst.C_Expr_EVar (dtb__447, dtb__448) -> (match ((v_sizeOfVarStrict dtb__447) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__449) -> (let nd_uscrut11 = dtb__449 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__450; B_dData_dPair.f_Pair_second = dtb__451 } -> (match dtb__451 with
  | { B_dData_dPair.f_Pair_first = dtb__452; B_dData_dPair.f_Pair_second = dtb__453 } -> (if (dtb__450 = mc0) then ((((((v_wrapCheck mc0) dtb__446) mc2) mc3) dtb__452) dtb__453) else ((((v_findWrapField mc0) dtb__446) mc2) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_findWrapField mc0) dtb__446) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_findWrapField mc0) dtb__446) mc2) (mc3 + 1))
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1093 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_wrapCheck = (fun (p : int) (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (k : int) (depth : int) (path : int B_dData_dList.t_List) -> (if (depth > 0) then (match path with
  | B_dData_dList.C_List__x58__x58_ (dtb__454, dtb__455) -> (if (dtb__454 = k) then (if (v_notEmpty dtb__455) then (B_dData_dMaybe.C_Maybe_Just ((k + 2))) else ((((v_findWrapField p) rest) sizes) (k + 1))) else ((((v_findWrapField p) rest) sizes) (k + 1)))
  | B_dData_dList.C_List_Nil -> ((((v_findWrapField p) rest) sizes) (k + 1))
  | _ -> failwith "DT: impossible branch"
) else ((((v_findWrapField p) rest) sizes) (k + 1))))

# 1106 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posVarIn = (fun (x : string) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (if ((B_dData_dList.v_memName x) region) then true else (((v_posHasTbl caller) p) facts)))

# 1117 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isSubOpName = (fun (op : string) -> (if (if (if (op = "-") then true else (op = "Base.Trait.Num.sub")) then true else (op = "Base.Trait.Num.-")) then true else ((v_opBaseName op) = "natSub")))

# 1122 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isAddOpName = (fun (op : string) -> (if (if (op = "+") then true else (op = "Base.Trait.Num.add")) then true else (op = "Base.Trait.Num.+")))

# 1135 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_natLitOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__456, dtb__457, dtb__458) -> (match dtb__456 with
  | Frontend_dAst.C_Expr_EVar (dtb__459, dtb__460) -> (match dtb__457 with
  | B_dData_dList.C_List__x58__x58_ (dtb__461, dtb__462) -> (match dtb__462 with
  | B_dData_dList.C_List_Nil -> (let b = (v_opBaseName dtb__459) in (if (if (b = "S") then true else (b = "Succ")) then (match (v_natLitOf dtb__461) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__463 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__464, dtb__465) -> (let b = (v_opBaseName dtb__464) in (if (if (b = "Z") then true else (b = "Zero")) then (B_dData_dMaybe.C_Maybe_Just (0)) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dAst.C_Expr_EInt (dtb__466, dtb__467) -> (if (dtb__466 >= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__466)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1152 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithMinusBase = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : int) (mc3 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : string) (mc5 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__468, dtb__469) -> (match ((v_sizeOfVarStrict dtb__468) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__470) -> (let nd_uscrut11 = dtb__470 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__471; B_dData_dPair.f_Pair_second = dtb__472 } -> (match dtb__472 with
  | { B_dData_dPair.f_Pair_first = dtb__473; B_dData_dPair.f_Pair_second = dtb__474 } -> (if (dtb__471 = mc0) then (if (dtb__473 = 0) then (if (((((v_posVarIn dtb__468) mc0) mc4) mc5) mc6) then (B_dData_dMaybe.C_Maybe_Just (4)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1125 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithMinus = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (let nd_uscrut6 = (v_lastTwo args) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (match dtb__475 with
  | { B_dData_dPair.f_Pair_first = dtb__476; B_dData_dPair.f_Pair_second = dtb__477 } -> (match (v_natLitOf dtb__477) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (if (dtb__478 > 0) then (((((((v_arithMinusBase p) dtb__476) dtb__478) sizes) caller) facts) region) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1109 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithRel = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__479, dtb__480, dtb__481) -> (match dtb__479 with
  | Frontend_dAst.C_Expr_EVar (dtb__482, dtb__483) -> (if (v_isSubOpName dtb__482) then ((((((v_arithMinus mc0) dtb__480) mc2) mc3) mc4) mc5) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1183 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lastOf = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__484, dtb__485) -> (match dtb__485 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__484))
  | _ -> (v_lastOf dtb__485)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_projRel = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (v_lastOf args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__486) -> (match dtb__486 with
  | Frontend_dAst.C_Expr_EVar (dtb__487, dtb__488) -> (match ((v_sizeOfVarStrict dtb__487) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (let nd_uscrut9 = dtb__489 in (match nd_uscrut9 with
  | { B_dData_dPair.f_Pair_first = dtb__490; B_dData_dPair.f_Pair_second = dtb__491 } -> (match dtb__491 with
  | { B_dData_dPair.f_Pair_first = dtb__492; B_dData_dPair.f_Pair_second = dtb__493 } -> (if (dtb__490 = p) then (B_dData_dMaybe.C_Maybe_Just (1)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1253 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_groupHead = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__494, dtb__495) -> (if ((B_dData_dList.v_memName dtb__494) mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__494)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1257 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_nthExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__496, dtb__497) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__496)) else ((v_nthExpr dtb__497) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_substFwd = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__498, dtb__499, dtb__500) -> (Frontend_dAst.C_Expr_EField ((((v_substFwd mc0) mc1) dtb__498), dtb__499, dtb__500))
  | Frontend_dAst.C_Expr_EApp (dtb__501, dtb__502, dtb__503) -> (Frontend_dAst.C_Expr_EApp ((((v_substFwd mc0) mc1) dtb__501), ((B_dData_dList.v_map ((v_substFwd mc0) mc1)) dtb__502), dtb__503))
  | Frontend_dAst.C_Expr_EVar (dtb__504, dtb__505) -> (match ((v_paramPositionOf dtb__504) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__506) -> (match ((v_nthExpr mc1) dtb__506) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__507) -> dtb__507
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__504, dtb__505))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__504, dtb__505))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 414 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fwFieldsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__508, dtb__509) -> (match dtb__508 with
  | { B_dData_dPair.f_Pair_first = dtb__510; B_dData_dPair.f_Pair_second = dtb__511 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__510; B_dData_dPair.f_Pair_second = (((v_fwExprF (mc0 - 1)) mc1) dtb__511) }, (((v_fwFieldsF (mc0 - 1)) mc1) dtb__509)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 419 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwBindsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__512, dtb__513) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwBindingF (mc0 - 1)) mc1) dtb__512), (((v_fwBindsF (mc0 - 1)) mc1) dtb__513)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 423 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwBindingF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__515) -> (Frontend_dAst.C_BindingValue_BVal ((((v_fwExprF (fuel - 1)) fwds) dtb__515)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__516) -> (Frontend_dAst.C_BindingValue_BClauses ((((v_fwClausesF (fuel - 1)) fwds) dtb__516)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__514) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__514 with Frontend_dAst.f_BindingSig_sigType = (((v_fwExprF (fuel - 1)) fwds) (dtb__514).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 436 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwAltsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__517, dtb__518) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__517 with Frontend_dAst.f_Alt_altBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__517).Frontend_dAst.f_Alt_altBody) }, (((v_fwAltsF (mc0 - 1)) mc1) dtb__518)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 441 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwClausesF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__519, dtb__520) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__519 with Frontend_dAst.f_LocalClause_lcBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__519).Frontend_dAst.f_LocalClause_lcBody) }, (((v_fwClausesF (mc0 - 1)) mc1) dtb__520)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 446 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwStmtsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__521, dtb__522) -> (match dtb__521 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__523, dtb__524, dtb__525) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__523, (((v_fwExprF (mc0 - 1)) mc1) dtb__524), dtb__525)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__522)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__526, dtb__527) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr ((((v_fwExprF (mc0 - 1)) mc1) dtb__526), dtb__527)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__522)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__528, dtb__529) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet ((((v_fwBindsF (mc0 - 1)) mc1) dtb__528), dtb__529)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__522)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 454 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwPartsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__530, dtb__531) -> (match dtb__530 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__532) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__532)), (((v_fwPartsF (mc0 - 1)) mc1) dtb__531)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__533) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((((v_fwExprF (mc0 - 1)) mc1) dtb__533))), (((v_fwPartsF (mc0 - 1)) mc1) dtb__531)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 461 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwArgsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__534, dtb__535) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwExprF (mc0 - 1)) mc1) dtb__534), (((v_fwArgsF (mc0 - 1)) mc1) dtb__535)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 468 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdReduce = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (headExpr : Frontend_dAst.t_Expr) (spine : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (fuel <= 0) then (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp)) else (match headExpr with
  | Frontend_dAst.C_Expr_EVar (dtb__536, dtb__537) -> (match ((v_lookupForwarder dtb__536) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__538) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__538) spine) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__536, dtb__537)), spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__539, dtb__540, dtb__541) -> (let flat = (v_spineOf headExpr) in (let innerHead = (B_dData_dPair.v_firstOf flat) in (match innerHead with
  | Frontend_dAst.C_Expr_EVar (dtb__542, dtb__543) -> (match ((v_lookupForwarder dtb__542) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__544) ((B_dData_dList.v_append (B_dData_dPair.v_secondOf flat)) spine)) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
)))
  | _ -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
)))
# 491 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdReduceTaken = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (f : t_Forwarder) (spine : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if ((B_dData_dList.v_length spine) >= (f).f_Forwarder_fwdArity) then (let taken = ((v_takeArgs (f).f_Forwarder_fwdArity) spine) in (let rest = ((v_dropArgs (f).f_Forwarder_fwdArity) spine) in (let mapped = (((v_fwArgsF (fuel - 1)) fwds) ((B_dData_dList.v_map ((v_substFwd (f).f_Forwarder_fwdParams) taken)) (f).f_Forwarder_fwdArgs)) in (let whole = ((B_dData_dList.v_append mapped) rest) in (if ((f).f_Forwarder_fwdCbParam >= 0) then (match ((v_nthExpr taken) (f).f_Forwarder_fwdCbParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__545) -> (((((v_fwdReduce (fuel - 1)) fwds) dtb__545) whole) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), whole, sp))
  | _ -> failwith "DT: impossible branch"
) else (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdChain, sp))) whole) sp)))))) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), spine, sp))))
# 508 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwExprF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EApp (dtb__546, dtb__547, dtb__548) -> (let args2 = (((v_fwArgsF (fuel - 1)) fwds) dtb__547) in (match dtb__546 with
  | Frontend_dAst.C_Expr_EVar (dtb__549, dtb__550) -> (match ((v_lookupForwarder dtb__549) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__549, dtb__550))) args2) dtb__548)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__549, dtb__550)), args2, dtb__548))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__552, dtb__553, dtb__554) -> (let flat = (v_spineOf e) in (match (B_dData_dPair.v_firstOf flat) with
  | Frontend_dAst.C_Expr_EVar (dtb__555, dtb__556) -> (match ((v_lookupForwarder dtb__555) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__557) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__555, dtb__556))) (((v_fwArgsF (fuel - 1)) fwds) (B_dData_dPair.v_secondOf flat))) dtb__548)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__546), args2, dtb__548))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__546), args2, dtb__548))
))
  | _ -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__546), args2, dtb__548))
))
  | Frontend_dAst.C_Expr_ELam (dtb__558, dtb__559, dtb__560) -> (Frontend_dAst.C_Expr_ELam (dtb__558, (((v_fwExprF (fuel - 1)) fwds) dtb__559), dtb__560))
  | Frontend_dAst.C_Expr_ELet (dtb__561, dtb__562, dtb__563, dtb__564) -> (Frontend_dAst.C_Expr_ELet ((((v_fwBindsF (fuel - 1)) fwds) dtb__561), (((v_fwExprF (fuel - 1)) fwds) dtb__562), dtb__563, dtb__564))
  | Frontend_dAst.C_Expr_ECase (dtb__565, dtb__566, dtb__567) -> (Frontend_dAst.C_Expr_ECase ((((v_fwExprF (fuel - 1)) fwds) dtb__565), (((v_fwAltsF (fuel - 1)) fwds) dtb__566), dtb__567))
  | Frontend_dAst.C_Expr_EIf (dtb__568, dtb__569, dtb__570, dtb__571) -> (Frontend_dAst.C_Expr_EIf ((((v_fwExprF (fuel - 1)) fwds) dtb__568), (((v_fwExprF (fuel - 1)) fwds) dtb__569), (((v_fwExprF (fuel - 1)) fwds) dtb__570), dtb__571))
  | Frontend_dAst.C_Expr_EField (dtb__572, dtb__573, dtb__574) -> (Frontend_dAst.C_Expr_EField ((((v_fwExprF (fuel - 1)) fwds) dtb__572), dtb__573, dtb__574))
  | Frontend_dAst.C_Expr_ERecord (dtb__575, dtb__576, dtb__577) -> (Frontend_dAst.C_Expr_ERecord (dtb__575, (((v_fwFieldsF (fuel - 1)) fwds) dtb__576), dtb__577))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__578, dtb__579, dtb__580) -> (Frontend_dAst.C_Expr_ERecUpdate ((((v_fwExprF (fuel - 1)) fwds) dtb__578), (((v_fwFieldsF (fuel - 1)) fwds) dtb__579), dtb__580))
  | Frontend_dAst.C_Expr_EDo (dtb__581, dtb__582) -> (Frontend_dAst.C_Expr_EDo ((((v_fwStmtsF (fuel - 1)) fwds) dtb__581), dtb__582))
  | Frontend_dAst.C_Expr_EPi (dtb__583, dtb__584, dtb__585, dtb__586, dtb__587, dtb__588) -> (Frontend_dAst.C_Expr_EPi (dtb__583, dtb__584, dtb__585, (((v_fwExprF (fuel - 1)) fwds) dtb__586), (((v_fwExprF (fuel - 1)) fwds) dtb__587), dtb__588))
  | Frontend_dAst.C_Expr_EInterp (dtb__589, dtb__590) -> (Frontend_dAst.C_Expr_EInterp ((((v_fwPartsF (fuel - 1)) fwds) dtb__589), dtb__590))
  | _ -> e
)))

# 411 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwFields = (fun (fwds : t_Forwarder B_dData_dList.t_List) (fields : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_fwFieldsF ((Frontend_dAstQuery.v_exprBudget 32) (Frontend_dAst.C_Expr_ERecord ("", fields, Frontend_dAst.v_noNodeRef)))) fwds) fields))

# 557 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fwDeclF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (if (fuel <= 0) then d else (match d with
  | Frontend_dAst.C_Decl_DFun (dtb__591, dtb__592, dtb__593, dtb__594) -> (Frontend_dAst.C_Decl_DFun (dtb__591, dtb__592, (((v_fwExprF (fuel - 1)) fwds) dtb__593), dtb__594))
  | Frontend_dAst.C_Decl_DInstance (dtb__595, dtb__596, dtb__597, dtb__598) -> (Frontend_dAst.C_Decl_DInstance (dtb__595, dtb__596, ((B_dData_dList.v_map ((v_fwDeclF (fuel - 1)) fwds)) dtb__597), dtb__598))
  | _ -> d
)))

# 554 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwDecl = (fun (fwds : t_Forwarder B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (((v_fwDeclF (v_declFuel d)) fwds) d))

# 568 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_expandForwarders = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match (v_forwardersOf decls) with
  | B_dData_dList.C_List_Nil -> decls
  | dtb__599 -> ((B_dData_dList.v_map (v_fwDecl dtb__599)) decls)
))

# 882 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argPositive = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (i : int) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (match ((v_nthExpr args) i) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__600) -> (match dtb__600 with
  | Frontend_dAst.C_Expr_EInt (dtb__601, dtb__602) -> (dtb__601 > 0)
  | Frontend_dAst.C_Expr_EVar (dtb__603, dtb__604) -> (if ((B_dData_dList.v_memName dtb__603) region) then true else (match ((v_sizeOfVarStrict dtb__603) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__605) -> (let nd_uscrut12 = dtb__605 in (match nd_uscrut12 with
  | { B_dData_dPair.f_Pair_first = dtb__606; B_dData_dPair.f_Pair_second = dtb__607 } -> (match dtb__607 with
  | { B_dData_dPair.f_Pair_first = dtb__608; B_dData_dPair.f_Pair_second = dtb__609 } -> (if (dtb__608 = 0) then (((v_posHasTbl caller) dtb__606) facts) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 1277 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_unaryHofSpec = { f_HofSpec_hofLambdaArity = 1; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 1 }

# 1280 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_foldLHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 1; f_HofSpec_hofListArg = 2 }

# 1283 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_foldRHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 2 }

# 1292 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSpecIn = (fun (m : string) (b : string) -> (if (m = "Base.Data.List") then (if (if (if (if (b = "map") then true else (b = "filter")) then true else (b = "concatMap")) then true else (b = "mapMaybe")) then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else (if (b = "foldl") then (B_dData_dMaybe.C_Maybe_Just (v_foldLHofSpec)) else (if (b = "foldr") then (B_dData_dMaybe.C_Maybe_Just (v_foldRHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing))) else (if (if (m = "Base.Data.Result") then true else (m = "Vuna.Compiler.Base.Common")) then (if (b = "traverse") then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1286 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSpecOf = (fun (name : string) -> (match (Frontend_dName.v_splitGlobalKey name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__610) -> ((v_hofSpecIn (B_dData_dPair.v_firstOf dtb__610)) (B_dData_dPair.v_secondOf dtb__610))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1304 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_nthName = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__611, dtb__612) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__611)) else ((v_nthName dtb__612) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1309 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_peelLam = (fun (n : int) (e : Frontend_dAst.t_Expr) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = e })) else (match e with
  | Frontend_dAst.C_Expr_ELam (dtb__613, dtb__614, dtb__615) -> (if ((B_dData_dList.v_length dtb__613) > n) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((v_peelLam (n - (B_dData_dList.v_length dtb__613))) dtb__614) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> (match dtb__616 with
  | { B_dData_dPair.f_Pair_first = dtb__617; B_dData_dPair.f_Pair_second = dtb__618 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__613)) dtb__617); B_dData_dPair.f_Pair_second = dtb__618 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1326 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofLambdaCall = (fun (mc0 : t_HofSpec) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__619, dtb__620) -> (let nd_uscrut5 = ((v_peelLam (mc0).f_HofSpec_hofLambdaArity) dtb__619) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__621) -> (match dtb__621 with
  | { B_dData_dPair.f_Pair_first = dtb__622; B_dData_dPair.f_Pair_second = dtb__623 } -> (if ((B_dData_dList.v_length dtb__620) = (mc0).f_HofSpec_hofListArg) then (match ((v_nthExpr dtb__620) ((mc0).f_HofSpec_hofListArg - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__624) -> (match ((v_nthName dtb__622) (mc0).f_HofSpec_hofElemParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__625) -> (B_dData_dMaybe.C_Maybe_Just ({ f_HofCall_hofElemBinder = dtb__625; f_HofCall_hofListExpr = dtb__624; f_HofCall_hofSideArgs = dtb__620; f_HofCall_hofBody = dtb__623 }))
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

# 1342 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_extendElemSizes = (fun (mc0 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : string) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__626, dtb__627) -> (match ((v_sizeOfVarStrict dtb__626) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (let nd_uscrut7 = dtb__628 in (match nd_uscrut7 with
  | { B_dData_dPair.f_Pair_first = dtb__629; B_dData_dPair.f_Pair_second = dtb__630 } -> (match dtb__630 with
  | { B_dData_dPair.f_Pair_first = dtb__631; B_dData_dPair.f_Pair_second = dtb__632 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__629; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (dtb__631 + 1); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__632) (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) } } }, mc0))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc0
))

# 1354 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_edgeStrictGo = (fun (mc0 : string) (mc1 : string) (mc2 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : bool) (mc4 : bool) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__633, dtb__634) -> (match dtb__633 with
  | { B_dData_dPair.f_Pair_first = dtb__635; B_dData_dPair.f_Pair_second = dtb__636 } -> (match dtb__635 with
  | { B_dData_dPair.f_Pair_first = dtb__637; B_dData_dPair.f_Pair_second = dtb__638 } -> (match dtb__637 with
  | { B_dData_dPair.f_Pair_first = dtb__639; B_dData_dPair.f_Pair_second = dtb__640 } -> (if (dtb__639 = mc0) then (if (dtb__640 = mc1) then (((((v_edgeStrictGo mc0) mc1) dtb__634) true) (if (dtb__638 > 0) then mc4 else false)) else (((((v_edgeStrictGo mc0) mc1) dtb__634) mc3) mc4)) else (((((v_edgeStrictGo mc0) mc1) dtb__634) mc3) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if mc3 then mc4 else false)
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_edgeStrict = (fun (f : string) (g : string) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((((v_edgeStrictGo f) g) edges) false) true))

# 1368 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_edgeTargetsGo = (fun (mc0 : string) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__641, dtb__642) -> (match dtb__641 with
  | { B_dData_dPair.f_Pair_first = dtb__643; B_dData_dPair.f_Pair_second = dtb__644 } -> (match dtb__643 with
  | { B_dData_dPair.f_Pair_first = dtb__645; B_dData_dPair.f_Pair_second = dtb__646 } -> (match dtb__645 with
  | { B_dData_dPair.f_Pair_first = dtb__647; B_dData_dPair.f_Pair_second = dtb__648 } -> (if (dtb__647 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__648, ((v_edgeTargetsGo mc0) dtb__642))) else ((v_edgeTargetsGo mc0) dtb__642))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1365 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_edgeTargets = (fun (f : string) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_dedup ((v_edgeTargetsGo f) edges)))

# 1377 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_weakAdjGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__649, dtb__650) -> (if (((v_edgeStrict mc2) dtb__649) mc1) then ((((v_weakAdjGo mc0) mc1) mc2) dtb__650) else (B_dData_dList.C_List__x58__x58_ (dtb__649, ((((v_weakAdjGo mc0) mc1) mc2) dtb__650))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1374 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakAdj = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (f : string) -> ((((v_weakAdjGo comp) edges) f) ((v_edgeTargets f) edges)))

# 1384 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakReachBound = 100000

# 1391 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_weakReachFuel = (fun (fuel : int) (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (start : string) (frontier : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = (C_GiveUp_GaveUp ((String.concat "" ["\229\188\177\231\142\175\229\143\175\232\190\190\230\128\167\230\163\128\230\159\165\232\182\133\229\135\186\230\173\165\230\149\176\228\184\138\233\153\144\239\188\136"; (string_of_int v_weakReachBound); "\239\188\137\239\188\140\230\140\137\227\128\140\229\143\175\232\131\189\229\173\152\229\156\168\231\142\175\227\128\141\228\191\157\229\174\136\229\164\132\231\144\134"]))) } else (match frontier with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = C_GiveUp_NoGiveUp }
  | B_dData_dList.C_List__x58__x58_ (dtb__651, dtb__652) -> (if (dtb__651 = start) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = C_GiveUp_NoGiveUp } else (if ((B_dData_dList.v_memName dtb__651) visited) then ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) dtb__652) visited) else ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) ((B_dData_dList.v_append dtb__652) (((v_weakAdj comp) edges) dtb__651))) (B_dData_dList.C_List__x58__x58_ (dtb__651, visited)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1387 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakReach = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (start : string) (frontier : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) -> ((((((v_weakReachFuel v_weakReachBound) comp) edges) start) frontier) visited))

# 1405 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_hasWeakCycleGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__653, dtb__654) -> (let nd_uscrut6 = (((((v_weakReach mc0) mc1) dtb__653) (((v_weakAdj mc0) mc1) dtb__653)) (B_dData_dList.C_List__x58__x58_ (dtb__653, B_dData_dList.C_List_Nil))) in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__655; B_dData_dPair.f_Pair_second = dtb__656 } -> (if dtb__655 then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__656 } else (let nd_uscrut11 = (((v_hasWeakCycleGo mc0) mc1) dtb__654) in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__657; B_dData_dPair.f_Pair_second = dtb__658 } -> (if dtb__657 then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__658 } else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = ((v_mergeGiveUp dtb__656) dtb__658) })
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = C_GiveUp_NoGiveUp }
  | _ -> failwith "DT: impossible branch"
))

# 1402 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hasWeakCycle = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_hasWeakCycleGo comp) edges) comp))

# 1417 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relEqual = 0

# 1190 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relOfArg = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : string) (mc6 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__659, dtb__660, dtb__661) -> (match dtb__659 with
  | Frontend_dAst.C_Expr_EVar (dtb__662, dtb__663) -> (if ((B_dData_dList.v_memName dtb__662) mc3) then (match ((((v_findWrapField mc0) dtb__660) mc2) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__664) -> (B_dData_dMaybe.C_Maybe_Just (dtb__664))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_sameCtorApp mc0) dtb__660) mc2) then (B_dData_dMaybe.C_Maybe_Just (v_relEqual)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
) else (if ((v_projHas dtb__662) mc4) then (((v_projRel mc0) dtb__660) mc2) else ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)))
  | _ -> ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)
)
  | Frontend_dAst.C_Expr_EField (dtb__665, dtb__666, dtb__667) -> (let nd_uscrut11 = (((v_sizeOfExpr mc4) mc2) (Frontend_dAst.C_Expr_EField (dtb__665, dtb__666, dtb__667))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__668) -> (match dtb__668 with
  | { B_dData_dPair.f_Pair_first = dtb__669; B_dData_dPair.f_Pair_second = dtb__670 } -> (match dtb__670 with
  | { B_dData_dPair.f_Pair_first = dtb__671; B_dData_dPair.f_Pair_second = dtb__672 } -> (if (dtb__669 = mc0) then (if (dtb__671 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__673, dtb__674) -> (match ((v_sizeOfVarStrict dtb__673) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__675) -> (let nd_uscrut12 = dtb__675 in (match nd_uscrut12 with
  | { B_dData_dPair.f_Pair_first = dtb__676; B_dData_dPair.f_Pair_second = dtb__677 } -> (match dtb__677 with
  | { B_dData_dPair.f_Pair_first = dtb__678; B_dData_dPair.f_Pair_second = dtb__679 } -> (if (dtb__676 = mc0) then (if (dtb__678 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1212 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argRel = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__680) -> ((((((((v_relOfArg p) dtb__680) sizes) ctors) projs) caller) facts) region)
  | _ -> failwith "DT: impossible branch"
))

# 1420 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relStrictSub = 1

# 1423 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relStrictMinus = 4

# 1426 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relUnknownSize = (-1)

# 1429 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relMissingGuard = (-2)

# 1432 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relNoRelation = (-3)

# 1435 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relOtherPosition = (-4)

# 1241 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hintArith = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__681, dtb__682) -> (match dtb__681 with
  | Frontend_dAst.C_Expr_EVar (dtb__683, dtb__684) -> (match dtb__682 with
  | B_dData_dList.C_List__x58__x58_ (dtb__685, dtb__686) -> (match dtb__685 with
  | Frontend_dAst.C_Expr_EInt (dtb__687, dtb__688) -> (match dtb__686 with
  | B_dData_dList.C_List_Nil -> (if (dtb__687 <= 0) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__683) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__689) -> (let nd_uscrut17 = dtb__689 in (match nd_uscrut17 with
  | { B_dData_dPair.f_Pair_first = dtb__690; B_dData_dPair.f_Pair_second = dtb__691 } -> (match dtb__691 with
  | { B_dData_dPair.f_Pair_first = dtb__692; B_dData_dPair.f_Pair_second = dtb__693 } -> (if (dtb__690 = mc0) then (if (dtb__692 = 0) then (B_dData_dMaybe.C_Maybe_Just (mc3)) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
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

# 1438 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relAscending = (-5)

# 1220 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argRelHint = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (let nd_uscrut6 = dtb__694 in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EApp (dtb__695, dtb__696, dtb__697) -> (match dtb__695 with
  | Frontend_dAst.C_Expr_EVar (dtb__698, dtb__699) -> (if (v_isSubOpName dtb__698) then ((((v_hintArith p) dtb__696) sizes) v_relMissingGuard) else (if (v_isAddOpName dtb__698) then ((((v_hintArith p) dtb__696) sizes) v_relAscending) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | Frontend_dAst.C_Expr_EVar (dtb__700, dtb__701) -> (if ((B_dData_dList.v_memName dtb__700) ctors) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__700) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__702) -> (let nd_uscrut11 = dtb__702 in (match nd_uscrut11 with
  | { B_dData_dPair.f_Pair_first = dtb__703; B_dData_dPair.f_Pair_second = dtb__704 } -> (match dtb__704 with
  | { B_dData_dPair.f_Pair_first = dtb__705; B_dData_dPair.f_Pair_second = dtb__706 } -> (if (dtb__703 = p) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (v_relUnknownSize))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
))
  | _ -> failwith "DT: impossible branch"
))

# 1442 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relText = (fun (m : int) -> (if (m = v_relStrictSub) then "strict subterm" else (if (m = v_relStrictMinus) then "decreases by a constant, with the non-negativity guard proven" else (if (m = v_relMissingGuard) then "decreases by a constant, but the non-negativity guard is missing" else (if (m = v_relUnknownSize) then "no known size (not a subterm of a parameter)" else (if (m = v_relOtherPosition) then "decreases a different parameter" else (if (m = v_relEqual) then "unchanged" else (if (m = v_relAscending) then "increases instead of decreasing (ascending counters are not supported)" else "no size relation"))))))))

# 1461 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isDescent = (fun (m : int) -> (m > 0))

# 1464 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_filterModes = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__707, dtb__708) -> (if (v_isDescent dtb__707) then (B_dData_dList.C_List__x58__x58_ (dtb__707, (v_filterModes dtb__708))) else (v_filterModes dtb__708))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdCallee = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__709; f_Forwarder_fwdArity = dtb__710; f_Forwarder_fwdParams = dtb__711; f_Forwarder_fwdCbParam = dtb__712; f_Forwarder_fwdChain = dtb__713; f_Forwarder_fwdArgs = dtb__714 } -> dtb__709
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdArity = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__715; f_Forwarder_fwdArity = dtb__716; f_Forwarder_fwdParams = dtb__717; f_Forwarder_fwdCbParam = dtb__718; f_Forwarder_fwdChain = dtb__719; f_Forwarder_fwdArgs = dtb__720 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdParams = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__721; f_Forwarder_fwdArity = dtb__722; f_Forwarder_fwdParams = dtb__723; f_Forwarder_fwdCbParam = dtb__724; f_Forwarder_fwdChain = dtb__725; f_Forwarder_fwdArgs = dtb__726 } -> dtb__723
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdCbParam = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__727; f_Forwarder_fwdArity = dtb__728; f_Forwarder_fwdParams = dtb__729; f_Forwarder_fwdCbParam = dtb__730; f_Forwarder_fwdChain = dtb__731; f_Forwarder_fwdArgs = dtb__732 } -> dtb__730
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdChain = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__733; f_Forwarder_fwdArity = dtb__734; f_Forwarder_fwdParams = dtb__735; f_Forwarder_fwdCbParam = dtb__736; f_Forwarder_fwdChain = dtb__737; f_Forwarder_fwdArgs = dtb__738 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdArgs = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__739; f_Forwarder_fwdArity = dtb__740; f_Forwarder_fwdParams = dtb__741; f_Forwarder_fwdCbParam = dtb__742; f_Forwarder_fwdChain = dtb__743; f_Forwarder_fwdArgs = dtb__744 } -> dtb__744
  | _ -> failwith "DT: impossible branch"
))

# 1266 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofLambdaArity = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__745; f_HofSpec_hofElemParam = dtb__746; f_HofSpec_hofListArg = dtb__747 } -> dtb__745
  | _ -> failwith "DT: impossible branch"
))

# 1267 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofElemParam = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__748; f_HofSpec_hofElemParam = dtb__749; f_HofSpec_hofListArg = dtb__750 } -> dtb__749
  | _ -> failwith "DT: impossible branch"
))

# 1268 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofListArg = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__751; f_HofSpec_hofElemParam = dtb__752; f_HofSpec_hofListArg = dtb__753 } -> dtb__753
  | _ -> failwith "DT: impossible branch"
))

# 1271 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofElemBinder = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__754; f_HofCall_hofListExpr = dtb__755; f_HofCall_hofSideArgs = dtb__756; f_HofCall_hofBody = dtb__757 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 1272 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofListExpr = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__758; f_HofCall_hofListExpr = dtb__759; f_HofCall_hofSideArgs = dtb__760; f_HofCall_hofBody = dtb__761 } -> dtb__759
  | _ -> failwith "DT: impossible branch"
))

# 1273 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSideArgs = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__762; f_HofCall_hofListExpr = dtb__763; f_HofCall_hofSideArgs = dtb__764; f_HofCall_hofBody = dtb__765 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 1274 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofBody = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__766; f_HofCall_hofListExpr = dtb__767; f_HofCall_hofSideArgs = dtb__768; f_HofCall_hofBody = dtb__769 } -> dtb__769
  | _ -> failwith "DT: impossible branch"
))
