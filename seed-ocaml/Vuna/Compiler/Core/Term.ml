open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TNat of (int)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Value) * (t_Value) | C_Value_VFloat of (float) | C_Value_VNat of (int)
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

# 101 "Vuna/Compiler/Core/Term.vuna"
let v_levelToInt = (fun (mc0 : t_Level) -> (let dtb__0 = mc0 in dtb__0))

# 104 "Vuna/Compiler/Core/Term.vuna"
let v_levelZero = 0

# 107 "Vuna/Compiler/Core/Term.vuna"
let v_levelSucc = (fun (mc0 : t_Level) -> (let dtb__1 = mc0 in (dtb__1 + 1)))

# 110 "Vuna/Compiler/Core/Term.vuna"
let v_levelMax = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__2 = mc0 in (let dtb__3 = mc1 in (if (dtb__2 >= dtb__3) then dtb__2 else dtb__3))))

# 114 "Vuna/Compiler/Core/Term.vuna"
let v_levelOfInt = (fun (n : int) -> n)

# 117 "Vuna/Compiler/Core/Term.vuna"
let v_levelEq = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__4 = mc0 in (let dtb__5 = mc1 in (dtb__4 = dtb__5))))

# 120 "Vuna/Compiler/Core/Term.vuna"
let v_levelLt = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__6 = mc0 in (let dtb__7 = mc1 in (dtb__6 < dtb__7))))

# 170 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__8; f_Binder_binderRig = dtb__9; f_Binder_binderSpan = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__11; f_Binder_binderRig = dtb__12; f_Binder_binderSpan = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__14; f_Binder_binderRig = dtb__15; f_Binder_binderSpan = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dPair.f_Pair_first = (v_binderNameOf b); B_dData_dPair.f_Pair_second = (v_binderRigOf b) })

# 183 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__17; B_dData_dPair.f_Pair_second = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 236 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 243 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dPair.f_Pair_first = (C_Term_TGlobal (dtb__19)); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__22; B_dData_dPair.f_Pair_second = dtb__23 }, mc1)))
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
))

# 240 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 249 "Vuna/Compiler/Core/Term.vuna"
let rec v_spineOfType = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TGlobal (dtb__24) -> { B_dData_dPair.f_Pair_first = dtb__24; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | C_Term_TRecord (dtb__25, dtb__26) -> { B_dData_dPair.f_Pair_first = dtb__25; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__26) }
  | C_Term_TApp (dtb__27, dtb__28, dtb__29) -> (match (v_spineOfType dtb__27) with
  | { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = dtb__31 } -> { B_dData_dPair.f_Pair_first = dtb__30; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__31) (B_dData_dList.C_List__x58__x58_ (dtb__28, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 258 "Vuna/Compiler/Core/Term.vuna"
let rec v_resultSpine = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> (v_resultSpine dtb__36)
  | _ -> (v_spineOfType mc0)
))

# 274 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 305 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dPair.f_Pair_first = dtb__39; B_dData_dPair.f_Pair_second = dtb__40 } -> (B_dData_dList.C_List__x58__x58_ (dtb__39, (v_termSizeArgTerms dtb__38)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dList.C_List__x58__x58_ (dtb__41, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> ((B_dData_dList.v_append (v_termSizeMaybeTerms (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__42)))) (v_termSizeMaybeTerms (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__42))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__43 with
  | { B_dData_dPair.f_Pair_first = dtb__45; B_dData_dPair.f_Pair_second = dtb__46 } -> (B_dData_dList.C_List__x58__x58_ (dtb__45, (v_termValueArgTerms dtb__44)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 374 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (match dtb__47 with
  | { B_dData_dPair.f_Pair_first = dtb__49; B_dData_dPair.f_Pair_second = dtb__50 } -> (if (mc0 = dtb__49) then (B_dData_dMaybe.C_Maybe_Just (dtb__50)) else ((v_metaLookupList mc0) dtb__48))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 396 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) })

# 400 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 404 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__51; f_Sols_solsList = dtb__52; f_Sols_solsDepth = dtb__53 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__53)
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__54; f_Sols_solsList = dtb__55; f_Sols_solsDepth = dtb__56 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__54)
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__57; f_Sols_solsList = dtb__58; f_Sols_solsDepth = dtb__59 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__57); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__58)); f_Sols_solsDepth = dtb__59 }
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 489 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__60, dtb__61, dtb__62) -> false
  | C_Term_TBool (dtb__63) -> false
  | C_Term_TStr (dtb__64) -> false
  | C_Term_TInt (dtb__65) -> false
  | C_Term_TCase (dtb__66, dtb__67) -> false
  | C_Term_TRecUpd (dtb__68, dtb__69, dtb__70, dtb__71, dtb__72) -> false
  | C_Term_TProj (dtb__73, dtb__74, dtb__75, dtb__76, dtb__77) -> false
  | C_Term_TRecord (dtb__78, dtb__79) -> false
  | C_Term_TMk (dtb__80, dtb__81) -> false
  | C_Term_TNat (dtb__82) -> false
  | C_Term_TCon (dtb__83, dtb__84) -> false
  | C_Term_TApp (dtb__85, dtb__86, dtb__87) -> false
  | C_Term_TLam (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> false
  | C_Term_TPi (dtb__93, dtb__94, dtb__95, dtb__96, dtb__97) -> false
  | C_Term_TType (dtb__98) -> false
  | C_Term_TMeta (dtb__99) -> false
  | C_Term_TVar (dtb__100, dtb__101, dtb__102) -> false
  | C_Term_TGlobal (dtb__103) -> ((B_dData_dList.v_memName dtb__103) mc0)
  | C_Term_TFloat (dtb__104) -> true
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vuna/Compiler/Core/Term.vuna"
let v_globalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TFloat (dtb__105) -> mc0
  | C_Term_TIf (dtb__106, dtb__107, dtb__108) -> mc0
  | C_Term_TBool (dtb__109) -> mc0
  | C_Term_TStr (dtb__110) -> mc0
  | C_Term_TInt (dtb__111) -> mc0
  | C_Term_TCase (dtb__112, dtb__113) -> mc0
  | C_Term_TRecUpd (dtb__114, dtb__115, dtb__116, dtb__117, dtb__118) -> mc0
  | C_Term_TProj (dtb__119, dtb__120, dtb__121, dtb__122, dtb__123) -> mc0
  | C_Term_TMk (dtb__124, dtb__125) -> mc0
  | C_Term_TNat (dtb__126) -> mc0
  | C_Term_TCon (dtb__127, dtb__128) -> mc0
  | C_Term_TApp (dtb__129, dtb__130, dtb__131) -> mc0
  | C_Term_TLam (dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> mc0
  | C_Term_TPi (dtb__137, dtb__138, dtb__139, dtb__140, dtb__141) -> mc0
  | C_Term_TType (dtb__142) -> mc0
  | C_Term_TMeta (dtb__143) -> mc0
  | C_Term_TVar (dtb__144, dtb__145, dtb__146) -> mc0
  | C_Term_TRecord (dtb__147, dtb__148) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__147, B_dData_dList.C_List_Nil)))
  | C_Term_TGlobal (dtb__149) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__149, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 597 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__150) -> (mc0 = dtb__150)
  | _ -> false
))

# 602 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__151)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> (B_dData_dPair.v_firstOf dtb__152)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__153)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> (B_dData_dPair.v_firstOf dtb__154)
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (B_dData_dPair.v_secondOf dtb__155)
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
))

# 640 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> dtb__156
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamLinearClosure; B_dData_dPair.f_Pair_second = tys }))))

# 649 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 652 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 756 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__157) -> (match ((resolve depth) dtb__157) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__158)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__159, dtb__160, dtb__161, dtb__162, dtb__163) -> (C_Term_TPi (dtb__159, dtb__160, dtb__161, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__162), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__163)))
  | C_Term_TLam (dtb__164, dtb__165, dtb__166, dtb__167, dtb__168) -> (C_Term_TLam (dtb__164, dtb__165, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__166), dtb__167, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__168)))
  | C_Term_TApp (dtb__169, dtb__170, dtb__171) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__169), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__170), dtb__171))
  | C_Term_TCon (dtb__172, dtb__173) -> (C_Term_TCon (dtb__172, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__173)))
  | C_Term_TMk (dtb__174, dtb__175) -> (C_Term_TMk (dtb__174, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__175)))
  | C_Term_TRecord (dtb__176, dtb__177) -> (C_Term_TRecord (dtb__176, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__177)))
  | C_Term_TProj (dtb__178, dtb__179, dtb__180, dtb__181, dtb__182) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__178), dtb__179, dtb__180, dtb__181, dtb__182))
  | C_Term_TRecUpd (dtb__183, dtb__184, dtb__185, dtb__186, dtb__187) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__183), dtb__184, dtb__185, dtb__186, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__185))) dtb__187)))
  | C_Term_TCase (dtb__188, dtb__189) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__188), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__189)))
  | C_Term_TIf (dtb__190, dtb__191, dtb__192) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__190), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__191), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__192)))
  | C_Term_TInt (dtb__193) -> t
  | C_Term_TNat (dtb__194) -> t
  | C_Term_TStr (dtb__195) -> t
  | C_Term_TBool (dtb__196) -> t
  | C_Term_TFloat (dtb__197) -> t
  | C_Term_TVar (dtb__198, dtb__199, dtb__200) -> t
  | C_Term_TGlobal (dtb__201) -> t
  | C_Term_TType (dtb__202) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 785 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (match dtb__203 with
  | { B_dData_dPair.f_Pair_first = dtb__205; B_dData_dPair.f_Pair_second = dtb__206 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((((v_substMetasFuel mc0) mc1) mc2) dtb__205); B_dData_dPair.f_Pair_second = dtb__206 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__204)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 790 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (let tys = (B_dData_dPair.v_secondOf dtb__207) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__207); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) (B_dData_dPair.v_firstOf tys)); B_dData_dPair.f_Pair_second = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) (B_dData_dPair.v_secondOf tys)) } })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 798 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__208; f_CaseAlt_caseAltBinders = dtb__209; f_CaseAlt_caseAltBody = dtb__210 } -> { f_CaseAlt_caseAltName = dtb__208; f_CaseAlt_caseAltBinders = dtb__209; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__209))) dtb__210) }
  | _ -> failwith "DT: impossible branch"
))

# 809 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 845 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 848 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__211, dtb__212, dtb__213, dtb__214, dtb__215) -> (1 + (v_countPis dtb__215))
  | _ -> 0
))

# 868 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__216, dtb__217, dtb__218, dtb__219, dtb__220) -> (1 + (v_countLams dtb__220))
  | _ -> 0
))

# 876 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__221, dtb__222, dtb__223) -> (dtb__222 >= mc0)
  | _ -> false
))

# 891 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__224, dtb__225, dtb__226) -> (dtb__225 < 0)
  | _ -> false
))

# 974 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__227) -> true
  | _ -> false
))

# 978 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__228) -> (B_dData_dMaybe.C_Maybe_Just (dtb__228))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1102 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | { B_dData_dPair.f_Pair_first = dtb__231; B_dData_dPair.f_Pair_second = dtb__232 } -> (String.concat "" [" "; dtb__231; (v_showBinders dtb__230)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1109 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> (if (dtb__233 = 34) then ("\\\"" ^ (v_showCoreChars dtb__234)) else (if (dtb__233 = 92) then ("\\\\" ^ (v_showCoreChars dtb__234)) else (if (dtb__233 = 10) then ("\\n" ^ (v_showCoreChars dtb__234)) else (if (dtb__233 = 9) then ("\\t" ^ (v_showCoreChars dtb__234)) else (if (dtb__233 = 13) then ("\\r" ^ (v_showCoreChars dtb__234)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__233, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__234)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1106 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 165 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__235; f_Binder_binderRig = dtb__236; f_Binder_binderSpan = dtb__237 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__238; f_Binder_binderRig = dtb__239; f_Binder_binderSpan = dtb__240 } -> dtb__239
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__241; f_Binder_binderRig = dtb__242; f_Binder_binderSpan = dtb__243 } -> dtb__243
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__244; f_CaseAlt_caseAltBinders = dtb__245; f_CaseAlt_caseAltBody = dtb__246 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__247; f_CaseAlt_caseAltBinders = dtb__248; f_CaseAlt_caseAltBody = dtb__249 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__250; f_CaseAlt_caseAltBinders = dtb__251; f_CaseAlt_caseAltBody = dtb__252 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__253), (v_termSizeAltTerms dtb__254)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__255, dtb__256, dtb__257) -> (B_dData_dList.C_List__x58__x58_ (dtb__255, (B_dData_dList.C_List__x58__x58_ (dtb__256, (B_dData_dList.C_List__x58__x58_ (dtb__257, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__258, dtb__259, dtb__260, dtb__261, dtb__262) -> (B_dData_dList.C_List__x58__x58_ (dtb__258, (B_dData_dList.C_List__x58__x58_ (dtb__262, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__263, dtb__264, dtb__265, dtb__266, dtb__267) -> (B_dData_dList.C_List__x58__x58_ (dtb__263, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__268, dtb__269) -> (B_dData_dList.C_List__x58__x58_ (dtb__268, (v_termSizeAltTerms dtb__269)))
  | C_Term_TRecord (dtb__270, dtb__271) -> (v_termSizeArgTerms dtb__271)
  | C_Term_TMk (dtb__272, dtb__273) -> (v_termSizeArgTerms dtb__273)
  | C_Term_TNat (dtb__274) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__275, dtb__276) -> (v_termSizeArgTerms dtb__276)
  | C_Term_TApp (dtb__277, dtb__278, dtb__279) -> (B_dData_dList.C_List__x58__x58_ (dtb__277, (B_dData_dList.C_List__x58__x58_ (dtb__278, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__280, dtb__281, dtb__282, dtb__283, dtb__284) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__282)) (B_dData_dList.C_List__x58__x58_ (dtb__284, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__285, dtb__286, dtb__287, dtb__288, dtb__289) -> (B_dData_dList.C_List__x58__x58_ (dtb__288, (B_dData_dList.C_List__x58__x58_ (dtb__289, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__290) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__291) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__292) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__293) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__294) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__295) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__296) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__297, dtb__298, dtb__299) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__300, dtb__301) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__300)) dtb__301))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 327 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__302, dtb__303, dtb__304) -> (B_dData_dList.C_List__x58__x58_ (dtb__302, (B_dData_dList.C_List__x58__x58_ (dtb__303, (B_dData_dList.C_List__x58__x58_ (dtb__304, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__305, dtb__306, dtb__307, dtb__308, dtb__309) -> (B_dData_dList.C_List__x58__x58_ (dtb__305, (B_dData_dList.C_List__x58__x58_ (dtb__309, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__310, dtb__311, dtb__312, dtb__313, dtb__314) -> (B_dData_dList.C_List__x58__x58_ (dtb__310, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__315, dtb__316) -> (B_dData_dList.C_List__x58__x58_ (dtb__315, ((B_dData_dList.v_map v_caseAltBody) dtb__316)))
  | C_Term_TRecord (dtb__317, dtb__318) -> (v_termValueArgTerms dtb__318)
  | C_Term_TMk (dtb__319, dtb__320) -> (v_termValueArgTerms dtb__320)
  | C_Term_TNat (dtb__321) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__322, dtb__323) -> (v_termValueArgTerms dtb__323)
  | C_Term_TApp (dtb__324, dtb__325, dtb__326) -> (B_dData_dList.C_List__x58__x58_ (dtb__324, (B_dData_dList.C_List__x58__x58_ (dtb__325, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__327, dtb__328, dtb__329, dtb__330, dtb__331) -> (B_dData_dList.C_List__x58__x58_ (dtb__331, B_dData_dList.C_List_Nil))
  | C_Term_TPi (dtb__332, dtb__333, dtb__334, dtb__335, dtb__336) -> (B_dData_dList.C_List__x58__x58_ (dtb__335, (B_dData_dList.C_List__x58__x58_ (dtb__336, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__337) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__338) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__339) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__340) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__341) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__342) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__343) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__344, dtb__345, dtb__346) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 355 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__347, dtb__348) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__347)) dtb__348)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 362 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (if ((v_termAnyPlain mc0) dtb__349) then true else ((v_termAnyPlainList mc0) dtb__350))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__351) -> (match ((v_solsLookup dtb__351) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__353, dtb__354, dtb__355) -> false
  | C_Term_TGlobal (dtb__356) -> false
  | C_Term_TType (dtb__357) -> false
  | C_Term_TPi (dtb__358, dtb__359, dtb__360, dtb__361, dtb__362) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__361) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__362))
  | C_Term_TLam (dtb__363, dtb__364, dtb__365, dtb__366, dtb__367) -> (let tys = (let nd_uscrut8 = dtb__365 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__368) -> (match dtb__368 with
  | { B_dData_dPair.f_Pair_first = dtb__369; B_dData_dPair.f_Pair_second = dtb__370 } -> (match dtb__370 with
  | { B_dData_dPair.f_Pair_first = dtb__371; B_dData_dPair.f_Pair_second = dtb__372 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__371) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__372))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__367)))
  | C_Term_TApp (dtb__373, dtb__374, dtb__375) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__373) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__374))
  | C_Term_TCon (dtb__376, dtb__377) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__377)
  | C_Term_TNat (dtb__378) -> false
  | C_Term_TMk (dtb__379, dtb__380) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__380)
  | C_Term_TRecord (dtb__381, dtb__382) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__382)
  | C_Term_TProj (dtb__383, dtb__384, dtb__385, dtb__386, dtb__387) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__383)
  | C_Term_TRecUpd (dtb__388, dtb__389, dtb__390, dtb__391, dtb__392) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__388) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__392))
  | C_Term_TCase (dtb__393, dtb__394) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__393) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__394))
  | C_Term_TInt (dtb__395) -> false
  | C_Term_TStr (dtb__396) -> false
  | C_Term_TFloat (dtb__397) -> false
  | C_Term_TBool (dtb__398) -> false
  | C_Term_TIf (dtb__399, dtb__400, dtb__401) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__399) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__400)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__401))
  | _ -> failwith "DT: impossible branch"
)))
# 462 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__402)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 466 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__403, dtb__404) -> (match dtb__403 with
  | { B_dData_dPair.f_Pair_first = dtb__405; B_dData_dPair.f_Pair_second = dtb__406 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__405) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__404))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 475 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__407)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__408))
  | _ -> failwith "DT: impossible branch"
)))

# 423 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 486 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 510 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 544 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 547 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__409) -> false
  | C_Term_TIf (dtb__410, dtb__411, dtb__412) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__410) then true else (((v_termAnyScoped mc0) mc1) dtb__411)) then true else (((v_termAnyScoped mc0) mc1) dtb__412))
  | C_Term_TBool (dtb__413) -> false
  | C_Term_TStr (dtb__414) -> false
  | C_Term_TInt (dtb__415) -> false
  | C_Term_TCase (dtb__416, dtb__417) -> (if (((v_termAnyScoped mc0) mc1) dtb__416) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__417))
  | C_Term_TRecUpd (dtb__418, dtb__419, dtb__420, dtb__421, dtb__422) -> (if (((v_termAnyScoped mc0) mc1) dtb__418) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__420))) dtb__422))
  | C_Term_TProj (dtb__423, dtb__424, dtb__425, dtb__426, dtb__427) -> (((v_termAnyScoped mc0) mc1) dtb__423)
  | C_Term_TRecord (dtb__428, dtb__429) -> (((v_termAnyScopedArgs mc0) mc1) dtb__429)
  | C_Term_TMk (dtb__430, dtb__431) -> (((v_termAnyScopedArgs mc0) mc1) dtb__431)
  | C_Term_TNat (dtb__432) -> false
  | C_Term_TCon (dtb__433, dtb__434) -> (((v_termAnyScopedArgs mc0) mc1) dtb__434)
  | C_Term_TApp (dtb__435, dtb__436, dtb__437) -> (if (((v_termAnyScoped mc0) mc1) dtb__435) then true else (((v_termAnyScoped mc0) mc1) dtb__436))
  | C_Term_TLam (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__440) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__442))
  | C_Term_TPi (dtb__443, dtb__444, dtb__445, dtb__446, dtb__447) -> (if (((v_termAnyScoped mc0) mc1) dtb__446) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__447))
  | C_Term_TType (dtb__448) -> false
  | C_Term_TGlobal (dtb__449) -> false
  | C_Term_TMeta (dtb__450) -> false
  | C_Term_TVar (dtb__451, dtb__452, dtb__453) -> false
  | _ -> failwith "DT: impossible branch"
))
# 573 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__454) -> (if (((v_termAnyScopedMaybe mc0) mc1) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__454))) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__454))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 579 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__455) -> (((v_termAnyScoped mc0) mc1) dtb__455)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 583 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__456, dtb__457) -> (match dtb__456 with
  | { B_dData_dPair.f_Pair_first = dtb__458; B_dData_dPair.f_Pair_second = dtb__459 } -> (if (((v_termAnyScoped mc0) mc1) dtb__458) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__457))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 588 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__460, dtb__461) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__460)))) (v_caseAltBody dtb__460)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__461))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 668 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__462, dtb__463) -> (match mc2 with
  | C_Term_TFloat (dtb__464) -> (C_Term_TFloat (dtb__464))
  | C_Term_TIf (dtb__465, dtb__466, dtb__467) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__465), (((v_mapTermScoped mc0) mc1) dtb__466), (((v_mapTermScoped mc0) mc1) dtb__467)))
  | C_Term_TBool (dtb__468) -> (C_Term_TBool (dtb__468))
  | C_Term_TStr (dtb__469) -> (C_Term_TStr (dtb__469))
  | C_Term_TInt (dtb__470) -> (C_Term_TInt (dtb__470))
  | C_Term_TCase (dtb__471, dtb__472) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__471), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__472)))
  | C_Term_TRecUpd (dtb__473, dtb__474, dtb__475, dtb__476, dtb__477) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__473), dtb__474, dtb__475, dtb__476, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__475))) dtb__477)))
  | C_Term_TProj (dtb__478, dtb__479, dtb__480, dtb__481, dtb__482) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__478), dtb__479, dtb__480, dtb__481, dtb__482))
  | C_Term_TRecord (dtb__483, dtb__484) -> (C_Term_TRecord (dtb__483, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__484)))
  | C_Term_TMk (dtb__485, dtb__486) -> (C_Term_TMk (dtb__485, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__486)))
  | C_Term_TNat (dtb__487) -> (C_Term_TNat (dtb__487))
  | C_Term_TCon (dtb__488, dtb__489) -> (C_Term_TCon (dtb__488, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__489)))
  | C_Term_TApp (dtb__490, dtb__491, dtb__492) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__490), (((v_mapTermScoped mc0) mc1) dtb__491), dtb__492))
  | C_Term_TLam (dtb__493, dtb__494, dtb__495, dtb__496, dtb__497) -> (let slot2 = (let nd_uscrut10 = dtb__495 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__498) -> (match dtb__498 with
  | { B_dData_dPair.f_Pair_first = dtb__499; B_dData_dPair.f_Pair_second = dtb__500 } -> (match dtb__500 with
  | { B_dData_dPair.f_Pair_first = dtb__501; B_dData_dPair.f_Pair_second = dtb__502 } -> (let bt2 = (match dtb__501 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__504) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__504)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__502 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__503) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__503)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__499; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__493, dtb__494, slot2, dtb__496, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__497))))
  | C_Term_TPi (dtb__505, dtb__506, dtb__507, dtb__508, dtb__509) -> (C_Term_TPi (dtb__505, dtb__506, dtb__507, (((v_mapTermScoped mc0) mc1) dtb__508), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__509)))
  | C_Term_TType (dtb__510) -> (C_Term_TType (dtb__510))
  | C_Term_TGlobal (dtb__511) -> (C_Term_TGlobal (dtb__511))
  | C_Term_TMeta (dtb__512) -> (C_Term_TMeta (dtb__512))
  | C_Term_TVar (dtb__513, dtb__514, dtb__515) -> (if (dtb__514 = (dtb__462 + mc1)) then dtb__463 else (C_Term_TVar (dtb__513, dtb__514, dtb__515)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__516) -> (match mc2 with
  | C_Term_TFloat (dtb__517) -> (C_Term_TFloat (dtb__517))
  | C_Term_TIf (dtb__518, dtb__519, dtb__520) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__518), (((v_mapTermScoped mc0) mc1) dtb__519), (((v_mapTermScoped mc0) mc1) dtb__520)))
  | C_Term_TBool (dtb__521) -> (C_Term_TBool (dtb__521))
  | C_Term_TStr (dtb__522) -> (C_Term_TStr (dtb__522))
  | C_Term_TInt (dtb__523) -> (C_Term_TInt (dtb__523))
  | C_Term_TCase (dtb__524, dtb__525) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__524), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__525)))
  | C_Term_TRecUpd (dtb__526, dtb__527, dtb__528, dtb__529, dtb__530) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__526), dtb__527, dtb__528, dtb__529, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__528))) dtb__530)))
  | C_Term_TProj (dtb__531, dtb__532, dtb__533, dtb__534, dtb__535) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__531), dtb__532, dtb__533, dtb__534, dtb__535))
  | C_Term_TRecord (dtb__536, dtb__537) -> (C_Term_TRecord (dtb__536, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__537)))
  | C_Term_TMk (dtb__538, dtb__539) -> (C_Term_TMk (dtb__538, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__539)))
  | C_Term_TNat (dtb__540) -> (C_Term_TNat (dtb__540))
  | C_Term_TCon (dtb__541, dtb__542) -> (C_Term_TCon (dtb__541, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__542)))
  | C_Term_TApp (dtb__543, dtb__544, dtb__545) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__543), (((v_mapTermScoped mc0) mc1) dtb__544), dtb__545))
  | C_Term_TLam (dtb__546, dtb__547, dtb__548, dtb__549, dtb__550) -> (let slot2 = (let nd_uscrut9 = dtb__548 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (match dtb__551 with
  | { B_dData_dPair.f_Pair_first = dtb__552; B_dData_dPair.f_Pair_second = dtb__553 } -> (match dtb__553 with
  | { B_dData_dPair.f_Pair_first = dtb__554; B_dData_dPair.f_Pair_second = dtb__555 } -> (let bt2 = (match dtb__554 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__557) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__557)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__555 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__556) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__556)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__552; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__546, dtb__547, slot2, dtb__549, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__550))))
  | C_Term_TPi (dtb__558, dtb__559, dtb__560, dtb__561, dtb__562) -> (C_Term_TPi (dtb__558, dtb__559, dtb__560, (((v_mapTermScoped mc0) mc1) dtb__561), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__562)))
  | C_Term_TType (dtb__563) -> (C_Term_TType (dtb__563))
  | C_Term_TGlobal (dtb__564) -> (C_Term_TGlobal (dtb__564))
  | C_Term_TMeta (dtb__565) -> (C_Term_TMeta (dtb__565))
  | C_Term_TVar (dtb__566, dtb__567, dtb__568) -> (if (dtb__567 >= mc1) then (C_Term_TVar (dtb__566, (dtb__567 + dtb__516), dtb__568)) else (C_Term_TVar (dtb__566, dtb__567, dtb__568)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 727 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 803 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 813 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 737 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 734 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 824 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__569, dtb__570, dtb__571, dtb__572, dtb__573) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__569, dtb__570, dtb__571, dtb__572, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__573))))) else (C_Term_TPi (dtb__569, dtb__570, dtb__571, dtb__572, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__573))))
  | _ -> mc4
))

# 818 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 836 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__574, dtb__575, dtb__576, dtb__577, dtb__578) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__574, dtb__575, dtb__576, dtb__577, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__578))))) else (C_Term_TPi (dtb__574, dtb__575, dtb__576, dtb__577, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__578))))
  | _ -> mc5
))

# 833 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 860 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__579, dtb__580, dtb__581, dtb__582, dtb__583) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__579, dtb__580, dtb__581, dtb__582, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__583))))) else (C_Term_TLam (dtb__579, dtb__580, dtb__581, dtb__582, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__583))))
  | _ -> mc3
))

# 857 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 873 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 881 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 888 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 895 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__584, dtb__585) -> (match dtb__584 with
  | { B_dData_dPair.f_Pair_first = dtb__586; B_dData_dPair.f_Pair_second = dtb__587 } -> (if (v_hasNegativeVar dtb__586) then true else (v_anyNegativeVarArgs dtb__585))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 899 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__588, dtb__589) -> (if (v_hasNegativeVar (v_caseAltBody dtb__588)) then true else (v_anyNegativeVarAlts dtb__589))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__590, dtb__591, dtb__592) -> (String.concat "" ["if "; (v_showTerm dtb__590); " then "; (v_showTerm dtb__591); " else "; (v_showTerm dtb__592)])
  | C_Term_TBool (dtb__593) -> (if dtb__593 then "True" else "False")
  | C_Term_TFloat (dtb__594) -> dtb__594
  | C_Term_TStr (dtb__595) -> (v_showCoreString dtb__595)
  | C_Term_TNat (dtb__596) -> (string_of_int dtb__596)
  | C_Term_TInt (dtb__597) -> (string_of_int dtb__597)
  | C_Term_TCase (dtb__598, dtb__599) -> (String.concat "" ["case "; (v_showTerm dtb__598); " of "; (v_showCoreAlts dtb__599)])
  | C_Term_TRecUpd (dtb__600, dtb__601, dtb__602, dtb__603, dtb__604) -> (String.concat "" [(v_showTerm dtb__600); " with "; dtb__601; " "; (v_showTerm dtb__604)])
  | C_Term_TProj (dtb__605, dtb__606, dtb__607, dtb__608, dtb__609) -> (String.concat "" [(v_showTerm dtb__605); "."; dtb__606; "#"; (string_of_int dtb__609)])
  | C_Term_TRecord (dtb__610, dtb__611) -> ((v_recordAppShow dtb__610) dtb__611)
  | C_Term_TMk (dtb__612, dtb__613) -> (String.concat "" ["("; dtb__612; (v_showArgTerms dtb__613); ")"])
  | C_Term_TCon (dtb__614, dtb__615) -> (String.concat "" ["("; dtb__614; (v_showArgTerms dtb__615); ")"])
  | C_Term_TApp (dtb__616, dtb__617, dtb__618) -> (String.concat "" ["("; (v_showTerm dtb__616); " "; (v_showTerm dtb__617); ")"])
  | C_Term_TLam (dtb__619, dtb__620, dtb__621, dtb__622, dtb__623) -> (String.concat "" ["\\"; dtb__619; " => "; (v_showTerm dtb__623)])
  | C_Term_TPi (dtb__624, dtb__625, dtb__626, dtb__627, dtb__628) -> (if (dtb__624 = "_") then (String.concat "" [(v_showTerm dtb__627); " -> "; (v_showTerm dtb__628)]) else (if dtb__625 then (String.concat "" ["{"; dtb__624; " : "; (v_showTerm dtb__627); "} -> "; (v_showTerm dtb__628)]) else (String.concat "" ["("; dtb__624; " : "; (v_showTerm dtb__627); ") -> "; (v_showTerm dtb__628)])))
  | C_Term_TType (dtb__629) -> (if ((v_levelToInt dtb__629) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__629))))
  | C_Term_TGlobal (dtb__630) -> dtb__630
  | C_Term_TMeta (dtb__631) -> ("?" ^ (string_of_int dtb__631))
  | C_Term_TVar (dtb__632, dtb__633, dtb__634) -> dtb__632
  | _ -> failwith "DT: impossible branch"
))
# 1082 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__635, dtb__636) -> (match dtb__635 with
  | { B_dData_dPair.f_Pair_first = dtb__637; B_dData_dPair.f_Pair_second = dtb__638 } -> (String.concat "" [" "; (v_showTerm dtb__637); (v_showArgTerms dtb__636)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1087 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__639, dtb__640) -> (match dtb__639 with
  | { B_dData_dPair.f_Pair_first = dtb__641; B_dData_dPair.f_Pair_second = dtb__642 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__641); ")"])) dtb__640)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1097 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__643, dtb__644) -> (String.concat "" [(v_caseAltName dtb__643); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__643))); " => "; (v_showTerm (v_caseAltBody dtb__643)); " | "; (v_showCoreAlts dtb__644)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1057 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1066 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__645, dtb__646) -> ((v_showSigAppText dtb__645) dtb__646)
  | C_Term_TCon (dtb__647, dtb__648) -> (match dtb__648 with
  | B_dData_dList.C_List_Nil -> dtb__647
  | _ -> (String.concat "" ["("; dtb__647; (v_showSigArgs dtb__648); ")"])
)
  | C_Term_TApp (dtb__649, dtb__650, dtb__651) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__649); " "; (v_showSigParenIfPi dtb__650); ")"])
  | C_Term_TPi (dtb__652, dtb__653, dtb__654, dtb__655, dtb__656) -> ((((v_showPiSig dtb__652) dtb__653) dtb__655) dtb__656)
  | _ -> (v_showTerm mc0)
))
# 1074 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__657, dtb__658, dtb__659, dtb__660, dtb__661) -> (String.concat "" ["("; ((((v_showPiSig dtb__657) dtb__658) dtb__660) dtb__661); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1078 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__662, dtb__663) -> (match dtb__662 with
  | { B_dData_dPair.f_Pair_first = dtb__664; B_dData_dPair.f_Pair_second = dtb__665 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__664); (v_showSigArgs dtb__663)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1092 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__666, dtb__667) -> (match dtb__666 with
  | { B_dData_dPair.f_Pair_first = dtb__668; B_dData_dPair.f_Pair_second = dtb__669 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__668); ")"])) dtb__667)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__670; f_Closure_closureBody = dtb__671 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__672; f_Closure_closureBody = dtb__673 } -> dtb__673
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__674; f_VCaseAlt_vCaseAltBinders = dtb__675; f_VCaseAlt_vCaseAltClosure = dtb__676 } -> dtb__674
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__677; f_VCaseAlt_vCaseAltBinders = dtb__678; f_VCaseAlt_vCaseAltClosure = dtb__679 } -> dtb__678
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__680; f_VCaseAlt_vCaseAltBinders = dtb__681; f_VCaseAlt_vCaseAltClosure = dtb__682 } -> dtb__682
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__683, dtb__684) -> (match ((v_solsLookup dtb__683) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__685) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__685)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__686) -> (match dtb__686 with
  | C_Neutral_NVar (dtb__687, dtb__688, dtb__689) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__689)
  | C_Neutral_NGlobal (dtb__690, dtb__691) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__691)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__692, dtb__693, dtb__694, dtb__695, dtb__696) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__695) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__696))
  | C_Value_VLam (dtb__697, dtb__698, dtb__699) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__699)
  | C_Value_VCon (dtb__700, dtb__701) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__701)
  | C_Value_VNat (dtb__702) -> false
  | C_Value_VApp (dtb__703, dtb__704) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__703) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__704))
  | C_Value_VCase (dtb__705, dtb__706) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__705) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__706))
  | C_Value_VProj (dtb__707, dtb__708, dtb__709, dtb__710, dtb__711) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__707)
  | C_Value_VIf (dtb__712, dtb__713, dtb__714) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__712) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__713)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__714))
  | C_Value_VType (dtb__715) -> false
  | C_Value_VInt (dtb__716) -> false
  | C_Value_VStr (dtb__717) -> false
  | C_Value_VBool (dtb__718) -> false
  | C_Value_VFloat (dtb__719) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 941 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__720, dtb__721) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__720) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__721))
  | _ -> failwith "DT: impossible branch"
)))
# 950 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__722, dtb__723) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__722)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__723))
  | _ -> failwith "DT: impossible branch"
)))
# 962 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__724; f_Closure_closureBody = dtb__725 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__724) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__725))
  | _ -> failwith "DT: impossible branch"
)))

# 905 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 938 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 959 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 986 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__726) -> false
  | C_Value_VFloat (dtb__727) -> false
  | C_Value_VStr (dtb__728) -> false
  | C_Value_VNat (dtb__729) -> false
  | C_Value_VInt (dtb__730) -> false
  | C_Value_VType (dtb__731) -> false
  | C_Value_VIf (dtb__732, dtb__733, dtb__734) -> (if (if (((v_levelEscapes mc0) mc1) dtb__732) then true else (((v_levelEscapes mc0) mc1) dtb__733)) then true else (((v_levelEscapes mc0) mc1) dtb__734))
  | C_Value_VProj (dtb__735, dtb__736, dtb__737, dtb__738, dtb__739) -> (((v_levelEscapes mc0) mc1) dtb__735)
  | C_Value_VCase (dtb__740, dtb__741) -> (if (((v_levelEscapes mc0) mc1) dtb__740) then true else ((v_levelEscapesAlts mc0) dtb__741))
  | C_Value_VApp (dtb__742, dtb__743) -> (if (((v_levelEscapes mc0) mc1) dtb__742) then true else (((v_levelEscapes mc0) mc1) dtb__743))
  | C_Value_VCon (dtb__744, dtb__745) -> ((v_levelEscapesList mc0) dtb__745)
  | C_Value_VMeta (dtb__746, dtb__747) -> ((v_levelEscapesList mc0) dtb__747)
  | C_Value_VLam (dtb__748, dtb__749, dtb__750) -> ((v_levelEscapesClo mc0) dtb__750)
  | C_Value_VPi (dtb__751, dtb__752, dtb__753, dtb__754, dtb__755) -> (if (((v_levelEscapes mc0) mc1) dtb__754) then true else ((v_levelEscapesClo mc0) dtb__755))
  | C_Value_VNeutral (dtb__756) -> (match dtb__756 with
  | C_Neutral_NVar (dtb__757, dtb__758, dtb__759) -> (if (dtb__758 >= mc0) then true else ((v_levelEscapesList mc0) dtb__759))
  | C_Neutral_NGlobal (dtb__760, dtb__761) -> ((v_levelEscapesList mc0) dtb__761)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1010 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__762, dtb__763) -> (if (((v_levelEscapes mc0) 0) dtb__762) then true else ((v_levelEscapesList mc0) dtb__763))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1014 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__764; f_Closure_closureBody = dtb__765 } -> ((v_levelEscapesList mc0) dtb__764)
  | _ -> failwith "DT: impossible branch"
))
# 1019 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__766, dtb__767) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__766)) then true else ((v_levelEscapesAlts mc0) dtb__767))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__768; f_Sols_solsList = dtb__769; f_Sols_solsDepth = dtb__770 } -> dtb__768
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__771; f_Sols_solsList = dtb__772; f_Sols_solsDepth = dtb__773 } -> dtb__772
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__774; f_Sols_solsList = dtb__775; f_Sols_solsDepth = dtb__776 } -> dtb__776
  | _ -> failwith "DT: impossible branch"
))
