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
let rec v_posHas = (fun (mc0 : string) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (match dtb__8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 } -> (if (mc0 = dtb__10) then (if (mc1 = dtb__11) then true else (((v_posHas mc0) mc1) dtb__9)) else (((v_posHas mc0) mc1) dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posTblOfGo = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__12 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__14; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__15 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__14) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> ((v_posTblOfGo dtb__13) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__14) (B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16))) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_posTblOfGo dtb__13) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__14) (B_dData_dList.C_List__x58__x58_ (dtb__15, B_dData_dList.C_List_Nil))) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posTblOf = (fun (xs : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_posTblOfGo xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 80 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (mc0 = dtb__17) then true else ((v_memInt mc0) dtb__18))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posHasTbl = (fun (f : string) (i : int) (tbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) f) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> ((v_memInt i) dtb__19)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posAdd = (fun (f : string) (i : int) (facts : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (((v_posHas f) i) facts) then facts else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = f; B_dData_dTuple.f_Tuple2_t2_u1 = i }, facts))))

# 87 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posSubset = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 } -> (if (((v_posHas dtb__22) dtb__23) mc1) then ((v_posSubset dtb__21) mc1) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posSetEq = (fun (a : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if ((B_dData_dList.v_length a) = (B_dData_dList.v_length b)) then ((v_posSubset a) b) else false))

# 94 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_posFilter = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (match dtb__24 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> (if (((v_posHas dtb__26) dtb__27) mc1) then ((v_posFilter dtb__25) mc1) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 }, ((v_posFilter dtb__25) mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_posUnion = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__31 } -> ((v_posUnion dtb__29) (((v_posAdd dtb__30) dtb__31) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_posFilterTbl = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__32 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 } -> (if (((v_posHasTbl dtb__34) dtb__35) mc1) then ((v_posFilterTbl dtb__33) mc1) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 }, ((v_posFilterTbl dtb__33) mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posUnionTbl = (fun (facts : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fresh : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_append fresh) ((v_posFilterTbl facts) (v_posTblOf fresh))))

# 124 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (if ((v_memInt dtb__36) dtb__37) then (v_dedupInts dtb__37) else (B_dData_dList.C_List__x58__x58_ (dtb__36, (v_dedupInts dtb__37))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posEntryPairs = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 } -> ((B_dData_dList.v_map (fun (i : int) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic i) })) (v_dedupInts dtb__39))
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posTblPairs = (fun (tbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> ((B_dData_dList.v_concatMap v_posEntryPairs) (B_dContainer_dHashMap.v_toList tbl)))

# 115 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posNormalize = (fun (xs : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_posTblPairs (v_posTblOf xs)))

# 128 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_funDeclsOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | Frontend_dAst.C_Decl_DFun (dtb__42, dtb__43, dtb__44, dtb__45) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__42; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__43; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__44 }, (v_funDeclsOf dtb__41)))
  | Frontend_dAst.C_Decl_DInstance (dtb__46, dtb__47, dtb__48, dtb__49) -> ((B_dData_dList.v_append (v_funDeclsOf dtb__48)) (v_funDeclsOf dtb__41))
  | Frontend_dAst.C_Decl_DData (dtb__50, dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DAxiom (dtb__60, dtb__61, dtb__62) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DExtern (dtb__63, dtb__64, dtb__65, dtb__66) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DSig (dtb__67, dtb__68, dtb__69, dtb__70) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DRecord (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75, dtb__76, dtb__77) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DClass (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> (v_funDeclsOf dtb__41)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lookupGroup = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__83 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 } -> (if (dtb__85 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__86)) else ((v_lookupGroup mc0) dtb__84))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_replaceGroup = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (if (dtb__89 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__88)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 }, (((v_replaceGroup mc0) mc1) dtb__88))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_groupDefsGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__93; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__94; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__95 } -> (let clause = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__94; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__95 } in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__93) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__93) (B_dData_dList.C_List__x58__x58_ (clause, dtb__96))) mc0)) mc1) dtb__92)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__93) (B_dData_dList.C_List__x58__x58_ (clause, B_dData_dList.C_List_Nil))) mc0)) (B_dData_dList.C_List__x58__x58_ (dtb__93, mc1))) dtb__92)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_groupDefs = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let stepped = (((v_groupDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) (v_funDeclsOf decls)) in (let tbl = (B_dData_dTuple_dOps.v_firstOf stepped) in (let order = (B_dData_dTuple_dOps.v_secondOf stepped) in ((B_dData_dList.v_map (fun (n : string) -> (let cls2 = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (B_dData_dList.v_reverse dtb__97)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = cls2 }))) (B_dData_dList.v_reverse order))))))

# 178 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_defNames = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) defs))

# 205 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_pvarParamsOf = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__98 with
  | Frontend_dAst.C_Pat_PVar (dtb__100, dtb__101) -> (B_dData_dList.C_List__x58__x58_ (dtb__100, (v_pvarParamsOf dtb__99)))
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_paramPositionOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (if (mc0 = dtb__102) then (B_dData_dMaybe.C_Maybe_Just (0)) else (match ((v_paramPositionOf mc0) dtb__103) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__104 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_spineOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__105, dtb__106, dtb__107) -> (let inner = (v_spineOf dtb__105) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf inner); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf inner)) dtb__106) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 232 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fwdTmplOk = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__108, dtb__109, dtb__110) -> (if (v_fwdTmplOk dtb__108) then (v_fwdTmplsOk dtb__109) else false)
  | Frontend_dAst.C_Expr_EField (dtb__111, dtb__112, dtb__113) -> (v_fwdTmplOk dtb__111)
  | Frontend_dAst.C_Expr_EFloat (dtb__114, dtb__115) -> true
  | Frontend_dAst.C_Expr_EStr (dtb__116, dtb__117) -> true
  | Frontend_dAst.C_Expr_EInt (dtb__118, dtb__119) -> true
  | Frontend_dAst.C_Expr_EVar (dtb__120, dtb__121) -> true
  | _ -> false
))
# 241 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdTmplsOk = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (if (v_fwdTmplOk dtb__122) then (v_fwdTmplsOk dtb__123) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_mentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EField (dtb__124, dtb__125, dtb__126) -> ((v_mentionsName mc0) dtb__124)
  | Frontend_dAst.C_Expr_EApp (dtb__127, dtb__128, dtb__129) -> (if ((v_mentionsName mc0) dtb__127) then true else ((v_anyMentionsName mc0) dtb__128))
  | Frontend_dAst.C_Expr_EVar (dtb__130, dtb__131) -> (mc0 = dtb__130)
  | _ -> false
))
# 251 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_anyMentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (if ((v_mentionsName mc0) dtb__132) then true else ((v_anyMentionsName mc0) dtb__133))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameFwdVar = (fun (pa : string B_dData_dList.t_List) (n : string) (pb : string B_dData_dList.t_List) (m : string) -> (match ((v_paramPositionOf n) pa) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (dtb__134 = dtb__135)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> (n = m)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sameFwdArg = (fun (fuel : int) (pa : string B_dData_dList.t_List) (a : Frontend_dAst.t_Expr) (pb : string B_dData_dList.t_List) (b : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (let nd_uscrut5 = { B_dData_dTuple.f_Tuple2_t2_u0 = a; B_dData_dTuple.f_Tuple2_t2_u1 = b } in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__137; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__138 } -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EApp (dtb__139, dtb__140, dtb__141) -> (match dtb__138 with
  | Frontend_dAst.C_Expr_EApp (dtb__142, dtb__143, dtb__144) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__139) pb) dtb__142) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__140) pb) dtb__143) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EField (dtb__145, dtb__146, dtb__147) -> (match dtb__138 with
  | Frontend_dAst.C_Expr_EField (dtb__148, dtb__149, dtb__150) -> (if (dtb__146 = dtb__149) then (((((v_sameFwdArg (fuel - 1)) pa) dtb__145) pb) dtb__148) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EFloat (dtb__151, dtb__152) -> (match dtb__138 with
  | Frontend_dAst.C_Expr_EFloat (dtb__153, dtb__154) -> (dtb__151 = dtb__153)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EStr (dtb__155, dtb__156) -> (match dtb__138 with
  | Frontend_dAst.C_Expr_EStr (dtb__157, dtb__158) -> (dtb__155 = dtb__157)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EInt (dtb__159, dtb__160) -> (match dtb__138 with
  | Frontend_dAst.C_Expr_EInt (dtb__161, dtb__162) -> (dtb__159 = dtb__161)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__163, dtb__164) -> (match dtb__138 with
  | Frontend_dAst.C_Expr_EVar (dtb__165, dtb__166) -> ((((v_sameFwdVar pa) dtb__163) pb) dtb__165)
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
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match ys with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__167) pb) dtb__169) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__168) pb) dtb__170) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 392 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lookupForwarder = (fun (mc0 : string) (mc1 : t_Forwarder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (if ((dtb__171).f_Forwarder_fwdCallee = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__171)) else ((v_lookupForwarder mc0) dtb__172))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfHit = (fun (fwds : t_Forwarder B_dData_dList.t_List) (name : string) (params : string B_dData_dList.t_List) (h : string) (cargs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match ((v_paramPositionOf h) params) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = dtb__173; f_Forwarder_fwdChain = ""; f_Forwarder_fwdArgs = cargs }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_lookupForwarder h) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (if ((B_dData_dList.v_length cargs) <= (dtb__174).f_Forwarder_fwdArity) then (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = (-1); f_Forwarder_fwdChain = h; f_Forwarder_fwdArgs = cargs })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfCall = (fun (fwds : t_Forwarder B_dData_dList.t_List) (name : string) (params : string B_dData_dList.t_List) (h : string) (cargs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (if (v_fwdTmplsOk cargs) then (v_notEmpty cargs) else false) then (if ((v_anyMentionsName name) cargs) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_forwarderOfHit fwds) name) params) h) cargs)) else B_dData_dMaybe.C_Maybe_Nothing))

# 255 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfClause = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 } -> (let params = (v_pvarParamsOf dtb__175) in (if (if ((B_dData_dList.v_length params) = (B_dData_dList.v_length dtb__175)) then (v_notEmpty params) else false) then (let nd_uscrut8 = (v_spineOf dtb__176) in (match nd_uscrut8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 } -> (match dtb__177 with
  | Frontend_dAst.C_Expr_EVar (dtb__179, dtb__180) -> (((((v_forwarderOfCall mc0) mc1) params) dtb__179) dtb__178)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_takeArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__181, ((v_takeArgs (mc0 - 1)) dtb__182))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_dropArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__183, dtb__184) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__183, dtb__184)) else ((v_dropArgs (mc0 - 1)) dtb__184))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 588 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sumF = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__185, dtb__186) -> (dtb__185 + (v_sumF dtb__186))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_templWeight = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EField (dtb__187, dtb__188, dtb__189) -> (1 + (v_templWeight dtb__187))
  | Frontend_dAst.C_Expr_EApp (dtb__190, dtb__191, dtb__192) -> ((1 + (v_templWeight dtb__190)) + (v_sumF ((B_dData_dList.v_map v_templWeight) dtb__191)))
  | _ -> 1
))

# 336 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_templsWeight = (fun (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (v_sumF ((B_dData_dList.v_map v_templWeight) xs)))

# 339 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameForwarder = (fun (a : t_Forwarder) (b : t_Forwarder) -> (if (if (if ((a).f_Forwarder_fwdArity = (b).f_Forwarder_fwdArity) then ((a).f_Forwarder_fwdCbParam = (b).f_Forwarder_fwdCbParam) else false) then ((a).f_Forwarder_fwdChain = (b).f_Forwarder_fwdChain) else false) then (((((v_sameFwdArgs ((2 + (v_templsWeight (a).f_Forwarder_fwdArgs)) + (v_templsWeight (b).f_Forwarder_fwdArgs))) (a).f_Forwarder_fwdParams) (a).f_Forwarder_fwdArgs) (b).f_Forwarder_fwdParams) (b).f_Forwarder_fwdArgs) else false))

# 354 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_matchForwarders = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : t_Forwarder) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (match (((v_forwarderOfClause mc0) (mc1).f_Forwarder_fwdCallee) dtb__193) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (if ((v_sameForwarder mc1) dtb__195) then (((v_matchForwarders mc0) mc1) dtb__194) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwarderOfGroup = (fun (mc0 : t_Forwarder B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 } -> (match dtb__197 with
  | B_dData_dList.C_List__x58__x58_ (dtb__198, dtb__199) -> (match (((v_forwarderOfClause mc0) dtb__196) dtb__198) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (if (((v_matchForwarders mc0) dtb__200) dtb__199) then (B_dData_dMaybe.C_Maybe_Just (dtb__200)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_forwardersScan = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : t_Forwarder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match ((v_forwarderOfGroup mc1) dtb__201) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (((v_forwardersScan dtb__202) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__203, mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_forwardersScan dtb__202) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_forwardersFix = (fun (defs : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) -> (if (fuel <= 0) then fwds else (let fwds2 = (((v_forwardersScan defs) fwds) B_dData_dList.C_List_Nil) in (if ((B_dData_dList.v_length fwds2) = (B_dData_dList.v_length fwds)) then fwds2 else (((v_forwardersFix defs) (fuel - 1)) fwds2)))))

# 386 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_forwardersOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let defs = (v_groupDefs decls) in (((v_forwardersFix defs) (B_dData_dList.v_length defs)) B_dData_dList.C_List_Nil)))

# 583 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_declFuel = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__204, dtb__205, dtb__206, dtb__207) -> (64 + (v_sumF ((B_dData_dList.v_map v_declFuel) dtb__206)))
  | Frontend_dAst.C_Decl_DFun (dtb__208, dtb__209, dtb__210, dtb__211) -> ((Frontend_dAstWeight.v_exprBudget 64) dtb__210)
  | _ -> 0
))

# 617 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_clausesOfDef = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (if (dtb__214 = mc0) then dtb__215 else ((v_clausesOfDef mc0) dtb__213))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_clausesOfDefTbl = (fun (name : string) (tbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> dtb__216
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_defArity = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> ((v_maxInt (B_dData_dList.v_length (B_dData_dTuple_dOps.v_firstOf dtb__217))) (v_defArity dtb__218))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 632 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_maxArityOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> ((v_maxInt (v_defArity ((v_clausesOfDefTbl dtb__219) mc1))) ((v_maxArityOf dtb__220) mc1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_ctorNameOf = (fun (mc0 : Frontend_dAst.t_Ctor) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__221; Frontend_dAst.f_Ctor_ctorType = dtb__222; Frontend_dAst.f_Ctor_ctorArity = dtb__223; Frontend_dAst.f_Ctor_ctorRef = dtb__224 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 637 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_ctorNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__225, dtb__226) -> (match dtb__225 with
  | Frontend_dAst.C_Decl_DData (dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232, dtb__233, dtb__234, dtb__235, dtb__236) -> ((B_dData_dList.v_append ((B_dData_dList.v_map v_ctorNameOf) dtb__230)) (v_ctorNamesOf dtb__226))
  | Frontend_dAst.C_Decl_DRecord (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> (B_dData_dList.C_List__x58__x58_ (dtb__237, (v_ctorNamesOf dtb__226)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__244, dtb__245, dtb__246) -> (v_ctorNamesOf dtb__226)
  | Frontend_dAst.C_Decl_DExtern (dtb__247, dtb__248, dtb__249, dtb__250) -> (v_ctorNamesOf dtb__226)
  | Frontend_dAst.C_Decl_DSig (dtb__251, dtb__252, dtb__253, dtb__254) -> (v_ctorNamesOf dtb__226)
  | Frontend_dAst.C_Decl_DFun (dtb__255, dtb__256, dtb__257, dtb__258) -> (v_ctorNamesOf dtb__226)
  | Frontend_dAst.C_Decl_DClass (dtb__259, dtb__260, dtb__261, dtb__262, dtb__263) -> (v_ctorNamesOf dtb__226)
  | Frontend_dAst.C_Decl_DInstance (dtb__264, dtb__265, dtb__266, dtb__267) -> (v_ctorNamesOf dtb__226)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_patSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__268, dtb__269, dtb__270) -> (((((v_fieldsSizeStrict dtb__269) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PCon (dtb__271, dtb__272, dtb__273) -> (((((v_patsSizeStrict dtb__272) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PWild (dtb__274) -> mc3
  | Frontend_dAst.C_Pat_PVar (dtb__275, dtb__276) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__275; B_dData_dTuple.f_Tuple4_t4_u1 = mc1; B_dData_dTuple.f_Tuple4_t4_u2 = (B_dData_dList.v_length mc2); B_dData_dTuple.f_Tuple4_t4_u3 = mc2 }, mc3))
  | Frontend_dAst.C_Pat_PAs (dtb__277, dtb__278, dtb__279) -> ((((v_patSizeStrict dtb__278) mc1) mc2) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__277; B_dData_dTuple.f_Tuple4_t4_u1 = mc1; B_dData_dTuple.f_Tuple4_t4_u2 = (B_dData_dList.v_length mc2); B_dData_dTuple.f_Tuple4_t4_u3 = mc2 }, mc3)))
  | _ -> mc3
))
# 663 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_patsSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : int) (mc4 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (((((v_patsSizeStrict dtb__281) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__280) mc1) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 668 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fieldsSizeStrict = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : int) (mc4 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (match dtb__282 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__284; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__285 } -> (((((v_fieldsSizeStrict dtb__283) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__285) mc1) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_strSizeEntriesGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> ((B_dData_dList.v_append ((((v_patSizeStrict dtb__286) mc1) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil)) ((v_strSizeEntriesGo dtb__287) (mc1 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 673 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_strSizeEntries = (fun (pats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((v_strSizeEntriesGo pats) 0))

# 730 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sizeOfVarStrict = (fun (mc0 : string) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> (match dtb__288 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__290; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__291; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__292; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__293 } -> (if (dtb__290 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__291; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__292; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__293 })) else ((v_sizeOfVarStrict mc0) dtb__289))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_cmpOpOf = (fun (mc0 : string) -> (if (mc0 = "bi_le_int") then "le" else (if (mc0 = "bi_ge_int") then "ge" else (if (mc0 = "bi_lt_int") then "lt" else (if (mc0 = "bi_gt_int") then "gt" else mc0)))))

# 764 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_opBaseName = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 773 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lastTwoGo = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> (((v_lastTwoGo mc1) dtb__294) dtb__295)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_lastTwo = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> (match dtb__297 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (B_dData_dMaybe.C_Maybe_Just ((((v_lastTwoGo dtb__296) dtb__298) dtb__299)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 810 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isNatCoerceName = (fun (name : string) -> (let b = (v_opBaseName name) in (if (if (b = "natToInt") then true else (b = "natFromInt")) then true else (b = "toInt"))))

# 804 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_varOfExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__300, dtb__301, dtb__302) -> (match dtb__300 with
  | Frontend_dAst.C_Expr_EVar (dtb__303, dtb__304) -> (match dtb__301 with
  | B_dData_dList.C_List__x58__x58_ (dtb__305, dtb__306) -> (match dtb__306 with
  | B_dData_dList.C_List_Nil -> (if (v_isNatCoerceName dtb__303) then (v_varOfExpr dtb__305) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__307, dtb__308) -> (B_dData_dMaybe.C_Maybe_Just (dtb__307))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 777 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardLE = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> (match dtb__309 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__310; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__311 } -> (match dtb__311 with
  | Frontend_dAst.C_Expr_EInt (dtb__312, dtb__313) -> (if (dtb__312 = 0) then (v_varOfExpr dtb__310) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 786 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardGE = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (match dtb__314 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__315; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__316 } -> (match dtb__315 with
  | Frontend_dAst.C_Expr_EInt (dtb__317, dtb__318) -> (if (dtb__317 = 0) then (v_varOfExpr dtb__316) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 795 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardLT = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__319) -> (match dtb__319 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__320; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__321 } -> (match dtb__321 with
  | Frontend_dAst.C_Expr_EInt (dtb__322, dtb__323) -> (if (dtb__322 = 1) then (v_varOfExpr dtb__320) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 738 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardPosVar = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = e in (match nd_uscrut1 with
  | Frontend_dAst.C_Expr_EApp (dtb__324, dtb__325, dtb__326) -> (match dtb__324 with
  | Frontend_dAst.C_Expr_EVar (dtb__327, dtb__328) -> (if ((v_cmpOpOf (v_opBaseName dtb__327)) = "le") then (v_guardLE dtb__325) else (if ((v_cmpOpOf (v_opBaseName dtb__327)) = "ge") then (v_guardGE dtb__325) else (if ((v_cmpOpOf (v_opBaseName dtb__327)) = "lt") then (v_guardLT dtb__325) else (if ((v_cmpOpOf (v_opBaseName dtb__327)) = "<=") then (v_guardLE dtb__325) else (if ((v_cmpOpOf (v_opBaseName dtb__327)) = ">=") then (v_guardGE dtb__325) else (if ((v_cmpOpOf (v_opBaseName dtb__327)) = "<") then (v_guardLT dtb__325) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 818 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardUnion = (fun (a : string B_dData_dList.t_List) (b : string B_dData_dList.t_List) -> (v_dedup ((B_dData_dList.v_append a) b)))

# 821 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_guardInter = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (if ((B_dData_dList.v_memName dtb__329) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__329, ((v_guardInter dtb__330) mc1))) else ((v_guardInter dtb__330) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardThenPosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match dtb__331 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__332; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__333 } -> (match dtb__333 with
  | Frontend_dAst.C_Expr_EInt (dtb__334, dtb__335) -> (if (if (op = "gt") then true else (op = ">")) then (if (dtb__334 >= 0) then (v_varOfExpr dtb__332) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__334 >= 1) then (v_varOfExpr dtb__332) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__332 with
  | Frontend_dAst.C_Expr_EInt (dtb__336, dtb__337) -> (if (if (op = "lt") then true else (op = "<")) then (if (dtb__336 >= 0) then (v_varOfExpr dtb__333) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "le") then true else (op = "<=")) then (if (dtb__336 >= 1) then (v_varOfExpr dtb__333) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 852 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_guardElsePosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> (match dtb__338 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__339; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__340 } -> (match dtb__340 with
  | Frontend_dAst.C_Expr_EInt (dtb__341, dtb__342) -> (if (if (op = "le") then true else (op = "<=")) then (if (dtb__341 >= 0) then (v_varOfExpr dtb__339) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "lt") then true else (op = "<")) then (if (dtb__341 >= 1) then (v_varOfExpr dtb__339) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__339 with
  | Frontend_dAst.C_Expr_EInt (dtb__343, dtb__344) -> (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__343 >= 0) then (v_varOfExpr dtb__340) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "gt") then true else (op = ">")) then (if (dtb__343 >= 1) then (v_varOfExpr dtb__340) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 922 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isTrueLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__345, dtb__346) -> (dtb__345 <> 0)
  | _ -> false
))

# 902 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_guardElsePosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__347, dtb__348, dtb__349) -> (match dtb__347 with
  | Frontend_dAst.C_Expr_EVar (dtb__350, dtb__351) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__350)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__348 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__352, dtb__353) -> (match dtb__353 with
  | B_dData_dList.C_List__x58__x58_ (dtb__354, dtb__355) -> (match dtb__355 with
  | B_dData_dList.C_List_Nil -> ((v_guardInter (v_guardElsePosVars dtb__352)) (v_guardElsePosVars dtb__354))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__348 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__356, dtb__357) -> (match dtb__357 with
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> (match dtb__359 with
  | B_dData_dList.C_List_Nil -> ((v_guardUnion (v_guardElsePosVars dtb__356)) (v_guardElsePosVars dtb__358))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (match ((v_guardElsePosAtom opn) dtb__348) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (B_dData_dList.C_List__x58__x58_ (dtb__360, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__361, dtb__362, dtb__363, dtb__364) -> (if (v_isTrueLit dtb__362) then ((v_guardUnion (v_guardElsePosVars dtb__361)) (v_guardElsePosVars dtb__363)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 926 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isFalseLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__365, dtb__366) -> (dtb__365 = 0)
  | _ -> false
))

# 879 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_guardThenPosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__367, dtb__368, dtb__369) -> (match dtb__367 with
  | Frontend_dAst.C_Expr_EVar (dtb__370, dtb__371) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__370)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__368 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__372, dtb__373) -> (match dtb__373 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (match dtb__375 with
  | B_dData_dList.C_List_Nil -> ((v_guardUnion (v_guardThenPosVars dtb__372)) (v_guardThenPosVars dtb__374))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__368 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (match dtb__377 with
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> (match dtb__379 with
  | B_dData_dList.C_List_Nil -> ((v_guardInter (v_guardThenPosVars dtb__376)) (v_guardThenPosVars dtb__378))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else (match ((v_guardThenPosAtom opn) dtb__368) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__380) -> (B_dData_dList.C_List__x58__x58_ (dtb__380, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dList.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__381, dtb__382, dtb__383, dtb__384) -> (if (v_isFalseLit dtb__383) then ((v_guardUnion (v_guardThenPosVars dtb__381)) (v_guardThenPosVars dtb__382)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 965 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_pathInPats = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match (((v_pathInPat mc0) dtb__385) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (B_dData_dMaybe.C_Maybe_Just (dtb__387))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInPats mc0) dtb__386) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 972 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_pathInFields = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (match dtb__388 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__390; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__391 } -> (match (((v_pathInPat mc0) dtb__391) ((B_dData_dList.v_append mc2) (B_dData_dList.C_List__x58__x58_ (mc3, B_dData_dList.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (B_dData_dMaybe.C_Maybe_Just (dtb__392))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInFields mc0) dtb__389) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 979 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_pathInPat = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : int B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__393, dtb__394, dtb__395) -> ((((v_pathInFields mc0) dtb__394) mc2) 0)
  | Frontend_dAst.C_Pat_PCon (dtb__396, dtb__397, dtb__398) -> ((((v_pathInPats mc0) dtb__397) mc2) 0)
  | Frontend_dAst.C_Pat_PWild (dtb__399) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Pat_PVar (dtb__400, dtb__401) -> (if (dtb__400 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 986 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_projectionOfDef = (fun (d : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut1 = (B_dData_dTuple_dOps.v_secondOf d) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__402, dtb__403) -> (match dtb__403 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut6 = (B_dData_dTuple_dOps.v_firstOf dtb__402) in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__404, dtb__405) -> (match dtb__405 with
  | B_dData_dList.C_List_Nil -> (match (B_dData_dTuple_dOps.v_secondOf dtb__402) with
  | Frontend_dAst.C_Expr_EVar (dtb__406, dtb__407) -> (match (((v_pathInPat dtb__406) dtb__404) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__408) -> (if (v_notEmpty dtb__408) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__408 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ECase (dtb__409, dtb__410, dtb__411) -> (let nd_uscrut14 = { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__404; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__409; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__410 } in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__412; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__413; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__414 } -> (match dtb__412 with
  | Frontend_dAst.C_Pat_PVar (dtb__415, dtb__416) -> (match dtb__413 with
  | Frontend_dAst.C_Expr_EVar (dtb__417, dtb__418) -> (match dtb__414 with
  | B_dData_dList.C_List__x58__x58_ (dtb__419, dtb__420) -> (match dtb__420 with
  | B_dData_dList.C_List_Nil -> (if (dtb__415 = dtb__417) then (match (dtb__419).Frontend_dAst.f_Alt_altBody with
  | Frontend_dAst.C_Expr_EVar (dtb__421, dtb__422) -> (match (((v_pathInPat dtb__421) (dtb__419).Frontend_dAst.f_Alt_altPat) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__423) -> (if (v_notEmpty dtb__423) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__423 })) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EInt (dtb__424, dtb__425) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EStr (dtb__426, dtb__427) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELam (dtb__428, dtb__429, dtb__430) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EApp (dtb__431, dtb__432, dtb__433) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__434, dtb__435, dtb__436, dtb__437, dtb__438, dtb__439) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELet (dtb__440, dtb__441, dtb__442, dtb__443) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EIf (dtb__444, dtb__445, dtb__446, dtb__447) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EField (dtb__448, dtb__449, dtb__450) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecord (dtb__451, dtb__452, dtb__453) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__454, dtb__455, dtb__456) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EDo (dtb__457, dtb__458) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInterp (dtb__459, dtb__460) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EFloat (dtb__461, dtb__462) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1029 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_projectionsOf = (fun (mc0 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__463, dtb__464) -> (match (v_projectionOfDef dtb__463) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (B_dData_dList.C_List__x58__x58_ (dtb__465, (v_projectionsOf dtb__464)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionsOf dtb__464)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1041 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldProjPrefix = "$field."

# 1044 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldEntryName = (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf p))

# 1047 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldEntryIndex = (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf p))

# 1050 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldNameOfField = (fun (f : Frontend_dAst.t_Field) -> (f).Frontend_dAst.f_Field_fieldName)

# 1053 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_numberedFieldNames = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__467) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldNameOfField dtb__466); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, ((v_numberedFieldNames dtb__467) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1057 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_recordFieldEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__468, dtb__469) -> (let prev = (v_recordFieldEntries dtb__469) in (match dtb__468 with
  | Frontend_dAst.C_Decl_DRecord (dtb__470, dtb__471, dtb__472, dtb__473, dtb__474, dtb__475, dtb__476) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((v_numberedFieldNames dtb__472) 0)) (B_dData_dTuple_dOps.v_firstOf prev)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf prev) }
  | _ -> prev
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 1067 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldIndexOfEntries = (fun (name : string) (entries : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut2 = (v_dedupInts ((B_dData_dList.v_map v_fieldEntryIndex) ((B_dData_dList.v_filter (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> ((v_fieldEntryName p) = name))) entries))) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__477, dtb__478) -> (match dtb__478 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__477))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1081 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fieldProjectionsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__479, dtb__480) -> (if ((B_dData_dList.v_memName dtb__479) mc2) then (((v_fieldProjectionsGo dtb__480) mc1) mc2) else (match ((v_fieldIndexOfEntries dtb__479) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldProjPrefix ^ dtb__479); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__481, B_dData_dList.C_List_Nil)) }, (((v_fieldProjectionsGo dtb__480) mc1) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_fieldProjectionsGo dtb__480) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1073 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldProjectionsOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let collected = (v_recordFieldEntries decls) in (let entries = (B_dData_dTuple_dOps.v_firstOf collected) in (let poisoned = (B_dData_dTuple_dOps.v_secondOf collected) in (((v_fieldProjectionsGo (v_dedup ((B_dData_dList.v_map v_fieldEntryName) entries))) entries) poisoned)))))

# 1101 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fieldProjPath = (fun (mc0 : string) (mc1 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__482, dtb__483) -> (match dtb__482 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__484; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__485 } -> (if (mc0 = dtb__484) then (B_dData_dMaybe.C_Maybe_Just (dtb__485)) else ((v_fieldProjPath mc0) dtb__483))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1092 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fieldIndexOf = (fun (f : string) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((v_fieldProjPath (v_fieldProjPrefix ^ f)) projs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__486) -> (let nd_uscrut4 = dtb__486 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__487, dtb__488) -> (match dtb__488 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__487))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 681 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sizeOfExpr = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__489, dtb__490, dtb__491) -> (let nd_uscrut6 = (((v_sizeOfExpr mc0) mc1) dtb__489) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> (match dtb__492 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__493; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__494; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__495 } -> (match ((v_fieldIndexOf dtb__490) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__496) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__493; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb__494 + 1); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_append dtb__495) (B_dData_dList.C_List__x58__x58_ (dtb__496, B_dData_dList.C_List_Nil))) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__497, dtb__498) -> ((v_sizeOfVarStrict dtb__497) mc1)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 692 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendSizesStrict = (fun (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (scrut : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (match (((v_sizeOfExpr projs) sizes) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__499) -> (match dtb__499 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__500; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__501; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__502 } -> (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__503, dtb__504) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__503; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__500; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__501; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__502 }, sizes))
  | Frontend_dAst.C_Pat_PAs (dtb__505, dtb__506, dtb__507) -> ((((v_extendSizesStrict projs) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__505; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__500; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__501; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__502 }, sizes))) scrut) dtb__506)
  | Frontend_dAst.C_Pat_PCon (dtb__508, dtb__509, dtb__510) -> ((B_dData_dList.v_append sizes) (((((v_patsSizeStrict dtb__509) dtb__500) dtb__502) 0) B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PRecord (dtb__511, dtb__512, dtb__513) -> ((B_dData_dList.v_append sizes) (((((v_fieldsSizeStrict dtb__512) dtb__500) dtb__502) 0) B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__514) -> sizes
  | Frontend_dAst.C_Pat_PInt (dtb__515, dtb__516) -> sizes
  | Frontend_dAst.C_Pat_PStr (dtb__517, dtb__518) -> sizes
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> sizes
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendLocalClauses = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__519, dtb__520) -> (((v_extendLocalClauses mc0) ((((v_extendSizesStrict mc0) mc1) (dtb__519).Frontend_dAst.f_LocalClause_lcBody) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))))) dtb__520)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_extendBindingSizes = (fun (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__521) -> ((((v_extendSizesStrict projs) sizes) dtb__521) (b).Frontend_dAst.f_Binding_bindPat)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__522) -> (((v_extendLocalClauses projs) sizes) dtb__522)
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_extendByBinds = (fun (mc0 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__523, dtb__524) -> (((v_extendByBinds mc0) dtb__524) (((v_extendBindingSizes mc0) mc2) dtb__523))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1105 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_projHas = (fun (mc0 : string) (mc1 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__525, dtb__526) -> (match dtb__525 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__527; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__528 } -> (if (mc0 = dtb__527) then true else ((v_projHas mc0) dtb__526))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1114 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_sameCtorGo = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__529, dtb__530) -> (match dtb__529 with
  | Frontend_dAst.C_Expr_EVar (dtb__531, dtb__532) -> (match ((v_sizeOfVarStrict dtb__531) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__533) -> (match dtb__533 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__534; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__535; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__536 } -> (((((((v_sameCtorField dtb__534) dtb__535) dtb__536) mc0) dtb__530) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (mc3 > 0)
  | _ -> failwith "DT: impossible branch"
))
# 1126 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_sameCtorField = (fun (base : int) (depth : int) (path : int B_dData_dList.t_List) (p : int) (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (k : int) -> (if (base = p) then (if (depth = 1) then (match path with
  | B_dData_dList.C_List__x58__x58_ (dtb__537, dtb__538) -> (match dtb__538 with
  | B_dData_dList.C_List_Nil -> (if (dtb__537 = k) then ((((v_sameCtorGo p) rest) sizes) (k + 1)) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false) else false))

# 1111 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_sameCtorApp = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> ((((v_sameCtorGo p) args) sizes) 0))

# 1141 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_findWrapField = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__539, dtb__540) -> (match dtb__539 with
  | Frontend_dAst.C_Expr_EVar (dtb__541, dtb__542) -> (match ((v_sizeOfVarStrict dtb__541) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (match dtb__543 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__544; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__545; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__546 } -> (if (dtb__544 = mc0) then ((((((v_wrapCheck mc0) dtb__540) mc2) mc3) dtb__545) dtb__546) else ((((v_findWrapField mc0) dtb__540) mc2) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_findWrapField mc0) dtb__540) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_findWrapField mc0) dtb__540) mc2) (mc3 + 1))
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1159 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_wrapCheck = (fun (p : int) (rest : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (k : int) (depth : int) (path : int B_dData_dList.t_List) -> (if (depth > 0) then (match path with
  | B_dData_dList.C_List__x58__x58_ (dtb__547, dtb__548) -> (if (dtb__547 = k) then (if (v_notEmpty dtb__548) then (B_dData_dMaybe.C_Maybe_Just ((k + 2))) else ((((v_findWrapField p) rest) sizes) (k + 1))) else ((((v_findWrapField p) rest) sizes) (k + 1)))
  | B_dData_dList.C_List_Nil -> ((((v_findWrapField p) rest) sizes) (k + 1))
  | _ -> failwith "DT: impossible branch"
) else ((((v_findWrapField p) rest) sizes) (k + 1))))

# 1172 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_posVarIn = (fun (x : string) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (if ((B_dData_dList.v_memName x) region) then true else (((v_posHasTbl caller) p) facts)))

# 1183 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isSubOpName = (fun (op : string) -> (if (if (if (op = "-") then true else (op = "Base.Class.Num.sub")) then true else (op = "Base.Class.Num.-")) then true else ((v_opBaseName op) = "natSub")))

# 1188 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isAddOpName = (fun (op : string) -> (if (if (op = "+") then true else (op = "Base.Class.Num.add")) then true else (op = "Base.Class.Num.+")))

# 1201 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_natLitOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__549, dtb__550, dtb__551) -> (match dtb__549 with
  | Frontend_dAst.C_Expr_EVar (dtb__552, dtb__553) -> (match dtb__550 with
  | B_dData_dList.C_List__x58__x58_ (dtb__554, dtb__555) -> (match dtb__555 with
  | B_dData_dList.C_List_Nil -> (let b = (v_opBaseName dtb__552) in (if (if (b = "S") then true else (b = "Succ")) then (match (v_natLitOf dtb__554) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__556) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__556 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__557, dtb__558) -> (let b = (v_opBaseName dtb__557) in (if (if (b = "Z") then true else (b = "Zero")) then (B_dData_dMaybe.C_Maybe_Just (0)) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dAst.C_Expr_EInt (dtb__559, dtb__560) -> (if (dtb__559 >= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__559)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1218 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithMinusBase = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : int) (mc3 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc4 : string) (mc5 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__561, dtb__562) -> (match ((v_sizeOfVarStrict dtb__561) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__563) -> (match dtb__563 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__564; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__565; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__566 } -> (if (dtb__564 = mc0) then (if (dtb__565 = 0) then (if (((((v_posVarIn dtb__561) mc0) mc4) mc5) mc6) then (B_dData_dMaybe.C_Maybe_Just (4)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1191 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithMinus = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (let nd_uscrut6 = (v_lastTwo args) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__567) -> (match dtb__567 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__568; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__569 } -> (match (v_natLitOf dtb__569) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (if (dtb__570 > 0) then (((((((v_arithMinusBase p) dtb__568) dtb__570) sizes) caller) facts) region) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1175 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_arithRel = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__571, dtb__572, dtb__573) -> (match dtb__571 with
  | Frontend_dAst.C_Expr_EVar (dtb__574, dtb__575) -> (if (v_isSubOpName dtb__574) then ((((((v_arithMinus mc0) dtb__572) mc2) mc3) mc4) mc5) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1249 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_lastOf = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__576, dtb__577) -> (match dtb__577 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__576))
  | _ -> (v_lastOf dtb__577)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1235 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_projRel = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) -> (match (v_lastOf args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__578) -> (match dtb__578 with
  | Frontend_dAst.C_Expr_EVar (dtb__579, dtb__580) -> (match ((v_sizeOfVarStrict dtb__579) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__581) -> (match dtb__581 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__582; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__583; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__584 } -> (if (dtb__582 = p) then (B_dData_dMaybe.C_Maybe_Just (1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1332 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_groupHead = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__585, dtb__586) -> (if ((B_dData_dList.v_memName dtb__585) mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__585)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1336 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_nthExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__587, dtb__588) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__587)) else ((v_nthExpr dtb__588) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_substFwd = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__589, dtb__590, dtb__591) -> (Frontend_dAst.C_Expr_EField ((((v_substFwd mc0) mc1) dtb__589), dtb__590, dtb__591))
  | Frontend_dAst.C_Expr_EApp (dtb__592, dtb__593, dtb__594) -> (Frontend_dAst.C_Expr_EApp ((((v_substFwd mc0) mc1) dtb__592), ((B_dData_dList.v_map ((v_substFwd mc0) mc1)) dtb__593), dtb__594))
  | Frontend_dAst.C_Expr_EVar (dtb__595, dtb__596) -> (match ((v_paramPositionOf dtb__595) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__597) -> (match ((v_nthExpr mc1) dtb__597) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__598) -> dtb__598
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__595, dtb__596))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__595, dtb__596))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 418 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fwFieldsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__599, dtb__600) -> (match dtb__599 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__601; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__602 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__601; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fwExprF (mc0 - 1)) mc1) dtb__602) }, (((v_fwFieldsF (mc0 - 1)) mc1) dtb__600)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 423 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwBindsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__603, dtb__604) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwBindingF (mc0 - 1)) mc1) dtb__603), (((v_fwBindsF (mc0 - 1)) mc1) dtb__604)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 427 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwBindingF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__606) -> (Frontend_dAst.C_BindingValue_BVal ((((v_fwExprF (fuel - 1)) fwds) dtb__606)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__607) -> (Frontend_dAst.C_BindingValue_BClauses ((((v_fwClausesF (fuel - 1)) fwds) dtb__607)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__605) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__605 with Frontend_dAst.f_BindingSig_sigCtx = (((v_fwExprsF (fuel - 1)) fwds) (dtb__605).Frontend_dAst.f_BindingSig_sigCtx); Frontend_dAst.f_BindingSig_sigType = (((v_fwExprF (fuel - 1)) fwds) (dtb__605).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 443 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwExprsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__608, dtb__609) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwExprF (mc0 - 1)) mc1) dtb__608), (((v_fwExprsF (mc0 - 1)) mc1) dtb__609)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 447 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwAltsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__610, dtb__611) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__610 with Frontend_dAst.f_Alt_altBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__610).Frontend_dAst.f_Alt_altBody) }, (((v_fwAltsF (mc0 - 1)) mc1) dtb__611)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 452 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwClausesF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__612, dtb__613) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__612 with Frontend_dAst.f_LocalClause_lcBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__612).Frontend_dAst.f_LocalClause_lcBody) }, (((v_fwClausesF (mc0 - 1)) mc1) dtb__613)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 457 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwStmtsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__614, dtb__615) -> (match dtb__614 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__616, dtb__617, dtb__618) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__616, (((v_fwExprF (mc0 - 1)) mc1) dtb__617), dtb__618)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__615)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__619, dtb__620) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr ((((v_fwExprF (mc0 - 1)) mc1) dtb__619), dtb__620)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__615)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__621, dtb__622) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet ((((v_fwBindsF (mc0 - 1)) mc1) dtb__621), dtb__622)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__615)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 465 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwPartsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__623, dtb__624) -> (match dtb__623 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__625) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__625)), (((v_fwPartsF (mc0 - 1)) mc1) dtb__624)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__626) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((((v_fwExprF (mc0 - 1)) mc1) dtb__626))), (((v_fwPartsF (mc0 - 1)) mc1) dtb__624)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 472 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwArgsF = (fun (mc0 : int) (mc1 : t_Forwarder B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__627, dtb__628) -> (B_dData_dList.C_List__x58__x58_ ((((v_fwExprF (mc0 - 1)) mc1) dtb__627), (((v_fwArgsF (mc0 - 1)) mc1) dtb__628)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 479 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdReduce = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (headExpr : Frontend_dAst.t_Expr) (spine : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (fuel <= 0) then (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp)) else (match headExpr with
  | Frontend_dAst.C_Expr_EVar (dtb__629, dtb__630) -> (match ((v_lookupForwarder dtb__629) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__631) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__631) spine) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__629, dtb__630)), spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__632, dtb__633, dtb__634) -> (let flat = (v_spineOf headExpr) in (let innerHead = (B_dData_dTuple_dOps.v_firstOf flat) in (match innerHead with
  | Frontend_dAst.C_Expr_EVar (dtb__635, dtb__636) -> (match ((v_lookupForwarder dtb__635) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__637) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__637) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf flat)) spine)) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
)))
  | Frontend_dAst.C_Expr_EInt (dtb__638, dtb__639) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EStr (dtb__640, dtb__641) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ELam (dtb__642, dtb__643, dtb__644) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EPi (dtb__645, dtb__646, dtb__647, dtb__648, dtb__649, dtb__650) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ELet (dtb__651, dtb__652, dtb__653, dtb__654) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ECase (dtb__655, dtb__656, dtb__657) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EIf (dtb__658, dtb__659, dtb__660, dtb__661) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EField (dtb__662, dtb__663, dtb__664) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ERecord (dtb__665, dtb__666, dtb__667) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__668, dtb__669, dtb__670) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EDo (dtb__671, dtb__672) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EInterp (dtb__673, dtb__674) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EFloat (dtb__675, dtb__676) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | _ -> failwith "DT: impossible branch"
)))
# 514 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwdReduceTaken = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (f : t_Forwarder) (spine : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if ((B_dData_dList.v_length spine) >= (f).f_Forwarder_fwdArity) then (let taken = ((v_takeArgs (f).f_Forwarder_fwdArity) spine) in (let rest = ((v_dropArgs (f).f_Forwarder_fwdArity) spine) in (let mapped = (((v_fwArgsF (fuel - 1)) fwds) ((B_dData_dList.v_map ((v_substFwd (f).f_Forwarder_fwdParams) taken)) (f).f_Forwarder_fwdArgs)) in (let whole = ((B_dData_dList.v_append mapped) rest) in (if ((f).f_Forwarder_fwdCbParam >= 0) then (match ((v_nthExpr taken) (f).f_Forwarder_fwdCbParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__677) -> (((((v_fwdReduce (fuel - 1)) fwds) dtb__677) whole) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), whole, sp))
  | _ -> failwith "DT: impossible branch"
) else (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdChain, sp))) whole) sp)))))) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), spine, sp))))
# 531 "Vuna/Compiler/Elab/Termination/Measure.vuna"
and v_fwExprF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EApp (dtb__678, dtb__679, dtb__680) -> (let args2 = (((v_fwArgsF (fuel - 1)) fwds) dtb__679) in (match dtb__678 with
  | Frontend_dAst.C_Expr_EVar (dtb__681, dtb__682) -> (match ((v_lookupForwarder dtb__681) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__683) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__681, dtb__682))) args2) dtb__680)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__681, dtb__682)), args2, dtb__680))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__684, dtb__685, dtb__686) -> (let flat = (v_spineOf e) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Frontend_dAst.C_Expr_EVar (dtb__687, dtb__688) -> (match ((v_lookupForwarder dtb__687) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__689) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__687, dtb__688))) (((v_fwArgsF (fuel - 1)) fwds) (B_dData_dTuple_dOps.v_secondOf flat))) dtb__680)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
))
  | Frontend_dAst.C_Expr_EInt (dtb__690, dtb__691) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EStr (dtb__692, dtb__693) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_ELam (dtb__694, dtb__695, dtb__696) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EPi (dtb__697, dtb__698, dtb__699, dtb__700, dtb__701, dtb__702) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_ELet (dtb__703, dtb__704, dtb__705, dtb__706) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_ECase (dtb__707, dtb__708, dtb__709) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EIf (dtb__710, dtb__711, dtb__712, dtb__713) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EField (dtb__714, dtb__715, dtb__716) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_ERecord (dtb__717, dtb__718, dtb__719) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__720, dtb__721, dtb__722) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EDo (dtb__723, dtb__724) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EInterp (dtb__725, dtb__726) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | Frontend_dAst.C_Expr_EFloat (dtb__727, dtb__728) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__678), args2, dtb__680))
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_ELam (dtb__729, dtb__730, dtb__731) -> (Frontend_dAst.C_Expr_ELam (dtb__729, (((v_fwExprF (fuel - 1)) fwds) dtb__730), dtb__731))
  | Frontend_dAst.C_Expr_ELet (dtb__732, dtb__733, dtb__734, dtb__735) -> (Frontend_dAst.C_Expr_ELet ((((v_fwBindsF (fuel - 1)) fwds) dtb__732), (((v_fwExprF (fuel - 1)) fwds) dtb__733), dtb__734, dtb__735))
  | Frontend_dAst.C_Expr_ECase (dtb__736, dtb__737, dtb__738) -> (Frontend_dAst.C_Expr_ECase ((((v_fwExprF (fuel - 1)) fwds) dtb__736), (((v_fwAltsF (fuel - 1)) fwds) dtb__737), dtb__738))
  | Frontend_dAst.C_Expr_EIf (dtb__739, dtb__740, dtb__741, dtb__742) -> (Frontend_dAst.C_Expr_EIf ((((v_fwExprF (fuel - 1)) fwds) dtb__739), (((v_fwExprF (fuel - 1)) fwds) dtb__740), (((v_fwExprF (fuel - 1)) fwds) dtb__741), dtb__742))
  | Frontend_dAst.C_Expr_EField (dtb__743, dtb__744, dtb__745) -> (Frontend_dAst.C_Expr_EField ((((v_fwExprF (fuel - 1)) fwds) dtb__743), dtb__744, dtb__745))
  | Frontend_dAst.C_Expr_ERecord (dtb__746, dtb__747, dtb__748) -> (Frontend_dAst.C_Expr_ERecord (dtb__746, (((v_fwFieldsF (fuel - 1)) fwds) dtb__747), dtb__748))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__749, dtb__750, dtb__751) -> (Frontend_dAst.C_Expr_ERecUpdate ((((v_fwExprF (fuel - 1)) fwds) dtb__749), (((v_fwFieldsF (fuel - 1)) fwds) dtb__750), dtb__751))
  | Frontend_dAst.C_Expr_EDo (dtb__752, dtb__753) -> (Frontend_dAst.C_Expr_EDo ((((v_fwStmtsF (fuel - 1)) fwds) dtb__752), dtb__753))
  | Frontend_dAst.C_Expr_EPi (dtb__754, dtb__755, dtb__756, dtb__757, dtb__758, dtb__759) -> (Frontend_dAst.C_Expr_EPi (dtb__754, dtb__755, dtb__756, (((v_fwExprF (fuel - 1)) fwds) dtb__757), (((v_fwExprF (fuel - 1)) fwds) dtb__758), dtb__759))
  | Frontend_dAst.C_Expr_EInterp (dtb__760, dtb__761) -> (Frontend_dAst.C_Expr_EInterp ((((v_fwPartsF (fuel - 1)) fwds) dtb__760), dtb__761))
  | Frontend_dAst.C_Expr_EVar (dtb__762, dtb__763) -> e
  | Frontend_dAst.C_Expr_EInt (dtb__764, dtb__765) -> e
  | Frontend_dAst.C_Expr_EStr (dtb__766, dtb__767) -> e
  | Frontend_dAst.C_Expr_EFloat (dtb__768, dtb__769) -> e
  | _ -> failwith "DT: impossible branch"
)))

# 595 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_fwDeclF = (fun (fuel : int) (fwds : t_Forwarder B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (if (fuel <= 0) then d else (match d with
  | Frontend_dAst.C_Decl_DFun (dtb__770, dtb__771, dtb__772, dtb__773) -> (Frontend_dAst.C_Decl_DFun (dtb__770, dtb__771, (((v_fwExprF (fuel - 1)) fwds) dtb__772), dtb__773))
  | Frontend_dAst.C_Decl_DInstance (dtb__774, dtb__775, dtb__776, dtb__777) -> (Frontend_dAst.C_Decl_DInstance (dtb__774, dtb__775, ((B_dData_dList.v_map ((v_fwDeclF (fuel - 1)) fwds)) dtb__776), dtb__777))
  | Frontend_dAst.C_Decl_DData (dtb__778, dtb__779, dtb__780, dtb__781, dtb__782, dtb__783, dtb__784, dtb__785, dtb__786, dtb__787) -> d
  | Frontend_dAst.C_Decl_DAxiom (dtb__788, dtb__789, dtb__790) -> d
  | Frontend_dAst.C_Decl_DExtern (dtb__791, dtb__792, dtb__793, dtb__794) -> d
  | Frontend_dAst.C_Decl_DSig (dtb__795, dtb__796, dtb__797, dtb__798) -> d
  | Frontend_dAst.C_Decl_DRecord (dtb__799, dtb__800, dtb__801, dtb__802, dtb__803, dtb__804, dtb__805) -> d
  | Frontend_dAst.C_Decl_DClass (dtb__806, dtb__807, dtb__808, dtb__809, dtb__810) -> d
  | _ -> failwith "DT: impossible branch"
)))

# 592 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwDecl = (fun (fwds : t_Forwarder B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (((v_fwDeclF (v_declFuel d)) fwds) d))

# 611 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_expandForwarders = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match (v_forwardersOf decls) with
  | B_dData_dList.C_List_Nil -> decls
  | dtb__811 -> ((B_dData_dList.v_map (v_fwDecl dtb__811)) decls)
))

# 931 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argPositive = (fun (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (i : int) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (match ((v_nthExpr args) i) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__812) -> (match dtb__812 with
  | Frontend_dAst.C_Expr_EInt (dtb__813, dtb__814) -> (dtb__813 > 0)
  | Frontend_dAst.C_Expr_EVar (dtb__815, dtb__816) -> (if ((B_dData_dList.v_memName dtb__815) region) then true else (match ((v_sizeOfVarStrict dtb__815) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__817) -> (match dtb__817 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__818; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__819; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__820 } -> (if (dtb__819 = 0) then (((v_posHasTbl caller) dtb__818) facts) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__821, dtb__822) -> false
  | Frontend_dAst.C_Expr_ELam (dtb__823, dtb__824, dtb__825) -> false
  | Frontend_dAst.C_Expr_EApp (dtb__826, dtb__827, dtb__828) -> false
  | Frontend_dAst.C_Expr_EPi (dtb__829, dtb__830, dtb__831, dtb__832, dtb__833, dtb__834) -> false
  | Frontend_dAst.C_Expr_ELet (dtb__835, dtb__836, dtb__837, dtb__838) -> false
  | Frontend_dAst.C_Expr_ECase (dtb__839, dtb__840, dtb__841) -> false
  | Frontend_dAst.C_Expr_EIf (dtb__842, dtb__843, dtb__844, dtb__845) -> false
  | Frontend_dAst.C_Expr_EField (dtb__846, dtb__847, dtb__848) -> false
  | Frontend_dAst.C_Expr_ERecord (dtb__849, dtb__850, dtb__851) -> false
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__852, dtb__853, dtb__854) -> false
  | Frontend_dAst.C_Expr_EDo (dtb__855, dtb__856) -> false
  | Frontend_dAst.C_Expr_EInterp (dtb__857, dtb__858) -> false
  | Frontend_dAst.C_Expr_EFloat (dtb__859, dtb__860) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1356 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_unaryHofSpec = { f_HofSpec_hofLambdaArity = 1; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 1 }

# 1359 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_foldLHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 1; f_HofSpec_hofListArg = 2 }

# 1362 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_foldRHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 2 }

# 1371 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSpecIn = (fun (m : string) (b : string) -> (if (m = "Base.Data.List") then (if (if (if (if (b = "map") then true else (b = "filter")) then true else (b = "concatMap")) then true else (b = "mapMaybe")) then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else (if (b = "foldl") then (B_dData_dMaybe.C_Maybe_Just (v_foldLHofSpec)) else (if (b = "foldr") then (B_dData_dMaybe.C_Maybe_Just (v_foldRHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing))) else (if (if (if (m = "Base.Data.Result") then true else (m = "Vuna.Compiler.Base.Check")) then true else (m = "Vuna.Compiler.Base.Check")) then (if (b = "traverse") then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1365 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSpecOf = (fun (name : string) -> (match (Frontend_dName.v_splitGlobalKey name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__861) -> ((v_hofSpecIn (B_dData_dTuple_dOps.v_firstOf dtb__861)) (B_dData_dTuple_dOps.v_secondOf dtb__861))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1383 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_nthName = (fun (mc0 : string B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__862, dtb__863) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__862)) else ((v_nthName dtb__863) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1388 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_peelLam = (fun (n : int) (e : Frontend_dAst.t_Expr) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = e })) else (match e with
  | Frontend_dAst.C_Expr_ELam (dtb__864, dtb__865, dtb__866) -> (if ((B_dData_dList.v_length dtb__864) > n) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((v_peelLam (n - (B_dData_dList.v_length dtb__864))) dtb__865) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__867) -> (match dtb__867 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__868; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__869 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__864)) dtb__868); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__869 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1405 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofLambdaCall = (fun (mc0 : t_HofSpec) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__870, dtb__871) -> (let nd_uscrut5 = ((v_peelLam (mc0).f_HofSpec_hofLambdaArity) dtb__870) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__872) -> (match dtb__872 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__873; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__874 } -> (if ((B_dData_dList.v_length dtb__871) = (mc0).f_HofSpec_hofListArg) then (match ((v_nthExpr dtb__871) ((mc0).f_HofSpec_hofListArg - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__875) -> (match ((v_nthName dtb__873) (mc0).f_HofSpec_hofElemParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__876) -> (B_dData_dMaybe.C_Maybe_Just ({ f_HofCall_hofElemBinder = dtb__876; f_HofCall_hofListExpr = dtb__875; f_HofCall_hofSideArgs = dtb__871; f_HofCall_hofBody = dtb__874 }))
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

# 1421 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_extendElemSizes = (fun (mc0 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : string) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__877, dtb__878) -> (match ((v_sizeOfVarStrict dtb__877) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__879) -> (match dtb__879 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__880; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__881; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__882 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = mc2; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__880; B_dData_dTuple.f_Tuple4_t4_u2 = (dtb__881 + 1); B_dData_dTuple.f_Tuple4_t4_u3 = ((B_dData_dList.v_append dtb__882) (B_dData_dList.C_List__x58__x58_ (0, B_dData_dList.C_List_Nil))) }, mc0))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc0
))

# 1433 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_edgeStrictGo = (fun (mc0 : string) (mc1 : string) (mc2 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : bool) (mc4 : bool) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__883, dtb__884) -> (match dtb__883 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__885; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__886 } -> (match dtb__885 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__887; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__888 } -> (match dtb__887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__890 } -> (if (dtb__889 = mc0) then (if (dtb__890 = mc1) then (((((v_edgeStrictGo mc0) mc1) dtb__884) true) (if (dtb__888 > 0) then mc4 else false)) else (((((v_edgeStrictGo mc0) mc1) dtb__884) mc3) mc4)) else (((((v_edgeStrictGo mc0) mc1) dtb__884) mc3) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if mc3 then mc4 else false)
  | _ -> failwith "DT: impossible branch"
))

# 1430 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_edgeStrict = (fun (f : string) (g : string) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((((v_edgeStrictGo f) g) edges) false) true))

# 1447 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_edgeTargetsGo = (fun (mc0 : string) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__891, dtb__892) -> (match dtb__891 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__893; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__894 } -> (match dtb__893 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__895; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__896 } -> (match dtb__895 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__897; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__898 } -> (if (dtb__897 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__898, ((v_edgeTargetsGo mc0) dtb__892))) else ((v_edgeTargetsGo mc0) dtb__892))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1444 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_edgeTargets = (fun (f : string) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_dedup ((v_edgeTargetsGo f) edges)))

# 1456 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_weakAdjGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__899, dtb__900) -> (if (((v_edgeStrict mc2) dtb__899) mc1) then ((((v_weakAdjGo mc0) mc1) mc2) dtb__900) else (B_dData_dList.C_List__x58__x58_ (dtb__899, ((((v_weakAdjGo mc0) mc1) mc2) dtb__900))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1453 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakAdj = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (f : string) -> ((((v_weakAdjGo comp) edges) f) ((v_edgeTargets f) edges)))

# 1463 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakReachBound = 100000

# 1470 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_weakReachFuel = (fun (fuel : int) (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (start : string) (frontier : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_GiveUp_GaveUp ((String.concat "" ["\229\188\177\231\142\175\229\143\175\232\190\190\230\128\167\230\163\128\230\159\165\232\182\133\229\135\186\230\173\165\230\149\176\228\184\138\233\153\144\239\188\136"; (string_of_int v_weakReachBound); "\239\188\137\239\188\140\230\140\137\227\128\140\229\143\175\232\131\189\229\173\152\229\156\168\231\142\175\227\128\141\228\191\157\229\174\136\229\164\132\231\144\134"]))) } else (match frontier with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = C_GiveUp_NoGiveUp }
  | B_dData_dList.C_List__x58__x58_ (dtb__901, dtb__902) -> (if (dtb__901 = start) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = C_GiveUp_NoGiveUp } else (if ((B_dData_dList.v_memName dtb__901) visited) then ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) dtb__902) visited) else ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) ((B_dData_dList.v_append dtb__902) (((v_weakAdj comp) edges) dtb__901))) (B_dData_dList.C_List__x58__x58_ (dtb__901, visited)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1466 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_weakReach = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (start : string) (frontier : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) -> ((((((v_weakReachFuel v_weakReachBound) comp) edges) start) frontier) visited))

# 1484 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let rec v_hasWeakCycleGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__903, dtb__904) -> (let nd_uscrut6 = (((((v_weakReach mc0) mc1) dtb__903) (((v_weakAdj mc0) mc1) dtb__903)) (B_dData_dList.C_List__x58__x58_ (dtb__903, B_dData_dList.C_List_Nil))) in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__905; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__906 } -> (if dtb__905 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__906 } else (let nd_uscrut11 = (((v_hasWeakCycleGo mc0) mc1) dtb__904) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__907; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__908 } -> (if dtb__907 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__908 } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mergeGiveUp dtb__906) dtb__908) })
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = C_GiveUp_NoGiveUp }
  | _ -> failwith "DT: impossible branch"
))

# 1481 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hasWeakCycle = (fun (comp : string B_dData_dList.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_hasWeakCycleGo comp) edges) comp))

# 1496 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relEqual = 0

# 1256 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relOfArg = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : string) (mc6 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : string B_dData_dList.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__909, dtb__910, dtb__911) -> (match dtb__909 with
  | Frontend_dAst.C_Expr_EVar (dtb__912, dtb__913) -> (if ((B_dData_dList.v_memName dtb__912) mc3) then (match ((((v_findWrapField mc0) dtb__910) mc2) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__914) -> (B_dData_dMaybe.C_Maybe_Just (dtb__914))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_sameCtorApp mc0) dtb__910) mc2) then (B_dData_dMaybe.C_Maybe_Just (v_relEqual)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
) else (if ((v_projHas dtb__912) mc4) then (((v_projRel mc0) dtb__910) mc2) else ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)))
  | _ -> ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)
)
  | Frontend_dAst.C_Expr_EField (dtb__915, dtb__916, dtb__917) -> (let nd_uscrut11 = (((v_sizeOfExpr mc4) mc2) (Frontend_dAst.C_Expr_EField (dtb__915, dtb__916, dtb__917))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__918) -> (match dtb__918 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__919; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__920; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__921 } -> (if (dtb__919 = mc0) then (if (dtb__920 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__922, dtb__923) -> (match ((v_sizeOfVarStrict dtb__922) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__924) -> (match dtb__924 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__925; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__926; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__927 } -> (if (dtb__925 = mc0) then (if (dtb__926 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1278 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argRel = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__928) -> ((((((((v_relOfArg p) dtb__928) sizes) ctors) projs) caller) facts) region)
  | _ -> failwith "DT: impossible branch"
))

# 1499 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relStrictSub = 1

# 1502 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relStrictMinus = 4

# 1505 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relUnknownSize = (-1)

# 1508 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relMissingGuard = (-2)

# 1511 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relNoRelation = (-3)

# 1514 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relOtherPosition = (-4)

# 1320 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hintArith = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__929, dtb__930) -> (match dtb__929 with
  | Frontend_dAst.C_Expr_EVar (dtb__931, dtb__932) -> (match dtb__930 with
  | B_dData_dList.C_List__x58__x58_ (dtb__933, dtb__934) -> (match dtb__933 with
  | Frontend_dAst.C_Expr_EInt (dtb__935, dtb__936) -> (match dtb__934 with
  | B_dData_dList.C_List_Nil -> (if (dtb__935 <= 0) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__931) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__937) -> (match dtb__937 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__938; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__939; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__940 } -> (if (dtb__938 = mc0) then (if (dtb__939 = 0) then (B_dData_dMaybe.C_Maybe_Just (mc3)) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
  | _ -> failwith "DT: impossible branch"
)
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

# 1517 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relAscending = (-5)

# 1286 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_argRelHint = (fun (p : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__941) -> (let nd_uscrut6 = dtb__941 in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__942, dtb__943) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EInterp (dtb__944, dtb__945) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EDo (dtb__946, dtb__947) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__948, dtb__949, dtb__950) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ERecord (dtb__951, dtb__952, dtb__953) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EField (dtb__954, dtb__955, dtb__956) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EIf (dtb__957, dtb__958, dtb__959, dtb__960) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ECase (dtb__961, dtb__962, dtb__963) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ELet (dtb__964, dtb__965, dtb__966, dtb__967) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EPi (dtb__968, dtb__969, dtb__970, dtb__971, dtb__972, dtb__973) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EApp (dtb__974, dtb__975, dtb__976) -> (match dtb__974 with
  | Frontend_dAst.C_Expr_EVar (dtb__977, dtb__978) -> (if (v_isSubOpName dtb__977) then ((((v_hintArith p) dtb__975) sizes) v_relMissingGuard) else (if (v_isAddOpName dtb__977) then ((((v_hintArith p) dtb__975) sizes) v_relAscending) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | Frontend_dAst.C_Expr_ELam (dtb__979, dtb__980, dtb__981) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EStr (dtb__982, dtb__983) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EInt (dtb__984, dtb__985) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EVar (dtb__986, dtb__987) -> (if ((B_dData_dList.v_memName dtb__986) ctors) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__986) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__988) -> (match dtb__988 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__989; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__990; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__991 } -> (if (dtb__989 = p) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (v_relUnknownSize))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1521 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_relText = (fun (m : int) -> (if (m = v_relStrictSub) then "strict subterm" else (if (m = v_relStrictMinus) then "decreases by a constant, with the non-negativity guard proven" else (if (m = v_relMissingGuard) then "decreases by a constant, but the non-negativity guard is missing" else (if (m = v_relUnknownSize) then "no known size (not a subterm of a parameter)" else (if (m = v_relOtherPosition) then "decreases a different parameter" else (if (m = v_relEqual) then "unchanged" else (if (m = v_relAscending) then "increases instead of decreasing (bounded ascending counter needs a strict upper-bound guard and an unchanged bound)" else "no size relation"))))))))

# 1540 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_isDescent = (fun (m : int) -> (m > 0))

# 1543 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_filterModes = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__992, dtb__993) -> (if (v_isDescent dtb__992) then (B_dData_dList.C_List__x58__x58_ (dtb__992, (v_filterModes dtb__993))) else (v_filterModes dtb__993))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdCallee = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__994; f_Forwarder_fwdArity = dtb__995; f_Forwarder_fwdParams = dtb__996; f_Forwarder_fwdCbParam = dtb__997; f_Forwarder_fwdChain = dtb__998; f_Forwarder_fwdArgs = dtb__999 } -> dtb__994
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdArity = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1000; f_Forwarder_fwdArity = dtb__1001; f_Forwarder_fwdParams = dtb__1002; f_Forwarder_fwdCbParam = dtb__1003; f_Forwarder_fwdChain = dtb__1004; f_Forwarder_fwdArgs = dtb__1005 } -> dtb__1001
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdParams = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1006; f_Forwarder_fwdArity = dtb__1007; f_Forwarder_fwdParams = dtb__1008; f_Forwarder_fwdCbParam = dtb__1009; f_Forwarder_fwdChain = dtb__1010; f_Forwarder_fwdArgs = dtb__1011 } -> dtb__1008
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdCbParam = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1012; f_Forwarder_fwdArity = dtb__1013; f_Forwarder_fwdParams = dtb__1014; f_Forwarder_fwdCbParam = dtb__1015; f_Forwarder_fwdChain = dtb__1016; f_Forwarder_fwdArgs = dtb__1017 } -> dtb__1015
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdChain = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1018; f_Forwarder_fwdArity = dtb__1019; f_Forwarder_fwdParams = dtb__1020; f_Forwarder_fwdCbParam = dtb__1021; f_Forwarder_fwdChain = dtb__1022; f_Forwarder_fwdArgs = dtb__1023 } -> dtb__1022
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_fwdArgs = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1024; f_Forwarder_fwdArity = dtb__1025; f_Forwarder_fwdParams = dtb__1026; f_Forwarder_fwdCbParam = dtb__1027; f_Forwarder_fwdChain = dtb__1028; f_Forwarder_fwdArgs = dtb__1029 } -> dtb__1029
  | _ -> failwith "DT: impossible branch"
))

# 1345 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofLambdaArity = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1030; f_HofSpec_hofElemParam = dtb__1031; f_HofSpec_hofListArg = dtb__1032 } -> dtb__1030
  | _ -> failwith "DT: impossible branch"
))

# 1346 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofElemParam = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1033; f_HofSpec_hofElemParam = dtb__1034; f_HofSpec_hofListArg = dtb__1035 } -> dtb__1034
  | _ -> failwith "DT: impossible branch"
))

# 1347 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofListArg = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1036; f_HofSpec_hofElemParam = dtb__1037; f_HofSpec_hofListArg = dtb__1038 } -> dtb__1038
  | _ -> failwith "DT: impossible branch"
))

# 1350 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofElemBinder = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1039; f_HofCall_hofListExpr = dtb__1040; f_HofCall_hofSideArgs = dtb__1041; f_HofCall_hofBody = dtb__1042 } -> dtb__1039
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofListExpr = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1043; f_HofCall_hofListExpr = dtb__1044; f_HofCall_hofSideArgs = dtb__1045; f_HofCall_hofBody = dtb__1046 } -> dtb__1044
  | _ -> failwith "DT: impossible branch"
))

# 1352 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofSideArgs = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1047; f_HofCall_hofListExpr = dtb__1048; f_HofCall_hofSideArgs = dtb__1049; f_HofCall_hofBody = dtb__1050 } -> dtb__1049
  | _ -> failwith "DT: impossible branch"
))

# 1353 "Vuna/Compiler/Elab/Termination/Measure.vuna"
let v_hofBody = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1051; f_HofCall_hofListExpr = dtb__1052; f_HofCall_hofSideArgs = dtb__1053; f_HofCall_hofBody = dtb__1054 } -> dtb__1054
  | _ -> failwith "DT: impossible branch"
))
