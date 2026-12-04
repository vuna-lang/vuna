open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_ArgRigs = { f_ArgRigs_argRigsFor : (string) -> t_Rig B_dData_dList.t_List }
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) * (Base_dSource.t_Span) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TNat of (int)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Closure) * (t_Closure) | C_Value_VFloat of (float) | C_Value_VNat of (int)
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

# 181 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__8; f_Binder_binderRig = dtb__9; f_Binder_binderSpan = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__11; f_Binder_binderRig = dtb__12; f_Binder_binderSpan = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__14; f_Binder_binderRig = dtb__15; f_Binder_binderSpan = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderNameOf b); B_dData_dTuple.f_Tuple2_t2_u1 = (v_binderRigOf b) })

# 194 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 198 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 249 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 256 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (C_Term_TGlobal (dtb__19)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23, dtb__24) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 253 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 262 "Vuna/Compiler/Core/Term.vuna"
let rec v_spineOfType = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TGlobal (dtb__25) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | C_Term_TRecord (dtb__26, dtb__27) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__27) }
  | C_Term_TApp (dtb__28, dtb__29, dtb__30, dtb__31) -> (match (v_spineOfType dtb__28) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__33 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__33) (B_dData_dList.C_List__x58__x58_ (dtb__29, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 271 "Vuna/Compiler/Core/Term.vuna"
let rec v_resultSpine = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (v_resultSpine dtb__38)
  | _ -> (v_spineOfType mc0)
))

# 287 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 318 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> (B_dData_dList.C_List__x58__x58_ (dtb__41, (v_termSizeArgTerms dtb__40)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (B_dData_dList.C_List__x58__x58_ (dtb__43, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (match dtb__44 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__45; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__46; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__47 } -> ((B_dData_dList.v_append (v_termSizeMaybeTerms dtb__46)) (v_termSizeMaybeTerms dtb__47))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Core/Term.vuna"
let v_collectChildren = (fun (mc0 : (bool, t_Term B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (mc1 : t_Term) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (if dtb__48 then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__49)) })
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 397 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (if (mc0 = dtb__52) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_metaLookupList mc0) dtb__51))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 425 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) })

# 429 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 433 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__54; f_Sols_solsList = dtb__55; f_Sols_solsDepth = dtb__56 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__56)
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__57; f_Sols_solsList = dtb__58; f_Sols_solsDepth = dtb__59 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__57)
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__60; f_Sols_solsList = dtb__61; f_Sols_solsDepth = dtb__62 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__60); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__61)); f_Sols_solsDepth = dtb__62 }
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 518 "Vuna/Compiler/Core/Term.vuna"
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
  | C_Term_TApp (dtb__88, dtb__89, dtb__90, dtb__91) -> false
  | C_Term_TLam (dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> false
  | C_Term_TPi (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101) -> false
  | C_Term_TType (dtb__102) -> false
  | C_Term_TMeta (dtb__103) -> false
  | C_Term_TVar (dtb__104, dtb__105, dtb__106) -> false
  | C_Term_TGlobal (dtb__107) -> ((B_dData_dList.v_memName dtb__107) mc0)
  | C_Term_TFloat (dtb__108) -> true
  | _ -> failwith "DT: impossible branch"
))

# 543 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TRecord (dtb__109, dtb__110) -> (B_dData_dList.C_List__x58__x58_ (dtb__109, mc0))
  | C_Term_TGlobal (dtb__111) -> (B_dData_dList.C_List__x58__x58_ (dtb__111, mc0))
  | _ -> mc0
))

# 548 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 611 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__112) -> (mc0 = dtb__112)
  | _ -> false
))

# 616 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__113)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match dtb__114 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__115; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__116; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__117 } -> dtb__115
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (match dtb__118 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__119; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__120; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__121 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> (B_dData_dTuple_dOps.v_firstOf dtb__122)
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> (B_dData_dTuple_dOps.v_secondOf dtb__123)
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
))

# 654 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__124) -> dtb__124
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamLinearClosure; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf tys); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf tys) }))))

# 663 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 666 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 770 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__125) -> (match ((resolve depth) dtb__125) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__126)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__127, dtb__128, dtb__129, dtb__130, dtb__131) -> (C_Term_TPi (dtb__127, dtb__128, dtb__129, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__130), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__131)))
  | C_Term_TLam (dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (C_Term_TLam (dtb__132, dtb__133, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__134), dtb__135, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__136)))
  | C_Term_TApp (dtb__137, dtb__138, dtb__139, dtb__140) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__137), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__138), dtb__139, dtb__140))
  | C_Term_TCon (dtb__141, dtb__142) -> (C_Term_TCon (dtb__141, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__142)))
  | C_Term_TMk (dtb__143, dtb__144) -> (C_Term_TMk (dtb__143, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__144)))
  | C_Term_TRecord (dtb__145, dtb__146) -> (C_Term_TRecord (dtb__145, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__146)))
  | C_Term_TProj (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__147), dtb__148, dtb__149, dtb__150, dtb__151))
  | C_Term_TRecUpd (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__152), dtb__153, dtb__154, dtb__155, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__154))) dtb__156)))
  | C_Term_TCase (dtb__157, dtb__158) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__157), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__158)))
  | C_Term_TIf (dtb__159, dtb__160, dtb__161) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__159), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__160), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__161)))
  | C_Term_TInt (dtb__162) -> t
  | C_Term_TNat (dtb__163) -> t
  | C_Term_TStr (dtb__164) -> t
  | C_Term_TBool (dtb__165) -> t
  | C_Term_TFloat (dtb__166) -> t
  | C_Term_TVar (dtb__167, dtb__168, dtb__169) -> t
  | C_Term_TGlobal (dtb__170) -> t
  | C_Term_TType (dtb__171) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 799 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (match dtb__172 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetasFuel mc0) mc1) mc2) dtb__174); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__173)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 804 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (match dtb__176 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__178; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__179 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u1 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) dtb__178); B_dData_dTuple.f_Tuple3_t3_u2 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) dtb__179) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 810 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__180; f_CaseAlt_caseAltBinders = dtb__181; f_CaseAlt_caseAltBody = dtb__182 } -> { f_CaseAlt_caseAltName = dtb__180; f_CaseAlt_caseAltBinders = dtb__181; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__181))) dtb__182) }
  | _ -> failwith "DT: impossible branch"
))

# 821 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 857 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 860 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__183, dtb__184, dtb__185, dtb__186, dtb__187) -> (1 + (v_countPis dtb__187))
  | _ -> 0
))

# 880 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__188, dtb__189, dtb__190, dtb__191, dtb__192) -> (1 + (v_countLams dtb__192))
  | _ -> 0
))

# 888 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__193, dtb__194, dtb__195) -> (dtb__194 >= mc0)
  | _ -> false
))

# 903 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__196, dtb__197, dtb__198) -> (dtb__197 < 0)
  | _ -> false
))

# 986 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__199) -> true
  | _ -> false
))

# 990 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__200) -> (B_dData_dMaybe.C_Maybe_Just (dtb__200))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1114 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__201 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (String.concat "" [" "; dtb__203; (v_showBinders dtb__202)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1121 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (if (dtb__205 = 34) then ("\\\"" ^ (v_showCoreChars dtb__206)) else (if (dtb__205 = 92) then ("\\\\" ^ (v_showCoreChars dtb__206)) else (if (dtb__205 = 10) then ("\\n" ^ (v_showCoreChars dtb__206)) else (if (dtb__205 = 9) then ("\\t" ^ (v_showCoreChars dtb__206)) else (if (dtb__205 = 13) then ("\\r" ^ (v_showCoreChars dtb__206)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__205, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__206)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1118 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 97 "Vuna/Compiler/Core/Term.vuna"
let v_argRigsFor = (fun p -> (match p with
  | { f_ArgRigs_argRigsFor = dtb__207 } -> dtb__207
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__208; f_Binder_binderRig = dtb__209; f_Binder_binderSpan = dtb__210 } -> dtb__208
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__211; f_Binder_binderRig = dtb__212; f_Binder_binderSpan = dtb__213 } -> dtb__212
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__214; f_Binder_binderRig = dtb__215; f_Binder_binderSpan = dtb__216 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__217; f_CaseAlt_caseAltBinders = dtb__218; f_CaseAlt_caseAltBody = dtb__219 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__220; f_CaseAlt_caseAltBinders = dtb__221; f_CaseAlt_caseAltBody = dtb__222 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__223; f_CaseAlt_caseAltBinders = dtb__224; f_CaseAlt_caseAltBody = dtb__225 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__226), (v_termSizeAltTerms dtb__227)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__228, dtb__229, dtb__230) -> (B_dData_dList.C_List__x58__x58_ (dtb__228, (B_dData_dList.C_List__x58__x58_ (dtb__229, (B_dData_dList.C_List__x58__x58_ (dtb__230, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__231, dtb__232, dtb__233, dtb__234, dtb__235) -> (B_dData_dList.C_List__x58__x58_ (dtb__231, (B_dData_dList.C_List__x58__x58_ (dtb__235, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__236, dtb__237, dtb__238, dtb__239, dtb__240) -> (B_dData_dList.C_List__x58__x58_ (dtb__236, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__241, dtb__242) -> (B_dData_dList.C_List__x58__x58_ (dtb__241, (v_termSizeAltTerms dtb__242)))
  | C_Term_TRecord (dtb__243, dtb__244) -> (v_termSizeArgTerms dtb__244)
  | C_Term_TMk (dtb__245, dtb__246) -> (v_termSizeArgTerms dtb__246)
  | C_Term_TNat (dtb__247) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__248, dtb__249) -> (v_termSizeArgTerms dtb__249)
  | C_Term_TApp (dtb__250, dtb__251, dtb__252, dtb__253) -> (B_dData_dList.C_List__x58__x58_ (dtb__250, (B_dData_dList.C_List__x58__x58_ (dtb__251, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__254, dtb__255, dtb__256, dtb__257, dtb__258) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__256)) (B_dData_dList.C_List__x58__x58_ (dtb__258, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__259, dtb__260, dtb__261, dtb__262, dtb__263) -> (B_dData_dList.C_List__x58__x58_ (dtb__262, (B_dData_dList.C_List__x58__x58_ (dtb__263, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__264) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__265) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__266) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__267) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__268) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__269) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__270) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__271, dtb__272, dtb__273) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__274, dtb__275) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__274)) dtb__275))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 342 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (let acc1 = ((f acc) t) in (match t with
  | C_Term_TVar (dtb__276, dtb__277, dtb__278) -> acc1
  | C_Term_TMeta (dtb__279) -> acc1
  | C_Term_TGlobal (dtb__280) -> acc1
  | C_Term_TType (dtb__281) -> acc1
  | C_Term_TInt (dtb__282) -> acc1
  | C_Term_TStr (dtb__283) -> acc1
  | C_Term_TFloat (dtb__284) -> acc1
  | C_Term_TBool (dtb__285) -> acc1
  | C_Term_TNat (dtb__286) -> acc1
  | C_Term_TPi (dtb__287, dtb__288, dtb__289, dtb__290, dtb__291) -> (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__290)) dtb__291)
  | C_Term_TLam (dtb__292, dtb__293, dtb__294, dtb__295, dtb__296) -> (((v_foldTermPlain f) acc1) dtb__296)
  | C_Term_TApp (dtb__297, dtb__298, dtb__299, dtb__300) -> (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__297)) dtb__298)
  | C_Term_TCon (dtb__301, dtb__302) -> (((v_foldTermArgs f) acc1) dtb__302)
  | C_Term_TMk (dtb__303, dtb__304) -> (((v_foldTermArgs f) acc1) dtb__304)
  | C_Term_TRecord (dtb__305, dtb__306) -> (((v_foldTermArgs f) acc1) dtb__306)
  | C_Term_TCase (dtb__307, dtb__308) -> (((v_foldTermAlts f) (((v_foldTermPlain f) acc1) dtb__307)) dtb__308)
  | C_Term_TProj (dtb__309, dtb__310, dtb__311, dtb__312, dtb__313) -> (((v_foldTermPlain f) acc1) dtb__309)
  | C_Term_TRecUpd (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__314)) dtb__318)
  | C_Term_TIf (dtb__319, dtb__320, dtb__321) -> (((v_foldTermPlain f) (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__319)) dtb__320)) dtb__321)
  | _ -> failwith "DT: impossible branch"
)))
# 368 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermArgs = (fun mc0 mc1 (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__322, dtb__323) -> (match dtb__322 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__324; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__325 } -> (((v_foldTermArgs mc0) (((v_foldTermPlain mc0) mc1) dtb__324)) dtb__323)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 373 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermAlts = (fun mc0 mc1 (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (((v_foldTermAlts mc0) (((v_foldTermPlain mc0) mc1) (v_caseAltBody dtb__326))) dtb__327)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (t : t_Term) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((v_foldTermPlain v_collectChildren) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }) t))))

# 386 "Vuna/Compiler/Core/Term.vuna"
let v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (((v_foldTermPlain (fun (acc : bool) (c : t_Term) -> (if acc then true else (pred c)))) false) t))

# 456 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__328) -> (match ((v_solsLookup dtb__328) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__330, dtb__331, dtb__332) -> false
  | C_Term_TGlobal (dtb__333) -> false
  | C_Term_TType (dtb__334) -> false
  | C_Term_TPi (dtb__335, dtb__336, dtb__337, dtb__338, dtb__339) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__338) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__339))
  | C_Term_TLam (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (let tys = (let nd_uscrut8 = dtb__342 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__345) -> (match dtb__345 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__346; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__347; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__348 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__347) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__348))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__344)))
  | C_Term_TApp (dtb__349, dtb__350, dtb__351, dtb__352) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__349) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__350))
  | C_Term_TCon (dtb__353, dtb__354) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__354)
  | C_Term_TNat (dtb__355) -> false
  | C_Term_TMk (dtb__356, dtb__357) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__357)
  | C_Term_TRecord (dtb__358, dtb__359) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__359)
  | C_Term_TProj (dtb__360, dtb__361, dtb__362, dtb__363, dtb__364) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__360)
  | C_Term_TRecUpd (dtb__365, dtb__366, dtb__367, dtb__368, dtb__369) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__365) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__369))
  | C_Term_TCase (dtb__370, dtb__371) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__370) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__371))
  | C_Term_TInt (dtb__372) -> false
  | C_Term_TStr (dtb__373) -> false
  | C_Term_TFloat (dtb__374) -> false
  | C_Term_TBool (dtb__375) -> false
  | C_Term_TIf (dtb__376, dtb__377, dtb__378) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__376) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__377)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__378))
  | _ -> failwith "DT: impossible branch"
)))
# 491 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__379)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 495 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (match dtb__380 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__382; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__383 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__382) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__381))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 504 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__384)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__385))
  | _ -> failwith "DT: impossible branch"
)))

# 452 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 515 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 539 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (B_dData_dList.v_reverse (((v_foldTermPlain v_termGlobalNameAt) B_dData_dList.C_List_Nil) t)))

# 558 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 561 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__386) -> false
  | C_Term_TIf (dtb__387, dtb__388, dtb__389) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__387) then true else (((v_termAnyScoped mc0) mc1) dtb__388)) then true else (((v_termAnyScoped mc0) mc1) dtb__389))
  | C_Term_TBool (dtb__390) -> false
  | C_Term_TStr (dtb__391) -> false
  | C_Term_TInt (dtb__392) -> false
  | C_Term_TCase (dtb__393, dtb__394) -> (if (((v_termAnyScoped mc0) mc1) dtb__393) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__394))
  | C_Term_TRecUpd (dtb__395, dtb__396, dtb__397, dtb__398, dtb__399) -> (if (((v_termAnyScoped mc0) mc1) dtb__395) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__397))) dtb__399))
  | C_Term_TProj (dtb__400, dtb__401, dtb__402, dtb__403, dtb__404) -> (((v_termAnyScoped mc0) mc1) dtb__400)
  | C_Term_TRecord (dtb__405, dtb__406) -> (((v_termAnyScopedArgs mc0) mc1) dtb__406)
  | C_Term_TMk (dtb__407, dtb__408) -> (((v_termAnyScopedArgs mc0) mc1) dtb__408)
  | C_Term_TNat (dtb__409) -> false
  | C_Term_TCon (dtb__410, dtb__411) -> (((v_termAnyScopedArgs mc0) mc1) dtb__411)
  | C_Term_TApp (dtb__412, dtb__413, dtb__414, dtb__415) -> (if (((v_termAnyScoped mc0) mc1) dtb__412) then true else (((v_termAnyScoped mc0) mc1) dtb__413))
  | C_Term_TLam (dtb__416, dtb__417, dtb__418, dtb__419, dtb__420) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__418) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__420))
  | C_Term_TPi (dtb__421, dtb__422, dtb__423, dtb__424, dtb__425) -> (if (((v_termAnyScoped mc0) mc1) dtb__424) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__425))
  | C_Term_TType (dtb__426) -> false
  | C_Term_TGlobal (dtb__427) -> false
  | C_Term_TMeta (dtb__428) -> false
  | C_Term_TVar (dtb__429, dtb__430, dtb__431) -> false
  | _ -> failwith "DT: impossible branch"
))
# 588 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> (match dtb__432 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__433; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__434; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__435 } -> (if (((v_termAnyScopedMaybe mc0) mc1) dtb__434) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) dtb__435))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 593 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (((v_termAnyScoped mc0) mc1) dtb__436)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 597 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__437, dtb__438) -> (match dtb__437 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__439; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__440 } -> (if (((v_termAnyScoped mc0) mc1) dtb__439) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__438))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 602 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__441, dtb__442) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__441)))) (v_caseAltBody dtb__441)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__442))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 682 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__443, dtb__444) -> (match mc2 with
  | C_Term_TFloat (dtb__445) -> (C_Term_TFloat (dtb__445))
  | C_Term_TIf (dtb__446, dtb__447, dtb__448) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__446), (((v_mapTermScoped mc0) mc1) dtb__447), (((v_mapTermScoped mc0) mc1) dtb__448)))
  | C_Term_TBool (dtb__449) -> (C_Term_TBool (dtb__449))
  | C_Term_TStr (dtb__450) -> (C_Term_TStr (dtb__450))
  | C_Term_TInt (dtb__451) -> (C_Term_TInt (dtb__451))
  | C_Term_TCase (dtb__452, dtb__453) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__452), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__453)))
  | C_Term_TRecUpd (dtb__454, dtb__455, dtb__456, dtb__457, dtb__458) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__454), dtb__455, dtb__456, dtb__457, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__456))) dtb__458)))
  | C_Term_TProj (dtb__459, dtb__460, dtb__461, dtb__462, dtb__463) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__459), dtb__460, dtb__461, dtb__462, dtb__463))
  | C_Term_TRecord (dtb__464, dtb__465) -> (C_Term_TRecord (dtb__464, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__465)))
  | C_Term_TMk (dtb__466, dtb__467) -> (C_Term_TMk (dtb__466, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__467)))
  | C_Term_TNat (dtb__468) -> (C_Term_TNat (dtb__468))
  | C_Term_TCon (dtb__469, dtb__470) -> (C_Term_TCon (dtb__469, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__470)))
  | C_Term_TApp (dtb__471, dtb__472, dtb__473, dtb__474) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__471), (((v_mapTermScoped mc0) mc1) dtb__472), dtb__473, dtb__474))
  | C_Term_TLam (dtb__475, dtb__476, dtb__477, dtb__478, dtb__479) -> (let slot2 = (let nd_uscrut10 = dtb__477 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> (match dtb__480 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__481; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__482; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__483 } -> (let bt2 = (match dtb__482 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__485) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__485)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__483 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__484) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__484)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__481; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__475, dtb__476, slot2, dtb__478, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__479))))
  | C_Term_TPi (dtb__486, dtb__487, dtb__488, dtb__489, dtb__490) -> (C_Term_TPi (dtb__486, dtb__487, dtb__488, (((v_mapTermScoped mc0) mc1) dtb__489), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__490)))
  | C_Term_TType (dtb__491) -> (C_Term_TType (dtb__491))
  | C_Term_TGlobal (dtb__492) -> (C_Term_TGlobal (dtb__492))
  | C_Term_TMeta (dtb__493) -> (C_Term_TMeta (dtb__493))
  | C_Term_TVar (dtb__494, dtb__495, dtb__496) -> (if (dtb__495 = (dtb__443 + mc1)) then dtb__444 else (C_Term_TVar (dtb__494, dtb__495, dtb__496)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__497) -> (match mc2 with
  | C_Term_TFloat (dtb__498) -> (C_Term_TFloat (dtb__498))
  | C_Term_TIf (dtb__499, dtb__500, dtb__501) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__499), (((v_mapTermScoped mc0) mc1) dtb__500), (((v_mapTermScoped mc0) mc1) dtb__501)))
  | C_Term_TBool (dtb__502) -> (C_Term_TBool (dtb__502))
  | C_Term_TStr (dtb__503) -> (C_Term_TStr (dtb__503))
  | C_Term_TInt (dtb__504) -> (C_Term_TInt (dtb__504))
  | C_Term_TCase (dtb__505, dtb__506) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__505), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__506)))
  | C_Term_TRecUpd (dtb__507, dtb__508, dtb__509, dtb__510, dtb__511) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__507), dtb__508, dtb__509, dtb__510, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__509))) dtb__511)))
  | C_Term_TProj (dtb__512, dtb__513, dtb__514, dtb__515, dtb__516) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__512), dtb__513, dtb__514, dtb__515, dtb__516))
  | C_Term_TRecord (dtb__517, dtb__518) -> (C_Term_TRecord (dtb__517, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__518)))
  | C_Term_TMk (dtb__519, dtb__520) -> (C_Term_TMk (dtb__519, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__520)))
  | C_Term_TNat (dtb__521) -> (C_Term_TNat (dtb__521))
  | C_Term_TCon (dtb__522, dtb__523) -> (C_Term_TCon (dtb__522, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__523)))
  | C_Term_TApp (dtb__524, dtb__525, dtb__526, dtb__527) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__524), (((v_mapTermScoped mc0) mc1) dtb__525), dtb__526, dtb__527))
  | C_Term_TLam (dtb__528, dtb__529, dtb__530, dtb__531, dtb__532) -> (let slot2 = (let nd_uscrut9 = dtb__530 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__533) -> (match dtb__533 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__534; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__535; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__536 } -> (let bt2 = (match dtb__535 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__538) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__538)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__536 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__537) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__537)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__534; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__528, dtb__529, slot2, dtb__531, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__532))))
  | C_Term_TPi (dtb__539, dtb__540, dtb__541, dtb__542, dtb__543) -> (C_Term_TPi (dtb__539, dtb__540, dtb__541, (((v_mapTermScoped mc0) mc1) dtb__542), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__543)))
  | C_Term_TType (dtb__544) -> (C_Term_TType (dtb__544))
  | C_Term_TGlobal (dtb__545) -> (C_Term_TGlobal (dtb__545))
  | C_Term_TMeta (dtb__546) -> (C_Term_TMeta (dtb__546))
  | C_Term_TVar (dtb__547, dtb__548, dtb__549) -> (if (dtb__548 >= mc1) then (C_Term_TVar (dtb__547, (dtb__548 + dtb__497), dtb__549)) else (C_Term_TVar (dtb__547, dtb__548, dtb__549)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 741 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 815 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 825 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 751 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 748 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 836 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__550, dtb__551, dtb__552, dtb__553, dtb__554) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__550, dtb__551, dtb__552, dtb__553, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__554))))) else (C_Term_TPi (dtb__550, dtb__551, dtb__552, dtb__553, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__554))))
  | _ -> mc4
))

# 830 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 848 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__555, dtb__556, dtb__557, dtb__558, dtb__559) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__555, dtb__556, dtb__557, dtb__558, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__559))))) else (C_Term_TPi (dtb__555, dtb__556, dtb__557, dtb__558, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__559))))
  | _ -> mc5
))

# 845 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 872 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__560, dtb__561, dtb__562, dtb__563, dtb__564) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__560, dtb__561, dtb__562, dtb__563, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__564))))) else (C_Term_TLam (dtb__560, dtb__561, dtb__562, dtb__563, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__564))))
  | _ -> mc3
))

# 869 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 885 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 893 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 900 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 907 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__565, dtb__566) -> (match dtb__565 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__567; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__568 } -> (if (v_hasNegativeVar dtb__567) then true else (v_anyNegativeVarArgs dtb__566))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 911 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__569, dtb__570) -> (if (v_hasNegativeVar (v_caseAltBody dtb__569)) then true else (v_anyNegativeVarAlts dtb__570))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__571, dtb__572, dtb__573) -> (String.concat "" ["if "; (v_showTerm dtb__571); " then "; (v_showTerm dtb__572); " else "; (v_showTerm dtb__573)])
  | C_Term_TBool (dtb__574) -> (if dtb__574 then "True" else "False")
  | C_Term_TFloat (dtb__575) -> dtb__575
  | C_Term_TStr (dtb__576) -> (v_showCoreString dtb__576)
  | C_Term_TNat (dtb__577) -> (string_of_int dtb__577)
  | C_Term_TInt (dtb__578) -> (string_of_int dtb__578)
  | C_Term_TCase (dtb__579, dtb__580) -> (String.concat "" ["case "; (v_showTerm dtb__579); " of "; (v_showCoreAlts dtb__580)])
  | C_Term_TRecUpd (dtb__581, dtb__582, dtb__583, dtb__584, dtb__585) -> (String.concat "" [(v_showTerm dtb__581); " with "; dtb__582; " "; (v_showTerm dtb__585)])
  | C_Term_TProj (dtb__586, dtb__587, dtb__588, dtb__589, dtb__590) -> (String.concat "" [(v_showTerm dtb__586); "."; dtb__587; "#"; (string_of_int dtb__590)])
  | C_Term_TRecord (dtb__591, dtb__592) -> ((v_recordAppShow dtb__591) dtb__592)
  | C_Term_TMk (dtb__593, dtb__594) -> (String.concat "" ["("; dtb__593; (v_showArgTerms dtb__594); ")"])
  | C_Term_TCon (dtb__595, dtb__596) -> (String.concat "" ["("; dtb__595; (v_showArgTerms dtb__596); ")"])
  | C_Term_TApp (dtb__597, dtb__598, dtb__599, dtb__600) -> (String.concat "" ["("; (v_showTerm dtb__597); " "; (v_showTerm dtb__598); ")"])
  | C_Term_TLam (dtb__601, dtb__602, dtb__603, dtb__604, dtb__605) -> (String.concat "" ["\\"; dtb__601; " => "; (v_showTerm dtb__605)])
  | C_Term_TPi (dtb__606, dtb__607, dtb__608, dtb__609, dtb__610) -> (if (dtb__606 = "_") then (String.concat "" [(v_showTerm dtb__609); " -> "; (v_showTerm dtb__610)]) else (if dtb__607 then (String.concat "" ["{"; dtb__606; " : "; (v_showTerm dtb__609); "} -> "; (v_showTerm dtb__610)]) else (String.concat "" ["("; dtb__606; " : "; (v_showTerm dtb__609); ") -> "; (v_showTerm dtb__610)])))
  | C_Term_TType (dtb__611) -> (if ((v_levelToInt dtb__611) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__611))))
  | C_Term_TGlobal (dtb__612) -> dtb__612
  | C_Term_TMeta (dtb__613) -> ("?" ^ (string_of_int dtb__613))
  | C_Term_TVar (dtb__614, dtb__615, dtb__616) -> dtb__614
  | _ -> failwith "DT: impossible branch"
))
# 1094 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__617, dtb__618) -> (match dtb__617 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__619; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__620 } -> (String.concat "" [" "; (v_showTerm dtb__619); (v_showArgTerms dtb__618)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1099 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__621, dtb__622) -> (match dtb__621 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__623; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__624 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__623); ")"])) dtb__622)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1109 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__625, dtb__626) -> (String.concat "" [(v_caseAltName dtb__625); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__625))); " => "; (v_showTerm (v_caseAltBody dtb__625)); " | "; (v_showCoreAlts dtb__626)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1069 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1078 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__627, dtb__628) -> ((v_showSigAppText dtb__627) dtb__628)
  | C_Term_TCon (dtb__629, dtb__630) -> (match dtb__630 with
  | B_dData_dList.C_List_Nil -> dtb__629
  | _ -> (String.concat "" ["("; dtb__629; (v_showSigArgs dtb__630); ")"])
)
  | C_Term_TApp (dtb__631, dtb__632, dtb__633, dtb__634) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__631); " "; (v_showSigParenIfPi dtb__632); ")"])
  | C_Term_TPi (dtb__635, dtb__636, dtb__637, dtb__638, dtb__639) -> ((((v_showPiSig dtb__635) dtb__636) dtb__638) dtb__639)
  | _ -> (v_showTerm mc0)
))
# 1086 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__640, dtb__641, dtb__642, dtb__643, dtb__644) -> (String.concat "" ["("; ((((v_showPiSig dtb__640) dtb__641) dtb__643) dtb__644); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1090 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__645, dtb__646) -> (match dtb__645 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__647; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__648 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__647); (v_showSigArgs dtb__646)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1104 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__649, dtb__650) -> (match dtb__649 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__651; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__652 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__651); ")"])) dtb__650)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__653; f_Closure_closureBody = dtb__654 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__655; f_Closure_closureBody = dtb__656 } -> dtb__656
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__657; f_VCaseAlt_vCaseAltBinders = dtb__658; f_VCaseAlt_vCaseAltClosure = dtb__659 } -> dtb__657
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__660; f_VCaseAlt_vCaseAltBinders = dtb__661; f_VCaseAlt_vCaseAltClosure = dtb__662 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__663; f_VCaseAlt_vCaseAltBinders = dtb__664; f_VCaseAlt_vCaseAltClosure = dtb__665 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 920 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__666, dtb__667) -> (match ((v_solsLookup dtb__666) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__668) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__668)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__669) -> (match dtb__669 with
  | C_Neutral_NVar (dtb__670, dtb__671, dtb__672) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__672)
  | C_Neutral_NGlobal (dtb__673, dtb__674) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__674)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__675, dtb__676, dtb__677, dtb__678, dtb__679) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__678) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__679))
  | C_Value_VLam (dtb__680, dtb__681, dtb__682) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__682)
  | C_Value_VCon (dtb__683, dtb__684) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__684)
  | C_Value_VNat (dtb__685) -> false
  | C_Value_VApp (dtb__686, dtb__687) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__686) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__687))
  | C_Value_VCase (dtb__688, dtb__689) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__688) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__689))
  | C_Value_VProj (dtb__690, dtb__691, dtb__692, dtb__693, dtb__694) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__690)
  | C_Value_VIf (dtb__695, dtb__696, dtb__697) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__695) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__696)) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__697))
  | C_Value_VType (dtb__698) -> false
  | C_Value_VInt (dtb__699) -> false
  | C_Value_VStr (dtb__700) -> false
  | C_Value_VBool (dtb__701) -> false
  | C_Value_VFloat (dtb__702) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 953 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__703, dtb__704) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__703) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__704))
  | _ -> failwith "DT: impossible branch"
)))
# 962 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__705, dtb__706) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__705)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__706))
  | _ -> failwith "DT: impossible branch"
)))
# 974 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__707; f_Closure_closureBody = dtb__708 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__707) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__708))
  | _ -> failwith "DT: impossible branch"
)))

# 917 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 950 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 971 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 998 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__709) -> false
  | C_Value_VFloat (dtb__710) -> false
  | C_Value_VStr (dtb__711) -> false
  | C_Value_VNat (dtb__712) -> false
  | C_Value_VInt (dtb__713) -> false
  | C_Value_VType (dtb__714) -> false
  | C_Value_VIf (dtb__715, dtb__716, dtb__717) -> (if (if (((v_levelEscapes mc0) mc1) dtb__715) then true else ((v_levelEscapesClo mc0) dtb__716)) then true else ((v_levelEscapesClo mc0) dtb__717))
  | C_Value_VProj (dtb__718, dtb__719, dtb__720, dtb__721, dtb__722) -> (((v_levelEscapes mc0) mc1) dtb__718)
  | C_Value_VCase (dtb__723, dtb__724) -> (if (((v_levelEscapes mc0) mc1) dtb__723) then true else ((v_levelEscapesAlts mc0) dtb__724))
  | C_Value_VApp (dtb__725, dtb__726) -> (if (((v_levelEscapes mc0) mc1) dtb__725) then true else (((v_levelEscapes mc0) mc1) dtb__726))
  | C_Value_VCon (dtb__727, dtb__728) -> ((v_levelEscapesList mc0) dtb__728)
  | C_Value_VMeta (dtb__729, dtb__730) -> ((v_levelEscapesList mc0) dtb__730)
  | C_Value_VLam (dtb__731, dtb__732, dtb__733) -> ((v_levelEscapesClo mc0) dtb__733)
  | C_Value_VPi (dtb__734, dtb__735, dtb__736, dtb__737, dtb__738) -> (if (((v_levelEscapes mc0) mc1) dtb__737) then true else ((v_levelEscapesClo mc0) dtb__738))
  | C_Value_VNeutral (dtb__739) -> (match dtb__739 with
  | C_Neutral_NVar (dtb__740, dtb__741, dtb__742) -> (if (dtb__741 >= mc0) then true else ((v_levelEscapesList mc0) dtb__742))
  | C_Neutral_NGlobal (dtb__743, dtb__744) -> ((v_levelEscapesList mc0) dtb__744)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1022 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__745, dtb__746) -> (if (((v_levelEscapes mc0) 0) dtb__745) then true else ((v_levelEscapesList mc0) dtb__746))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1026 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__747; f_Closure_closureBody = dtb__748 } -> ((v_levelEscapesList mc0) dtb__747)
  | _ -> failwith "DT: impossible branch"
))
# 1031 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__749, dtb__750) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__749)) then true else ((v_levelEscapesAlts mc0) dtb__750))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 416 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__751; f_Sols_solsList = dtb__752; f_Sols_solsDepth = dtb__753 } -> dtb__751
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__754; f_Sols_solsList = dtb__755; f_Sols_solsDepth = dtb__756 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__757; f_Sols_solsList = dtb__758; f_Sols_solsDepth = dtb__759 } -> dtb__759
  | _ -> failwith "DT: impossible branch"
))
