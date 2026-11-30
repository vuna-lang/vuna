open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Value) * (t_Value) | C_Value_VFloat of (float)
and t_VCaseAlt = { f_VCaseAlt_vCaseAltName : string; f_VCaseAlt_vCaseAltBinders : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List; f_VCaseAlt_vCaseAltClosure : t_Closure }
and t_Sols = { f_Sols_solsTbl : (int, t_Value) B_dContainer_dHashMap.t_HashMap; f_Sols_solsList : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Sols_solsDepth : (int, int) B_dContainer_dHashMap.t_HashMap }
and t_LamMark = C_LamMark_LamPlain | C_LamMark_LamLinearClosure
and t_TermMapMode = C_TermMapMode_MapShift of (int) | C_TermMapMode_MapSubstVar of (int) * (t_Term)

# 35 "Vuna/Compiler/Core/Term.vuna"
let v_rigIsErased = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> false
  | C_Rig_Rig1 -> false
  | C_Rig_Rig0 -> true
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Core/Term.vuna"
let v_rigIsLinear = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_Rig1 -> true
  | _ -> false
))

# 44 "Vuna/Compiler/Core/Term.vuna"
let v_rigIsOmega = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> true
  | _ -> false
))

# 50 "Vuna/Compiler/Core/Term.vuna"
let v_rigOfBinder = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then C_Rig_Rig0 else (if mc1 then C_Rig_Rig0 else C_Rig_RigOmega)))

# 55 "Vuna/Compiler/Core/Term.vuna"
let v_defaultExplicitRig = C_Rig_RigOmega

# 62 "Vuna/Compiler/Core/Term.vuna"
let v_rigAdd = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_Rig1 -> C_Rig_RigOmega
  | C_Rig_Rig0 -> mc0
  | _ -> C_Rig_RigOmega
)
  | C_Rig_Rig0 -> mc1
  | _ -> (match mc1 with
  | C_Rig_Rig0 -> mc0
  | _ -> C_Rig_RigOmega
)
))

# 68 "Vuna/Compiler/Core/Term.vuna"
let v_rigScale = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> (match mc1 with
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> C_Rig_RigOmega
)
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> mc1
)
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Core/Term.vuna"
let v_rigJoin = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> C_Rig_RigOmega
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_RigOmega -> C_Rig_RigOmega
  | C_Rig_Rig1 -> C_Rig_Rig1
  | _ -> C_Rig_RigOmega
)
  | C_Rig_Rig0 -> (match mc1 with
  | C_Rig_RigOmega -> C_Rig_RigOmega
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> C_Rig_RigOmega
)
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Core/Term.vuna"
let v_rigExact = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> true
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_Rig1 -> true
  | _ -> false
)
  | C_Rig_Rig0 -> (match mc1 with
  | C_Rig_Rig0 -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Core/Term.vuna"
let v_showRig = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> "\207\137"
  | C_Rig_Rig1 -> "1"
  | C_Rig_Rig0 -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Core/Term.vuna"
let v_levelZero = 0

# 103 "Vuna/Compiler/Core/Term.vuna"
let v_levelSucc = (fun (mc0 : t_Level) -> (let dtb__0 = mc0 in (dtb__0 + 1)))

# 106 "Vuna/Compiler/Core/Term.vuna"
let v_levelMax = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__1 = mc0 in (let dtb__2 = mc1 in (if (dtb__1 >= dtb__2) then dtb__1 else dtb__2))))

# 110 "Vuna/Compiler/Core/Term.vuna"
let v_levelOfInt = (fun (n : int) -> n)

# 113 "Vuna/Compiler/Core/Term.vuna"
let v_levelEq = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__3 = mc0 in (let dtb__4 = mc1 in (dtb__3 = dtb__4))))

# 116 "Vuna/Compiler/Core/Term.vuna"
let v_levelLt = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__5 = mc0 in (let dtb__6 = mc1 in (dtb__5 < dtb__6))))

# 163 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__7; f_Binder_binderRig = dtb__8; f_Binder_binderSpan = dtb__9 } -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__10; f_Binder_binderRig = dtb__11; f_Binder_binderSpan = dtb__12 } -> dtb__11
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__13; f_Binder_binderRig = dtb__14; f_Binder_binderSpan = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dPair.f_Pair_first = (v_binderNameOf b); B_dData_dPair.f_Pair_second = (v_binderRigOf b) })

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 180 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__16; B_dData_dPair.f_Pair_second = dtb__17 } -> { f_Binder_binderName = dtb__16; f_Binder_binderRig = dtb__17; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 227 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 241 "Vuna/Compiler/Core/Term.vuna"
let v_natChainMax = 4611686018427387903

# 280 "Vuna/Compiler/Core/Term.vuna"
let v_natChainNext = (fun (n : int) -> (if (n >= v_natChainMax) then v_natChainMax else (n + 1)))

# 287 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__18, dtb__19) -> { B_dData_dPair.f_Pair_first = (C_Term_TGlobal (dtb__18)); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__19) mc1) }
  | C_Term_TApp (dtb__20, dtb__21, dtb__22) -> ((v_flattenTermAppGo dtb__20) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__21; B_dData_dPair.f_Pair_second = dtb__22 }, mc1)))
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
))

# 284 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 251 "Vuna/Compiler/Core/Term.vuna"
let rec v_natChainGo = (fun (fuel : int) (t : t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_flattenTermApp t) with
  | { B_dData_dPair.f_Pair_first = dtb__23; B_dData_dPair.f_Pair_second = dtb__24 } -> (match dtb__23 with
  | C_Term_TCon (dtb__25, dtb__26) -> (((v_natChainArgs (fuel - 1)) dtb__25) ((B_dData_dList.v_append dtb__26) dtb__24))
  | C_Term_TGlobal (dtb__27) -> (((v_natChainArgs (fuel - 1)) dtb__27) dtb__24)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))
# 263 "Vuna/Compiler/Core/Term.vuna"
and v_natChainArgs = (fun (fuel : int) (c : string) (args : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = dtb__31 } -> (match dtb__29 with
  | B_dData_dList.C_List_Nil -> (match ((v_natChainGo fuel) dtb__30) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (B_dData_dMaybe.C_Maybe_Just ((v_natChainNext dtb__32)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 248 "Vuna/Compiler/Core/Term.vuna"
let v_natChainValue = (fun (t : t_Term) -> ((v_natChainGo 1000000) t))

# 304 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 334 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | { B_dData_dPair.f_Pair_first = dtb__35; B_dData_dPair.f_Pair_second = dtb__36 } -> (B_dData_dList.C_List__x58__x58_ (dtb__35, (v_termSizeArgTerms dtb__34)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dList.C_List__x58__x58_ (dtb__37, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> ((B_dData_dList.v_append (v_termSizeMaybeTerms (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__38)))) (v_termSizeMaybeTerms (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__38))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | { B_dData_dPair.f_Pair_first = dtb__41; B_dData_dPair.f_Pair_second = dtb__42 } -> (B_dData_dList.C_List__x58__x58_ (dtb__41, (v_termValueArgTerms dtb__40)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) i) t))

# 402 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__43 with
  | { B_dData_dPair.f_Pair_first = dtb__45; B_dData_dPair.f_Pair_second = dtb__46 } -> (if (mc0 = dtb__45) then (B_dData_dMaybe.C_Maybe_Just (dtb__46)) else ((v_metaLookupList mc0) dtb__44))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil) }

# 424 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil) })

# 428 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 432 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__47; f_Sols_solsList = dtb__48; f_Sols_solsDepth = dtb__49 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) mc0) dtb__49)
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__50; f_Sols_solsList = dtb__51; f_Sols_solsDepth = dtb__52 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) mc0) dtb__50)
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__53; f_Sols_solsList = dtb__54; f_Sols_solsDepth = dtb__55 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) mc0) mc1) dtb__53); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__54)); f_Sols_solsDepth = dtb__55 }
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 516 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__56, dtb__57, dtb__58) -> false
  | C_Term_TBool (dtb__59) -> false
  | C_Term_TStr (dtb__60) -> false
  | C_Term_TInt (dtb__61) -> false
  | C_Term_TCase (dtb__62, dtb__63) -> false
  | C_Term_TRecUpd (dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> false
  | C_Term_TProj (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> false
  | C_Term_TRecord (dtb__74, dtb__75) -> false
  | C_Term_TMk (dtb__76, dtb__77) -> false
  | C_Term_TCon (dtb__78, dtb__79) -> false
  | C_Term_TApp (dtb__80, dtb__81, dtb__82) -> false
  | C_Term_TLam (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87) -> false
  | C_Term_TPi (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> false
  | C_Term_TType (dtb__93) -> false
  | C_Term_TMeta (dtb__94) -> false
  | C_Term_TVar (dtb__95, dtb__96, dtb__97) -> false
  | C_Term_TGlobal (dtb__98) -> ((B_dData_dList.v_memName dtb__98) mc0)
  | C_Term_TFloat (dtb__99) -> true
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Compiler/Core/Term.vuna"
let v_globalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TFloat (dtb__100) -> mc0
  | C_Term_TIf (dtb__101, dtb__102, dtb__103) -> mc0
  | C_Term_TBool (dtb__104) -> mc0
  | C_Term_TStr (dtb__105) -> mc0
  | C_Term_TInt (dtb__106) -> mc0
  | C_Term_TCase (dtb__107, dtb__108) -> mc0
  | C_Term_TRecUpd (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> mc0
  | C_Term_TProj (dtb__114, dtb__115, dtb__116, dtb__117, dtb__118) -> mc0
  | C_Term_TMk (dtb__119, dtb__120) -> mc0
  | C_Term_TCon (dtb__121, dtb__122) -> mc0
  | C_Term_TApp (dtb__123, dtb__124, dtb__125) -> mc0
  | C_Term_TLam (dtb__126, dtb__127, dtb__128, dtb__129, dtb__130) -> mc0
  | C_Term_TPi (dtb__131, dtb__132, dtb__133, dtb__134, dtb__135) -> mc0
  | C_Term_TType (dtb__136) -> mc0
  | C_Term_TMeta (dtb__137) -> mc0
  | C_Term_TVar (dtb__138, dtb__139, dtb__140) -> mc0
  | C_Term_TRecord (dtb__141, dtb__142) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__141, B_dData_dList.C_List_Nil)))
  | C_Term_TGlobal (dtb__143) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__143, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl))

# 621 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__144) -> (mc0 = dtb__144)
  | _ -> false
))

# 626 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__145)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> (B_dData_dPair.v_firstOf dtb__146)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__147)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 648 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (B_dData_dPair.v_firstOf dtb__148)
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (B_dData_dPair.v_secondOf dtb__149)
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
))

# 664 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> dtb__150
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamLinearClosure; B_dData_dPair.f_Pair_second = tys }))))

# 673 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 676 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 779 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__151) -> (match ((resolve depth) dtb__151) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__152)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> (C_Term_TPi (dtb__153, dtb__154, dtb__155, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__156), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__157)))
  | C_Term_TLam (dtb__158, dtb__159, dtb__160, dtb__161, dtb__162) -> (C_Term_TLam (dtb__158, dtb__159, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__160), dtb__161, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__162)))
  | C_Term_TApp (dtb__163, dtb__164, dtb__165) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__163), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__164), dtb__165))
  | C_Term_TCon (dtb__166, dtb__167) -> (C_Term_TCon (dtb__166, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__167)))
  | C_Term_TMk (dtb__168, dtb__169) -> (C_Term_TMk (dtb__168, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__169)))
  | C_Term_TRecord (dtb__170, dtb__171) -> (C_Term_TRecord (dtb__170, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__171)))
  | C_Term_TProj (dtb__172, dtb__173, dtb__174, dtb__175, dtb__176) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__172), dtb__173, dtb__174, dtb__175, dtb__176))
  | C_Term_TRecUpd (dtb__177, dtb__178, dtb__179, dtb__180, dtb__181) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__177), dtb__178, dtb__179, dtb__180, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__179))) dtb__181)))
  | C_Term_TCase (dtb__182, dtb__183) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__182), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__183)))
  | C_Term_TIf (dtb__184, dtb__185, dtb__186) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__184), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__185), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__186)))
  | C_Term_TInt (dtb__187) -> t
  | C_Term_TStr (dtb__188) -> t
  | C_Term_TBool (dtb__189) -> t
  | C_Term_TFloat (dtb__190) -> t
  | C_Term_TVar (dtb__191, dtb__192, dtb__193) -> t
  | C_Term_TGlobal (dtb__194) -> t
  | C_Term_TType (dtb__195) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 807 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (match dtb__196 with
  | { B_dData_dPair.f_Pair_first = dtb__198; B_dData_dPair.f_Pair_second = dtb__199 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((((v_substMetasFuel mc0) mc1) mc2) dtb__198); B_dData_dPair.f_Pair_second = dtb__199 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__197)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 812 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (let tys = (B_dData_dPair.v_secondOf dtb__200) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__200); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) (B_dData_dPair.v_firstOf tys)); B_dData_dPair.f_Pair_second = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) (B_dData_dPair.v_secondOf tys)) } })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 820 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__201; f_CaseAlt_caseAltBinders = dtb__202; f_CaseAlt_caseAltBody = dtb__203 } -> { f_CaseAlt_caseAltName = dtb__201; f_CaseAlt_caseAltBinders = dtb__202; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__202))) dtb__203) }
  | _ -> failwith "DT: impossible branch"
))

# 831 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 867 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 870 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__204, dtb__205, dtb__206, dtb__207, dtb__208) -> (1 + (v_countPis dtb__208))
  | _ -> 0
))

# 890 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__209, dtb__210, dtb__211, dtb__212, dtb__213) -> (1 + (v_countLams dtb__213))
  | _ -> 0
))

# 898 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__214, dtb__215, dtb__216) -> (dtb__215 >= mc0)
  | _ -> false
))

# 913 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__217, dtb__218, dtb__219) -> (dtb__218 < 0)
  | _ -> false
))

# 995 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__220) -> true
  | _ -> false
))

# 999 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__221) -> (B_dData_dMaybe.C_Maybe_Just (dtb__221))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1121 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | { B_dData_dPair.f_Pair_first = dtb__224; B_dData_dPair.f_Pair_second = dtb__225 } -> (String.concat "" [" "; dtb__224; (v_showBinders dtb__223)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1128 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (if (dtb__226 = 34) then ("\\\"" ^ (v_showCoreChars dtb__227)) else (if (dtb__226 = 92) then ("\\\\" ^ (v_showCoreChars dtb__227)) else (if (dtb__226 = 10) then ("\\n" ^ (v_showCoreChars dtb__227)) else (if (dtb__226 = 9) then ("\\t" ^ (v_showCoreChars dtb__227)) else (if (dtb__226 = 13) then ("\\r" ^ (v_showCoreChars dtb__227)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__226, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__227)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1125 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 97 "Vuna/Compiler/Core/Term.vuna"
let v_levelToInt = (fun (p : t_Level) -> (let dtb__228 = p in dtb__228))

# 158 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__229; f_Binder_binderRig = dtb__230; f_Binder_binderSpan = dtb__231 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__232; f_Binder_binderRig = dtb__233; f_Binder_binderSpan = dtb__234 } -> dtb__233
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__235; f_Binder_binderRig = dtb__236; f_Binder_binderSpan = dtb__237 } -> dtb__237
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__238; f_CaseAlt_caseAltBinders = dtb__239; f_CaseAlt_caseAltBody = dtb__240 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 188 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__241; f_CaseAlt_caseAltBinders = dtb__242; f_CaseAlt_caseAltBody = dtb__243 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__244; f_CaseAlt_caseAltBinders = dtb__245; f_CaseAlt_caseAltBody = dtb__246 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__247, dtb__248) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__247), (v_termSizeAltTerms dtb__248)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__249, dtb__250, dtb__251) -> (B_dData_dList.C_List__x58__x58_ (dtb__249, (B_dData_dList.C_List__x58__x58_ (dtb__250, (B_dData_dList.C_List__x58__x58_ (dtb__251, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__252, dtb__253, dtb__254, dtb__255, dtb__256) -> (B_dData_dList.C_List__x58__x58_ (dtb__252, (B_dData_dList.C_List__x58__x58_ (dtb__256, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__257, dtb__258, dtb__259, dtb__260, dtb__261) -> (B_dData_dList.C_List__x58__x58_ (dtb__257, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__262, dtb__263) -> (B_dData_dList.C_List__x58__x58_ (dtb__262, (v_termSizeAltTerms dtb__263)))
  | C_Term_TRecord (dtb__264, dtb__265) -> (v_termSizeArgTerms dtb__265)
  | C_Term_TMk (dtb__266, dtb__267) -> (v_termSizeArgTerms dtb__267)
  | C_Term_TCon (dtb__268, dtb__269) -> (v_termSizeArgTerms dtb__269)
  | C_Term_TApp (dtb__270, dtb__271, dtb__272) -> (B_dData_dList.C_List__x58__x58_ (dtb__270, (B_dData_dList.C_List__x58__x58_ (dtb__271, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__273, dtb__274, dtb__275, dtb__276, dtb__277) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__275)) (B_dData_dList.C_List__x58__x58_ (dtb__277, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__278, dtb__279, dtb__280, dtb__281, dtb__282) -> (B_dData_dList.C_List__x58__x58_ (dtb__281, (B_dData_dList.C_List__x58__x58_ (dtb__282, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__283) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__284) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__285) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__286) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__287) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__288) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__289) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__290, dtb__291, dtb__292) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__293)) dtb__294))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 356 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__295, dtb__296, dtb__297) -> (B_dData_dList.C_List__x58__x58_ (dtb__295, (B_dData_dList.C_List__x58__x58_ (dtb__296, (B_dData_dList.C_List__x58__x58_ (dtb__297, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__298, dtb__299, dtb__300, dtb__301, dtb__302) -> (B_dData_dList.C_List__x58__x58_ (dtb__298, (B_dData_dList.C_List__x58__x58_ (dtb__302, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__303, dtb__304, dtb__305, dtb__306, dtb__307) -> (B_dData_dList.C_List__x58__x58_ (dtb__303, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__308, dtb__309) -> (B_dData_dList.C_List__x58__x58_ (dtb__308, ((B_dData_dList.v_map v_caseAltBody) dtb__309)))
  | C_Term_TRecord (dtb__310, dtb__311) -> (v_termValueArgTerms dtb__311)
  | C_Term_TMk (dtb__312, dtb__313) -> (v_termValueArgTerms dtb__313)
  | C_Term_TCon (dtb__314, dtb__315) -> (v_termValueArgTerms dtb__315)
  | C_Term_TApp (dtb__316, dtb__317, dtb__318) -> (B_dData_dList.C_List__x58__x58_ (dtb__316, (B_dData_dList.C_List__x58__x58_ (dtb__317, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__319, dtb__320, dtb__321, dtb__322, dtb__323) -> (B_dData_dList.C_List__x58__x58_ (dtb__323, B_dData_dList.C_List_Nil))
  | C_Term_TPi (dtb__324, dtb__325, dtb__326, dtb__327, dtb__328) -> (B_dData_dList.C_List__x58__x58_ (dtb__327, (B_dData_dList.C_List__x58__x58_ (dtb__328, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__329) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__330) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__331) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__332) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__333) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__334) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__335) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__336, dtb__337, dtb__338) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 383 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__339, dtb__340) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__339)) dtb__340)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 390 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__342) -> (if ((v_termAnyPlain mc0) dtb__341) then true else ((v_termAnyPlainList mc0) dtb__342))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__343) -> (match ((v_solsLookup dtb__343) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__344) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__345, dtb__346, dtb__347) -> false
  | C_Term_TGlobal (dtb__348) -> false
  | C_Term_TType (dtb__349) -> false
  | C_Term_TPi (dtb__350, dtb__351, dtb__352, dtb__353, dtb__354) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__353) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__354))
  | C_Term_TLam (dtb__355, dtb__356, dtb__357, dtb__358, dtb__359) -> (let tys = (let nd_uscrut8 = dtb__357 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (match dtb__360 with
  | { B_dData_dPair.f_Pair_first = dtb__361; B_dData_dPair.f_Pair_second = dtb__362 } -> (match dtb__362 with
  | { B_dData_dPair.f_Pair_first = dtb__363; B_dData_dPair.f_Pair_second = dtb__364 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__363) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__364))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__359)))
  | C_Term_TApp (dtb__365, dtb__366, dtb__367) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__365) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__366))
  | C_Term_TCon (dtb__368, dtb__369) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__369)
  | C_Term_TMk (dtb__370, dtb__371) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__371)
  | C_Term_TRecord (dtb__372, dtb__373) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__373)
  | C_Term_TProj (dtb__374, dtb__375, dtb__376, dtb__377, dtb__378) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__374)
  | C_Term_TRecUpd (dtb__379, dtb__380, dtb__381, dtb__382, dtb__383) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__379) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__383))
  | C_Term_TCase (dtb__384, dtb__385) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__384) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__385))
  | C_Term_TInt (dtb__386) -> false
  | C_Term_TStr (dtb__387) -> false
  | C_Term_TFloat (dtb__388) -> false
  | C_Term_TBool (dtb__389) -> false
  | C_Term_TIf (dtb__390, dtb__391, dtb__392) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__390) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__391)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__392))
  | _ -> failwith "DT: impossible branch"
)))
# 489 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__393) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__393)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 493 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395) -> (match dtb__394 with
  | { B_dData_dPair.f_Pair_first = dtb__396; B_dData_dPair.f_Pair_second = dtb__397 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__396) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__395))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 502 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__398)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__399))
  | _ -> failwith "DT: impossible branch"
)))

# 451 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 513 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 536 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 569 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 572 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__400) -> false
  | C_Term_TIf (dtb__401, dtb__402, dtb__403) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__401) then true else (((v_termAnyScoped mc0) mc1) dtb__402)) then true else (((v_termAnyScoped mc0) mc1) dtb__403))
  | C_Term_TBool (dtb__404) -> false
  | C_Term_TStr (dtb__405) -> false
  | C_Term_TInt (dtb__406) -> false
  | C_Term_TCase (dtb__407, dtb__408) -> (if (((v_termAnyScoped mc0) mc1) dtb__407) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__408))
  | C_Term_TRecUpd (dtb__409, dtb__410, dtb__411, dtb__412, dtb__413) -> (if (((v_termAnyScoped mc0) mc1) dtb__409) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__411))) dtb__413))
  | C_Term_TProj (dtb__414, dtb__415, dtb__416, dtb__417, dtb__418) -> (((v_termAnyScoped mc0) mc1) dtb__414)
  | C_Term_TRecord (dtb__419, dtb__420) -> (((v_termAnyScopedArgs mc0) mc1) dtb__420)
  | C_Term_TMk (dtb__421, dtb__422) -> (((v_termAnyScopedArgs mc0) mc1) dtb__422)
  | C_Term_TCon (dtb__423, dtb__424) -> (((v_termAnyScopedArgs mc0) mc1) dtb__424)
  | C_Term_TApp (dtb__425, dtb__426, dtb__427) -> (if (((v_termAnyScoped mc0) mc1) dtb__425) then true else (((v_termAnyScoped mc0) mc1) dtb__426))
  | C_Term_TLam (dtb__428, dtb__429, dtb__430, dtb__431, dtb__432) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__430) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__432))
  | C_Term_TPi (dtb__433, dtb__434, dtb__435, dtb__436, dtb__437) -> (if (((v_termAnyScoped mc0) mc1) dtb__436) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__437))
  | C_Term_TType (dtb__438) -> false
  | C_Term_TGlobal (dtb__439) -> false
  | C_Term_TMeta (dtb__440) -> false
  | C_Term_TVar (dtb__441, dtb__442, dtb__443) -> false
  | _ -> failwith "DT: impossible branch"
))
# 597 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__444) -> (if (((v_termAnyScopedMaybe mc0) mc1) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__444))) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__444))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 603 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (((v_termAnyScoped mc0) mc1) dtb__445)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 607 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (match dtb__446 with
  | { B_dData_dPair.f_Pair_first = dtb__448; B_dData_dPair.f_Pair_second = dtb__449 } -> (if (((v_termAnyScoped mc0) mc1) dtb__448) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__447))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 612 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__450, dtb__451) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__450)))) (v_caseAltBody dtb__450)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__451))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 692 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__452, dtb__453) -> (match mc2 with
  | C_Term_TFloat (dtb__454) -> (C_Term_TFloat (dtb__454))
  | C_Term_TIf (dtb__455, dtb__456, dtb__457) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__455), (((v_mapTermScoped mc0) mc1) dtb__456), (((v_mapTermScoped mc0) mc1) dtb__457)))
  | C_Term_TBool (dtb__458) -> (C_Term_TBool (dtb__458))
  | C_Term_TStr (dtb__459) -> (C_Term_TStr (dtb__459))
  | C_Term_TInt (dtb__460) -> (C_Term_TInt (dtb__460))
  | C_Term_TCase (dtb__461, dtb__462) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__461), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__462)))
  | C_Term_TRecUpd (dtb__463, dtb__464, dtb__465, dtb__466, dtb__467) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__463), dtb__464, dtb__465, dtb__466, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__465))) dtb__467)))
  | C_Term_TProj (dtb__468, dtb__469, dtb__470, dtb__471, dtb__472) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__468), dtb__469, dtb__470, dtb__471, dtb__472))
  | C_Term_TRecord (dtb__473, dtb__474) -> (C_Term_TRecord (dtb__473, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__474)))
  | C_Term_TMk (dtb__475, dtb__476) -> (C_Term_TMk (dtb__475, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__476)))
  | C_Term_TCon (dtb__477, dtb__478) -> (C_Term_TCon (dtb__477, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__478)))
  | C_Term_TApp (dtb__479, dtb__480, dtb__481) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__479), (((v_mapTermScoped mc0) mc1) dtb__480), dtb__481))
  | C_Term_TLam (dtb__482, dtb__483, dtb__484, dtb__485, dtb__486) -> (let slot2 = (let nd_uscrut10 = dtb__484 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__487) -> (match dtb__487 with
  | { B_dData_dPair.f_Pair_first = dtb__488; B_dData_dPair.f_Pair_second = dtb__489 } -> (match dtb__489 with
  | { B_dData_dPair.f_Pair_first = dtb__490; B_dData_dPair.f_Pair_second = dtb__491 } -> (let bt2 = (match dtb__490 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__493)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__491 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__492)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__488; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__482, dtb__483, slot2, dtb__485, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__486))))
  | C_Term_TPi (dtb__494, dtb__495, dtb__496, dtb__497, dtb__498) -> (C_Term_TPi (dtb__494, dtb__495, dtb__496, (((v_mapTermScoped mc0) mc1) dtb__497), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__498)))
  | C_Term_TType (dtb__499) -> (C_Term_TType (dtb__499))
  | C_Term_TGlobal (dtb__500) -> (C_Term_TGlobal (dtb__500))
  | C_Term_TMeta (dtb__501) -> (C_Term_TMeta (dtb__501))
  | C_Term_TVar (dtb__502, dtb__503, dtb__504) -> (if (dtb__503 = (dtb__452 + mc1)) then dtb__453 else (C_Term_TVar (dtb__502, dtb__503, dtb__504)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__505) -> (match mc2 with
  | C_Term_TFloat (dtb__506) -> (C_Term_TFloat (dtb__506))
  | C_Term_TIf (dtb__507, dtb__508, dtb__509) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__507), (((v_mapTermScoped mc0) mc1) dtb__508), (((v_mapTermScoped mc0) mc1) dtb__509)))
  | C_Term_TBool (dtb__510) -> (C_Term_TBool (dtb__510))
  | C_Term_TStr (dtb__511) -> (C_Term_TStr (dtb__511))
  | C_Term_TInt (dtb__512) -> (C_Term_TInt (dtb__512))
  | C_Term_TCase (dtb__513, dtb__514) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__513), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__514)))
  | C_Term_TRecUpd (dtb__515, dtb__516, dtb__517, dtb__518, dtb__519) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__515), dtb__516, dtb__517, dtb__518, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__517))) dtb__519)))
  | C_Term_TProj (dtb__520, dtb__521, dtb__522, dtb__523, dtb__524) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__520), dtb__521, dtb__522, dtb__523, dtb__524))
  | C_Term_TRecord (dtb__525, dtb__526) -> (C_Term_TRecord (dtb__525, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__526)))
  | C_Term_TMk (dtb__527, dtb__528) -> (C_Term_TMk (dtb__527, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__528)))
  | C_Term_TCon (dtb__529, dtb__530) -> (C_Term_TCon (dtb__529, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__530)))
  | C_Term_TApp (dtb__531, dtb__532, dtb__533) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__531), (((v_mapTermScoped mc0) mc1) dtb__532), dtb__533))
  | C_Term_TLam (dtb__534, dtb__535, dtb__536, dtb__537, dtb__538) -> (let slot2 = (let nd_uscrut9 = dtb__536 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__539) -> (match dtb__539 with
  | { B_dData_dPair.f_Pair_first = dtb__540; B_dData_dPair.f_Pair_second = dtb__541 } -> (match dtb__541 with
  | { B_dData_dPair.f_Pair_first = dtb__542; B_dData_dPair.f_Pair_second = dtb__543 } -> (let bt2 = (match dtb__542 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__545) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__545)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__543 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__544)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__540; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__534, dtb__535, slot2, dtb__537, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__538))))
  | C_Term_TPi (dtb__546, dtb__547, dtb__548, dtb__549, dtb__550) -> (C_Term_TPi (dtb__546, dtb__547, dtb__548, (((v_mapTermScoped mc0) mc1) dtb__549), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__550)))
  | C_Term_TType (dtb__551) -> (C_Term_TType (dtb__551))
  | C_Term_TGlobal (dtb__552) -> (C_Term_TGlobal (dtb__552))
  | C_Term_TMeta (dtb__553) -> (C_Term_TMeta (dtb__553))
  | C_Term_TVar (dtb__554, dtb__555, dtb__556) -> (if (dtb__555 >= mc1) then (C_Term_TVar (dtb__554, (dtb__555 + dtb__505), dtb__556)) else (C_Term_TVar (dtb__554, dtb__555, dtb__556)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 747 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 750 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 825 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 835 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 760 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 757 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 846 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__557, dtb__558, dtb__559, dtb__560, dtb__561) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__557, dtb__558, dtb__559, dtb__560, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__561))))) else (C_Term_TPi (dtb__557, dtb__558, dtb__559, dtb__560, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__561))))
  | _ -> mc4
))

# 840 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 858 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__562, dtb__563, dtb__564, dtb__565, dtb__566) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__562, dtb__563, dtb__564, dtb__565, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__566))))) else (C_Term_TPi (dtb__562, dtb__563, dtb__564, dtb__565, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__566))))
  | _ -> mc5
))

# 855 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 882 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__567, dtb__568, dtb__569, dtb__570, dtb__571) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__567, dtb__568, dtb__569, dtb__570, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__571))))) else (C_Term_TLam (dtb__567, dtb__568, dtb__569, dtb__570, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__571))))
  | _ -> mc3
))

# 879 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 895 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 903 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 910 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 917 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__572, dtb__573) -> (match dtb__572 with
  | { B_dData_dPair.f_Pair_first = dtb__574; B_dData_dPair.f_Pair_second = dtb__575 } -> (if (v_hasNegativeVar dtb__574) then true else (v_anyNegativeVarArgs dtb__573))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 921 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__576, dtb__577) -> (if (v_hasNegativeVar (v_caseAltBody dtb__576)) then true else (v_anyNegativeVarAlts dtb__577))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1044 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__578, dtb__579, dtb__580) -> (String.concat "" ["if "; (v_showTerm dtb__578); " then "; (v_showTerm dtb__579); " else "; (v_showTerm dtb__580)])
  | C_Term_TBool (dtb__581) -> (if dtb__581 then "True" else "False")
  | C_Term_TFloat (dtb__582) -> dtb__582
  | C_Term_TStr (dtb__583) -> (v_showCoreString dtb__583)
  | C_Term_TInt (dtb__584) -> (string_of_int dtb__584)
  | C_Term_TCase (dtb__585, dtb__586) -> (String.concat "" ["case "; (v_showTerm dtb__585); " of "; (v_showCoreAlts dtb__586)])
  | C_Term_TRecUpd (dtb__587, dtb__588, dtb__589, dtb__590, dtb__591) -> (String.concat "" [(v_showTerm dtb__587); " with "; dtb__588; " "; (v_showTerm dtb__591)])
  | C_Term_TProj (dtb__592, dtb__593, dtb__594, dtb__595, dtb__596) -> (String.concat "" [(v_showTerm dtb__592); "."; dtb__593; "#"; (string_of_int dtb__596)])
  | C_Term_TRecord (dtb__597, dtb__598) -> ((v_recordAppShow dtb__597) dtb__598)
  | C_Term_TMk (dtb__599, dtb__600) -> (String.concat "" ["("; dtb__599; (v_showArgTerms dtb__600); ")"])
  | C_Term_TCon (dtb__601, dtb__602) -> (String.concat "" ["("; dtb__601; (v_showArgTerms dtb__602); ")"])
  | C_Term_TApp (dtb__603, dtb__604, dtb__605) -> (String.concat "" ["("; (v_showTerm dtb__603); " "; (v_showTerm dtb__604); ")"])
  | C_Term_TLam (dtb__606, dtb__607, dtb__608, dtb__609, dtb__610) -> (String.concat "" ["\\"; dtb__606; " => "; (v_showTerm dtb__610)])
  | C_Term_TPi (dtb__611, dtb__612, dtb__613, dtb__614, dtb__615) -> (if (dtb__611 = "_") then (String.concat "" [(v_showTerm dtb__614); " -> "; (v_showTerm dtb__615)]) else (if dtb__612 then (String.concat "" ["{"; dtb__611; " : "; (v_showTerm dtb__614); "} -> "; (v_showTerm dtb__615)]) else (String.concat "" ["("; dtb__611; " : "; (v_showTerm dtb__614); ") -> "; (v_showTerm dtb__615)])))
  | C_Term_TType (dtb__616) -> (if ((v_levelToInt dtb__616) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__616))))
  | C_Term_TGlobal (dtb__617) -> dtb__617
  | C_Term_TMeta (dtb__618) -> ("?" ^ (string_of_int dtb__618))
  | C_Term_TVar (dtb__619, dtb__620, dtb__621) -> dtb__619
  | _ -> failwith "DT: impossible branch"
))
# 1101 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (match dtb__622 with
  | { B_dData_dPair.f_Pair_first = dtb__624; B_dData_dPair.f_Pair_second = dtb__625 } -> (String.concat "" [" "; (v_showTerm dtb__624); (v_showArgTerms dtb__623)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1106 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__626, dtb__627) -> (match dtb__626 with
  | { B_dData_dPair.f_Pair_first = dtb__628; B_dData_dPair.f_Pair_second = dtb__629 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__628); ")"])) dtb__627)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1116 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__630, dtb__631) -> (String.concat "" [(v_caseAltName dtb__630); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__630))); " => "; (v_showTerm (v_caseAltBody dtb__630)); " | "; (v_showCoreAlts dtb__631)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1076 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1085 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__632, dtb__633) -> ((v_showSigAppText dtb__632) dtb__633)
  | C_Term_TCon (dtb__634, dtb__635) -> (match dtb__635 with
  | B_dData_dList.C_List_Nil -> dtb__634
  | _ -> (String.concat "" ["("; dtb__634; (v_showSigArgs dtb__635); ")"])
)
  | C_Term_TApp (dtb__636, dtb__637, dtb__638) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__636); " "; (v_showSigParenIfPi dtb__637); ")"])
  | C_Term_TPi (dtb__639, dtb__640, dtb__641, dtb__642, dtb__643) -> ((((v_showPiSig dtb__639) dtb__640) dtb__642) dtb__643)
  | _ -> (v_showTerm mc0)
))
# 1093 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__644, dtb__645, dtb__646, dtb__647, dtb__648) -> (String.concat "" ["("; ((((v_showPiSig dtb__644) dtb__645) dtb__647) dtb__648); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1097 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__649, dtb__650) -> (match dtb__649 with
  | { B_dData_dPair.f_Pair_first = dtb__651; B_dData_dPair.f_Pair_second = dtb__652 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__651); (v_showSigArgs dtb__650)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1111 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__653, dtb__654) -> (match dtb__653 with
  | { B_dData_dPair.f_Pair_first = dtb__655; B_dData_dPair.f_Pair_second = dtb__656 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__655); ")"])) dtb__654)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__657; f_Closure_closureBody = dtb__658 } -> dtb__657
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__659; f_Closure_closureBody = dtb__660 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__661; f_VCaseAlt_vCaseAltBinders = dtb__662; f_VCaseAlt_vCaseAltClosure = dtb__663 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__664; f_VCaseAlt_vCaseAltBinders = dtb__665; f_VCaseAlt_vCaseAltClosure = dtb__666 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__667; f_VCaseAlt_vCaseAltBinders = dtb__668; f_VCaseAlt_vCaseAltClosure = dtb__669 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 930 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__670, dtb__671) -> (match ((v_solsLookup dtb__670) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__672) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__672)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__673) -> (match dtb__673 with
  | C_Neutral_NVar (dtb__674, dtb__675, dtb__676) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__676)
  | C_Neutral_NGlobal (dtb__677, dtb__678) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__678)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__679, dtb__680, dtb__681, dtb__682, dtb__683) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__682) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__683))
  | C_Value_VLam (dtb__684, dtb__685, dtb__686) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__686)
  | C_Value_VCon (dtb__687, dtb__688) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__688)
  | C_Value_VApp (dtb__689, dtb__690) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__689) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__690))
  | C_Value_VCase (dtb__691, dtb__692) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__691) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__692))
  | C_Value_VProj (dtb__693, dtb__694, dtb__695, dtb__696, dtb__697) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__693)
  | C_Value_VIf (dtb__698, dtb__699, dtb__700) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__698) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__699)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__700))
  | C_Value_VType (dtb__701) -> false
  | C_Value_VInt (dtb__702) -> false
  | C_Value_VStr (dtb__703) -> false
  | C_Value_VBool (dtb__704) -> false
  | C_Value_VFloat (dtb__705) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 962 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__706, dtb__707) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__706) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__707))
  | _ -> failwith "DT: impossible branch"
)))
# 971 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__708, dtb__709) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__708)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__709))
  | _ -> failwith "DT: impossible branch"
)))
# 983 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__710; f_Closure_closureBody = dtb__711 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__710) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__711))
  | _ -> failwith "DT: impossible branch"
)))

# 927 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 959 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 980 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 1007 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__712) -> false
  | C_Value_VFloat (dtb__713) -> false
  | C_Value_VStr (dtb__714) -> false
  | C_Value_VInt (dtb__715) -> false
  | C_Value_VType (dtb__716) -> false
  | C_Value_VIf (dtb__717, dtb__718, dtb__719) -> (if (if (((v_levelEscapes mc0) mc1) dtb__717) then true else (((v_levelEscapes mc0) mc1) dtb__718)) then true else (((v_levelEscapes mc0) mc1) dtb__719))
  | C_Value_VProj (dtb__720, dtb__721, dtb__722, dtb__723, dtb__724) -> (((v_levelEscapes mc0) mc1) dtb__720)
  | C_Value_VCase (dtb__725, dtb__726) -> (if (((v_levelEscapes mc0) mc1) dtb__725) then true else ((v_levelEscapesAlts mc0) dtb__726))
  | C_Value_VApp (dtb__727, dtb__728) -> (if (((v_levelEscapes mc0) mc1) dtb__727) then true else (((v_levelEscapes mc0) mc1) dtb__728))
  | C_Value_VCon (dtb__729, dtb__730) -> ((v_levelEscapesList mc0) dtb__730)
  | C_Value_VMeta (dtb__731, dtb__732) -> ((v_levelEscapesList mc0) dtb__732)
  | C_Value_VLam (dtb__733, dtb__734, dtb__735) -> ((v_levelEscapesClo mc0) dtb__735)
  | C_Value_VPi (dtb__736, dtb__737, dtb__738, dtb__739, dtb__740) -> (if (((v_levelEscapes mc0) mc1) dtb__739) then true else ((v_levelEscapesClo mc0) dtb__740))
  | C_Value_VNeutral (dtb__741) -> (match dtb__741 with
  | C_Neutral_NVar (dtb__742, dtb__743, dtb__744) -> (if (dtb__743 >= mc0) then true else ((v_levelEscapesList mc0) dtb__744))
  | C_Neutral_NGlobal (dtb__745, dtb__746) -> ((v_levelEscapesList mc0) dtb__746)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1030 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__747, dtb__748) -> (if (((v_levelEscapes mc0) 0) dtb__747) then true else ((v_levelEscapesList mc0) dtb__748))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1034 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__749; f_Closure_closureBody = dtb__750 } -> ((v_levelEscapesList mc0) dtb__749)
  | _ -> failwith "DT: impossible branch"
))
# 1039 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__751, dtb__752) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__751)) then true else ((v_levelEscapesAlts mc0) dtb__752))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 416 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__753; f_Sols_solsList = dtb__754; f_Sols_solsDepth = dtb__755 } -> dtb__753
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__756; f_Sols_solsList = dtb__757; f_Sols_solsDepth = dtb__758 } -> dtb__757
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__759; f_Sols_solsList = dtb__760; f_Sols_solsDepth = dtb__761 } -> dtb__761
  | _ -> failwith "DT: impossible branch"
))
