open Vuna_runtime
type t_GiveUp = C_GiveUp_NoGiveUp | C_GiveUp_GaveUp of (string)
and t_Forwarder = { f_Forwarder_fwdCallee : string; f_Forwarder_fwdArity : int; f_Forwarder_fwdParams : string Core.t_List; f_Forwarder_fwdCbParam : int; f_Forwarder_fwdChain : string; f_Forwarder_fwdArgs : Frontend_dAst.t_Expr Core.t_List }
and t_HofSpec = { f_HofSpec_hofLambdaArity : int; f_HofSpec_hofElemParam : int; f_HofSpec_hofListArg : int }
and t_HofCall = { f_HofCall_hofElemBinder : string; f_HofCall_hofListExpr : Frontend_dAst.t_Expr; f_HofCall_hofSideArgs : Frontend_dAst.t_Expr Core.t_List; f_HofCall_hofBody : Frontend_dAst.t_Expr }

# 15 "Vunac/Elab/Termination/Measure.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 18 "Vunac/Elab/Termination/Measure.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | Core.C_List_Nil -> false
  | _ -> true
))

# 22 "Vunac/Elab/Termination/Measure.vuna"
let rec v_allEqTo = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc0 = dtb__0) then ((v_allEqTo mc0) dtb__1) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vunac/Elab/Termination/Measure.vuna"
let v_allSame = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> ((v_allEqTo dtb__2) dtb__3)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vunac/Elab/Termination/Measure.vuna"
let v_dedup = (fun (names : string Core.t_List) -> (B_dData_dList.v_nubNames names))

# 34 "Vunac/Elab/Termination/Measure.vuna"
let rec v_joinComma = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__5 with
  | Core.C_List_Nil -> dtb__4
  | _ -> (String.concat "" [dtb__4; ", "; (v_joinComma dtb__5)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vunac/Elab/Termination/Measure.vuna"
let v_isGaveUp = (fun (mc0 : t_GiveUp) -> (match mc0 with
  | C_GiveUp_GaveUp (dtb__6) -> true
  | C_GiveUp_NoGiveUp -> false
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vunac/Elab/Termination/Measure.vuna"
let v_gaveUpDetail = (fun (mc0 : t_GiveUp) -> (match mc0 with
  | C_GiveUp_GaveUp (dtb__7) -> dtb__7
  | C_GiveUp_NoGiveUp -> ""
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Elab/Termination/Measure.vuna"
let v_mergeGiveUp = (fun (mc0 : t_GiveUp) (mc1 : t_GiveUp) -> (match mc0 with
  | C_GiveUp_NoGiveUp -> mc1
  | _ -> mc0
))

# 59 "Vunac/Elab/Termination/Measure.vuna"
let rec v_posHas = (fun (mc0 : string) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (match dtb__8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 } -> (if (mc0 = dtb__10) then (if (mc1 = dtb__11) then true else (((v_posHas mc0) mc1) dtb__9)) else (((v_posHas mc0) mc1) dtb__9))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vunac/Elab/Termination/Measure.vuna"
let rec v_posTblOfGo = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__12 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__14; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__15 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__14) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> ((v_posTblOfGo dtb__13) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__14) (Core.C_List__x58__x58_ (dtb__15, dtb__16))) mc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_posTblOfGo dtb__13) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__14) (Core.C_List__x58__x58_ (dtb__15, Core.C_List_Nil))) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Elab/Termination/Measure.vuna"
let v_posTblOf = (fun (xs : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((v_posTblOfGo xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 82 "Vunac/Elab/Termination/Measure.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (mc0 = dtb__17) then true else ((v_memInt mc0) dtb__18))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Elab/Termination/Measure.vuna"
let v_posHasTbl = (fun (f : string) (i : int) (tbl : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) f) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> ((v_memInt i) dtb__19)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Elab/Termination/Measure.vuna"
let v_posAdd = (fun (f : string) (i : int) (facts : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (((v_posHas f) i) facts) then facts else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = f; B_dData_dTuple.f_Tuple2_t2_u1 = i }, facts))))

# 89 "Vunac/Elab/Termination/Measure.vuna"
let rec v_posSubset = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 } -> (if (((v_posHas dtb__22) dtb__23) mc1) then ((v_posSubset dtb__21) mc1) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vunac/Elab/Termination/Measure.vuna"
let v_posSetEq = (fun (a : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (b : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if ((B_dData_dList.v_length a) = (B_dData_dList.v_length b)) then ((v_posSubset a) b) else false))

# 96 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_posFilter = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (match dtb__24 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> (if (((v_posHas dtb__26) dtb__27) mc1) then ((v_posFilter dtb__25) mc1) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 }, ((v_posFilter dtb__25) mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vunac/Elab/Termination/Measure.vuna"
let rec v_posUnion = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__31 } -> ((v_posUnion dtb__29) (((v_posAdd dtb__30) dtb__31) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 107 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_posFilterTbl = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__32 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 } -> (if (((v_posHasTbl dtb__34) dtb__35) mc1) then ((v_posFilterTbl dtb__33) mc1) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 }, ((v_posFilterTbl dtb__33) mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vunac/Elab/Termination/Measure.vuna"
let v_posUnionTbl = (fun (facts : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (fresh : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_append fresh) ((v_posFilterTbl facts) (v_posTblOf fresh))))

# 126 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__36, dtb__37) -> (if ((v_memInt dtb__36) dtb__37) then (v_dedupInts dtb__37) else (Core.C_List__x58__x58_ (dtb__36, (v_dedupInts dtb__37))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vunac/Elab/Termination/Measure.vuna"
let v_posEntryPairs = (fun (mc0 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 } -> ((B_dData_dList.v_map (fun (i : int) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic i) })) (v_dedupInts dtb__39))
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vunac/Elab/Termination/Measure.vuna"
let v_posTblPairs = (fun (tbl : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> ((B_dData_dList.v_concatMap v_posEntryPairs) (B_dContainer_dHashMap.v_toList tbl)))

# 117 "Vunac/Elab/Termination/Measure.vuna"
let v_posNormalize = (fun (xs : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (v_posTblPairs (v_posTblOf xs)))

# 130 "Vunac/Elab/Termination/Measure.vuna"
let rec v_funDeclsOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | Frontend_dAst.C_Decl_DFun (dtb__42, dtb__43, dtb__44, dtb__45) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__42; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__43; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__44 }, (v_funDeclsOf dtb__41)))
  | Frontend_dAst.C_Decl_DInstance (dtb__46, dtb__47, dtb__48, dtb__49) -> ((B_dData_dList.v_append (v_funDeclsOf dtb__48)) (v_funDeclsOf dtb__41))
  | Frontend_dAst.C_Decl_DData (dtb__50, dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DAxiom (dtb__60, dtb__61, dtb__62) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DSig (dtb__63, dtb__64, dtb__65, dtb__66) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DRecord (dtb__67, dtb__68, dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> (v_funDeclsOf dtb__41)
  | Frontend_dAst.C_Decl_DClass (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> (v_funDeclsOf dtb__41)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vunac/Elab/Termination/Measure.vuna"
let rec v_lookupGroup = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__79, dtb__80) -> (match dtb__79 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 } -> (if (dtb__81 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__82)) else ((v_lookupGroup mc0) dtb__80))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_replaceGroup = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__83 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 } -> (if (dtb__85 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__84)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 }, (((v_replaceGroup mc0) mc1) dtb__84))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vunac/Elab/Termination/Measure.vuna"
let rec v_groupDefsGo = (fun (mc0 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) (mc2 : (string, Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__89; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__90; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__91 } -> (let clause = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__90; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__91 } in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__89) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__89) (Core.C_List__x58__x58_ (clause, dtb__92))) mc0)) mc1) dtb__88)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_groupDefsGo (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__89) (Core.C_List__x58__x58_ (clause, Core.C_List_Nil))) mc0)) (Core.C_List__x58__x58_ (dtb__89, mc1))) dtb__88)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vunac/Elab/Termination/Measure.vuna"
let v_groupDefs = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (let stepped = (((v_groupDefsGo (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) (v_funDeclsOf decls)) in (let tbl = (B_dData_dTuple_dOps.v_firstOf stepped) in (let order = (B_dData_dTuple_dOps.v_secondOf stepped) in ((B_dData_dList.v_map (fun (n : string) -> (let cls2 = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (B_dData_dList.v_reverse dtb__93)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = cls2 }))) (B_dData_dList.v_reverse order))))))

# 179 "Vunac/Elab/Termination/Measure.vuna"
let v_defNames = (fun (defs : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) defs))

# 206 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_pvarParamsOf = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | Frontend_dAst.C_Pat_PVar (dtb__96, dtb__97) -> (Core.C_List__x58__x58_ (dtb__96, (v_pvarParamsOf dtb__95)))
  | _ -> Core.C_List_Nil
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vunac/Elab/Termination/Measure.vuna"
let rec v_paramPositionOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__98, dtb__99) -> (if (mc0 = dtb__98) then (B_dData_dMaybe.C_Maybe_Just (0)) else (match ((v_paramPositionOf mc0) dtb__99) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__100 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vunac/Elab/Termination/Measure.vuna"
let rec v_spineOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__101, dtb__102, dtb__103) -> (let inner = (v_spineOf dtb__101) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf inner); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf inner)) dtb__102) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
))

# 233 "Vunac/Elab/Termination/Measure.vuna"
let rec v_fwdTmplOk = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__104, dtb__105, dtb__106) -> (if (v_fwdTmplOk dtb__104) then (v_fwdTmplsOk dtb__105) else false)
  | Frontend_dAst.C_Expr_EField (dtb__107, dtb__108, dtb__109) -> (v_fwdTmplOk dtb__107)
  | Frontend_dAst.C_Expr_EFloat (dtb__110, dtb__111) -> true
  | Frontend_dAst.C_Expr_EStr (dtb__112, dtb__113) -> true
  | Frontend_dAst.C_Expr_EInt (dtb__114, dtb__115) -> true
  | Frontend_dAst.C_Expr_EVar (dtb__116, dtb__117) -> true
  | _ -> false
))
# 242 "Vunac/Elab/Termination/Measure.vuna"
and v_fwdTmplsOk = (fun (mc0 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__118, dtb__119) -> (if (v_fwdTmplOk dtb__118) then (v_fwdTmplsOk dtb__119) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vunac/Elab/Termination/Measure.vuna"
let rec v_mentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EField (dtb__120, dtb__121, dtb__122) -> ((v_mentionsName mc0) dtb__120)
  | Frontend_dAst.C_Expr_EApp (dtb__123, dtb__124, dtb__125) -> (if ((v_mentionsName mc0) dtb__123) then true else ((v_anyMentionsName mc0) dtb__124))
  | Frontend_dAst.C_Expr_EVar (dtb__126, dtb__127) -> (mc0 = dtb__126)
  | _ -> false
))
# 252 "Vunac/Elab/Termination/Measure.vuna"
and v_anyMentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__128, dtb__129) -> (if ((v_mentionsName mc0) dtb__128) then true else ((v_anyMentionsName mc0) dtb__129))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vunac/Elab/Termination/Measure.vuna"
let v_sameFwdVar = (fun (pa : string Core.t_List) (n : string) (pb : string Core.t_List) (m : string) -> (match ((v_paramPositionOf n) pa) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (dtb__130 = dtb__131)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_paramPositionOf m) pb) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> (n = m)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vunac/Elab/Termination/Measure.vuna"
let rec v_sameFwdArg = (fun (fuel : int) (pa : string Core.t_List) (a : Frontend_dAst.t_Expr) (pb : string Core.t_List) (b : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then false else (let nd_uscrut5 = { B_dData_dTuple.f_Tuple2_t2_u0 = a; B_dData_dTuple.f_Tuple2_t2_u1 = b } in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> (match dtb__133 with
  | Frontend_dAst.C_Expr_EApp (dtb__135, dtb__136, dtb__137) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EApp (dtb__138, dtb__139, dtb__140) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__135) pb) dtb__138) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__136) pb) dtb__139) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EField (dtb__141, dtb__142, dtb__143) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EField (dtb__144, dtb__145, dtb__146) -> (if (dtb__142 = dtb__145) then (((((v_sameFwdArg (fuel - 1)) pa) dtb__141) pb) dtb__144) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EFloat (dtb__147, dtb__148) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EFloat (dtb__149, dtb__150) -> (dtb__147 = dtb__149)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EStr (dtb__151, dtb__152) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EStr (dtb__153, dtb__154) -> (dtb__151 = dtb__153)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EInt (dtb__155, dtb__156) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EInt (dtb__157, dtb__158) -> (dtb__155 = dtb__157)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__159, dtb__160) -> (match dtb__134 with
  | Frontend_dAst.C_Expr_EVar (dtb__161, dtb__162) -> ((((v_sameFwdVar pa) dtb__159) pb) dtb__161)
  | _ -> false
)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))))
# 317 "Vunac/Elab/Termination/Measure.vuna"
and v_sameFwdArgs = (fun (fuel : int) (pa : string Core.t_List) (xs : Frontend_dAst.t_Expr Core.t_List) (pb : string Core.t_List) (ys : Frontend_dAst.t_Expr Core.t_List) -> (if (fuel <= 0) then false else (match xs with
  | Core.C_List_Nil -> (match ys with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | Core.C_List__x58__x58_ (dtb__163, dtb__164) -> (match ys with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__165, dtb__166) -> (if (((((v_sameFwdArg (fuel - 1)) pa) dtb__163) pb) dtb__165) then (((((v_sameFwdArgs (fuel - 1)) pa) dtb__164) pb) dtb__166) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 393 "Vunac/Elab/Termination/Measure.vuna"
let rec v_lookupForwarder = (fun (mc0 : string) (mc1 : t_Forwarder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__167, dtb__168) -> (if ((dtb__167).f_Forwarder_fwdCallee = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__167)) else ((v_lookupForwarder mc0) dtb__168))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vunac/Elab/Termination/Measure.vuna"
let v_forwarderOfHit = (fun (fwds : t_Forwarder Core.t_List) (name : string) (params : string Core.t_List) (h : string) (cargs : Frontend_dAst.t_Expr Core.t_List) -> (match ((v_paramPositionOf h) params) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = dtb__169; f_Forwarder_fwdChain = ""; f_Forwarder_fwdArgs = cargs }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_lookupForwarder h) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (if ((B_dData_dList.v_length cargs) <= (dtb__170).f_Forwarder_fwdArity) then (B_dData_dMaybe.C_Maybe_Just ({ f_Forwarder_fwdCallee = name; f_Forwarder_fwdArity = (B_dData_dList.v_length params); f_Forwarder_fwdParams = params; f_Forwarder_fwdCbParam = (-1); f_Forwarder_fwdChain = h; f_Forwarder_fwdArgs = cargs })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vunac/Elab/Termination/Measure.vuna"
let v_forwarderOfCall = (fun (fwds : t_Forwarder Core.t_List) (name : string) (params : string Core.t_List) (h : string) (cargs : Frontend_dAst.t_Expr Core.t_List) -> (if (if (v_fwdTmplsOk cargs) then (v_notEmpty cargs) else false) then (if ((v_anyMentionsName name) cargs) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_forwarderOfHit fwds) name) params) h) cargs)) else B_dData_dMaybe.C_Maybe_Nothing))

# 256 "Vunac/Elab/Termination/Measure.vuna"
let v_forwarderOfClause = (fun (mc0 : t_Forwarder Core.t_List) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (let params = (v_pvarParamsOf dtb__171) in (if (if ((B_dData_dList.v_length params) = (B_dData_dList.v_length dtb__171)) then (v_notEmpty params) else false) then (let nd_uscrut8 = (v_spineOf dtb__172) in (match nd_uscrut8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__173; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__174 } -> (match dtb__173 with
  | Frontend_dAst.C_Expr_EVar (dtb__175, dtb__176) -> (((((v_forwarderOfCall mc0) mc1) params) dtb__175) dtb__174)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_takeArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__177, ((v_takeArgs (mc0 - 1)) dtb__178))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vunac/Elab/Termination/Measure.vuna"
let rec v_dropArgs = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__179, dtb__180)) else ((v_dropArgs (mc0 - 1)) dtb__180))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vunac/Elab/Termination/Measure.vuna"
let rec v_sumF = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> (dtb__181 + (v_sumF dtb__182))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vunac/Elab/Termination/Measure.vuna"
let rec v_templWeight = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EField (dtb__183, dtb__184, dtb__185) -> (1 + (v_templWeight dtb__183))
  | Frontend_dAst.C_Expr_EApp (dtb__186, dtb__187, dtb__188) -> ((1 + (v_templWeight dtb__186)) + (v_sumF ((B_dData_dList.v_map v_templWeight) dtb__187)))
  | _ -> 1
))

# 337 "Vunac/Elab/Termination/Measure.vuna"
let v_templsWeight = (fun (xs : Frontend_dAst.t_Expr Core.t_List) -> (v_sumF ((B_dData_dList.v_map v_templWeight) xs)))

# 340 "Vunac/Elab/Termination/Measure.vuna"
let v_sameForwarder = (fun (a : t_Forwarder) (b : t_Forwarder) -> (if (if (if ((a).f_Forwarder_fwdArity = (b).f_Forwarder_fwdArity) then ((a).f_Forwarder_fwdCbParam = (b).f_Forwarder_fwdCbParam) else false) then ((a).f_Forwarder_fwdChain = (b).f_Forwarder_fwdChain) else false) then (((((v_sameFwdArgs ((2 + (v_templsWeight (a).f_Forwarder_fwdArgs)) + (v_templsWeight (b).f_Forwarder_fwdArgs))) (a).f_Forwarder_fwdParams) (a).f_Forwarder_fwdArgs) (b).f_Forwarder_fwdParams) (b).f_Forwarder_fwdArgs) else false))

# 355 "Vunac/Elab/Termination/Measure.vuna"
let rec v_matchForwarders = (fun (mc0 : t_Forwarder Core.t_List) (mc1 : t_Forwarder) (mc2 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__189, dtb__190) -> (match (((v_forwarderOfClause mc0) (mc1).f_Forwarder_fwdCallee) dtb__189) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (if ((v_sameForwarder mc1) dtb__191) then (((v_matchForwarders mc0) mc1) dtb__190) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vunac/Elab/Termination/Measure.vuna"
let v_forwarderOfGroup = (fun (mc0 : t_Forwarder Core.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> (match dtb__193 with
  | Core.C_List__x58__x58_ (dtb__194, dtb__195) -> (match (((v_forwarderOfClause mc0) dtb__192) dtb__194) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> (if (((v_matchForwarders mc0) dtb__196) dtb__195) then (B_dData_dMaybe.C_Maybe_Just (dtb__196)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vunac/Elab/Termination/Measure.vuna"
let rec v_forwardersScan = (fun (mc0 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_Forwarder Core.t_List) (mc2 : t_Forwarder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__197, dtb__198) -> (match ((v_forwarderOfGroup mc1) dtb__197) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (((v_forwardersScan dtb__198) mc1) (Core.C_List__x58__x58_ (dtb__199, mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_forwardersScan dtb__198) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vunac/Elab/Termination/Measure.vuna"
let rec v_forwardersFix = (fun (defs : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (fwds : t_Forwarder Core.t_List) -> (if (fuel <= 0) then fwds else (let fwds2 = (((v_forwardersScan defs) fwds) Core.C_List_Nil) in (if ((B_dData_dList.v_length fwds2) = (B_dData_dList.v_length fwds)) then fwds2 else (((v_forwardersFix defs) (fuel - 1)) fwds2)))))

# 387 "Vunac/Elab/Termination/Measure.vuna"
let v_forwardersOf = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (let defs = (v_groupDefs decls) in (((v_forwardersFix defs) (B_dData_dList.v_length defs)) Core.C_List_Nil)))

# 584 "Vunac/Elab/Termination/Measure.vuna"
let rec v_declFuel = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__200, dtb__201, dtb__202, dtb__203) -> (64 + (v_sumF ((B_dData_dList.v_map v_declFuel) dtb__202)))
  | Frontend_dAst.C_Decl_DFun (dtb__204, dtb__205, dtb__206, dtb__207) -> ((Frontend_dAstWeight.v_exprBudget 64) dtb__206)
  | _ -> 0
))

# 617 "Vunac/Elab/Termination/Measure.vuna"
let rec v_clausesOfDef = (fun (mc0 : string) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__208, dtb__209) -> (match dtb__208 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> (if (dtb__210 = mc0) then dtb__211 else ((v_clausesOfDef mc0) dtb__209))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vunac/Elab/Termination/Measure.vuna"
let v_clausesOfDefTbl = (fun (name : string) (tbl : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> dtb__212
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vunac/Elab/Termination/Measure.vuna"
let rec v_defArity = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__213, dtb__214) -> ((v_maxInt (B_dData_dList.v_length (B_dData_dTuple_dOps.v_firstOf dtb__213))) (v_defArity dtb__214))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 632 "Vunac/Elab/Termination/Measure.vuna"
let rec v_maxArityOf = (fun (mc0 : string Core.t_List) (mc1 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__215, dtb__216) -> ((v_maxInt (v_defArity ((v_clausesOfDefTbl dtb__215) mc1))) ((v_maxArityOf dtb__216) mc1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vunac/Elab/Termination/Measure.vuna"
let v_ctorNameOf = (fun (mc0 : Frontend_dAst.t_Ctor) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__217; Frontend_dAst.f_Ctor_ctorType = dtb__218; Frontend_dAst.f_Ctor_ctorArity = dtb__219; Frontend_dAst.f_Ctor_ctorRef = dtb__220 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 637 "Vunac/Elab/Termination/Measure.vuna"
let rec v_ctorNamesOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__221, dtb__222) -> (match dtb__221 with
  | Frontend_dAst.C_Decl_DData (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> ((B_dData_dList.v_append ((B_dData_dList.v_map v_ctorNameOf) dtb__226)) (v_ctorNamesOf dtb__222))
  | Frontend_dAst.C_Decl_DRecord (dtb__233, dtb__234, dtb__235, dtb__236, dtb__237, dtb__238, dtb__239) -> (Core.C_List__x58__x58_ (dtb__233, (v_ctorNamesOf dtb__222)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__240, dtb__241, dtb__242) -> (v_ctorNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DSig (dtb__243, dtb__244, dtb__245, dtb__246) -> (v_ctorNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DFun (dtb__247, dtb__248, dtb__249, dtb__250) -> (v_ctorNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DClass (dtb__251, dtb__252, dtb__253, dtb__254, dtb__255) -> (v_ctorNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DInstance (dtb__256, dtb__257, dtb__258, dtb__259) -> (v_ctorNamesOf dtb__222)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vunac/Elab/Termination/Measure.vuna"
let rec v_patSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : int) (mc2 : int Core.t_List) (mc3 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__260, dtb__261, dtb__262) -> (((((v_fieldsSizeStrict dtb__261) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PCon (dtb__263, dtb__264, dtb__265) -> (((((v_patsSizeStrict dtb__264) mc1) mc2) 0) mc3)
  | Frontend_dAst.C_Pat_PWild (dtb__266) -> mc3
  | Frontend_dAst.C_Pat_PVar (dtb__267, dtb__268) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__267; B_dData_dTuple.f_Tuple4_t4_u1 = mc1; B_dData_dTuple.f_Tuple4_t4_u2 = (B_dData_dList.v_length mc2); B_dData_dTuple.f_Tuple4_t4_u3 = mc2 }, mc3))
  | Frontend_dAst.C_Pat_PAs (dtb__269, dtb__270, dtb__271) -> ((((v_patSizeStrict dtb__270) mc1) mc2) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__269; B_dData_dTuple.f_Tuple4_t4_u1 = mc1; B_dData_dTuple.f_Tuple4_t4_u2 = (B_dData_dList.v_length mc2); B_dData_dTuple.f_Tuple4_t4_u3 = mc2 }, mc3)))
  | _ -> mc3
))
# 662 "Vunac/Elab/Termination/Measure.vuna"
and v_patsSizeStrict = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) (mc1 : int) (mc2 : int Core.t_List) (mc3 : int) (mc4 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__272, dtb__273) -> (((((v_patsSizeStrict dtb__273) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__272) mc1) ((B_dData_dList.v_append mc2) (Core.C_List__x58__x58_ (mc3, Core.C_List_Nil)))) mc4))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 667 "Vunac/Elab/Termination/Measure.vuna"
and v_fieldsSizeStrict = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : int Core.t_List) (mc3 : int) (mc4 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__274, dtb__275) -> (match dtb__274 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__276; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__277 } -> (((((v_fieldsSizeStrict dtb__275) mc1) mc2) (mc3 + 1)) ((((v_patSizeStrict dtb__277) mc1) ((B_dData_dList.v_append mc2) (Core.C_List__x58__x58_ (mc3, Core.C_List_Nil)))) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vunac/Elab/Termination/Measure.vuna"
let rec v_strSizeEntriesGo = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__278, dtb__279) -> ((B_dData_dList.v_append ((((v_patSizeStrict dtb__278) mc1) Core.C_List_Nil) Core.C_List_Nil)) ((v_strSizeEntriesGo dtb__279) (mc1 + 1)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vunac/Elab/Termination/Measure.vuna"
let v_strSizeEntries = (fun (pats : Frontend_dAst.t_Pat Core.t_List) -> ((v_strSizeEntriesGo pats) 0))

# 729 "Vunac/Elab/Termination/Measure.vuna"
let rec v_sizeOfVarStrict = (fun (mc0 : string) (mc1 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__280, dtb__281) -> (match dtb__280 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__282; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__283; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__284; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__285 } -> (if (dtb__282 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__283; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__284; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__285 })) else ((v_sizeOfVarStrict mc0) dtb__281))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 755 "Vunac/Elab/Termination/Measure.vuna"
let v_cmpOpOf = (fun (mc0 : string) -> (if (mc0 = "bi_le_int") then "le" else (if (mc0 = "bi_ge_int") then "ge" else (if (mc0 = "bi_lt_int") then "lt" else (if (mc0 = "bi_gt_int") then "gt" else mc0)))))

# 763 "Vunac/Elab/Termination/Measure.vuna"
let v_opBaseName = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 772 "Vunac/Elab/Termination/Measure.vuna"
let rec v_lastTwoGo = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__286, dtb__287) -> (((v_lastTwoGo mc1) dtb__286) dtb__287)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vunac/Elab/Termination/Measure.vuna"
let v_lastTwo = (fun (mc0 : Frontend_dAst.t_Expr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__288, dtb__289) -> (match dtb__289 with
  | Core.C_List__x58__x58_ (dtb__290, dtb__291) -> (B_dData_dMaybe.C_Maybe_Just ((((v_lastTwoGo dtb__288) dtb__290) dtb__291)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 809 "Vunac/Elab/Termination/Measure.vuna"
let v_isNatCoerceName = (fun (name : string) -> (let b = (v_opBaseName name) in (if (if (b = "natToInt") then true else (b = "natFromInt")) then true else (b = "toInt"))))

# 803 "Vunac/Elab/Termination/Measure.vuna"
let rec v_varOfExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__292, dtb__293, dtb__294) -> (match dtb__292 with
  | Frontend_dAst.C_Expr_EVar (dtb__295, dtb__296) -> (match dtb__293 with
  | Core.C_List__x58__x58_ (dtb__297, dtb__298) -> (match dtb__298 with
  | Core.C_List_Nil -> (if (v_isNatCoerceName dtb__295) then (v_varOfExpr dtb__297) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__299, dtb__300) -> (B_dData_dMaybe.C_Maybe_Just (dtb__299))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 776 "Vunac/Elab/Termination/Measure.vuna"
let v_guardLE = (fun (args : Frontend_dAst.t_Expr Core.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__301) -> (match dtb__301 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__302; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__303 } -> (match dtb__303 with
  | Frontend_dAst.C_Expr_EInt (dtb__304, dtb__305) -> (if (dtb__304 = 0) then (v_varOfExpr dtb__302) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 785 "Vunac/Elab/Termination/Measure.vuna"
let v_guardGE = (fun (args : Frontend_dAst.t_Expr Core.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (match dtb__306 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__307; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__308 } -> (match dtb__307 with
  | Frontend_dAst.C_Expr_EInt (dtb__309, dtb__310) -> (if (dtb__309 = 0) then (v_varOfExpr dtb__308) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 794 "Vunac/Elab/Termination/Measure.vuna"
let v_guardLT = (fun (args : Frontend_dAst.t_Expr Core.t_List) -> (let nd_uscrut1 = (v_lastTwo args) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (match dtb__311 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__312; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__313 } -> (match dtb__313 with
  | Frontend_dAst.C_Expr_EInt (dtb__314, dtb__315) -> (if (dtb__314 = 1) then (v_varOfExpr dtb__312) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 737 "Vunac/Elab/Termination/Measure.vuna"
let v_guardPosVar = (fun (e : Frontend_dAst.t_Expr) -> (let nd_uscrut1 = e in (match nd_uscrut1 with
  | Frontend_dAst.C_Expr_EApp (dtb__316, dtb__317, dtb__318) -> (match dtb__316 with
  | Frontend_dAst.C_Expr_EVar (dtb__319, dtb__320) -> (if ((v_cmpOpOf (v_opBaseName dtb__319)) = "le") then (v_guardLE dtb__317) else (if ((v_cmpOpOf (v_opBaseName dtb__319)) = "ge") then (v_guardGE dtb__317) else (if ((v_cmpOpOf (v_opBaseName dtb__319)) = "lt") then (v_guardLT dtb__317) else (if ((v_cmpOpOf (v_opBaseName dtb__319)) = "<=") then (v_guardLE dtb__317) else (if ((v_cmpOpOf (v_opBaseName dtb__319)) = ">=") then (v_guardGE dtb__317) else (if ((v_cmpOpOf (v_opBaseName dtb__319)) = "<") then (v_guardLT dtb__317) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 817 "Vunac/Elab/Termination/Measure.vuna"
let v_guardUnion = (fun (a : string Core.t_List) (b : string Core.t_List) -> (v_dedup ((B_dData_dList.v_append a) b)))

# 820 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_guardInter = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__321, dtb__322) -> (if ((B_dData_dList.v_memName dtb__321) mc1) then (Core.C_List__x58__x58_ (dtb__321, ((v_guardInter dtb__322) mc1))) else ((v_guardInter dtb__322) mc1))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 825 "Vunac/Elab/Termination/Measure.vuna"
let v_guardThenPosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr Core.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__323) -> (match dtb__323 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__324; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__325 } -> (match dtb__325 with
  | Frontend_dAst.C_Expr_EInt (dtb__326, dtb__327) -> (if (if (op = "gt") then true else (op = ">")) then (if (dtb__326 >= 0) then (v_varOfExpr dtb__324) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__326 >= 1) then (v_varOfExpr dtb__324) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__324 with
  | Frontend_dAst.C_Expr_EInt (dtb__328, dtb__329) -> (if (if (op = "lt") then true else (op = "<")) then (if (dtb__328 >= 0) then (v_varOfExpr dtb__325) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "le") then true else (op = "<=")) then (if (dtb__328 >= 1) then (v_varOfExpr dtb__325) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 851 "Vunac/Elab/Termination/Measure.vuna"
let v_guardElsePosAtom = (fun (op : string) (args : Frontend_dAst.t_Expr Core.t_List) -> (let nd_uscrut2 = (v_lastTwo args) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (match dtb__330 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__331; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__332 } -> (match dtb__332 with
  | Frontend_dAst.C_Expr_EInt (dtb__333, dtb__334) -> (if (if (op = "le") then true else (op = "<=")) then (if (dtb__333 >= 0) then (v_varOfExpr dtb__331) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "lt") then true else (op = "<")) then (if (dtb__333 >= 1) then (v_varOfExpr dtb__331) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> (match dtb__331 with
  | Frontend_dAst.C_Expr_EInt (dtb__335, dtb__336) -> (if (if (op = "ge") then true else (op = ">=")) then (if (dtb__335 >= 0) then (v_varOfExpr dtb__332) else B_dData_dMaybe.C_Maybe_Nothing) else (if (if (op = "gt") then true else (op = ">")) then (if (dtb__335 >= 1) then (v_varOfExpr dtb__332) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 921 "Vunac/Elab/Termination/Measure.vuna"
let v_isTrueLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__337, dtb__338) -> (dtb__337 <> 0)
  | _ -> false
))

# 901 "Vunac/Elab/Termination/Measure.vuna"
let rec v_guardElsePosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__339, dtb__340, dtb__341) -> (match dtb__339 with
  | Frontend_dAst.C_Expr_EVar (dtb__342, dtb__343) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__342)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__340 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__344, dtb__345) -> (match dtb__345 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (match dtb__347 with
  | Core.C_List_Nil -> ((v_guardInter (v_guardElsePosVars dtb__344)) (v_guardElsePosVars dtb__346))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__340 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> (match dtb__349 with
  | Core.C_List__x58__x58_ (dtb__350, dtb__351) -> (match dtb__351 with
  | Core.C_List_Nil -> ((v_guardUnion (v_guardElsePosVars dtb__348)) (v_guardElsePosVars dtb__350))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)) else (match ((v_guardElsePosAtom opn) dtb__340) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (Core.C_List__x58__x58_ (dtb__352, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> Core.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__353, dtb__354, dtb__355, dtb__356) -> (if (v_isTrueLit dtb__354) then ((v_guardUnion (v_guardElsePosVars dtb__353)) (v_guardElsePosVars dtb__355)) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
))

# 925 "Vunac/Elab/Termination/Measure.vuna"
let v_isFalseLit = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EInt (dtb__357, dtb__358) -> (dtb__357 = 0)
  | _ -> false
))

# 878 "Vunac/Elab/Termination/Measure.vuna"
let rec v_guardThenPosVars = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__359, dtb__360, dtb__361) -> (match dtb__359 with
  | Frontend_dAst.C_Expr_EVar (dtb__362, dtb__363) -> (let opn = (v_cmpOpOf (v_opBaseName dtb__362)) in (if (opn = "&&") then (let nd_uscrut7 = dtb__360 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__364, dtb__365) -> (match dtb__365 with
  | Core.C_List__x58__x58_ (dtb__366, dtb__367) -> (match dtb__367 with
  | Core.C_List_Nil -> ((v_guardUnion (v_guardThenPosVars dtb__364)) (v_guardThenPosVars dtb__366))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)) else (if (opn = "||") then (let nd_uscrut7 = dtb__360 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__368, dtb__369) -> (match dtb__369 with
  | Core.C_List__x58__x58_ (dtb__370, dtb__371) -> (match dtb__371 with
  | Core.C_List_Nil -> ((v_guardInter (v_guardThenPosVars dtb__368)) (v_guardThenPosVars dtb__370))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)) else (match ((v_guardThenPosAtom opn) dtb__360) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (Core.C_List__x58__x58_ (dtb__372, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> Core.C_List_Nil
)
  | Frontend_dAst.C_Expr_EIf (dtb__373, dtb__374, dtb__375, dtb__376) -> (if (v_isFalseLit dtb__375) then ((v_guardUnion (v_guardThenPosVars dtb__373)) (v_guardThenPosVars dtb__374)) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
))

# 964 "Vunac/Elab/Termination/Measure.vuna"
let rec v_pathInPats = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat Core.t_List) (mc2 : int Core.t_List) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__377, dtb__378) -> (match (((v_pathInPat mc0) dtb__377) ((B_dData_dList.v_append mc2) (Core.C_List__x58__x58_ (mc3, Core.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (B_dData_dMaybe.C_Maybe_Just (dtb__379))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInPats mc0) dtb__378) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 971 "Vunac/Elab/Termination/Measure.vuna"
and v_pathInFields = (fun (mc0 : string) (mc1 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int Core.t_List) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__380, dtb__381) -> (match dtb__380 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__382; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__383 } -> (match (((v_pathInPat mc0) dtb__383) ((B_dData_dList.v_append mc2) (Core.C_List__x58__x58_ (mc3, Core.C_List_Nil)))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (B_dData_dMaybe.C_Maybe_Just (dtb__384))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_pathInFields mc0) dtb__381) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 978 "Vunac/Elab/Termination/Measure.vuna"
and v_pathInPat = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : int Core.t_List) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__385, dtb__386, dtb__387) -> ((((v_pathInFields mc0) dtb__386) mc2) 0)
  | Frontend_dAst.C_Pat_PCon (dtb__388, dtb__389, dtb__390) -> ((((v_pathInPats mc0) dtb__389) mc2) 0)
  | Frontend_dAst.C_Pat_PWild (dtb__391) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Pat_PVar (dtb__392, dtb__393) -> (if (dtb__392 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 985 "Vunac/Elab/Termination/Measure.vuna"
let v_projectionOfDef = (fun (d : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut1 = (B_dData_dTuple_dOps.v_secondOf d) in (match nd_uscrut1 with
  | Core.C_List__x58__x58_ (dtb__394, dtb__395) -> (match dtb__395 with
  | Core.C_List_Nil -> (let nd_uscrut6 = (B_dData_dTuple_dOps.v_firstOf dtb__394) in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__396, dtb__397) -> (match dtb__397 with
  | Core.C_List_Nil -> (match (B_dData_dTuple_dOps.v_secondOf dtb__394) with
  | Frontend_dAst.C_Expr_EVar (dtb__398, dtb__399) -> (match (((v_pathInPat dtb__398) dtb__396) Core.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (if (v_notEmpty dtb__400) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__400 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ECase (dtb__401, dtb__402, dtb__403) -> (let nd_uscrut14 = { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__396; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__401; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__402 } in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__404; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__405; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__406 } -> (match dtb__404 with
  | Frontend_dAst.C_Pat_PVar (dtb__407, dtb__408) -> (match dtb__405 with
  | Frontend_dAst.C_Expr_EVar (dtb__409, dtb__410) -> (match dtb__406 with
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (match dtb__412 with
  | Core.C_List_Nil -> (if (dtb__407 = dtb__409) then (match (dtb__411).Frontend_dAst.f_Alt_altBody with
  | Frontend_dAst.C_Expr_EVar (dtb__413, dtb__414) -> (match (((v_pathInPat dtb__413) (dtb__411).Frontend_dAst.f_Alt_altPat) Core.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__415) -> (if (v_notEmpty dtb__415) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__415 })) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Frontend_dAst.C_Expr_EInt (dtb__416, dtb__417) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EStr (dtb__418, dtb__419) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELam (dtb__420, dtb__421, dtb__422) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EApp (dtb__423, dtb__424, dtb__425) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EPi (dtb__426, dtb__427, dtb__428, dtb__429, dtb__430, dtb__431) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ELet (dtb__432, dtb__433, dtb__434, dtb__435) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EIf (dtb__436, dtb__437, dtb__438, dtb__439) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EField (dtb__440, dtb__441, dtb__442) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecord (dtb__443, dtb__444, dtb__445) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__446, dtb__447, dtb__448) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EDo (dtb__449, dtb__450) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EInterp (dtb__451, dtb__452) -> B_dData_dMaybe.C_Maybe_Nothing
  | Frontend_dAst.C_Expr_EFloat (dtb__453, dtb__454) -> B_dData_dMaybe.C_Maybe_Nothing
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

# 1028 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_projectionsOf = (fun (mc0 : (string, (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__455, dtb__456) -> (match (v_projectionOfDef dtb__455) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__457) -> (Core.C_List__x58__x58_ (dtb__457, (v_projectionsOf dtb__456)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_projectionsOf dtb__456)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldProjPrefix = "$field."

# 1043 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldEntryName = (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf p))

# 1046 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldEntryIndex = (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf p))

# 1049 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldNameOfField = (fun (f : Frontend_dAst.t_Field) -> (f).Frontend_dAst.f_Field_fieldName)

# 1052 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_numberedFieldNames = (fun (mc0 : Frontend_dAst.t_Field Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__458, dtb__459) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldNameOfField dtb__458); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, ((v_numberedFieldNames dtb__459) (mc1 + 1))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1056 "Vunac/Elab/Termination/Measure.vuna"
let rec v_recordFieldEntries = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__460, dtb__461) -> (let prev = (v_recordFieldEntries dtb__461) in (match dtb__460 with
  | Frontend_dAst.C_Decl_DRecord (dtb__462, dtb__463, dtb__464, dtb__465, dtb__466, dtb__467, dtb__468) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((v_numberedFieldNames dtb__464) 0)) (B_dData_dTuple_dOps.v_firstOf prev)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf prev) }
  | _ -> prev
))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 1066 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldIndexOfEntries = (fun (name : string) (entries : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let nd_uscrut2 = (v_dedupInts ((B_dData_dList.v_map v_fieldEntryIndex) ((B_dData_dList.v_filter (fun (p : (string, int) B_dData_dTuple.t_Tuple2) -> ((v_fieldEntryName p) = name))) entries))) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__469, dtb__470) -> (match dtb__470 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__469))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1080 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fieldProjectionsGo = (fun (mc0 : string Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__471, dtb__472) -> (if ((B_dData_dList.v_memName dtb__471) mc2) then (((v_fieldProjectionsGo dtb__472) mc1) mc2) else (match ((v_fieldIndexOfEntries dtb__471) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__473) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldProjPrefix ^ dtb__471); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (dtb__473, Core.C_List_Nil)) }, (((v_fieldProjectionsGo dtb__472) mc1) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_fieldProjectionsGo dtb__472) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1072 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldProjectionsOf = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (let collected = (v_recordFieldEntries decls) in (let entries = (B_dData_dTuple_dOps.v_firstOf collected) in (let poisoned = (B_dData_dTuple_dOps.v_secondOf collected) in (((v_fieldProjectionsGo (v_dedup ((B_dData_dList.v_map v_fieldEntryName) entries))) entries) poisoned)))))

# 1100 "Vunac/Elab/Termination/Measure.vuna"
let rec v_fieldProjPath = (fun (mc0 : string) (mc1 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__474, dtb__475) -> (match dtb__474 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__476; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__477 } -> (if (mc0 = dtb__476) then (B_dData_dMaybe.C_Maybe_Just (dtb__477)) else ((v_fieldProjPath mc0) dtb__475))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1091 "Vunac/Elab/Termination/Measure.vuna"
let v_fieldIndexOf = (fun (f : string) (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((v_fieldProjPath (v_fieldProjPrefix ^ f)) projs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (let nd_uscrut4 = dtb__478 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__479, dtb__480) -> (match dtb__480 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__479))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 680 "Vunac/Elab/Termination/Measure.vuna"
let rec v_sizeOfExpr = (fun (mc0 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__481, dtb__482, dtb__483) -> (let nd_uscrut6 = (((v_sizeOfExpr mc0) mc1) dtb__481) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__484) -> (match dtb__484 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__485; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__487 } -> (match ((v_fieldIndexOf dtb__482) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__488) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__485; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb__486 + 1); B_dData_dTuple.f_Tuple3_t3_u2 = ((B_dData_dList.v_append dtb__487) (Core.C_List__x58__x58_ (dtb__488, Core.C_List_Nil))) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__489, dtb__490) -> ((v_sizeOfVarStrict dtb__489) mc1)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 691 "Vunac/Elab/Termination/Measure.vuna"
let rec v_extendSizesStrict = (fun (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (scrut : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (match (((v_sizeOfExpr projs) sizes) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__491) -> (match dtb__491 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__492; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__493; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__494 } -> (match pat with
  | Frontend_dAst.C_Pat_PVar (dtb__495, dtb__496) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__495; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__492; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__493; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__494 }, sizes))
  | Frontend_dAst.C_Pat_PAs (dtb__497, dtb__498, dtb__499) -> ((((v_extendSizesStrict projs) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = dtb__497; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__492; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__493; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__494 }, sizes))) scrut) dtb__498)
  | Frontend_dAst.C_Pat_PCon (dtb__500, dtb__501, dtb__502) -> ((B_dData_dList.v_append sizes) (((((v_patsSizeStrict dtb__501) dtb__492) dtb__494) 0) Core.C_List_Nil))
  | Frontend_dAst.C_Pat_PRecord (dtb__503, dtb__504, dtb__505) -> ((B_dData_dList.v_append sizes) (((((v_fieldsSizeStrict dtb__504) dtb__492) dtb__494) 0) Core.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__506) -> sizes
  | Frontend_dAst.C_Pat_PInt (dtb__507, dtb__508) -> sizes
  | Frontend_dAst.C_Pat_PStr (dtb__509, dtb__510) -> sizes
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> sizes
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vunac/Elab/Termination/Measure.vuna"
let rec v_extendLocalClauses = (fun (mc0 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc2 : Frontend_dAst.t_LocalClause Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__511, dtb__512) -> (((v_extendLocalClauses mc0) ((((v_extendSizesStrict mc0) mc1) (dtb__511).Frontend_dAst.f_LocalClause_lcBody) (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))))) dtb__512)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vunac/Elab/Termination/Measure.vuna"
let v_extendBindingSizes = (fun (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (b : Frontend_dAst.t_Binding) -> (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__513) -> ((((v_extendSizesStrict projs) sizes) dtb__513) (b).Frontend_dAst.f_Binding_bindPat)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__514) -> (((v_extendLocalClauses projs) sizes) dtb__514)
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vunac/Elab/Termination/Measure.vuna"
let rec v_extendByBinds = (fun (mc0 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Frontend_dAst.t_Binding Core.t_List) (mc2 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__515, dtb__516) -> (((v_extendByBinds mc0) dtb__516) (((v_extendBindingSizes mc0) mc2) dtb__515))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1104 "Vunac/Elab/Termination/Measure.vuna"
let rec v_projHas = (fun (mc0 : string) (mc1 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__517, dtb__518) -> (match dtb__517 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__520 } -> (if (mc0 = dtb__519) then true else ((v_projHas mc0) dtb__518))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1113 "Vunac/Elab/Termination/Measure.vuna"
let rec v_sameCtorGo = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr Core.t_List) (mc2 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__521, dtb__522) -> (match dtb__521 with
  | Frontend_dAst.C_Expr_EVar (dtb__523, dtb__524) -> (match ((v_sizeOfVarStrict dtb__523) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__525) -> (match dtb__525 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__526; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__527; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__528 } -> (((((((v_sameCtorField dtb__526) dtb__527) dtb__528) mc0) dtb__522) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | Core.C_List_Nil -> (mc3 > 0)
  | _ -> failwith "DT: impossible branch"
))
# 1125 "Vunac/Elab/Termination/Measure.vuna"
and v_sameCtorField = (fun (base : int) (depth : int) (path : int Core.t_List) (p : int) (rest : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (k : int) -> (if (base = p) then (if (depth = 1) then (match path with
  | Core.C_List__x58__x58_ (dtb__529, dtb__530) -> (match dtb__530 with
  | Core.C_List_Nil -> (if (dtb__529 = k) then ((((v_sameCtorGo p) rest) sizes) (k + 1)) else false)
  | _ -> false
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false) else false))

# 1110 "Vunac/Elab/Termination/Measure.vuna"
let v_sameCtorApp = (fun (p : int) (args : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> ((((v_sameCtorGo p) args) sizes) 0))

# 1140 "Vunac/Elab/Termination/Measure.vuna"
let rec v_findWrapField = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr Core.t_List) (mc2 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__531, dtb__532) -> (match dtb__531 with
  | Frontend_dAst.C_Expr_EVar (dtb__533, dtb__534) -> (match ((v_sizeOfVarStrict dtb__533) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (match dtb__535 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__536; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__537; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__538 } -> (if (dtb__536 = mc0) then ((((((v_wrapCheck mc0) dtb__532) mc2) mc3) dtb__537) dtb__538) else ((((v_findWrapField mc0) dtb__532) mc2) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_findWrapField mc0) dtb__532) mc2) (mc3 + 1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_findWrapField mc0) dtb__532) mc2) (mc3 + 1))
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1158 "Vunac/Elab/Termination/Measure.vuna"
and v_wrapCheck = (fun (p : int) (rest : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (k : int) (depth : int) (path : int Core.t_List) -> (if (depth > 0) then (match path with
  | Core.C_List__x58__x58_ (dtb__539, dtb__540) -> (if (dtb__539 = k) then (if (v_notEmpty dtb__540) then (B_dData_dMaybe.C_Maybe_Just ((k + 2))) else ((((v_findWrapField p) rest) sizes) (k + 1))) else ((((v_findWrapField p) rest) sizes) (k + 1)))
  | Core.C_List_Nil -> ((((v_findWrapField p) rest) sizes) (k + 1))
  | _ -> failwith "DT: impossible branch"
) else ((((v_findWrapField p) rest) sizes) (k + 1))))

# 1171 "Vunac/Elab/Termination/Measure.vuna"
let v_posVarIn = (fun (x : string) (p : int) (caller : string) (facts : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (region : string Core.t_List) -> (if ((B_dData_dList.v_memName x) region) then true else (((v_posHasTbl caller) p) facts)))

# 1182 "Vunac/Elab/Termination/Measure.vuna"
let v_isSubOpName = (fun (op : string) -> (if (if (if (op = "-") then true else (op = Base_dIntrinsics.v_numSubName)) then true else (op = Base_dIntrinsics.v_numMinusName)) then true else ((v_opBaseName op) = "natSub")))

# 1186 "Vunac/Elab/Termination/Measure.vuna"
let v_isAddOpName = (fun (op : string) -> (if (if (op = "+") then true else (op = Base_dIntrinsics.v_numAddName)) then true else (op = Base_dIntrinsics.v_numPlusName)))

# 1199 "Vunac/Elab/Termination/Measure.vuna"
let rec v_natLitOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__541, dtb__542, dtb__543) -> (match dtb__541 with
  | Frontend_dAst.C_Expr_EVar (dtb__544, dtb__545) -> (match dtb__542 with
  | Core.C_List__x58__x58_ (dtb__546, dtb__547) -> (match dtb__547 with
  | Core.C_List_Nil -> (let b = (v_opBaseName dtb__544) in (if (if (b = "S") then true else (b = "Succ")) then (match (v_natLitOf dtb__546) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__548 + 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__549, dtb__550) -> (let b = (v_opBaseName dtb__549) in (if (if (b = "Z") then true else (b = "Zero")) then (B_dData_dMaybe.C_Maybe_Just (0)) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dAst.C_Expr_EInt (dtb__551, dtb__552) -> (if (dtb__551 >= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__551)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1216 "Vunac/Elab/Termination/Measure.vuna"
let v_arithMinusBase = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : int) (mc3 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc4 : string) (mc5 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc6 : string Core.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__553, dtb__554) -> (match ((v_sizeOfVarStrict dtb__553) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__555) -> (match dtb__555 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__556; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__557; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__558 } -> (if (dtb__556 = mc0) then (if (dtb__557 = 0) then (if (((((v_posVarIn dtb__553) mc0) mc4) mc5) mc6) then (B_dData_dMaybe.C_Maybe_Just (4)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1189 "Vunac/Elab/Termination/Measure.vuna"
let v_arithMinus = (fun (p : int) (args : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (caller : string) (facts : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (region : string Core.t_List) -> (let nd_uscrut6 = (v_lastTwo args) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (match dtb__559 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__560; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__561 } -> (match (v_natLitOf dtb__561) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__562) -> (if (dtb__562 > 0) then (((((((v_arithMinusBase p) dtb__560) dtb__562) sizes) caller) facts) region) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1174 "Vunac/Elab/Termination/Measure.vuna"
let v_arithRel = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc3 : string) (mc4 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : string Core.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__563, dtb__564, dtb__565) -> (match dtb__563 with
  | Frontend_dAst.C_Expr_EVar (dtb__566, dtb__567) -> (if (v_isSubOpName dtb__566) then ((((((v_arithMinus mc0) dtb__564) mc2) mc3) mc4) mc5) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1247 "Vunac/Elab/Termination/Measure.vuna"
let rec v_lastOf = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__568, dtb__569) -> (match dtb__569 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__568))
  | _ -> (v_lastOf dtb__569)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1233 "Vunac/Elab/Termination/Measure.vuna"
let v_projRel = (fun (p : int) (args : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) -> (match (v_lastOf args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (match dtb__570 with
  | Frontend_dAst.C_Expr_EVar (dtb__571, dtb__572) -> (match ((v_sizeOfVarStrict dtb__571) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__573) -> (match dtb__573 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__574; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__575; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__576 } -> (if (dtb__574 = p) then (B_dData_dMaybe.C_Maybe_Just (1)) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1330 "Vunac/Elab/Termination/Measure.vuna"
let v_groupHead = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__577, dtb__578) -> (if ((B_dData_dList.v_memName dtb__577) mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__577)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1334 "Vunac/Elab/Termination/Measure.vuna"
let rec v_nthExpr = (fun (mc0 : Frontend_dAst.t_Expr Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__579, dtb__580) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__579)) else ((v_nthExpr dtb__580) (mc1 - 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vunac/Elab/Termination/Measure.vuna"
let rec v_substFwd = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr Core.t_List) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EField (dtb__581, dtb__582, dtb__583) -> (Frontend_dAst.C_Expr_EField ((((v_substFwd mc0) mc1) dtb__581), dtb__582, dtb__583))
  | Frontend_dAst.C_Expr_EApp (dtb__584, dtb__585, dtb__586) -> (Frontend_dAst.C_Expr_EApp ((((v_substFwd mc0) mc1) dtb__584), ((B_dData_dList.v_map ((v_substFwd mc0) mc1)) dtb__585), dtb__586))
  | Frontend_dAst.C_Expr_EVar (dtb__587, dtb__588) -> (match ((v_paramPositionOf dtb__587) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__589) -> (match ((v_nthExpr mc1) dtb__589) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__590) -> dtb__590
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__587, dtb__588))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__587, dtb__588))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc2
))

# 419 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_fwFieldsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__591, dtb__592) -> (match dtb__591 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__593; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__594 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__593; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fwExprF (mc0 - 1)) mc1) dtb__594) }, (((v_fwFieldsF (mc0 - 1)) mc1) dtb__592)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 424 "Vunac/Elab/Termination/Measure.vuna"
and v_fwBindsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_Binding Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__595, dtb__596) -> (Core.C_List__x58__x58_ ((((v_fwBindingF (mc0 - 1)) mc1) dtb__595), (((v_fwBindsF (mc0 - 1)) mc1) dtb__596)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 428 "Vunac/Elab/Termination/Measure.vuna"
and v_fwBindingF = (fun (fuel : int) (fwds : t_Forwarder Core.t_List) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__598) -> (Frontend_dAst.C_BindingValue_BVal ((((v_fwExprF (fuel - 1)) fwds) dtb__598)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__599) -> (Frontend_dAst.C_BindingValue_BClauses ((((v_fwClausesF (fuel - 1)) fwds) dtb__599)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__597) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__597 with Frontend_dAst.f_BindingSig_sigCtx = (((v_fwExprsF (fuel - 1)) fwds) (dtb__597).Frontend_dAst.f_BindingSig_sigCtx); Frontend_dAst.f_BindingSig_sigType = (((v_fwExprF (fuel - 1)) fwds) (dtb__597).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 444 "Vunac/Elab/Termination/Measure.vuna"
and v_fwExprsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_Expr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__600, dtb__601) -> (Core.C_List__x58__x58_ ((((v_fwExprF (mc0 - 1)) mc1) dtb__600), (((v_fwExprsF (mc0 - 1)) mc1) dtb__601)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 448 "Vunac/Elab/Termination/Measure.vuna"
and v_fwAltsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_Alt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__602, dtb__603) -> (Core.C_List__x58__x58_ ({ dtb__602 with Frontend_dAst.f_Alt_altBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__602).Frontend_dAst.f_Alt_altBody) }, (((v_fwAltsF (mc0 - 1)) mc1) dtb__603)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 453 "Vunac/Elab/Termination/Measure.vuna"
and v_fwClausesF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_LocalClause Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__604, dtb__605) -> (Core.C_List__x58__x58_ ({ dtb__604 with Frontend_dAst.f_LocalClause_lcBody = (((v_fwExprF (mc0 - 1)) mc1) (dtb__604).Frontend_dAst.f_LocalClause_lcBody) }, (((v_fwClausesF (mc0 - 1)) mc1) dtb__605)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 458 "Vunac/Elab/Termination/Measure.vuna"
and v_fwStmtsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_DoStmt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__606, dtb__607) -> (match dtb__606 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__608, dtb__609, dtb__610) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__608, (((v_fwExprF (mc0 - 1)) mc1) dtb__609), dtb__610)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__607)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__611, dtb__612) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr ((((v_fwExprF (mc0 - 1)) mc1) dtb__611), dtb__612)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__607)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__613, dtb__614) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet ((((v_fwBindsF (mc0 - 1)) mc1) dtb__613), dtb__614)), (((v_fwStmtsF (mc0 - 1)) mc1) dtb__607)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 466 "Vunac/Elab/Termination/Measure.vuna"
and v_fwPartsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_InterpPart Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__615, dtb__616) -> (match dtb__615 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__617) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__617)), (((v_fwPartsF (mc0 - 1)) mc1) dtb__616)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__618) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole ((((v_fwExprF (mc0 - 1)) mc1) dtb__618))), (((v_fwPartsF (mc0 - 1)) mc1) dtb__616)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 473 "Vunac/Elab/Termination/Measure.vuna"
and v_fwArgsF = (fun (mc0 : int) (mc1 : t_Forwarder Core.t_List) (mc2 : Frontend_dAst.t_Expr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__619, dtb__620) -> (Core.C_List__x58__x58_ ((((v_fwExprF (mc0 - 1)) mc1) dtb__619), (((v_fwArgsF (mc0 - 1)) mc1) dtb__620)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 480 "Vunac/Elab/Termination/Measure.vuna"
and v_fwdReduce = (fun (fuel : int) (fwds : t_Forwarder Core.t_List) (headExpr : Frontend_dAst.t_Expr) (spine : Frontend_dAst.t_Expr Core.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (fuel <= 0) then (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp)) else (match headExpr with
  | Frontend_dAst.C_Expr_EVar (dtb__621, dtb__622) -> (match ((v_lookupForwarder dtb__621) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__623) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__623) spine) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__621, dtb__622)), spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__624, dtb__625, dtb__626) -> (let flat = (v_spineOf headExpr) in (let innerHead = (B_dData_dTuple_dOps.v_firstOf flat) in (match innerHead with
  | Frontend_dAst.C_Expr_EVar (dtb__627, dtb__628) -> (match ((v_lookupForwarder dtb__627) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__629) -> (((((v_fwdReduceTaken (fuel - 1)) fwds) dtb__629) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf flat)) spine)) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
)))
  | Frontend_dAst.C_Expr_EInt (dtb__630, dtb__631) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EStr (dtb__632, dtb__633) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ELam (dtb__634, dtb__635, dtb__636) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EPi (dtb__637, dtb__638, dtb__639, dtb__640, dtb__641, dtb__642) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ELet (dtb__643, dtb__644, dtb__645, dtb__646) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ECase (dtb__647, dtb__648, dtb__649) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EIf (dtb__650, dtb__651, dtb__652, dtb__653) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EField (dtb__654, dtb__655, dtb__656) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ERecord (dtb__657, dtb__658, dtb__659) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__660, dtb__661, dtb__662) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EDo (dtb__663, dtb__664) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EInterp (dtb__665, dtb__666) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | Frontend_dAst.C_Expr_EFloat (dtb__667, dtb__668) -> (Frontend_dAst.C_Expr_EApp (headExpr, spine, sp))
  | _ -> failwith "DT: impossible branch"
)))
# 515 "Vunac/Elab/Termination/Measure.vuna"
and v_fwdReduceTaken = (fun (fuel : int) (fwds : t_Forwarder Core.t_List) (f : t_Forwarder) (spine : Frontend_dAst.t_Expr Core.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if ((B_dData_dList.v_length spine) >= (f).f_Forwarder_fwdArity) then (let taken = ((v_takeArgs (f).f_Forwarder_fwdArity) spine) in (let rest = ((v_dropArgs (f).f_Forwarder_fwdArity) spine) in (let mapped = (((v_fwArgsF (fuel - 1)) fwds) ((B_dData_dList.v_map ((v_substFwd (f).f_Forwarder_fwdParams) taken)) (f).f_Forwarder_fwdArgs)) in (let whole = ((B_dData_dList.v_append mapped) rest) in (if ((f).f_Forwarder_fwdCbParam >= 0) then (match ((v_nthExpr taken) (f).f_Forwarder_fwdCbParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__669) -> (((((v_fwdReduce (fuel - 1)) fwds) dtb__669) whole) sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), whole, sp))
  | _ -> failwith "DT: impossible branch"
) else (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdChain, sp))) whole) sp)))))) else (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((f).f_Forwarder_fwdCallee, sp)), spine, sp))))
# 532 "Vunac/Elab/Termination/Measure.vuna"
and v_fwExprF = (fun (fuel : int) (fwds : t_Forwarder Core.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EApp (dtb__670, dtb__671, dtb__672) -> (let args2 = (((v_fwArgsF (fuel - 1)) fwds) dtb__671) in (match dtb__670 with
  | Frontend_dAst.C_Expr_EVar (dtb__673, dtb__674) -> (match ((v_lookupForwarder dtb__673) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__675) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__673, dtb__674))) args2) dtb__672)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__673, dtb__674)), args2, dtb__672))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__676, dtb__677, dtb__678) -> (let flat = (v_spineOf e) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Frontend_dAst.C_Expr_EVar (dtb__679, dtb__680) -> (match ((v_lookupForwarder dtb__679) fwds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__681) -> (((((v_fwdReduce (fuel - 1)) fwds) (Frontend_dAst.C_Expr_EVar (dtb__679, dtb__680))) (((v_fwArgsF (fuel - 1)) fwds) (B_dData_dTuple_dOps.v_secondOf flat))) dtb__672)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
))
  | Frontend_dAst.C_Expr_EInt (dtb__682, dtb__683) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EStr (dtb__684, dtb__685) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_ELam (dtb__686, dtb__687, dtb__688) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EPi (dtb__689, dtb__690, dtb__691, dtb__692, dtb__693, dtb__694) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_ELet (dtb__695, dtb__696, dtb__697, dtb__698) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_ECase (dtb__699, dtb__700, dtb__701) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EIf (dtb__702, dtb__703, dtb__704, dtb__705) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EField (dtb__706, dtb__707, dtb__708) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_ERecord (dtb__709, dtb__710, dtb__711) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__712, dtb__713, dtb__714) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EDo (dtb__715, dtb__716) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EInterp (dtb__717, dtb__718) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | Frontend_dAst.C_Expr_EFloat (dtb__719, dtb__720) -> (Frontend_dAst.C_Expr_EApp ((((v_fwExprF (fuel - 1)) fwds) dtb__670), args2, dtb__672))
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_ELam (dtb__721, dtb__722, dtb__723) -> (Frontend_dAst.C_Expr_ELam (dtb__721, (((v_fwExprF (fuel - 1)) fwds) dtb__722), dtb__723))
  | Frontend_dAst.C_Expr_ELet (dtb__724, dtb__725, dtb__726, dtb__727) -> (Frontend_dAst.C_Expr_ELet ((((v_fwBindsF (fuel - 1)) fwds) dtb__724), (((v_fwExprF (fuel - 1)) fwds) dtb__725), dtb__726, dtb__727))
  | Frontend_dAst.C_Expr_ECase (dtb__728, dtb__729, dtb__730) -> (Frontend_dAst.C_Expr_ECase ((((v_fwExprF (fuel - 1)) fwds) dtb__728), (((v_fwAltsF (fuel - 1)) fwds) dtb__729), dtb__730))
  | Frontend_dAst.C_Expr_EIf (dtb__731, dtb__732, dtb__733, dtb__734) -> (Frontend_dAst.C_Expr_EIf ((((v_fwExprF (fuel - 1)) fwds) dtb__731), (((v_fwExprF (fuel - 1)) fwds) dtb__732), (((v_fwExprF (fuel - 1)) fwds) dtb__733), dtb__734))
  | Frontend_dAst.C_Expr_EField (dtb__735, dtb__736, dtb__737) -> (Frontend_dAst.C_Expr_EField ((((v_fwExprF (fuel - 1)) fwds) dtb__735), dtb__736, dtb__737))
  | Frontend_dAst.C_Expr_ERecord (dtb__738, dtb__739, dtb__740) -> (Frontend_dAst.C_Expr_ERecord (dtb__738, (((v_fwFieldsF (fuel - 1)) fwds) dtb__739), dtb__740))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__741, dtb__742, dtb__743) -> (Frontend_dAst.C_Expr_ERecUpdate ((((v_fwExprF (fuel - 1)) fwds) dtb__741), (((v_fwFieldsF (fuel - 1)) fwds) dtb__742), dtb__743))
  | Frontend_dAst.C_Expr_EDo (dtb__744, dtb__745) -> (Frontend_dAst.C_Expr_EDo ((((v_fwStmtsF (fuel - 1)) fwds) dtb__744), dtb__745))
  | Frontend_dAst.C_Expr_EPi (dtb__746, dtb__747, dtb__748, dtb__749, dtb__750, dtb__751) -> (Frontend_dAst.C_Expr_EPi (dtb__746, dtb__747, dtb__748, (((v_fwExprF (fuel - 1)) fwds) dtb__749), (((v_fwExprF (fuel - 1)) fwds) dtb__750), dtb__751))
  | Frontend_dAst.C_Expr_EInterp (dtb__752, dtb__753) -> (Frontend_dAst.C_Expr_EInterp ((((v_fwPartsF (fuel - 1)) fwds) dtb__752), dtb__753))
  | Frontend_dAst.C_Expr_EVar (dtb__754, dtb__755) -> e
  | Frontend_dAst.C_Expr_EInt (dtb__756, dtb__757) -> e
  | Frontend_dAst.C_Expr_EStr (dtb__758, dtb__759) -> e
  | Frontend_dAst.C_Expr_EFloat (dtb__760, dtb__761) -> e
  | _ -> failwith "DT: impossible branch"
)))

# 596 "Vunac/Elab/Termination/Measure.vuna"
let rec v_fwDeclF = (fun (fuel : int) (fwds : t_Forwarder Core.t_List) (d : Frontend_dAst.t_Decl) -> (if (fuel <= 0) then d else (match d with
  | Frontend_dAst.C_Decl_DFun (dtb__762, dtb__763, dtb__764, dtb__765) -> (Frontend_dAst.C_Decl_DFun (dtb__762, dtb__763, (((v_fwExprF (fuel - 1)) fwds) dtb__764), dtb__765))
  | Frontend_dAst.C_Decl_DInstance (dtb__766, dtb__767, dtb__768, dtb__769) -> (Frontend_dAst.C_Decl_DInstance (dtb__766, dtb__767, ((B_dData_dList.v_map ((v_fwDeclF (fuel - 1)) fwds)) dtb__768), dtb__769))
  | Frontend_dAst.C_Decl_DData (dtb__770, dtb__771, dtb__772, dtb__773, dtb__774, dtb__775, dtb__776, dtb__777, dtb__778, dtb__779) -> d
  | Frontend_dAst.C_Decl_DAxiom (dtb__780, dtb__781, dtb__782) -> d
  | Frontend_dAst.C_Decl_DSig (dtb__783, dtb__784, dtb__785, dtb__786) -> d
  | Frontend_dAst.C_Decl_DRecord (dtb__787, dtb__788, dtb__789, dtb__790, dtb__791, dtb__792, dtb__793) -> d
  | Frontend_dAst.C_Decl_DClass (dtb__794, dtb__795, dtb__796, dtb__797, dtb__798) -> d
  | _ -> failwith "DT: impossible branch"
)))

# 593 "Vunac/Elab/Termination/Measure.vuna"
let v_fwDecl = (fun (fwds : t_Forwarder Core.t_List) (d : Frontend_dAst.t_Decl) -> (((v_fwDeclF (v_declFuel d)) fwds) d))

# 611 "Vunac/Elab/Termination/Measure.vuna"
let v_expandForwarders = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (match (v_forwardersOf decls) with
  | Core.C_List_Nil -> decls
  | dtb__799 -> ((B_dData_dList.v_map (v_fwDecl dtb__799)) decls)
))

# 930 "Vunac/Elab/Termination/Measure.vuna"
let v_argPositive = (fun (args : Frontend_dAst.t_Expr Core.t_List) (i : int) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (caller : string) (facts : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (region : string Core.t_List) -> (match ((v_nthExpr args) i) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__800) -> (match dtb__800 with
  | Frontend_dAst.C_Expr_EInt (dtb__801, dtb__802) -> (dtb__801 > 0)
  | Frontend_dAst.C_Expr_EVar (dtb__803, dtb__804) -> (if ((B_dData_dList.v_memName dtb__803) region) then true else (match ((v_sizeOfVarStrict dtb__803) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__805) -> (match dtb__805 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__806; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__807; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__808 } -> (if (dtb__807 = 0) then (((v_posHasTbl caller) dtb__806) facts) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EStr (dtb__809, dtb__810) -> false
  | Frontend_dAst.C_Expr_ELam (dtb__811, dtb__812, dtb__813) -> false
  | Frontend_dAst.C_Expr_EApp (dtb__814, dtb__815, dtb__816) -> false
  | Frontend_dAst.C_Expr_EPi (dtb__817, dtb__818, dtb__819, dtb__820, dtb__821, dtb__822) -> false
  | Frontend_dAst.C_Expr_ELet (dtb__823, dtb__824, dtb__825, dtb__826) -> false
  | Frontend_dAst.C_Expr_ECase (dtb__827, dtb__828, dtb__829) -> false
  | Frontend_dAst.C_Expr_EIf (dtb__830, dtb__831, dtb__832, dtb__833) -> false
  | Frontend_dAst.C_Expr_EField (dtb__834, dtb__835, dtb__836) -> false
  | Frontend_dAst.C_Expr_ERecord (dtb__837, dtb__838, dtb__839) -> false
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__840, dtb__841, dtb__842) -> false
  | Frontend_dAst.C_Expr_EDo (dtb__843, dtb__844) -> false
  | Frontend_dAst.C_Expr_EInterp (dtb__845, dtb__846) -> false
  | Frontend_dAst.C_Expr_EFloat (dtb__847, dtb__848) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1354 "Vunac/Elab/Termination/Measure.vuna"
let v_unaryHofSpec = { f_HofSpec_hofLambdaArity = 1; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 1 }

# 1357 "Vunac/Elab/Termination/Measure.vuna"
let v_foldLHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 1; f_HofSpec_hofListArg = 2 }

# 1360 "Vunac/Elab/Termination/Measure.vuna"
let v_foldRHofSpec = { f_HofSpec_hofLambdaArity = 2; f_HofSpec_hofElemParam = 0; f_HofSpec_hofListArg = 2 }

# 1369 "Vunac/Elab/Termination/Measure.vuna"
let v_hofSpecIn = (fun (m : string) (b : string) -> (if (m = "Base.Data.List") then (if (if (if (if (b = "map") then true else (b = "filter")) then true else (b = "concatMap")) then true else (b = "mapMaybe")) then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else (if (b = "foldl") then (B_dData_dMaybe.C_Maybe_Just (v_foldLHofSpec)) else (if (b = "foldr") then (B_dData_dMaybe.C_Maybe_Just (v_foldRHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing))) else (if (if (if (m = "Base.Data.Result") then true else (m = "Vunac.Base.Check")) then true else (m = "Vunac.Base.Check")) then (if (b = "traverse") then (B_dData_dMaybe.C_Maybe_Just (v_unaryHofSpec)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)))

# 1363 "Vunac/Elab/Termination/Measure.vuna"
let v_hofSpecOf = (fun (name : string) -> (match (Frontend_dName.v_splitGlobalKey name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__849) -> ((v_hofSpecIn (B_dData_dTuple_dOps.v_firstOf dtb__849)) (B_dData_dTuple_dOps.v_secondOf dtb__849))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1381 "Vunac/Elab/Termination/Measure.vuna"
let rec v_nthName = (fun (mc0 : string Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__850, dtb__851) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__850)) else ((v_nthName dtb__851) (mc1 - 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1386 "Vunac/Elab/Termination/Measure.vuna"
let rec v_peelLam = (fun (n : int) (e : Frontend_dAst.t_Expr) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = e })) else (match e with
  | Frontend_dAst.C_Expr_ELam (dtb__852, dtb__853, dtb__854) -> (if ((B_dData_dList.v_length dtb__852) > n) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((v_peelLam (n - (B_dData_dList.v_length dtb__852))) dtb__853) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__855) -> (match dtb__855 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__856; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__857 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__852)) dtb__856); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__857 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1403 "Vunac/Elab/Termination/Measure.vuna"
let v_hofLambdaCall = (fun (mc0 : t_HofSpec) (mc1 : Frontend_dAst.t_Expr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__858, dtb__859) -> (let nd_uscrut5 = ((v_peelLam (mc0).f_HofSpec_hofLambdaArity) dtb__858) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__860) -> (match dtb__860 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__861; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__862 } -> (if ((B_dData_dList.v_length dtb__859) = (mc0).f_HofSpec_hofListArg) then (match ((v_nthExpr dtb__859) ((mc0).f_HofSpec_hofListArg - 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__863) -> (match ((v_nthName dtb__861) (mc0).f_HofSpec_hofElemParam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__864) -> (B_dData_dMaybe.C_Maybe_Just ({ f_HofCall_hofElemBinder = dtb__864; f_HofCall_hofListExpr = dtb__863; f_HofCall_hofSideArgs = dtb__859; f_HofCall_hofBody = dtb__862 }))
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

# 1419 "Vunac/Elab/Termination/Measure.vuna"
let v_extendElemSizes = (fun (mc0 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : string) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__865, dtb__866) -> (match ((v_sizeOfVarStrict dtb__865) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__867) -> (match dtb__867 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__868; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__869; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__870 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = mc2; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__868; B_dData_dTuple.f_Tuple4_t4_u2 = (dtb__869 + 1); B_dData_dTuple.f_Tuple4_t4_u3 = ((B_dData_dList.v_append dtb__870) (Core.C_List__x58__x58_ (0, Core.C_List_Nil))) }, mc0))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc0
))

# 1431 "Vunac/Elab/Termination/Measure.vuna"
let rec v_edgeStrictGo = (fun (mc0 : string) (mc1 : string) (mc2 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : bool) (mc4 : bool) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__871, dtb__872) -> (match dtb__871 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__873; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__874 } -> (match dtb__873 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__875; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__876 } -> (match dtb__875 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__877; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__878 } -> (if (dtb__877 = mc0) then (if (dtb__878 = mc1) then (((((v_edgeStrictGo mc0) mc1) dtb__872) true) (if (dtb__876 > 0) then mc4 else false)) else (((((v_edgeStrictGo mc0) mc1) dtb__872) mc3) mc4)) else (((((v_edgeStrictGo mc0) mc1) dtb__872) mc3) mc4))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (if mc3 then mc4 else false)
  | _ -> failwith "DT: impossible branch"
))

# 1428 "Vunac/Elab/Termination/Measure.vuna"
let v_edgeStrict = (fun (f : string) (g : string) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((((v_edgeStrictGo f) g) edges) false) true))

# 1445 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_edgeTargetsGo = (fun (mc0 : string) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__879, dtb__880) -> (match dtb__879 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__881; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__882 } -> (match dtb__881 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__883; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__884 } -> (match dtb__883 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__885; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__886 } -> (if (dtb__885 = mc0) then (Core.C_List__x58__x58_ (dtb__886, ((v_edgeTargetsGo mc0) dtb__880))) else ((v_edgeTargetsGo mc0) dtb__880))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1442 "Vunac/Elab/Termination/Measure.vuna"
let v_edgeTargets = (fun (f : string) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (v_dedup ((v_edgeTargetsGo f) edges)))

# 1454 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_weakAdjGo = (fun (mc0 : string Core.t_List) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) (mc3 : string Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__887, dtb__888) -> (if (((v_edgeStrict mc2) dtb__887) mc1) then ((((v_weakAdjGo mc0) mc1) mc2) dtb__888) else (Core.C_List__x58__x58_ (dtb__887, ((((v_weakAdjGo mc0) mc1) mc2) dtb__888))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vunac/Elab/Termination/Measure.vuna"
let v_weakAdj = (fun (comp : string Core.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (f : string) -> ((((v_weakAdjGo comp) edges) f) ((v_edgeTargets f) edges)))

# 1461 "Vunac/Elab/Termination/Measure.vuna"
let v_weakReachBound = 100000

# 1468 "Vunac/Elab/Termination/Measure.vuna"
let rec v_weakReachFuel = (fun (fuel : int) (comp : string Core.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (start : string) (frontier : string Core.t_List) (visited : string Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (C_GiveUp_GaveUp ((String.concat "" ["\229\188\177\231\142\175\229\143\175\232\190\190\230\128\167\230\163\128\230\159\165\232\182\133\229\135\186\230\173\165\230\149\176\228\184\138\233\153\144\239\188\136"; (string_of_int v_weakReachBound); "\239\188\137\239\188\140\230\140\137\227\128\140\229\143\175\232\131\189\229\173\152\229\156\168\231\142\175\227\128\141\228\191\157\229\174\136\229\164\132\231\144\134"]))) } else (match frontier with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = C_GiveUp_NoGiveUp }
  | Core.C_List__x58__x58_ (dtb__889, dtb__890) -> (if (dtb__889 = start) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = C_GiveUp_NoGiveUp } else (if ((B_dData_dList.v_memName dtb__889) visited) then ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) dtb__890) visited) else ((((((v_weakReachFuel (fuel - 1)) comp) edges) start) ((B_dData_dList.v_append dtb__890) (((v_weakAdj comp) edges) dtb__889))) (Core.C_List__x58__x58_ (dtb__889, visited)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1464 "Vunac/Elab/Termination/Measure.vuna"
let v_weakReach = (fun (comp : string Core.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (start : string) (frontier : string Core.t_List) (visited : string Core.t_List) -> ((((((v_weakReachFuel v_weakReachBound) comp) edges) start) frontier) visited))

# 1482 "Vunac/Elab/Termination/Measure.vuna"
let rec v_hasWeakCycleGo = (fun (mc0 : string Core.t_List) (mc1 : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__891, dtb__892) -> (let nd_uscrut6 = (((((v_weakReach mc0) mc1) dtb__891) (((v_weakAdj mc0) mc1) dtb__891)) (Core.C_List__x58__x58_ (dtb__891, Core.C_List_Nil))) in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__893; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__894 } -> (if dtb__893 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__894 } else (let nd_uscrut11 = (((v_hasWeakCycleGo mc0) mc1) dtb__892) in (match nd_uscrut11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__895; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__896 } -> (if dtb__895 then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__896 } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_mergeGiveUp dtb__894) dtb__896) })
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = C_GiveUp_NoGiveUp }
  | _ -> failwith "DT: impossible branch"
))

# 1479 "Vunac/Elab/Termination/Measure.vuna"
let v_hasWeakCycle = (fun (comp : string Core.t_List) (edges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_hasWeakCycleGo comp) edges) comp))

# 1494 "Vunac/Elab/Termination/Measure.vuna"
let v_relEqual = 0

# 1254 "Vunac/Elab/Termination/Measure.vuna"
let v_relOfArg = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr) (mc2 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc3 : string Core.t_List) (mc4 : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc5 : string) (mc6 : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc7 : string Core.t_List) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__897, dtb__898, dtb__899) -> (match dtb__897 with
  | Frontend_dAst.C_Expr_EVar (dtb__900, dtb__901) -> (if ((B_dData_dList.v_memName dtb__900) mc3) then (match ((((v_findWrapField mc0) dtb__898) mc2) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__902) -> (B_dData_dMaybe.C_Maybe_Just (dtb__902))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_sameCtorApp mc0) dtb__898) mc2) then (B_dData_dMaybe.C_Maybe_Just (v_relEqual)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
) else (if ((v_projHas dtb__900) mc4) then (((v_projRel mc0) dtb__898) mc2) else ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)))
  | _ -> ((((((v_arithRel mc0) mc1) mc2) mc5) mc6) mc7)
)
  | Frontend_dAst.C_Expr_EField (dtb__903, dtb__904, dtb__905) -> (let nd_uscrut11 = (((v_sizeOfExpr mc4) mc2) (Frontend_dAst.C_Expr_EField (dtb__903, dtb__904, dtb__905))) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__906) -> (match dtb__906 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__907; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__908; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__909 } -> (if (dtb__907 = mc0) then (if (dtb__908 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Expr_EVar (dtb__910, dtb__911) -> (match ((v_sizeOfVarStrict dtb__910) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__912) -> (match dtb__912 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__913; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__914; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__915 } -> (if (dtb__913 = mc0) then (if (dtb__914 > 0) then (B_dData_dMaybe.C_Maybe_Just (1)) else (B_dData_dMaybe.C_Maybe_Just (0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1276 "Vunac/Elab/Termination/Measure.vuna"
let v_argRel = (fun (p : int) (args : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (ctors : string Core.t_List) (projs : (string, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (caller : string) (facts : (string, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (region : string Core.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__916) -> ((((((((v_relOfArg p) dtb__916) sizes) ctors) projs) caller) facts) region)
  | _ -> failwith "DT: impossible branch"
))

# 1497 "Vunac/Elab/Termination/Measure.vuna"
let v_relStrictSub = 1

# 1500 "Vunac/Elab/Termination/Measure.vuna"
let v_relStrictMinus = 4

# 1503 "Vunac/Elab/Termination/Measure.vuna"
let v_relUnknownSize = (-1)

# 1506 "Vunac/Elab/Termination/Measure.vuna"
let v_relMissingGuard = (-2)

# 1509 "Vunac/Elab/Termination/Measure.vuna"
let v_relNoRelation = (-3)

# 1512 "Vunac/Elab/Termination/Measure.vuna"
let v_relOtherPosition = (-4)

# 1318 "Vunac/Elab/Termination/Measure.vuna"
let v_hintArith = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Expr Core.t_List) (mc2 : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__917, dtb__918) -> (match dtb__917 with
  | Frontend_dAst.C_Expr_EVar (dtb__919, dtb__920) -> (match dtb__918 with
  | Core.C_List__x58__x58_ (dtb__921, dtb__922) -> (match dtb__921 with
  | Frontend_dAst.C_Expr_EInt (dtb__923, dtb__924) -> (match dtb__922 with
  | Core.C_List_Nil -> (if (dtb__923 <= 0) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__919) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__925) -> (match dtb__925 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__926; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__927; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__928 } -> (if (dtb__926 = mc0) then (if (dtb__927 = 0) then (B_dData_dMaybe.C_Maybe_Just (mc3)) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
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

# 1515 "Vunac/Elab/Termination/Measure.vuna"
let v_relAscending = (-5)

# 1284 "Vunac/Elab/Termination/Measure.vuna"
let v_argRelHint = (fun (p : int) (args : Frontend_dAst.t_Expr Core.t_List) (sizes : (string, int, int, int Core.t_List) B_dData_dTuple.t_Tuple4 Core.t_List) (ctors : string Core.t_List) -> (match ((v_nthExpr args) p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__929) -> (let nd_uscrut6 = dtb__929 in (match nd_uscrut6 with
  | Frontend_dAst.C_Expr_EFloat (dtb__930, dtb__931) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EInterp (dtb__932, dtb__933) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EDo (dtb__934, dtb__935) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__936, dtb__937, dtb__938) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ERecord (dtb__939, dtb__940, dtb__941) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EField (dtb__942, dtb__943, dtb__944) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EIf (dtb__945, dtb__946, dtb__947, dtb__948) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ECase (dtb__949, dtb__950, dtb__951) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_ELet (dtb__952, dtb__953, dtb__954, dtb__955) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EPi (dtb__956, dtb__957, dtb__958, dtb__959, dtb__960, dtb__961) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EApp (dtb__962, dtb__963, dtb__964) -> (match dtb__962 with
  | Frontend_dAst.C_Expr_EVar (dtb__965, dtb__966) -> (if (v_isSubOpName dtb__965) then ((((v_hintArith p) dtb__963) sizes) v_relMissingGuard) else (if (v_isAddOpName dtb__965) then ((((v_hintArith p) dtb__963) sizes) v_relAscending) else (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
)
  | Frontend_dAst.C_Expr_ELam (dtb__967, dtb__968, dtb__969) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EStr (dtb__970, dtb__971) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EInt (dtb__972, dtb__973) -> (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation))
  | Frontend_dAst.C_Expr_EVar (dtb__974, dtb__975) -> (if ((B_dData_dList.v_memName dtb__974) ctors) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (match ((v_sizeOfVarStrict dtb__974) sizes) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__976) -> (match dtb__976 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__977; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__978; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__979 } -> (if (dtb__977 = p) then (B_dData_dMaybe.C_Maybe_Just (v_relNoRelation)) else (B_dData_dMaybe.C_Maybe_Just (v_relOtherPosition)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (v_relUnknownSize))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 1519 "Vunac/Elab/Termination/Measure.vuna"
let v_relText = (fun (m : int) -> (if (m = v_relStrictSub) then "strict subterm" else (if (m = v_relStrictMinus) then "decreases by a constant, with the non-negativity guard proven" else (if (m = v_relMissingGuard) then "decreases by a constant, but the non-negativity guard is missing" else (if (m = v_relUnknownSize) then "no known size (not a subterm of a parameter)" else (if (m = v_relOtherPosition) then "decreases a different parameter" else (if (m = v_relEqual) then "unchanged" else (if (m = v_relAscending) then "increases instead of decreasing (bounded ascending counter needs a strict upper-bound guard and an unchanged bound)" else "no size relation"))))))))

# 1538 "Vunac/Elab/Termination/Measure.vuna"
let v_isDescent = (fun (m : int) -> (m > 0))

# 1541 "Vunac/Elab/Termination/Measure.vuna"
let[@tail_mod_cons] rec v_filterModes = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__980, dtb__981) -> (if (v_isDescent dtb__980) then (Core.C_List__x58__x58_ (dtb__980, (v_filterModes dtb__981))) else (v_filterModes dtb__981))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vunac/Elab/Termination/Measure.vuna"
let v_fwdCallee = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__982; f_Forwarder_fwdArity = dtb__983; f_Forwarder_fwdParams = dtb__984; f_Forwarder_fwdCbParam = dtb__985; f_Forwarder_fwdChain = dtb__986; f_Forwarder_fwdArgs = dtb__987 } -> dtb__982
  | _ -> failwith "DT: impossible branch"
))

# 197 "Vunac/Elab/Termination/Measure.vuna"
let v_fwdArity = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__988; f_Forwarder_fwdArity = dtb__989; f_Forwarder_fwdParams = dtb__990; f_Forwarder_fwdCbParam = dtb__991; f_Forwarder_fwdChain = dtb__992; f_Forwarder_fwdArgs = dtb__993 } -> dtb__989
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vunac/Elab/Termination/Measure.vuna"
let v_fwdParams = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__994; f_Forwarder_fwdArity = dtb__995; f_Forwarder_fwdParams = dtb__996; f_Forwarder_fwdCbParam = dtb__997; f_Forwarder_fwdChain = dtb__998; f_Forwarder_fwdArgs = dtb__999 } -> dtb__996
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vunac/Elab/Termination/Measure.vuna"
let v_fwdCbParam = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1000; f_Forwarder_fwdArity = dtb__1001; f_Forwarder_fwdParams = dtb__1002; f_Forwarder_fwdCbParam = dtb__1003; f_Forwarder_fwdChain = dtb__1004; f_Forwarder_fwdArgs = dtb__1005 } -> dtb__1003
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vunac/Elab/Termination/Measure.vuna"
let v_fwdChain = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1006; f_Forwarder_fwdArity = dtb__1007; f_Forwarder_fwdParams = dtb__1008; f_Forwarder_fwdCbParam = dtb__1009; f_Forwarder_fwdChain = dtb__1010; f_Forwarder_fwdArgs = dtb__1011 } -> dtb__1010
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vunac/Elab/Termination/Measure.vuna"
let v_fwdArgs = (fun (p : t_Forwarder) -> (match p with
  | { f_Forwarder_fwdCallee = dtb__1012; f_Forwarder_fwdArity = dtb__1013; f_Forwarder_fwdParams = dtb__1014; f_Forwarder_fwdCbParam = dtb__1015; f_Forwarder_fwdChain = dtb__1016; f_Forwarder_fwdArgs = dtb__1017 } -> dtb__1017
  | _ -> failwith "DT: impossible branch"
))

# 1343 "Vunac/Elab/Termination/Measure.vuna"
let v_hofLambdaArity = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1018; f_HofSpec_hofElemParam = dtb__1019; f_HofSpec_hofListArg = dtb__1020 } -> dtb__1018
  | _ -> failwith "DT: impossible branch"
))

# 1344 "Vunac/Elab/Termination/Measure.vuna"
let v_hofElemParam = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1021; f_HofSpec_hofElemParam = dtb__1022; f_HofSpec_hofListArg = dtb__1023 } -> dtb__1022
  | _ -> failwith "DT: impossible branch"
))

# 1345 "Vunac/Elab/Termination/Measure.vuna"
let v_hofListArg = (fun (p : t_HofSpec) -> (match p with
  | { f_HofSpec_hofLambdaArity = dtb__1024; f_HofSpec_hofElemParam = dtb__1025; f_HofSpec_hofListArg = dtb__1026 } -> dtb__1026
  | _ -> failwith "DT: impossible branch"
))

# 1348 "Vunac/Elab/Termination/Measure.vuna"
let v_hofElemBinder = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1027; f_HofCall_hofListExpr = dtb__1028; f_HofCall_hofSideArgs = dtb__1029; f_HofCall_hofBody = dtb__1030 } -> dtb__1027
  | _ -> failwith "DT: impossible branch"
))

# 1349 "Vunac/Elab/Termination/Measure.vuna"
let v_hofListExpr = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1031; f_HofCall_hofListExpr = dtb__1032; f_HofCall_hofSideArgs = dtb__1033; f_HofCall_hofBody = dtb__1034 } -> dtb__1032
  | _ -> failwith "DT: impossible branch"
))

# 1350 "Vunac/Elab/Termination/Measure.vuna"
let v_hofSideArgs = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1035; f_HofCall_hofListExpr = dtb__1036; f_HofCall_hofSideArgs = dtb__1037; f_HofCall_hofBody = dtb__1038 } -> dtb__1037
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vunac/Elab/Termination/Measure.vuna"
let v_hofBody = (fun (p : t_HofCall) -> (match p with
  | { f_HofCall_hofElemBinder = dtb__1039; f_HofCall_hofListExpr = dtb__1040; f_HofCall_hofSideArgs = dtb__1041; f_HofCall_hofBody = dtb__1042 } -> dtb__1042
  | _ -> failwith "DT: impossible branch"
))
