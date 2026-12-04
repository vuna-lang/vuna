open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_ArgRigs = { f_ArgRigs_argRigsFor : (string) -> t_Rig B_dData_dList.t_List }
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

# 100 "Vuna/Compiler/Core/Term.vuna"
let v_noArgRigs = { f_ArgRigs_argRigsFor = (fun (_ug : string) -> B_dData_dList.C_List_Nil) }

# 110 "Vuna/Compiler/Core/Term.vuna"
let v_levelToInt = (fun (mc0 : t_Level) -> (let dtb__0 = mc0 in dtb__0))

# 113 "Vuna/Compiler/Core/Term.vuna"
let v_levelZero = 0

# 116 "Vuna/Compiler/Core/Term.vuna"
let v_levelSucc = (fun (mc0 : t_Level) -> (let dtb__1 = mc0 in (dtb__1 + 1)))

# 119 "Vuna/Compiler/Core/Term.vuna"
let v_levelMax = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__2 = mc0 in (let dtb__3 = mc1 in (if (dtb__2 >= dtb__3) then dtb__2 else dtb__3))))

# 123 "Vuna/Compiler/Core/Term.vuna"
let v_levelOfInt = (fun (n : int) -> n)

# 126 "Vuna/Compiler/Core/Term.vuna"
let v_levelEq = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__4 = mc0 in (let dtb__5 = mc1 in (dtb__4 = dtb__5))))

# 129 "Vuna/Compiler/Core/Term.vuna"
let v_levelLt = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__6 = mc0 in (let dtb__7 = mc1 in (dtb__6 < dtb__7))))

# 179 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__8; f_Binder_binderRig = dtb__9; f_Binder_binderSpan = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__11; f_Binder_binderRig = dtb__12; f_Binder_binderSpan = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__14; f_Binder_binderRig = dtb__15; f_Binder_binderSpan = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderNameOf b); B_dData_dTuple.f_Tuple2_t2_u1 = (v_binderRigOf b) })

# 192 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 196 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 245 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 252 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (C_Term_TGlobal (dtb__19)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 249 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 258 "Vuna/Compiler/Core/Term.vuna"
let rec v_spineOfType = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TGlobal (dtb__24) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__24; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | C_Term_TRecord (dtb__25, dtb__26) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__26) }
  | C_Term_TApp (dtb__27, dtb__28, dtb__29) -> (match (v_spineOfType dtb__27) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__31 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__30; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__31) (B_dData_dList.C_List__x58__x58_ (dtb__28, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 267 "Vuna/Compiler/Core/Term.vuna"
let rec v_resultSpine = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> (v_resultSpine dtb__36)
  | _ -> (v_spineOfType mc0)
))

# 283 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 314 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (B_dData_dList.C_List__x58__x58_ (dtb__39, (v_termSizeArgTerms dtb__38)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dList.C_List__x58__x58_ (dtb__41, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (match dtb__42 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__43; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__44; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__45 } -> ((B_dData_dList.v_append (v_termSizeMaybeTerms dtb__44)) (v_termSizeMaybeTerms dtb__45))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (match dtb__46 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (B_dData_dList.C_List__x58__x58_ (dtb__48, (v_termValueArgTerms dtb__47)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 382 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (if (mc0 = dtb__52) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_metaLookupList mc0) dtb__51))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 410 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) })

# 414 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 418 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__54; f_Sols_solsList = dtb__55; f_Sols_solsDepth = dtb__56 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__56)
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__57; f_Sols_solsList = dtb__58; f_Sols_solsDepth = dtb__59 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__57)
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__60; f_Sols_solsList = dtb__61; f_Sols_solsDepth = dtb__62 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__60); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__61)); f_Sols_solsDepth = dtb__62 }
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 503 "Vuna/Compiler/Core/Term.vuna"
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

# 527 "Vuna/Compiler/Core/Term.vuna"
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

# 548 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 610 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__153) -> (mc0 = dtb__153)
  | _ -> false
))

# 615 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__154)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 629 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (match dtb__155 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__156; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__157; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__158 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (match dtb__159 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__160; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__161; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__162 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__162 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 637 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (B_dData_dTuple_dOps.v_firstOf dtb__163)
  | _ -> failwith "DT: impossible branch"
))

# 643 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (B_dData_dTuple_dOps.v_secondOf dtb__164)
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
))

# 653 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> dtb__165
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamLinearClosure; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf tys); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf tys) }))))

# 662 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 665 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 769 "Vuna/Compiler/Core/Term.vuna"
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
# 798 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetasFuel mc0) mc1) mc2) dtb__214); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__213)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 803 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (match dtb__216 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__217; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__218; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__219 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__217; B_dData_dTuple.f_Tuple3_t3_u1 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) dtb__218); B_dData_dTuple.f_Tuple3_t3_u2 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) dtb__219) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 809 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__220; f_CaseAlt_caseAltBinders = dtb__221; f_CaseAlt_caseAltBody = dtb__222 } -> { f_CaseAlt_caseAltName = dtb__220; f_CaseAlt_caseAltBinders = dtb__221; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__221))) dtb__222) }
  | _ -> failwith "DT: impossible branch"
))

# 820 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 856 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 859 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227) -> (1 + (v_countPis dtb__227))
  | _ -> 0
))

# 879 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> (1 + (v_countLams dtb__232))
  | _ -> 0
))

# 887 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__233, dtb__234, dtb__235) -> (dtb__234 >= mc0)
  | _ -> false
))

# 902 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__236, dtb__237, dtb__238) -> (dtb__237 < 0)
  | _ -> false
))

# 985 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__239) -> true
  | _ -> false
))

# 989 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__240) -> (B_dData_dMaybe.C_Maybe_Just (dtb__240))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1113 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (match dtb__241 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__243; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__244 } -> (String.concat "" [" "; dtb__243; (v_showBinders dtb__242)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1120 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> (if (dtb__245 = 34) then ("\\\"" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 92) then ("\\\\" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 10) then ("\\n" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 9) then ("\\t" ^ (v_showCoreChars dtb__246)) else (if (dtb__245 = 13) then ("\\r" ^ (v_showCoreChars dtb__246)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__245, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__246)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1117 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 97 "Vuna/Compiler/Core/Term.vuna"
let v_argRigsFor = (fun p -> (match p with
  | { f_ArgRigs_argRigsFor = dtb__247 } -> dtb__247
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__248; f_Binder_binderRig = dtb__249; f_Binder_binderSpan = dtb__250 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__251; f_Binder_binderRig = dtb__252; f_Binder_binderSpan = dtb__253 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__254; f_Binder_binderRig = dtb__255; f_Binder_binderSpan = dtb__256 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__257; f_CaseAlt_caseAltBinders = dtb__258; f_CaseAlt_caseAltBody = dtb__259 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__260; f_CaseAlt_caseAltBinders = dtb__261; f_CaseAlt_caseAltBody = dtb__262 } -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__263; f_CaseAlt_caseAltBinders = dtb__264; f_CaseAlt_caseAltBody = dtb__265 } -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__266, dtb__267) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__266), (v_termSizeAltTerms dtb__267)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__268, dtb__269, dtb__270) -> (B_dData_dList.C_List__x58__x58_ (dtb__268, (B_dData_dList.C_List__x58__x58_ (dtb__269, (B_dData_dList.C_List__x58__x58_ (dtb__270, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__271, dtb__272, dtb__273, dtb__274, dtb__275) -> (B_dData_dList.C_List__x58__x58_ (dtb__271, (B_dData_dList.C_List__x58__x58_ (dtb__275, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__276, dtb__277, dtb__278, dtb__279, dtb__280) -> (B_dData_dList.C_List__x58__x58_ (dtb__276, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__281, dtb__282) -> (B_dData_dList.C_List__x58__x58_ (dtb__281, (v_termSizeAltTerms dtb__282)))
  | C_Term_TRecord (dtb__283, dtb__284) -> (v_termSizeArgTerms dtb__284)
  | C_Term_TMk (dtb__285, dtb__286) -> (v_termSizeArgTerms dtb__286)
  | C_Term_TNat (dtb__287) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__288, dtb__289) -> (v_termSizeArgTerms dtb__289)
  | C_Term_TApp (dtb__290, dtb__291, dtb__292) -> (B_dData_dList.C_List__x58__x58_ (dtb__290, (B_dData_dList.C_List__x58__x58_ (dtb__291, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__293, dtb__294, dtb__295, dtb__296, dtb__297) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__295)) (B_dData_dList.C_List__x58__x58_ (dtb__297, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__298, dtb__299, dtb__300, dtb__301, dtb__302) -> (B_dData_dList.C_List__x58__x58_ (dtb__301, (B_dData_dList.C_List__x58__x58_ (dtb__302, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__303) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__304) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__305) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__306) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__307) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__308) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__309) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__310, dtb__311, dtb__312) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__313)) dtb__314))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 335 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__315, dtb__316, dtb__317) -> (B_dData_dList.C_List__x58__x58_ (dtb__315, (B_dData_dList.C_List__x58__x58_ (dtb__316, (B_dData_dList.C_List__x58__x58_ (dtb__317, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__318, dtb__319, dtb__320, dtb__321, dtb__322) -> (B_dData_dList.C_List__x58__x58_ (dtb__318, (B_dData_dList.C_List__x58__x58_ (dtb__322, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__323, dtb__324, dtb__325, dtb__326, dtb__327) -> (B_dData_dList.C_List__x58__x58_ (dtb__323, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__328, dtb__329) -> (B_dData_dList.C_List__x58__x58_ (dtb__328, ((B_dData_dList.v_map v_caseAltBody) dtb__329)))
  | C_Term_TRecord (dtb__330, dtb__331) -> (v_termValueArgTerms dtb__331)
  | C_Term_TMk (dtb__332, dtb__333) -> (v_termValueArgTerms dtb__333)
  | C_Term_TNat (dtb__334) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__335, dtb__336) -> (v_termValueArgTerms dtb__336)
  | C_Term_TApp (dtb__337, dtb__338, dtb__339) -> (B_dData_dList.C_List__x58__x58_ (dtb__337, (B_dData_dList.C_List__x58__x58_ (dtb__338, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (B_dData_dList.C_List__x58__x58_ (dtb__344, B_dData_dList.C_List_Nil))
  | C_Term_TPi (dtb__345, dtb__346, dtb__347, dtb__348, dtb__349) -> (B_dData_dList.C_List__x58__x58_ (dtb__348, (B_dData_dList.C_List__x58__x58_ (dtb__349, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__350) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__351) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__352) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__353) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__354) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__355) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__356) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__357, dtb__358, dtb__359) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 363 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__360, dtb__361) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__360)) dtb__361)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 370 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__362, dtb__363) -> (if ((v_termAnyPlain mc0) dtb__362) then true else ((v_termAnyPlainList mc0) dtb__363))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__364) -> (match ((v_solsLookup dtb__364) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__365) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__366, dtb__367, dtb__368) -> false
  | C_Term_TGlobal (dtb__369) -> false
  | C_Term_TType (dtb__370) -> false
  | C_Term_TPi (dtb__371, dtb__372, dtb__373, dtb__374, dtb__375) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__374) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__375))
  | C_Term_TLam (dtb__376, dtb__377, dtb__378, dtb__379, dtb__380) -> (let tys = (let nd_uscrut8 = dtb__378 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__381) -> (match dtb__381 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__382; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__383; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__384 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__383) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__384))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__380)))
  | C_Term_TApp (dtb__385, dtb__386, dtb__387) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__385) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__386))
  | C_Term_TCon (dtb__388, dtb__389) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__389)
  | C_Term_TNat (dtb__390) -> false
  | C_Term_TMk (dtb__391, dtb__392) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__392)
  | C_Term_TRecord (dtb__393, dtb__394) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__394)
  | C_Term_TProj (dtb__395, dtb__396, dtb__397, dtb__398, dtb__399) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__395)
  | C_Term_TRecUpd (dtb__400, dtb__401, dtb__402, dtb__403, dtb__404) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__400) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__404))
  | C_Term_TCase (dtb__405, dtb__406) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__405) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__406))
  | C_Term_TInt (dtb__407) -> false
  | C_Term_TStr (dtb__408) -> false
  | C_Term_TFloat (dtb__409) -> false
  | C_Term_TBool (dtb__410) -> false
  | C_Term_TIf (dtb__411, dtb__412, dtb__413) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__411) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__412)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__413))
  | _ -> failwith "DT: impossible branch"
)))
# 476 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__414) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__414)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 480 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416) -> (match dtb__415 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__417; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__418 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__417) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__416))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 489 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__419, dtb__420) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__419)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__420))
  | _ -> failwith "DT: impossible branch"
)))

# 437 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 500 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 524 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 558 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 561 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__421) -> false
  | C_Term_TIf (dtb__422, dtb__423, dtb__424) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__422) then true else (((v_termAnyScoped mc0) mc1) dtb__423)) then true else (((v_termAnyScoped mc0) mc1) dtb__424))
  | C_Term_TBool (dtb__425) -> false
  | C_Term_TStr (dtb__426) -> false
  | C_Term_TInt (dtb__427) -> false
  | C_Term_TCase (dtb__428, dtb__429) -> (if (((v_termAnyScoped mc0) mc1) dtb__428) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__429))
  | C_Term_TRecUpd (dtb__430, dtb__431, dtb__432, dtb__433, dtb__434) -> (if (((v_termAnyScoped mc0) mc1) dtb__430) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__432))) dtb__434))
  | C_Term_TProj (dtb__435, dtb__436, dtb__437, dtb__438, dtb__439) -> (((v_termAnyScoped mc0) mc1) dtb__435)
  | C_Term_TRecord (dtb__440, dtb__441) -> (((v_termAnyScopedArgs mc0) mc1) dtb__441)
  | C_Term_TMk (dtb__442, dtb__443) -> (((v_termAnyScopedArgs mc0) mc1) dtb__443)
  | C_Term_TNat (dtb__444) -> false
  | C_Term_TCon (dtb__445, dtb__446) -> (((v_termAnyScopedArgs mc0) mc1) dtb__446)
  | C_Term_TApp (dtb__447, dtb__448, dtb__449) -> (if (((v_termAnyScoped mc0) mc1) dtb__447) then true else (((v_termAnyScoped mc0) mc1) dtb__448))
  | C_Term_TLam (dtb__450, dtb__451, dtb__452, dtb__453, dtb__454) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__452) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__454))
  | C_Term_TPi (dtb__455, dtb__456, dtb__457, dtb__458, dtb__459) -> (if (((v_termAnyScoped mc0) mc1) dtb__458) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__459))
  | C_Term_TType (dtb__460) -> false
  | C_Term_TGlobal (dtb__461) -> false
  | C_Term_TMeta (dtb__462) -> false
  | C_Term_TVar (dtb__463, dtb__464, dtb__465) -> false
  | _ -> failwith "DT: impossible branch"
))
# 587 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__466) -> (match dtb__466 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__467; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__468; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__469 } -> (if (((v_termAnyScopedMaybe mc0) mc1) dtb__468) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) dtb__469))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 592 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__470) -> (((v_termAnyScoped mc0) mc1) dtb__470)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 596 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__471, dtb__472) -> (match dtb__471 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__473; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__474 } -> (if (((v_termAnyScoped mc0) mc1) dtb__473) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__472))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 601 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__475, dtb__476) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__475)))) (v_caseAltBody dtb__475)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__476))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 607 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 681 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__477, dtb__478) -> (match mc2 with
  | C_Term_TFloat (dtb__479) -> (C_Term_TFloat (dtb__479))
  | C_Term_TIf (dtb__480, dtb__481, dtb__482) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__480), (((v_mapTermScoped mc0) mc1) dtb__481), (((v_mapTermScoped mc0) mc1) dtb__482)))
  | C_Term_TBool (dtb__483) -> (C_Term_TBool (dtb__483))
  | C_Term_TStr (dtb__484) -> (C_Term_TStr (dtb__484))
  | C_Term_TInt (dtb__485) -> (C_Term_TInt (dtb__485))
  | C_Term_TCase (dtb__486, dtb__487) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__486), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__487)))
  | C_Term_TRecUpd (dtb__488, dtb__489, dtb__490, dtb__491, dtb__492) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__488), dtb__489, dtb__490, dtb__491, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__490))) dtb__492)))
  | C_Term_TProj (dtb__493, dtb__494, dtb__495, dtb__496, dtb__497) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__493), dtb__494, dtb__495, dtb__496, dtb__497))
  | C_Term_TRecord (dtb__498, dtb__499) -> (C_Term_TRecord (dtb__498, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__499)))
  | C_Term_TMk (dtb__500, dtb__501) -> (C_Term_TMk (dtb__500, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__501)))
  | C_Term_TNat (dtb__502) -> (C_Term_TNat (dtb__502))
  | C_Term_TCon (dtb__503, dtb__504) -> (C_Term_TCon (dtb__503, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__504)))
  | C_Term_TApp (dtb__505, dtb__506, dtb__507) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__505), (((v_mapTermScoped mc0) mc1) dtb__506), dtb__507))
  | C_Term_TLam (dtb__508, dtb__509, dtb__510, dtb__511, dtb__512) -> (let slot2 = (let nd_uscrut10 = dtb__510 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__513) -> (match dtb__513 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__514; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__515; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__516 } -> (let bt2 = (match dtb__515 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__518) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__518)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__516 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__517)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__514; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__508, dtb__509, slot2, dtb__511, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__512))))
  | C_Term_TPi (dtb__519, dtb__520, dtb__521, dtb__522, dtb__523) -> (C_Term_TPi (dtb__519, dtb__520, dtb__521, (((v_mapTermScoped mc0) mc1) dtb__522), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__523)))
  | C_Term_TType (dtb__524) -> (C_Term_TType (dtb__524))
  | C_Term_TGlobal (dtb__525) -> (C_Term_TGlobal (dtb__525))
  | C_Term_TMeta (dtb__526) -> (C_Term_TMeta (dtb__526))
  | C_Term_TVar (dtb__527, dtb__528, dtb__529) -> (if (dtb__528 = (dtb__477 + mc1)) then dtb__478 else (C_Term_TVar (dtb__527, dtb__528, dtb__529)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__530) -> (match mc2 with
  | C_Term_TFloat (dtb__531) -> (C_Term_TFloat (dtb__531))
  | C_Term_TIf (dtb__532, dtb__533, dtb__534) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__532), (((v_mapTermScoped mc0) mc1) dtb__533), (((v_mapTermScoped mc0) mc1) dtb__534)))
  | C_Term_TBool (dtb__535) -> (C_Term_TBool (dtb__535))
  | C_Term_TStr (dtb__536) -> (C_Term_TStr (dtb__536))
  | C_Term_TInt (dtb__537) -> (C_Term_TInt (dtb__537))
  | C_Term_TCase (dtb__538, dtb__539) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__538), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__539)))
  | C_Term_TRecUpd (dtb__540, dtb__541, dtb__542, dtb__543, dtb__544) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__540), dtb__541, dtb__542, dtb__543, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__542))) dtb__544)))
  | C_Term_TProj (dtb__545, dtb__546, dtb__547, dtb__548, dtb__549) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__545), dtb__546, dtb__547, dtb__548, dtb__549))
  | C_Term_TRecord (dtb__550, dtb__551) -> (C_Term_TRecord (dtb__550, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__551)))
  | C_Term_TMk (dtb__552, dtb__553) -> (C_Term_TMk (dtb__552, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__553)))
  | C_Term_TNat (dtb__554) -> (C_Term_TNat (dtb__554))
  | C_Term_TCon (dtb__555, dtb__556) -> (C_Term_TCon (dtb__555, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__556)))
  | C_Term_TApp (dtb__557, dtb__558, dtb__559) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__557), (((v_mapTermScoped mc0) mc1) dtb__558), dtb__559))
  | C_Term_TLam (dtb__560, dtb__561, dtb__562, dtb__563, dtb__564) -> (let slot2 = (let nd_uscrut9 = dtb__562 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__565) -> (match dtb__565 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__566; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__567; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__568 } -> (let bt2 = (match dtb__567 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__570)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__568 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__569) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__569)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__566; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__560, dtb__561, slot2, dtb__563, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__564))))
  | C_Term_TPi (dtb__571, dtb__572, dtb__573, dtb__574, dtb__575) -> (C_Term_TPi (dtb__571, dtb__572, dtb__573, (((v_mapTermScoped mc0) mc1) dtb__574), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__575)))
  | C_Term_TType (dtb__576) -> (C_Term_TType (dtb__576))
  | C_Term_TGlobal (dtb__577) -> (C_Term_TGlobal (dtb__577))
  | C_Term_TMeta (dtb__578) -> (C_Term_TMeta (dtb__578))
  | C_Term_TVar (dtb__579, dtb__580, dtb__581) -> (if (dtb__580 >= mc1) then (C_Term_TVar (dtb__579, (dtb__580 + dtb__530), dtb__581)) else (C_Term_TVar (dtb__579, dtb__580, dtb__581)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 740 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 814 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 824 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 750 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 747 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 835 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__582, dtb__583, dtb__584, dtb__585, dtb__586) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__582, dtb__583, dtb__584, dtb__585, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__586))))) else (C_Term_TPi (dtb__582, dtb__583, dtb__584, dtb__585, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__586))))
  | _ -> mc4
))

# 829 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 847 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__587, dtb__588, dtb__589, dtb__590, dtb__591) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__587, dtb__588, dtb__589, dtb__590, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__591))))) else (C_Term_TPi (dtb__587, dtb__588, dtb__589, dtb__590, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__591))))
  | _ -> mc5
))

# 844 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 871 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__592, dtb__593, dtb__594, dtb__595, dtb__596) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__592, dtb__593, dtb__594, dtb__595, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__596))))) else (C_Term_TLam (dtb__592, dtb__593, dtb__594, dtb__595, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__596))))
  | _ -> mc3
))

# 868 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 884 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 892 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 899 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 906 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__597, dtb__598) -> (match dtb__597 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__599; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__600 } -> (if (v_hasNegativeVar dtb__599) then true else (v_anyNegativeVarArgs dtb__598))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 910 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__601, dtb__602) -> (if (v_hasNegativeVar (v_caseAltBody dtb__601)) then true else (v_anyNegativeVarAlts dtb__602))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__603, dtb__604, dtb__605) -> (String.concat "" ["if "; (v_showTerm dtb__603); " then "; (v_showTerm dtb__604); " else "; (v_showTerm dtb__605)])
  | C_Term_TBool (dtb__606) -> (if dtb__606 then "True" else "False")
  | C_Term_TFloat (dtb__607) -> dtb__607
  | C_Term_TStr (dtb__608) -> (v_showCoreString dtb__608)
  | C_Term_TNat (dtb__609) -> (string_of_int dtb__609)
  | C_Term_TInt (dtb__610) -> (string_of_int dtb__610)
  | C_Term_TCase (dtb__611, dtb__612) -> (String.concat "" ["case "; (v_showTerm dtb__611); " of "; (v_showCoreAlts dtb__612)])
  | C_Term_TRecUpd (dtb__613, dtb__614, dtb__615, dtb__616, dtb__617) -> (String.concat "" [(v_showTerm dtb__613); " with "; dtb__614; " "; (v_showTerm dtb__617)])
  | C_Term_TProj (dtb__618, dtb__619, dtb__620, dtb__621, dtb__622) -> (String.concat "" [(v_showTerm dtb__618); "."; dtb__619; "#"; (string_of_int dtb__622)])
  | C_Term_TRecord (dtb__623, dtb__624) -> ((v_recordAppShow dtb__623) dtb__624)
  | C_Term_TMk (dtb__625, dtb__626) -> (String.concat "" ["("; dtb__625; (v_showArgTerms dtb__626); ")"])
  | C_Term_TCon (dtb__627, dtb__628) -> (String.concat "" ["("; dtb__627; (v_showArgTerms dtb__628); ")"])
  | C_Term_TApp (dtb__629, dtb__630, dtb__631) -> (String.concat "" ["("; (v_showTerm dtb__629); " "; (v_showTerm dtb__630); ")"])
  | C_Term_TLam (dtb__632, dtb__633, dtb__634, dtb__635, dtb__636) -> (String.concat "" ["\\"; dtb__632; " => "; (v_showTerm dtb__636)])
  | C_Term_TPi (dtb__637, dtb__638, dtb__639, dtb__640, dtb__641) -> (if (dtb__637 = "_") then (String.concat "" [(v_showTerm dtb__640); " -> "; (v_showTerm dtb__641)]) else (if dtb__638 then (String.concat "" ["{"; dtb__637; " : "; (v_showTerm dtb__640); "} -> "; (v_showTerm dtb__641)]) else (String.concat "" ["("; dtb__637; " : "; (v_showTerm dtb__640); ") -> "; (v_showTerm dtb__641)])))
  | C_Term_TType (dtb__642) -> (if ((v_levelToInt dtb__642) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__642))))
  | C_Term_TGlobal (dtb__643) -> dtb__643
  | C_Term_TMeta (dtb__644) -> ("?" ^ (string_of_int dtb__644))
  | C_Term_TVar (dtb__645, dtb__646, dtb__647) -> dtb__645
  | _ -> failwith "DT: impossible branch"
))
# 1093 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__648, dtb__649) -> (match dtb__648 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__650; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__651 } -> (String.concat "" [" "; (v_showTerm dtb__650); (v_showArgTerms dtb__649)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1098 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__652, dtb__653) -> (match dtb__652 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__654; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__655 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__654); ")"])) dtb__653)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1108 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__656, dtb__657) -> (String.concat "" [(v_caseAltName dtb__656); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__656))); " => "; (v_showTerm (v_caseAltBody dtb__656)); " | "; (v_showCoreAlts dtb__657)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1068 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1077 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__658, dtb__659) -> ((v_showSigAppText dtb__658) dtb__659)
  | C_Term_TCon (dtb__660, dtb__661) -> (match dtb__661 with
  | B_dData_dList.C_List_Nil -> dtb__660
  | _ -> (String.concat "" ["("; dtb__660; (v_showSigArgs dtb__661); ")"])
)
  | C_Term_TApp (dtb__662, dtb__663, dtb__664) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__662); " "; (v_showSigParenIfPi dtb__663); ")"])
  | C_Term_TPi (dtb__665, dtb__666, dtb__667, dtb__668, dtb__669) -> ((((v_showPiSig dtb__665) dtb__666) dtb__668) dtb__669)
  | _ -> (v_showTerm mc0)
))
# 1085 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__670, dtb__671, dtb__672, dtb__673, dtb__674) -> (String.concat "" ["("; ((((v_showPiSig dtb__670) dtb__671) dtb__673) dtb__674); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1089 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__675, dtb__676) -> (match dtb__675 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__677; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__678 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__677); (v_showSigArgs dtb__676)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1103 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__679, dtb__680) -> (match dtb__679 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__681; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__682 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__681); ")"])) dtb__680)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__683; f_Closure_closureBody = dtb__684 } -> dtb__683
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__685; f_Closure_closureBody = dtb__686 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__687; f_VCaseAlt_vCaseAltBinders = dtb__688; f_VCaseAlt_vCaseAltClosure = dtb__689 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__690; f_VCaseAlt_vCaseAltBinders = dtb__691; f_VCaseAlt_vCaseAltClosure = dtb__692 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__693; f_VCaseAlt_vCaseAltBinders = dtb__694; f_VCaseAlt_vCaseAltClosure = dtb__695 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__696, dtb__697) -> (match ((v_solsLookup dtb__696) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__698) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__698)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__699) -> (match dtb__699 with
  | C_Neutral_NVar (dtb__700, dtb__701, dtb__702) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__702)
  | C_Neutral_NGlobal (dtb__703, dtb__704) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__704)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__705, dtb__706, dtb__707, dtb__708, dtb__709) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__708) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__709))
  | C_Value_VLam (dtb__710, dtb__711, dtb__712) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__712)
  | C_Value_VCon (dtb__713, dtb__714) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__714)
  | C_Value_VNat (dtb__715) -> false
  | C_Value_VApp (dtb__716, dtb__717) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__716) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__717))
  | C_Value_VCase (dtb__718, dtb__719) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__718) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__719))
  | C_Value_VProj (dtb__720, dtb__721, dtb__722, dtb__723, dtb__724) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__720)
  | C_Value_VIf (dtb__725, dtb__726, dtb__727) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__725) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__726)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__727))
  | C_Value_VType (dtb__728) -> false
  | C_Value_VInt (dtb__729) -> false
  | C_Value_VStr (dtb__730) -> false
  | C_Value_VBool (dtb__731) -> false
  | C_Value_VFloat (dtb__732) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 952 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__733, dtb__734) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__733) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__734))
  | _ -> failwith "DT: impossible branch"
)))
# 961 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__735, dtb__736) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__735)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__736))
  | _ -> failwith "DT: impossible branch"
)))
# 973 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__737; f_Closure_closureBody = dtb__738 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__737) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__738))
  | _ -> failwith "DT: impossible branch"
)))

# 916 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 949 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 970 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 997 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__739) -> false
  | C_Value_VFloat (dtb__740) -> false
  | C_Value_VStr (dtb__741) -> false
  | C_Value_VNat (dtb__742) -> false
  | C_Value_VInt (dtb__743) -> false
  | C_Value_VType (dtb__744) -> false
  | C_Value_VIf (dtb__745, dtb__746, dtb__747) -> (if (if (((v_levelEscapes mc0) mc1) dtb__745) then true else (((v_levelEscapes mc0) mc1) dtb__746)) then true else (((v_levelEscapes mc0) mc1) dtb__747))
  | C_Value_VProj (dtb__748, dtb__749, dtb__750, dtb__751, dtb__752) -> (((v_levelEscapes mc0) mc1) dtb__748)
  | C_Value_VCase (dtb__753, dtb__754) -> (if (((v_levelEscapes mc0) mc1) dtb__753) then true else ((v_levelEscapesAlts mc0) dtb__754))
  | C_Value_VApp (dtb__755, dtb__756) -> (if (((v_levelEscapes mc0) mc1) dtb__755) then true else (((v_levelEscapes mc0) mc1) dtb__756))
  | C_Value_VCon (dtb__757, dtb__758) -> ((v_levelEscapesList mc0) dtb__758)
  | C_Value_VMeta (dtb__759, dtb__760) -> ((v_levelEscapesList mc0) dtb__760)
  | C_Value_VLam (dtb__761, dtb__762, dtb__763) -> ((v_levelEscapesClo mc0) dtb__763)
  | C_Value_VPi (dtb__764, dtb__765, dtb__766, dtb__767, dtb__768) -> (if (((v_levelEscapes mc0) mc1) dtb__767) then true else ((v_levelEscapesClo mc0) dtb__768))
  | C_Value_VNeutral (dtb__769) -> (match dtb__769 with
  | C_Neutral_NVar (dtb__770, dtb__771, dtb__772) -> (if (dtb__771 >= mc0) then true else ((v_levelEscapesList mc0) dtb__772))
  | C_Neutral_NGlobal (dtb__773, dtb__774) -> ((v_levelEscapesList mc0) dtb__774)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1021 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__775, dtb__776) -> (if (((v_levelEscapes mc0) 0) dtb__775) then true else ((v_levelEscapesList mc0) dtb__776))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1025 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__777; f_Closure_closureBody = dtb__778 } -> ((v_levelEscapesList mc0) dtb__777)
  | _ -> failwith "DT: impossible branch"
))
# 1030 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__779, dtb__780) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__779)) then true else ((v_levelEscapesAlts mc0) dtb__780))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__781; f_Sols_solsList = dtb__782; f_Sols_solsDepth = dtb__783 } -> dtb__781
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__784; f_Sols_solsList = dtb__785; f_Sols_solsDepth = dtb__786 } -> dtb__785
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__787; f_Sols_solsList = dtb__788; f_Sols_solsDepth = dtb__789 } -> dtb__789
  | _ -> failwith "DT: impossible branch"
))
