open Vuna_runtime
type t_CoverVerdict = C_CoverVerdict_CoverProved | C_CoverVerdict_CoverMissing | C_CoverVerdict_CoverUnknown
and t_CtorFamily = C_CtorFamily_CtorFamilyJudgeable of ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List) | C_CtorFamily_CtorFamilyIndexed of ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List) | C_CtorFamily_CtorFamilyUnknown
and t_Witness = C_Witness_WitnessProved | C_Witness_WitnessMissing of (Frontend_dAst.t_Pat Core.t_List) | C_Witness_WitnessUnknown

# 44 "Vunac/Elab/Coverage.vuna"
let v_emptyPatSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 60 "Vunac/Elab/Coverage.vuna"
let v_specializationCover = (fun (mc0 : bool) -> (if mc0 then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing))

# 65 "Vunac/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_wilds = (fun (n : int) -> (if (n <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), (v_wilds (n - 1))))))

# 69 "Vunac/Elab/Coverage.vuna"
let rec v_patHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__0, dtb__1, dtb__2) -> (v_patHead dtb__1)
  | _ -> mc0
))

# 73 "Vunac/Elab/Coverage.vuna"
let v_headCtorName = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (match (v_patHead dtb__3) with
  | Frontend_dAst.C_Pat_PCon (dtb__5, dtb__6, dtb__7) -> (B_dData_dMaybe.C_Maybe_Just (dtb__5))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Elab/Coverage.vuna"
let v_ctorHeadsOf = (fun (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (B_dData_dList.v_nubNames ((B_dData_dList.v_mapMaybe v_headCtorName) rows)))

# 86 "Vunac/Elab/Coverage.vuna"
let v_hasNatCtorHead = (fun (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match (v_ctorHeadsOf rows) with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (dtb__8 = Base_dIntrinsics.v_natZeroCtor) then true else (dtb__8 = Base_dIntrinsics.v_natSuccCtor))
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vunac/Elab/Coverage.vuna"
let v_patIsBinder = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__10, dtb__11, dtb__12) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__13, dtb__14) -> false
  | Frontend_dAst.C_Pat_PInt (dtb__15, dtb__16) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__17, dtb__18, dtb__19) -> false
  | Frontend_dAst.C_Pat_PAs (dtb__20, dtb__21, dtb__22) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__23) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__24, dtb__25) -> true
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vunac/Elab/Coverage.vuna"
let v_isWildHead = (fun (p : Frontend_dAst.t_Pat) -> (v_patIsBinder (v_patHead p)))

# 109 "Vunac/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_defaultRows = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__26 with
  | Core.C_List_Nil -> (v_defaultRows dtb__27)
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (v_isWildHead dtb__28) then (Core.C_List__x58__x58_ (dtb__29, (v_defaultRows dtb__27))) else (v_defaultRows dtb__27))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vunac/Elab/Coverage.vuna"
let rec v_concatMapRow = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List) -> Frontend_dAst.t_Pat Core.t_List Core.t_List) (mc1 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> ((B_dData_dList.v_append (mc0 dtb__30)) ((v_concatMapRow mc0) dtb__31))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vunac/Elab/Coverage.vuna"
let v_specializeRow = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Pat Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> (match (v_patHead dtb__32) with
  | Frontend_dAst.C_Pat_PCon (dtb__34, dtb__35, dtb__36) -> (if (dtb__34 = mc1) then (Core.C_List__x58__x58_ (((B_dData_dList.v_append dtb__35) dtb__33), Core.C_List_Nil)) else Core.C_List_Nil)
  | Frontend_dAst.C_Pat_PVar (dtb__37, dtb__38) -> (Core.C_List__x58__x58_ (((B_dData_dList.v_append (v_wilds mc0)) dtb__33), Core.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__39) -> (Core.C_List__x58__x58_ (((B_dData_dList.v_append (v_wilds mc0)) dtb__33), Core.C_List_Nil))
  | Frontend_dAst.C_Pat_PAs (dtb__40, dtb__41, dtb__42) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__43, dtb__44) -> (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__43 = 0) then (Core.C_List__x58__x58_ (dtb__33, Core.C_List_Nil)) else Core.C_List_Nil) else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__43 > 0) then (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__43 - 1), dtb__44)), dtb__33)), Core.C_List_Nil)) else Core.C_List_Nil) else Core.C_List_Nil))
  | Frontend_dAst.C_Pat_PStr (dtb__45, dtb__46) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PRecord (dtb__47, dtb__48, dtb__49) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vunac/Elab/Coverage.vuna"
let v_specializeCtor = (fun (ar : int) (cname : string) (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> ((v_concatMapRow ((v_specializeRow ar) cname)) rows))

# 139 "Vunac/Elab/Coverage.vuna"
let rec v_hasNilRow = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | Core.C_List_Nil -> true
  | _ -> (v_hasNilRow dtb__51)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vunac/Elab/Coverage.vuna"
let rec v_hasCtorName = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__52 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (if (dtb__54 = mc0) then true else ((v_hasCtorName mc0) dtb__53))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vunac/Elab/Coverage.vuna"
let v_entryMatches = (fun (mc0 : string) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__56; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__57; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__58 } -> ((v_hasCtorName mc0) dtb__58)
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vunac/Elab/Coverage.vuna"
let v_familyOfEntry = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__59; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__60; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__61 } -> (if dtb__60 then (C_CtorFamily_CtorFamilyJudgeable (dtb__61)) else (C_CtorFamily_CtorFamilyIndexed (dtb__61)))
  | _ -> failwith "DT: impossible branch"
))

# 168 "Vunac/Elab/Coverage.vuna"
let rec v_ctorFamilyGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string) (mc2 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (if ((v_entryMatches mc1) dtb__62) then (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> C_CtorFamily_CtorFamilyUnknown
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctorFamilyGo dtb__63) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__62)))
  | _ -> failwith "DT: impossible branch"
) else (((v_ctorFamilyGo dtb__63) mc1) mc2))
  | Core.C_List_Nil -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (v_familyOfEntry dtb__65)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_CtorFamily_CtorFamilyUnknown
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vunac/Elab/Coverage.vuna"
let v_ctorFamily = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (cname : string) -> (((v_ctorFamilyGo table) cname) B_dData_dMaybe.C_Maybe_Nothing))

# 191 "Vunac/Elab/Coverage.vuna"
let v_ctorNeedsReachOracle = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__66) -> false
  | _ -> true
))

# 197 "Vunac/Elab/Coverage.vuna"
let v_familyCtors = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__67))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 219 "Vunac/Elab/Coverage.vuna"
let rec v_familyNamed = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (match dtb__68 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__70; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__71; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__72 } -> (if (dtb__70 = mc1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__70; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__71; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__72 })) else ((v_familyNamed dtb__69) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vunac/Elab/Coverage.vuna"
let v_familyOfEntryMaybe = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__73; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__74; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__75 } -> (if dtb__74 then (B_dData_dMaybe.C_Maybe_Just (dtb__75)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vunac/Elab/Coverage.vuna"
let rec v_hasShortCtor = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__76 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__79 } -> (if ((Frontend_dAst.v_ctorShortName dtb__78) = mc0) then true else ((v_hasShortCtor mc0) dtb__77))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vunac/Elab/Coverage.vuna"
let rec v_anyShortCtor = (fun (mc0 : string Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((v_hasShortCtor dtb__80) mc1) then true else ((v_anyShortCtor dtb__81) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vunac/Elab/Coverage.vuna"
let v_entryHasShort = (fun (mc0 : string Core.t_List) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__82; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__83; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__84 } -> (if dtb__83 then ((v_anyShortCtor mc0) dtb__84) else false)
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vunac/Elab/Coverage.vuna"
let rec v_familyOfShortCtorsGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string Core.t_List) (mc2 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (if ((v_entryHasShort mc1) dtb__85) then (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_familyOfShortCtorsGo dtb__86) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__85)))
  | _ -> failwith "DT: impossible branch"
) else (((v_familyOfShortCtorsGo dtb__86) mc1) mc2))
  | Core.C_List_Nil -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (v_familyOfEntryMaybe dtb__88)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vunac/Elab/Coverage.vuna"
let v_familyOfShortCtors = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (shorts : string Core.t_List) -> (match ((v_familyNamed table) Base_dIntrinsics.v_listFamilyName) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (if ((v_entryHasShort shorts) dtb__89) then (v_familyOfEntryMaybe dtb__89) else (((v_familyOfShortCtorsGo table) shorts) B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_familyOfShortCtorsGo table) shorts) B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vunac/Elab/Coverage.vuna"
let rec v_firstTargetIn = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__90, dtb__91) -> (if ((B_dData_dList.v_memName dtb__90) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) mc0)) then (B_dData_dMaybe.C_Maybe_Just (dtb__90)) else ((v_firstTargetIn mc0) dtb__91))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vunac/Elab/Coverage.vuna"
let rec v_findShortCtor = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__92, dtb__93) -> (if ((B_dData_dList.v_memName (Frontend_dAst.v_ctorShortName (B_dData_dTuple_dOps.v_firstOf dtb__92))) mc1) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__92))) else ((v_findShortCtor dtb__93) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vunac/Elab/Coverage.vuna"
let v_sentinelCtorIn = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (h : string) -> (let nd_uscrut2 = (Frontend_dReserved.v_classify h) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__94) -> (match dtb__94 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_findShortCtor ctors) (Core.C_List__x58__x58_ ("::", (Core.C_List__x58__x58_ ("Cons", Core.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((v_findShortCtor ctors) (Core.C_List__x58__x58_ ("Nil", Core.C_List_Nil)))
  | _ -> (match (Frontend_dReserved.v_overCtorTargets h) with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (h))
  | dtb__95 -> ((v_firstTargetIn ctors) dtb__95)
)
)
  | _ -> (match (Frontend_dReserved.v_overCtorTargets h) with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (h))
  | dtb__96 -> ((v_firstTargetIn ctors) dtb__96)
)
)))

# 280 "Vunac/Elab/Coverage.vuna"
let v_orderedCtors = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (heads : string Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic e))) heads)))) ctors)) ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dTuple.t_Tuple2) -> ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic e))) heads))) ctors)))

# 286 "Vunac/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_takePats = (fun (n : int) (xs : Frontend_dAst.t_Pat Core.t_List) -> (if (n <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__97, dtb__98) -> (Core.C_List__x58__x58_ (dtb__97, ((v_takePats (n - 1)) dtb__98)))
  | _ -> failwith "DT: impossible branch"
)))

# 295 "Vunac/Elab/Coverage.vuna"
let rec v_dropPats = (fun (n : int) (xs : Frontend_dAst.t_Pat Core.t_List) -> (if (n <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__99, dtb__100) -> ((v_dropPats (n - 1)) dtb__100)
  | _ -> failwith "DT: impossible branch"
)))

# 318 "Vunac/Elab/Coverage.vuna"
let rec v_coverageWitness = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (fuel : int) (pending : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List B_dData_dMaybe.t_Maybe) (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) (qs : Frontend_dAst.t_Pat Core.t_List) -> (let nd_uscrut5 = fuel in (let dtnat__101 = nd_uscrut5 in (if (dtnat__101 = 0) then C_Witness_WitnessUnknown else (let dtb__102 = (dtnat__101 - 1) in (match pending with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> ((((((v_coverageCtorTries table) dtb__102) dtb__103) rows) qs) false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match qs with
  | Core.C_List_Nil -> (if (v_hasNilRow rows) then C_Witness_WitnessProved else (C_Witness_WitnessMissing (Core.C_List_Nil)))
  | Core.C_List__x58__x58_ (dtb__104, dtb__105) -> (match (v_ctorHeadsOf rows) with
  | Core.C_List_Nil -> (match (((((v_coverageWitness table) dtb__102) B_dData_dMaybe.C_Maybe_Nothing) (v_defaultRows rows)) dtb__105) with
  | C_Witness_WitnessMissing (dtb__106) -> (C_Witness_WitnessMissing ((Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), dtb__106))))
  | dtb__107 -> dtb__107
)
  | Core.C_List__x58__x58_ (dtb__108, dtb__109) -> (match ((v_familyCtors table) dtb__108) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_Witness_WitnessUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (((((v_coverageWitness table) dtb__102) (B_dData_dMaybe.C_Maybe_Just (((v_orderedCtors dtb__110) (v_ctorHeadsOf rows))))) rows) dtb__105)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 349 "Vunac/Elab/Coverage.vuna"
and v_coverageCtorTries = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Frontend_dAst.t_Pat Core.t_List Core.t_List) (mc4 : Frontend_dAst.t_Pat Core.t_List) (mc5 : bool) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__111, dtb__112) -> (let ar = (B_dData_dTuple_dOps.v_secondOf dtb__111) in (let deeper = (((((v_coverageWitness mc0) mc1) B_dData_dMaybe.C_Maybe_Nothing) (((v_specializeCtor ar) (B_dData_dTuple_dOps.v_firstOf dtb__111)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) in (match deeper with
  | C_Witness_WitnessMissing (dtb__113) -> (C_Witness_WitnessMissing ((Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon ((B_dData_dTuple_dOps.v_firstOf dtb__111), ((v_takePats ar) dtb__113), (Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), ((v_dropPats ar) dtb__113)))))
  | C_Witness_WitnessProved -> ((((((v_coverageCtorTries mc0) mc1) dtb__112) mc3) mc4) mc5)
  | C_Witness_WitnessUnknown -> ((((((v_coverageCtorTries mc0) mc1) dtb__112) mc3) mc4) true)
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (if mc5 then C_Witness_WitnessUnknown else C_Witness_WitnessProved)
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vunac/Elab/Coverage.vuna"
let rec v_clauseCover = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) (qs : Frontend_dAst.t_Pat Core.t_List) -> (let nd_uscrut4 = fuel in (let dtnat__114 = nd_uscrut4 in (if (dtnat__114 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__115 = (dtnat__114 - 1) in (match qs with
  | Core.C_List_Nil -> (if (v_hasNilRow rows) then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing)
  | Core.C_List__x58__x58_ (dtb__116, dtb__117) -> (match (v_patHead dtb__116) with
  | Frontend_dAst.C_Pat_PCon (dtb__118, dtb__119, dtb__120) -> ((((v_clauseCover table) dtb__115) (((v_specializeCtor (B_dData_dList.v_length dtb__119)) dtb__118) rows)) ((B_dData_dList.v_append dtb__119) dtb__117))
  | Frontend_dAst.C_Pat_PRecord (dtb__121, dtb__122, dtb__123) -> C_CoverVerdict_CoverUnknown
  | Frontend_dAst.C_Pat_PInt (dtb__124, dtb__125) -> (if (v_hasNatCtorHead rows) then (if (dtb__124 = 0) then ((((v_clauseCover table) dtb__115) rows) (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natZeroCtor, Core.C_List_Nil, dtb__125)), dtb__117))) else ((((v_clauseCover table) dtb__115) rows) (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natSuccCtor, (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__124 - 1), dtb__125)), Core.C_List_Nil)), dtb__125)), dtb__117)))) else ((((v_clauseCover table) dtb__115) (v_defaultRows rows)) dtb__117))
  | Frontend_dAst.C_Pat_PStr (dtb__126, dtb__127) -> ((((v_clauseCover table) dtb__115) (v_defaultRows rows)) dtb__117)
  | Frontend_dAst.C_Pat_PVar (dtb__128, dtb__129) -> ((((v_coverVarColumn table) dtb__115) rows) dtb__117)
  | Frontend_dAst.C_Pat_PWild (dtb__130) -> ((((v_coverVarColumn table) dtb__115) rows) dtb__117)
  | Frontend_dAst.C_Pat_PAs (dtb__131, dtb__132, dtb__133) -> ((((v_coverVarColumn table) dtb__115) rows) dtb__117)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 423 "Vunac/Elab/Coverage.vuna"
and v_coverVarColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) (qsRest : Frontend_dAst.t_Pat Core.t_List) -> (match (v_ctorHeadsOf rows) with
  | Core.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | Core.C_List__x58__x58_ (dtb__134, dtb__135) -> (match ((v_familyCtors table) dtb__134) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__136) (v_ctorHeadsOf rows))) rows) qsRest) C_CoverVerdict_CoverProved)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 441 "Vunac/Elab/Coverage.vuna"
and v_clauseCoverCtorsGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Frontend_dAst.t_Pat Core.t_List Core.t_List) (mc4 : Frontend_dAst.t_Pat Core.t_List) (mc5 : t_CoverVerdict) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__137, dtb__138) -> (let ar = (B_dData_dTuple_dOps.v_secondOf dtb__137) in (match ((((v_clauseCover mc0) mc1) (((v_specializeCtor ar) (B_dData_dTuple_dOps.v_firstOf dtb__137)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) with
  | C_CoverVerdict_CoverMissing -> C_CoverVerdict_CoverMissing
  | C_CoverVerdict_CoverUnknown -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__138) mc3) mc4) C_CoverVerdict_CoverUnknown)
  | C_CoverVerdict_CoverProved -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__138) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vunac/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_filterReachable = (fun (mc0 : string Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__139, dtb__140) -> (if ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf dtb__139)) mc0) then (Core.C_List__x58__x58_ (dtb__139, ((v_filterReachable mc0) dtb__140))) else ((v_filterReachable mc0) dtb__140))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vunac/Elab/Coverage.vuna"
let v_clauseCoverRootReach = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (reachable : string Core.t_List) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat Core.t_List Core.t_List) (qsRest : Frontend_dAst.t_Pat Core.t_List) -> (match (v_ctorHeadsOf rows) with
  | Core.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | dtb__141 -> (match ((v_filterReachable reachable) ctors) with
  | Core.C_List_Nil -> C_CoverVerdict_CoverUnknown
  | dtb__142 -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__142) dtb__141)) rows) qsRest) C_CoverVerdict_CoverProved)
)
))

# 476 "Vunac/Elab/Coverage.vuna"
let v_clauseCoverWith = (fun (mc0 : ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat Core.t_List Core.t_List) (mc4 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> (match dtb__143 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__144; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__145 } -> (let nd_uscrut11 = mc2 in (let dtnat__146 = nd_uscrut11 in (if (dtnat__146 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__147 = (dtnat__146 - 1) in (match mc4 with
  | Core.C_List_Nil -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> (match (v_patHead dtb__148) with
  | Frontend_dAst.C_Pat_PVar (dtb__150, dtb__151) -> ((((((v_clauseCoverRootReach dtb__144) dtb__145) mc1) dtb__147) mc3) dtb__149)
  | Frontend_dAst.C_Pat_PWild (dtb__152) -> ((((((v_clauseCoverRootReach dtb__144) dtb__145) mc1) dtb__147) mc3) dtb__149)
  | Frontend_dAst.C_Pat_PAs (dtb__153, dtb__154, dtb__155) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PCon (dtb__156, dtb__157, dtb__158) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PInt (dtb__159, dtb__160) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PStr (dtb__161, dtb__162) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PRecord (dtb__163, dtb__164, dtb__165) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vunac/Elab/Coverage.vuna"
let rec v_patNodes = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__166, dtb__167, dtb__168) -> (1 + (v_patNodesFields dtb__167))
  | Frontend_dAst.C_Pat_PAs (dtb__169, dtb__170, dtb__171) -> (1 + (v_patNodes dtb__170))
  | Frontend_dAst.C_Pat_PCon (dtb__172, dtb__173, dtb__174) -> (1 + (v_patNodesList dtb__173))
  | _ -> 1
))
# 501 "Vunac/Elab/Coverage.vuna"
and v_patNodesList = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__175, dtb__176) -> ((v_patNodes dtb__175) + (v_patNodesList dtb__176))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 505 "Vunac/Elab/Coverage.vuna"
and v_patNodesFields = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__177, dtb__178) -> (match dtb__177 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__179; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__180 } -> ((v_patNodes dtb__180) + (v_patNodesFields dtb__178))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vunac/Elab/Coverage.vuna"
let rec v_matrixNodes = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> ((v_patNodesList dtb__181) + (v_matrixNodes dtb__182))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vunac/Elab/Coverage.vuna"
let v_coverageFuelMax = 1000000

# 514 "Vunac/Elab/Coverage.vuna"
let v_coverageFuelFor = (fun (clauses : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (let scaled = (256 + (4 * (v_matrixNodes clauses))) in (if (scaled > v_coverageFuelMax) then v_coverageFuelMax else scaled)))

# 528 "Vunac/Elab/Coverage.vuna"
let rec v_allSameLen = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__183, dtb__184) -> (if ((B_dData_dList.v_length dtb__183) = mc0) then ((v_allSameLen mc0) dtb__184) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 524 "Vunac/Elab/Coverage.vuna"
let v_uniformArity = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__185, dtb__186) -> ((v_allSameLen (B_dData_dList.v_length dtb__185)) dtb__186)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vunac/Elab/Coverage.vuna"
let v_matrixArity = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__187, dtb__188) -> (B_dData_dList.v_length dtb__187)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vunac/Elab/Coverage.vuna"
let v_matrixWitness = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : Frontend_dAst.t_Pat Core.t_List Core.t_List) -> (if (v_uniformArity clauses) then (((((v_coverageWitness table) (bi_natFromInt (v_coverageFuelFor clauses))) B_dData_dMaybe.C_Maybe_Nothing) clauses) (v_wilds (v_matrixArity clauses))) else C_Witness_WitnessUnknown))

# 565 "Vunac/Elab/Coverage.vuna"
let v_witnessNamesCtor = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__189, dtb__190) -> (match (v_patHead dtb__189) with
  | Frontend_dAst.C_Pat_PCon (dtb__191, dtb__192, dtb__193) -> true
  | _ -> false
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vunac/Elab/Coverage.vuna"
let rec v_renderPatIn = (fun (fuel : int) (paren : bool) (p : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then "_" else (match (v_patHead p) with
  | Frontend_dAst.C_Pat_PCon (dtb__194, dtb__195, dtb__196) -> (if ((B_dData_dList.v_length dtb__195) = 0) then dtb__194 else (let body = (String.concat "" [dtb__194; " "; ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn (fuel - 1)) true)) dtb__195))]) in (if paren then (String.concat "" ["("; body; ")"]) else body)))
  | Frontend_dAst.C_Pat_PVar (dtb__197, dtb__198) -> "_"
  | Frontend_dAst.C_Pat_PWild (dtb__199) -> "_"
  | Frontend_dAst.C_Pat_PInt (dtb__200, dtb__201) -> (string_of_int dtb__200)
  | Frontend_dAst.C_Pat_PStr (dtb__202, dtb__203) -> (String.concat "" ["\""; dtb__202; "\""])
  | Frontend_dAst.C_Pat_PRecord (dtb__204, dtb__205, dtb__206) -> (String.concat "" ["{ "; dtb__204; " }"])
  | Frontend_dAst.C_Pat_PAs (dtb__207, dtb__208, dtb__209) -> (((v_renderPatIn (fuel - 1)) paren) dtb__208)
  | _ -> failwith "DT: impossible branch"
)))

# 574 "Vunac/Elab/Coverage.vuna"
let v_renderPat = (fun (p : Frontend_dAst.t_Pat) -> (((v_renderPatIn 64) false) p))

# 597 "Vunac/Elab/Coverage.vuna"
let v_renderWitness = (fun (ws : Frontend_dAst.t_Pat Core.t_List) -> ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn 64) true)) ws)))

# 548 "Vunac/Elab/Coverage.vuna"
let v_improveDiag = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : Frontend_dAst.t_Pat Core.t_List Core.t_List) (sp : Base_dLoc.t_Span) (d : Base_dDiagnostic.t_Diagnostic) -> (if ((d).Base_dDiagnostic.f_Diagnostic_diagCode <> "TC_NotExhaustive") then d else (match ((v_matrixWitness table) clauses) with
  | C_Witness_WitnessMissing (dtb__210) -> (if (v_witnessNamesCtor dtb__210) then (let rx = (v_renderWitness dtb__210) in ((Base_dDiagnostic.v_withFallbackSpan sp) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (rx))) (((dtp_arrayInsertAt [||]) 0) rx)))) else d)
  | _ -> d
)))

# 544 "Vunac/Elab/Coverage.vuna"
let v_improveExhaustive = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : (int) -> Frontend_dAst.t_Pat Core.t_List Core.t_List) (mc2 : Base_dLoc.t_Span) mc3 -> (match mc3 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__211) -> (Base_dDiagnostic.C_Check_ErrC (((((v_improveDiag mc0) (mc1 0)) mc2) dtb__211)))
  | Base_dDiagnostic.C_Check_OkC (dtb__212) -> (Base_dDiagnostic.C_Check_OkC (dtb__212))
  | _ -> failwith "DT: impossible branch"
))
