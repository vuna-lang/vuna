open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TNat of (int)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Value) * (t_Value) | C_Value_VFloat of (float) | C_Value_VNat of (int)
and t_VCaseAlt = { f_VCaseAlt_vCaseAltName : string; f_VCaseAlt_vCaseAltBinders : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_VCaseAlt_vCaseAltClosure : t_Closure }
and t_Sols = { f_Sols_solsTbl : (int, t_Value) B_dContainer_dHashMap.t_HashMap; f_Sols_solsList : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Sols_solsDepth : (int, int) B_dContainer_dHashMap.t_HashMap }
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
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderNameOf b); B_dData_dTuple.f_Tuple2_t2_u1 = (v_binderRigOf b) })

# 183 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 236 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 243 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (C_Term_TGlobal (dtb__19)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 240 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 249 "Vuna/Compiler/Core/Term.vuna"
let rec v_spineOfType = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TGlobal (dtb__24) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__24; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | C_Term_TRecord (dtb__25, dtb__26) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__26) }
  | C_Term_TApp (dtb__27, dtb__28, dtb__29) -> (match (v_spineOfType dtb__27) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__31 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__31) (B_dData_dList.C_List__x58__x58_ (dtb__28, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 258 "Vuna/Compiler/Core/Term.vuna"
let rec v_resultSpine = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> (v_resultSpine dtb__36)
  | _ -> (v_spineOfType mc0)
))

# 274 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 305 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (B_dData_dList.C_List__x58__x58_ (dtb__39, (v_termSizeArgTerms dtb__38)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dList.C_List__x58__x58_ (dtb__41, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (match dtb__42 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__43; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__44; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__45 } -> ((B_dData_dList.v_append (v_termSizeMaybeTerms dtb__44)) (v_termSizeMaybeTerms dtb__45))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (match dtb__46 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (B_dData_dList.C_List__x58__x58_ (dtb__48, (v_termValueArgTerms dtb__47)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 369 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 373 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (if (mc0 = dtb__52) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_metaLookupList mc0) dtb__51))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 395 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) })

# 399 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 403 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__54; f_Sols_solsList = dtb__55; f_Sols_solsDepth = dtb__56 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__56)
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__57; f_Sols_solsList = dtb__58; f_Sols_solsDepth = dtb__59 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__57)
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__60; f_Sols_solsList = dtb__61; f_Sols_solsDepth = dtb__62 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__60); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__61)); f_Sols_solsDepth = dtb__62 }
  | _ -> failwith "DT: impossible branch"
))

# 416 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 488 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__63, dtb__64, dtb__65) -> false
  | C_Term_TBool (dtb__66) -> false
  | C_Term_TStr (dtb__67) -> false
  | C_Term_TInt (dtb__68) -> false
  | C_Term_TCase (dtb__69, dtb__70) -> false
  | C_Term_TRecUpd (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> false
  | C_Term_TProj (dtb__76, dtb__77, dtb__78, dtb__79, dtb__80) -> false
  | C_Term_TRecord (dtb__81, dtb__82) -> false
  | C_Term_TMk (dtb__83, dtb__84) -> false
  | C_Term_TNat (dtb__85) -> false
  | C_Term_TCon (dtb__86, dtb__87) -> false
  | C_Term_TApp (dtb__88, dtb__89, dtb__90) -> false
  | C_Term_TLam (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> false
  | C_Term_TPi (dtb__96, dtb__97, dtb__98, dtb__99, dtb__100) -> false
  | C_Term_TType (dtb__101) -> false
  | C_Term_TMeta (dtb__102) -> false
  | C_Term_TVar (dtb__103, dtb__104, dtb__105) -> false
  | C_Term_TGlobal (dtb__106) -> ((B_dData_dList.v_memName dtb__106) mc0)
  | C_Term_TFloat (dtb__107) -> true
  | _ -> failwith "DT: impossible branch"
))

# 512 "Vuna/Compiler/Core/Term.vuna"
let v_globalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TFloat (dtb__108) -> mc0
  | C_Term_TIf (dtb__109, dtb__110, dtb__111) -> mc0
  | C_Term_TBool (dtb__112) -> mc0
  | C_Term_TStr (dtb__113) -> mc0
  | C_Term_TInt (dtb__114) -> mc0
  | C_Term_TCase (dtb__115, dtb__116) -> mc0
  | C_Term_TRecUpd (dtb__117, dtb__118, dtb__119, dtb__120, dtb__121) -> mc0
  | C_Term_TProj (dtb__122, dtb__123, dtb__124, dtb__125, dtb__126) -> mc0
  | C_Term_TMk (dtb__127, dtb__128) -> mc0
  | C_Term_TNat (dtb__129) -> mc0
  | C_Term_TCon (dtb__130, dtb__131) -> mc0
  | C_Term_TApp (dtb__132, dtb__133, dtb__134) -> mc0
  | C_Term_TLam (dtb__135, dtb__136, dtb__137, dtb__138, dtb__139) -> mc0
  | C_Term_TPi (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> mc0
  | C_Term_TType (dtb__145) -> mc0
  | C_Term_TMeta (dtb__146) -> mc0
  | C_Term_TVar (dtb__147, dtb__148, dtb__149) -> mc0
  | C_Term_TRecord (dtb__150, dtb__151) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__150, B_dData_dList.C_List_Nil)))
  | C_Term_TGlobal (dtb__152) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__152, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 533 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 595 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__153) -> (mc0 = dtb__153)
  | _ -> false
))

# 600 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__154)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (match dtb__155 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__156; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__157; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__158 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (match dtb__159 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__160; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__161; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__162 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__162 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (B_dData_dTuple_dOps.v_firstOf dtb__163)
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (B_dData_dTuple_dOps.v_secondOf dtb__164)
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
))

# 638 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> dtb__165
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamLinearClosure; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf tys); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf tys) }))))

# 647 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 650 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 754 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__166) -> (match ((resolve depth) dtb__166) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__167)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> (C_Term_TPi (dtb__168, dtb__169, dtb__170, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__171), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__172)))
  | C_Term_TLam (dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> (C_Term_TLam (dtb__173, dtb__174, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__175), dtb__176, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__177)))
  | C_Term_TApp (dtb__178, dtb__179, dtb__180) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__178), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__179), dtb__180))
  | C_Term_TCon (dtb__181, dtb__182) -> (C_Term_TCon (dtb__181, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__182)))
  | C_Term_TMk (dtb__183, dtb__184) -> (C_Term_TMk (dtb__183, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__184)))
  | C_Term_TRecord (dtb__185, dtb__186) -> (C_Term_TRecord (dtb__185, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__186)))
  | C_Term_TProj (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__187), dtb__188, dtb__189, dtb__190, dtb__191))
  | C_Term_TRecUpd (dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__192), dtb__193, dtb__194, dtb__195, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__194))) dtb__196)))
  | C_Term_TCase (dtb__197, dtb__198) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__197), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__198)))
  | C_Term_TIf (dtb__199, dtb__200, dtb__201) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__199), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__200), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__201)))
  | C_Term_TInt (dtb__202) -> t
  | C_Term_TNat (dtb__203) -> t
  | C_Term_TStr (dtb__204) -> t
  | C_Term_TBool (dtb__205) -> t
  | C_Term_TFloat (dtb__206) -> t
  | C_Term_TVar (dtb__207, dtb__208, dtb__209) -> t
  | C_Term_TGlobal (dtb__210) -> t
  | C_Term_TType (dtb__211) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 783 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetasFuel mc0) mc1) mc2) dtb__214); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__213)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 788 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (match dtb__216 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__217; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__218; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__219 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__217; B_dData_dTuple.f_Tuple3_t3_u1 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) dtb__218); B_dData_dTuple.f_Tuple3_t3_u2 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) dtb__219) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 794 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__220; f_CaseAlt_caseAltBinders = dtb__221; f_CaseAlt_caseAltBody = dtb__222 } -> { f_CaseAlt_caseAltName = dtb__220; f_CaseAlt_caseAltBinders = dtb__221; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__221))) dtb__222) }
  | _ -> failwith "DT: impossible branch"
))

# 805 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 841 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 844 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227) -> (1 + (v_countPis dtb__227))
  | _ -> 0
))

# 864 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> (1 + (v_countLams dtb__232))
  | _ -> 0
))

# 872 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__233, dtb__234, dtb__235) -> (dtb__234 >= mc0)
  | _ -> false
))

# 887 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__236, dtb__237, dtb__238) -> (dtb__237 < 0)
  | _ -> false
))

# 970 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__239) -> true
  | _ -> false
))

# 974 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__240) -> (B_dData_dMaybe.C_Maybe_Just (dtb__240))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1098 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (match dtb__241 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__243; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__244 } -> (String.concat "" [" "; dtb__243; (v_showBinders dtb__242)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1105 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> (if (dtb__245 = 34) then ("\\\"" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 92) then ("\\\\" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 10) then ("\\n" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 9) then ("\\t" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 13) then ("\\r" ^ (v_showCoreChars dtb__246)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__245, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__246)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1102 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 165 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__247; f_Binder_binderRig = dtb__248; f_Binder_binderSpan = dtb__249 } -> dtb__247
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__250; f_Binder_binderRig = dtb__251; f_Binder_binderSpan = dtb__252 } -> dtb__251
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__253; f_Binder_binderRig = dtb__254; f_Binder_binderSpan = dtb__255 } -> dtb__255
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__256; f_CaseAlt_caseAltBinders = dtb__257; f_CaseAlt_caseAltBody = dtb__258 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__259; f_CaseAlt_caseAltBinders = dtb__260; f_CaseAlt_caseAltBody = dtb__261 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__262; f_CaseAlt_caseAltBinders = dtb__263; f_CaseAlt_caseAltBody = dtb__264 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__265, dtb__266) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__265), (v_termSizeAltTerms dtb__266)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__267, dtb__268, dtb__269) -> (B_dData_dList.C_List__x58__x58_ (dtb__267, (B_dData_dList.C_List__x58__x58_ (dtb__268, (B_dData_dList.C_List__x58__x58_ (dtb__269, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__270, dtb__271, dtb__272, dtb__273, dtb__274) -> (B_dData_dList.C_List__x58__x58_ (dtb__270, (B_dData_dList.C_List__x58__x58_ (dtb__274, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__275, dtb__276, dtb__277, dtb__278, dtb__279) -> (B_dData_dList.C_List__x58__x58_ (dtb__275, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__280, dtb__281) -> (B_dData_dList.C_List__x58__x58_ (dtb__280, (v_termSizeAltTerms dtb__281)))
  | C_Term_TRecord (dtb__282, dtb__283) -> (v_termSizeArgTerms dtb__283)
  | C_Term_TMk (dtb__284, dtb__285) -> (v_termSizeArgTerms dtb__285)
  | C_Term_TNat (dtb__286) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__287, dtb__288) -> (v_termSizeArgTerms dtb__288)
  | C_Term_TApp (dtb__289, dtb__290, dtb__291) -> (B_dData_dList.C_List__x58__x58_ (dtb__289, (B_dData_dList.C_List__x58__x58_ (dtb__290, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__292, dtb__293, dtb__294, dtb__295, dtb__296) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__294)) (B_dData_dList.C_List__x58__x58_ (dtb__296, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__297, dtb__298, dtb__299, dtb__300, dtb__301) -> (B_dData_dList.C_List__x58__x58_ (dtb__300, (B_dData_dList.C_List__x58__x58_ (dtb__301, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__302) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__303) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__304) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__305) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__306) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__307) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__308) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__309, dtb__310, dtb__311) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__312)) dtb__313))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 326 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__314, dtb__315, dtb__316) -> (B_dData_dList.C_List__x58__x58_ (dtb__314, (B_dData_dList.C_List__x58__x58_ (dtb__315, (B_dData_dList.C_List__x58__x58_ (dtb__316, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__317, dtb__318, dtb__319, dtb__320, dtb__321) -> (B_dData_dList.C_List__x58__x58_ (dtb__317, (B_dData_dList.C_List__x58__x58_ (dtb__321, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__322, dtb__323, dtb__324, dtb__325, dtb__326) -> (B_dData_dList.C_List__x58__x58_ (dtb__322, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__327, dtb__328) -> (B_dData_dList.C_List__x58__x58_ (dtb__327, ((B_dData_dList.v_map v_caseAltBody) dtb__328)))
  | C_Term_TRecord (dtb__329, dtb__330) -> (v_termValueArgTerms dtb__330)
  | C_Term_TMk (dtb__331, dtb__332) -> (v_termValueArgTerms dtb__332)
  | C_Term_TNat (dtb__333) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__334, dtb__335) -> (v_termValueArgTerms dtb__335)
  | C_Term_TApp (dtb__336, dtb__337, dtb__338) -> (B_dData_dList.C_List__x58__x58_ (dtb__336, (B_dData_dList.C_List__x58__x58_ (dtb__337, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__339, dtb__340, dtb__341, dtb__342, dtb__343) -> (B_dData_dList.C_List__x58__x58_ (dtb__343, B_dData_dList.C_List_Nil))
  | C_Term_TPi (dtb__344, dtb__345, dtb__346, dtb__347, dtb__348) -> (B_dData_dList.C_List__x58__x58_ (dtb__347, (B_dData_dList.C_List__x58__x58_ (dtb__348, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__349) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__350) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__351) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__352) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__353) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__354) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__355) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__356, dtb__357, dtb__358) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 351 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 354 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__359)) dtb__360)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 361 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> (if ((v_termAnyPlain mc0) dtb__361) then true else ((v_termAnyPlainList mc0) dtb__362))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__363) -> (match ((v_solsLookup dtb__363) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__365, dtb__366, dtb__367) -> false
  | C_Term_TGlobal (dtb__368) -> false
  | C_Term_TType (dtb__369) -> false
  | C_Term_TPi (dtb__370, dtb__371, dtb__372, dtb__373, dtb__374) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__373) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__374))
  | C_Term_TLam (dtb__375, dtb__376, dtb__377, dtb__378, dtb__379) -> (let tys = (let nd_uscrut8 = dtb__377 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__380) -> (match dtb__380 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__381; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__382; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__383 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__382) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__383))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__379)))
  | C_Term_TApp (dtb__384, dtb__385, dtb__386) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__384) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__385))
  | C_Term_TCon (dtb__387, dtb__388) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__388)
  | C_Term_TNat (dtb__389) -> false
  | C_Term_TMk (dtb__390, dtb__391) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__391)
  | C_Term_TRecord (dtb__392, dtb__393) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__393)
  | C_Term_TProj (dtb__394, dtb__395, dtb__396, dtb__397, dtb__398) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__394)
  | C_Term_TRecUpd (dtb__399, dtb__400, dtb__401, dtb__402, dtb__403) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__399) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__403))
  | C_Term_TCase (dtb__404, dtb__405) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__404) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__405))
  | C_Term_TInt (dtb__406) -> false
  | C_Term_TStr (dtb__407) -> false
  | C_Term_TFloat (dtb__408) -> false
  | C_Term_TBool (dtb__409) -> false
  | C_Term_TIf (dtb__410, dtb__411, dtb__412) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__410) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__411)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__412))
  | _ -> failwith "DT: impossible branch"
)))
# 461 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__413)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 465 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (match dtb__414 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__417 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__416) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__415))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 474 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__418, dtb__419) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__418)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__419))
  | _ -> failwith "DT: impossible branch"
)))

# 422 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 485 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 509 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 543 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 546 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__420) -> false
  | C_Term_TIf (dtb__421, dtb__422, dtb__423) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__421) then true else (((v_termAnyScoped mc0) mc1) dtb__422)) then true else (((v_termAnyScoped mc0) mc1) dtb__423))
  | C_Term_TBool (dtb__424) -> false
  | C_Term_TStr (dtb__425) -> false
  | C_Term_TInt (dtb__426) -> false
  | C_Term_TCase (dtb__427, dtb__428) -> (if (((v_termAnyScoped mc0) mc1) dtb__427) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__428))
  | C_Term_TRecUpd (dtb__429, dtb__430, dtb__431, dtb__432, dtb__433) -> (if (((v_termAnyScoped mc0) mc1) dtb__429) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__431))) dtb__433))
  | C_Term_TProj (dtb__434, dtb__435, dtb__436, dtb__437, dtb__438) -> (((v_termAnyScoped mc0) mc1) dtb__434)
  | C_Term_TRecord (dtb__439, dtb__440) -> (((v_termAnyScopedArgs mc0) mc1) dtb__440)
  | C_Term_TMk (dtb__441, dtb__442) -> (((v_termAnyScopedArgs mc0) mc1) dtb__442)
  | C_Term_TNat (dtb__443) -> false
  | C_Term_TCon (dtb__444, dtb__445) -> (((v_termAnyScopedArgs mc0) mc1) dtb__445)
  | C_Term_TApp (dtb__446, dtb__447, dtb__448) -> (if (((v_termAnyScoped mc0) mc1) dtb__446) then true else (((v_termAnyScoped mc0) mc1) dtb__447))
  | C_Term_TLam (dtb__449, dtb__450, dtb__451, dtb__452, dtb__453) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__451) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__453))
  | C_Term_TPi (dtb__454, dtb__455, dtb__456, dtb__457, dtb__458) -> (if (((v_termAnyScoped mc0) mc1) dtb__457) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__458))
  | C_Term_TType (dtb__459) -> false
  | C_Term_TGlobal (dtb__460) -> false
  | C_Term_TMeta (dtb__461) -> false
  | C_Term_TVar (dtb__462, dtb__463, dtb__464) -> false
  | _ -> failwith "DT: impossible branch"
))
# 572 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (match dtb__465 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__466; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__467; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__468 } -> (if (((v_termAnyScopedMaybe mc0) mc1) dtb__467) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) dtb__468))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 577 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__469) -> (((v_termAnyScoped mc0) mc1) dtb__469)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 581 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__470, dtb__471) -> (match dtb__470 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__472; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__473 } -> (if (((v_termAnyScoped mc0) mc1) dtb__472) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__471))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 586 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__474, dtb__475) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__474)))) (v_caseAltBody dtb__474)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__475))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 666 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__476, dtb__477) -> (match mc2 with
  | C_Term_TFloat (dtb__478) -> (C_Term_TFloat (dtb__478))
  | C_Term_TIf (dtb__479, dtb__480, dtb__481) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__479), (((v_mapTermScoped mc0) mc1) dtb__480), (((v_mapTermScoped mc0) mc1) dtb__481)))
  | C_Term_TBool (dtb__482) -> (C_Term_TBool (dtb__482))
  | C_Term_TStr (dtb__483) -> (C_Term_TStr (dtb__483))
  | C_Term_TInt (dtb__484) -> (C_Term_TInt (dtb__484))
  | C_Term_TCase (dtb__485, dtb__486) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__485), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__486)))
  | C_Term_TRecUpd (dtb__487, dtb__488, dtb__489, dtb__490, dtb__491) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__487), dtb__488, dtb__489, dtb__490, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__489))) dtb__491)))
  | C_Term_TProj (dtb__492, dtb__493, dtb__494, dtb__495, dtb__496) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__492), dtb__493, dtb__494, dtb__495, dtb__496))
  | C_Term_TRecord (dtb__497, dtb__498) -> (C_Term_TRecord (dtb__497, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__498)))
  | C_Term_TMk (dtb__499, dtb__500) -> (C_Term_TMk (dtb__499, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__500)))
  | C_Term_TNat (dtb__501) -> (C_Term_TNat (dtb__501))
  | C_Term_TCon (dtb__502, dtb__503) -> (C_Term_TCon (dtb__502, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__503)))
  | C_Term_TApp (dtb__504, dtb__505, dtb__506) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__504), (((v_mapTermScoped mc0) mc1) dtb__505), dtb__506))
  | C_Term_TLam (dtb__507, dtb__508, dtb__509, dtb__510, dtb__511) -> (let slot2 = (let nd_uscrut10 = dtb__509 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__512) -> (match dtb__512 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__513; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__514; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__515 } -> (let bt2 = (match dtb__514 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__517)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__515 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__516)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__513; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__507, dtb__508, slot2, dtb__510, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__511))))
  | C_Term_TPi (dtb__518, dtb__519, dtb__520, dtb__521, dtb__522) -> (C_Term_TPi (dtb__518, dtb__519, dtb__520, (((v_mapTermScoped mc0) mc1) dtb__521), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__522)))
  | C_Term_TType (dtb__523) -> (C_Term_TType (dtb__523))
  | C_Term_TGlobal (dtb__524) -> (C_Term_TGlobal (dtb__524))
  | C_Term_TMeta (dtb__525) -> (C_Term_TMeta (dtb__525))
  | C_Term_TVar (dtb__526, dtb__527, dtb__528) -> (if (dtb__527 = (dtb__476 + mc1)) then dtb__477 else (C_Term_TVar (dtb__526, dtb__527, dtb__528)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__529) -> (match mc2 with
  | C_Term_TFloat (dtb__530) -> (C_Term_TFloat (dtb__530))
  | C_Term_TIf (dtb__531, dtb__532, dtb__533) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__531), (((v_mapTermScoped mc0) mc1) dtb__532), (((v_mapTermScoped mc0) mc1) dtb__533)))
  | C_Term_TBool (dtb__534) -> (C_Term_TBool (dtb__534))
  | C_Term_TStr (dtb__535) -> (C_Term_TStr (dtb__535))
  | C_Term_TInt (dtb__536) -> (C_Term_TInt (dtb__536))
  | C_Term_TCase (dtb__537, dtb__538) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__537), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__538)))
  | C_Term_TRecUpd (dtb__539, dtb__540, dtb__541, dtb__542, dtb__543) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__539), dtb__540, dtb__541, dtb__542, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__541))) dtb__543)))
  | C_Term_TProj (dtb__544, dtb__545, dtb__546, dtb__547, dtb__548) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__544), dtb__545, dtb__546, dtb__547, dtb__548))
  | C_Term_TRecord (dtb__549, dtb__550) -> (C_Term_TRecord (dtb__549, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__550)))
  | C_Term_TMk (dtb__551, dtb__552) -> (C_Term_TMk (dtb__551, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__552)))
  | C_Term_TNat (dtb__553) -> (C_Term_TNat (dtb__553))
  | C_Term_TCon (dtb__554, dtb__555) -> (C_Term_TCon (dtb__554, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__555)))
  | C_Term_TApp (dtb__556, dtb__557, dtb__558) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__556), (((v_mapTermScoped mc0) mc1) dtb__557), dtb__558))
  | C_Term_TLam (dtb__559, dtb__560, dtb__561, dtb__562, dtb__563) -> (let slot2 = (let nd_uscrut9 = dtb__561 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__564) -> (match dtb__564 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__565; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__566; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__567 } -> (let bt2 = (match dtb__566 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__569) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__569)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__567 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__568)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__565; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__559, dtb__560, slot2, dtb__562, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__563))))
  | C_Term_TPi (dtb__570, dtb__571, dtb__572, dtb__573, dtb__574) -> (C_Term_TPi (dtb__570, dtb__571, dtb__572, (((v_mapTermScoped mc0) mc1) dtb__573), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__574)))
  | C_Term_TType (dtb__575) -> (C_Term_TType (dtb__575))
  | C_Term_TGlobal (dtb__576) -> (C_Term_TGlobal (dtb__576))
  | C_Term_TMeta (dtb__577) -> (C_Term_TMeta (dtb__577))
  | C_Term_TVar (dtb__578, dtb__579, dtb__580) -> (if (dtb__579 >= mc1) then (C_Term_TVar (dtb__578, (dtb__579 + dtb__529), dtb__580)) else (C_Term_TVar (dtb__578, dtb__579, dtb__580)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 725 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 799 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 809 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 735 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 732 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 820 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__581, dtb__582, dtb__583, dtb__584, dtb__585) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__581, dtb__582, dtb__583, dtb__584, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__585))))) else (C_Term_TPi (dtb__581, dtb__582, dtb__583, dtb__584, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__585))))
  | _ -> mc4
))

# 814 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 832 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__586, dtb__587, dtb__588, dtb__589, dtb__590) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__586, dtb__587, dtb__588, dtb__589, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__590))))) else (C_Term_TPi (dtb__586, dtb__587, dtb__588, dtb__589, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__590))))
  | _ -> mc5
))

# 829 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 856 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__591, dtb__592, dtb__593, dtb__594, dtb__595) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__591, dtb__592, dtb__593, dtb__594, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__595))))) else (C_Term_TLam (dtb__591, dtb__592, dtb__593, dtb__594, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__595))))
  | _ -> mc3
))

# 853 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 869 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 877 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 884 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 891 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__596, dtb__597) -> (match dtb__596 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__598; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__599 } -> (if (v_hasNegativeVar dtb__598) then true else (v_anyNegativeVarArgs dtb__597))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 895 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__600, dtb__601) -> (if (v_hasNegativeVar (v_caseAltBody dtb__600)) then true else (v_anyNegativeVarAlts dtb__601))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1020 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__602, dtb__603, dtb__604) -> (String.concat "" ["if "; (v_showTerm dtb__602); " then "; (v_showTerm dtb__603); " else "; (v_showTerm dtb__604)])
  | C_Term_TBool (dtb__605) -> (if dtb__605 then "True" else "False")
  | C_Term_TFloat (dtb__606) -> dtb__606
  | C_Term_TStr (dtb__607) -> (v_showCoreString dtb__607)
  | C_Term_TNat (dtb__608) -> (string_of_int dtb__608)
  | C_Term_TInt (dtb__609) -> (string_of_int dtb__609)
  | C_Term_TCase (dtb__610, dtb__611) -> (String.concat "" ["case "; (v_showTerm dtb__610); " of "; (v_showCoreAlts dtb__611)])
  | C_Term_TRecUpd (dtb__612, dtb__613, dtb__614, dtb__615, dtb__616) -> (String.concat "" [(v_showTerm dtb__612); " with "; dtb__613; " "; (v_showTerm dtb__616)])
  | C_Term_TProj (dtb__617, dtb__618, dtb__619, dtb__620, dtb__621) -> (String.concat "" [(v_showTerm dtb__617); "."; dtb__618; "#"; (string_of_int dtb__621)])
  | C_Term_TRecord (dtb__622, dtb__623) -> ((v_recordAppShow dtb__622) dtb__623)
  | C_Term_TMk (dtb__624, dtb__625) -> (String.concat "" ["("; dtb__624; (v_showArgTerms dtb__625); ")"])
  | C_Term_TCon (dtb__626, dtb__627) -> (String.concat "" ["("; dtb__626; (v_showArgTerms dtb__627); ")"])
  | C_Term_TApp (dtb__628, dtb__629, dtb__630) -> (String.concat "" ["("; (v_showTerm dtb__628); " "; (v_showTerm dtb__629); ")"])
  | C_Term_TLam (dtb__631, dtb__632, dtb__633, dtb__634, dtb__635) -> (String.concat "" ["\\"; dtb__631; " => "; (v_showTerm dtb__635)])
  | C_Term_TPi (dtb__636, dtb__637, dtb__638, dtb__639, dtb__640) -> (if (dtb__636 = "_") then (String.concat "" [(v_showTerm dtb__639); " -> "; (v_showTerm dtb__640)]) else (if dtb__637 then (String.concat "" ["{"; dtb__636; " : "; (v_showTerm dtb__639); "} -> "; (v_showTerm dtb__640)]) else (String.concat "" ["("; dtb__636; " : "; (v_showTerm dtb__639); ") -> "; (v_showTerm dtb__640)])))
  | C_Term_TType (dtb__641) -> (if ((v_levelToInt dtb__641) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__641))))
  | C_Term_TGlobal (dtb__642) -> dtb__642
  | C_Term_TMeta (dtb__643) -> ("?" ^ (string_of_int dtb__643))
  | C_Term_TVar (dtb__644, dtb__645, dtb__646) -> dtb__644
  | _ -> failwith "DT: impossible branch"
))
# 1078 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__647, dtb__648) -> (match dtb__647 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__649; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__650 } -> (String.concat "" [" "; (v_showTerm dtb__649); (v_showArgTerms dtb__648)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1083 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__651, dtb__652) -> (match dtb__651 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__653; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__654 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__653); ")"])) dtb__652)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1093 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__655, dtb__656) -> (String.concat "" [(v_caseAltName dtb__655); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__655))); " => "; (v_showTerm (v_caseAltBody dtb__655)); " | "; (v_showCoreAlts dtb__656)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1053 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1062 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__657, dtb__658) -> ((v_showSigAppText dtb__657) dtb__658)
  | C_Term_TCon (dtb__659, dtb__660) -> (match dtb__660 with
  | B_dData_dList.C_List_Nil -> dtb__659
  | _ -> (String.concat "" ["("; dtb__659; (v_showSigArgs dtb__660); ")"])
)
  | C_Term_TApp (dtb__661, dtb__662, dtb__663) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__661); " "; (v_showSigParenIfPi dtb__662); ")"])
  | C_Term_TPi (dtb__664, dtb__665, dtb__666, dtb__667, dtb__668) -> ((((v_showPiSig dtb__664) dtb__665) dtb__667) dtb__668)
  | _ -> (v_showTerm mc0)
))
# 1070 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__669, dtb__670, dtb__671, dtb__672, dtb__673) -> (String.concat "" ["("; ((((v_showPiSig dtb__669) dtb__670) dtb__672) dtb__673); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1074 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__674, dtb__675) -> (match dtb__674 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__677 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__676); (v_showSigArgs dtb__675)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1088 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__678, dtb__679) -> (match dtb__678 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__680; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__681 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__680); ")"])) dtb__679)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__682; f_Closure_closureBody = dtb__683 } -> dtb__682
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__684; f_Closure_closureBody = dtb__685 } -> dtb__685
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__686; f_VCaseAlt_vCaseAltBinders = dtb__687; f_VCaseAlt_vCaseAltClosure = dtb__688 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__689; f_VCaseAlt_vCaseAltBinders = dtb__690; f_VCaseAlt_vCaseAltClosure = dtb__691 } -> dtb__690
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__692; f_VCaseAlt_vCaseAltBinders = dtb__693; f_VCaseAlt_vCaseAltClosure = dtb__694 } -> dtb__694
  | _ -> failwith "DT: impossible branch"
))

# 904 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__695, dtb__696) -> (match ((v_solsLookup dtb__695) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__697) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__697)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__698) -> (match dtb__698 with
  | C_Neutral_NVar (dtb__699, dtb__700, dtb__701) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__701)
  | C_Neutral_NGlobal (dtb__702, dtb__703) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__703)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__704, dtb__705, dtb__706, dtb__707, dtb__708) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__707) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__708))
  | C_Value_VLam (dtb__709, dtb__710, dtb__711) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__711)
  | C_Value_VCon (dtb__712, dtb__713) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__713)
  | C_Value_VNat (dtb__714) -> false
  | C_Value_VApp (dtb__715, dtb__716) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__715) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__716))
  | C_Value_VCase (dtb__717, dtb__718) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__717) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__718))
  | C_Value_VProj (dtb__719, dtb__720, dtb__721, dtb__722, dtb__723) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__719)
  | C_Value_VIf (dtb__724, dtb__725, dtb__726) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__724) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__725)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__726))
  | C_Value_VType (dtb__727) -> false
  | C_Value_VInt (dtb__728) -> false
  | C_Value_VStr (dtb__729) -> false
  | C_Value_VBool (dtb__730) -> false
  | C_Value_VFloat (dtb__731) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 937 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__732, dtb__733) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__732) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__733))
  | _ -> failwith "DT: impossible branch"
)))
# 946 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__734, dtb__735) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__734)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__735))
  | _ -> failwith "DT: impossible branch"
)))
# 958 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__736; f_Closure_closureBody = dtb__737 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__736) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__737))
  | _ -> failwith "DT: impossible branch"
)))

# 901 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 934 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 955 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 982 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__738) -> false
  | C_Value_VFloat (dtb__739) -> false
  | C_Value_VStr (dtb__740) -> false
  | C_Value_VNat (dtb__741) -> false
  | C_Value_VInt (dtb__742) -> false
  | C_Value_VType (dtb__743) -> false
  | C_Value_VIf (dtb__744, dtb__745, dtb__746) -> (if (if (((v_levelEscapes mc0) mc1) dtb__744) then true else (((v_levelEscapes mc0) mc1) dtb__745)) then true else (((v_levelEscapes mc0) mc1) dtb__746))
  | C_Value_VProj (dtb__747, dtb__748, dtb__749, dtb__750, dtb__751) -> (((v_levelEscapes mc0) mc1) dtb__747)
  | C_Value_VCase (dtb__752, dtb__753) -> (if (((v_levelEscapes mc0) mc1) dtb__752) then true else ((v_levelEscapesAlts mc0) dtb__753))
  | C_Value_VApp (dtb__754, dtb__755) -> (if (((v_levelEscapes mc0) mc1) dtb__754) then true else (((v_levelEscapes mc0) mc1) dtb__755))
  | C_Value_VCon (dtb__756, dtb__757) -> ((v_levelEscapesList mc0) dtb__757)
  | C_Value_VMeta (dtb__758, dtb__759) -> ((v_levelEscapesList mc0) dtb__759)
  | C_Value_VLam (dtb__760, dtb__761, dtb__762) -> ((v_levelEscapesClo mc0) dtb__762)
  | C_Value_VPi (dtb__763, dtb__764, dtb__765, dtb__766, dtb__767) -> (if (((v_levelEscapes mc0) mc1) dtb__766) then true else ((v_levelEscapesClo mc0) dtb__767))
  | C_Value_VNeutral (dtb__768) -> (match dtb__768 with
  | C_Neutral_NVar (dtb__769, dtb__770, dtb__771) -> (if (dtb__770 >= mc0) then true else ((v_levelEscapesList mc0) dtb__771))
  | C_Neutral_NGlobal (dtb__772, dtb__773) -> ((v_levelEscapesList mc0) dtb__773)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1006 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__774, dtb__775) -> (if (((v_levelEscapes mc0) 0) dtb__774) then true else ((v_levelEscapesList mc0) dtb__775))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1010 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__776; f_Closure_closureBody = dtb__777 } -> ((v_levelEscapesList mc0) dtb__776)
  | _ -> failwith "DT: impossible branch"
))
# 1015 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__778, dtb__779) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__778)) then true else ((v_levelEscapesAlts mc0) dtb__779))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__780; f_Sols_solsList = dtb__781; f_Sols_solsDepth = dtb__782 } -> dtb__780
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__783; f_Sols_solsList = dtb__784; f_Sols_solsDepth = dtb__785 } -> dtb__784
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__786; f_Sols_solsList = dtb__787; f_Sols_solsDepth = dtb__788 } -> dtb__788
  | _ -> failwith "DT: impossible branch"
))
