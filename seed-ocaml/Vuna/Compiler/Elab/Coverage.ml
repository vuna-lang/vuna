open Vuna_runtime
type t_CoverVerdict = C_CoverVerdict_CoverProved | C_CoverVerdict_CoverMissing | C_CoverVerdict_CoverUnknown
and t_CtorFamily = C_CtorFamily_CtorFamilyJudgeable of ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_CtorFamily_CtorFamilyIndexed of ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_CtorFamily_CtorFamilyUnknown
and t_Witness = C_Witness_WitnessProved | C_Witness_WitnessMissing of (Frontend_dAst.t_Pat B_dData_dList.t_List) | C_Witness_WitnessUnknown

# 43 "Vuna/Compiler/Elab/Coverage.vuna"
let v_emptyPatSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 59 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializationCover = (fun (mc0 : bool) -> (if mc0 then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing))

# 64 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_wilds = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), (v_wilds (n - 1))))))

# 68 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_patHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__0, dtb__1, dtb__2) -> (v_patHead dtb__1)
  | _ -> mc0
))

# 72 "Vuna/Compiler/Elab/Coverage.vuna"
let v_headCtorName = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (match (v_patHead dtb__3) with
  | Frontend_dAst.C_Pat_PCon (dtb__5, dtb__6, dtb__7) -> (B_dData_dMaybe.C_Maybe_Just (dtb__5))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorHeadsOf = (fun (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (B_dData_dList.v_nubNames ((B_dData_dList.v_mapMaybe v_headCtorName) rows)))

# 85 "Vuna/Compiler/Elab/Coverage.vuna"
let v_hasNatCtorHead = (fun (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (dtb__8 = Base_dIntrinsics.v_natZeroCtor) then true else (dtb__8 = Base_dIntrinsics.v_natSuccCtor))
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Coverage.vuna"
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

# 104 "Vuna/Compiler/Elab/Coverage.vuna"
let v_isWildHead = (fun (p : Frontend_dAst.t_Pat) -> (v_patIsBinder (v_patHead p)))

# 108 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_defaultRows = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__26 with
  | B_dData_dList.C_List_Nil -> (v_defaultRows dtb__27)
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (v_isWildHead dtb__28) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (v_defaultRows dtb__27))) else (v_defaultRows dtb__27))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_concatMapRow = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List) -> Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> ((B_dData_dList.v_append (mc0 dtb__30)) ((v_concatMapRow mc0) dtb__31))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializeRow = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match (v_patHead dtb__32) with
  | Frontend_dAst.C_Pat_PCon (dtb__34, dtb__35, dtb__36) -> (if (dtb__34 = mc1) then (B_dData_dList.C_List__x58__x58_ (((B_dData_dList.v_append dtb__35) dtb__33), B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | Frontend_dAst.C_Pat_PVar (dtb__37, dtb__38) -> (B_dData_dList.C_List__x58__x58_ (((B_dData_dList.v_append (v_wilds mc0)) dtb__33), B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__39) -> (B_dData_dList.C_List__x58__x58_ (((B_dData_dList.v_append (v_wilds mc0)) dtb__33), B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PAs (dtb__40, dtb__41, dtb__42) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__43, dtb__44) -> (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__43 = 0) then (B_dData_dList.C_List__x58__x58_ (dtb__33, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__43 > 0) then (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__43 - 1), dtb__44)), dtb__33)), B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) else B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PStr (dtb__45, dtb__46) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PRecord (dtb__47, dtb__48, dtb__49) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializeCtor = (fun (ar : int) (cname : string) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> ((v_concatMapRow ((v_specializeRow ar) cname)) rows))

# 138 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasNilRow = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_hasNilRow dtb__51)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasCtorName = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__52 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (if (dtb__54 = mc0) then true else ((v_hasCtorName mc0) dtb__53))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Elab/Coverage.vuna"
let v_entryMatches = (fun (mc0 : string) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__56; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__57; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__58 } -> ((v_hasCtorName mc0) dtb__58)
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfEntry = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__59; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__60; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__61 } -> (if dtb__60 then (C_CtorFamily_CtorFamilyJudgeable (dtb__61)) else (C_CtorFamily_CtorFamilyIndexed (dtb__61)))
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_ctorFamilyGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string) (mc2 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (if ((v_entryMatches mc1) dtb__62) then (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> C_CtorFamily_CtorFamilyUnknown
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_ctorFamilyGo dtb__63) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__62)))
  | _ -> failwith "DT: impossible branch"
) else (((v_ctorFamilyGo dtb__63) mc1) mc2))
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (v_familyOfEntry dtb__65)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_CtorFamily_CtorFamilyUnknown
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorFamily = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (cname : string) -> (((v_ctorFamilyGo table) cname) B_dData_dMaybe.C_Maybe_Nothing))

# 190 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorNeedsReachOracle = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__66) -> false
  | _ -> true
))

# 196 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyCtors = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__67))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 227 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfEntryMaybe = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__68; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__69; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__70 } -> (if dtb__69 then (B_dData_dMaybe.C_Maybe_Just (dtb__70)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasShortCtor = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (match dtb__71 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__73; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__74 } -> (if ((Frontend_dAst.v_ctorShortName dtb__73) = mc0) then true else ((v_hasShortCtor mc0) dtb__72))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_anyShortCtor = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (if ((v_hasShortCtor dtb__75) mc1) then true else ((v_anyShortCtor dtb__76) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Elab/Coverage.vuna"
let v_entryHasShort = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__77; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__78; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__79 } -> ((v_anyShortCtor mc0) dtb__79)
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_familyOfShortCtorsGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((v_entryHasShort mc1) dtb__80) then (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_familyOfShortCtorsGo dtb__81) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__80)))
  | _ -> failwith "DT: impossible branch"
) else (((v_familyOfShortCtorsGo dtb__81) mc1) mc2))
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (v_familyOfEntryMaybe dtb__83)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfShortCtors = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (shorts : string B_dData_dList.t_List) -> (((v_familyOfShortCtorsGo table) shorts) B_dData_dMaybe.C_Maybe_Nothing))

# 247 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_findShortCtor = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (if ((B_dData_dList.v_memName (Frontend_dAst.v_ctorShortName (B_dData_dTuple_dOps.v_firstOf dtb__84))) mc1) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__84))) else ((v_findShortCtor dtb__85) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Elab/Coverage.vuna"
let v_sentinelCtorIn = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (h : string) -> (let nd_uscrut2 = (Frontend_dReserved.v_classify h) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match dtb__86 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_findShortCtor ctors) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((v_findShortCtor ctors) (B_dData_dList.C_List__x58__x58_ ("Nil", B_dData_dList.C_List_Nil)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (h))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (h))
)))

# 253 "Vuna/Compiler/Elab/Coverage.vuna"
let v_orderedCtors = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (heads : string B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dTuple.t_Tuple2) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic e))) heads)))) ctors)) ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dTuple.t_Tuple2) -> ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic e))) heads))) ctors)))

# 259 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_takePats = (fun (n : int) (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (B_dData_dList.C_List__x58__x58_ (dtb__87, ((v_takePats (n - 1)) dtb__88)))
  | _ -> failwith "DT: impossible branch"
)))

# 268 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_dropPats = (fun (n : int) (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> ((v_dropPats (n - 1)) dtb__90)
  | _ -> failwith "DT: impossible branch"
)))

# 291 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_coverageWitness = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (pending : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut5 = fuel in (let dtnat__91 = nd_uscrut5 in (if (dtnat__91 = 0) then C_Witness_WitnessUnknown else (let dtb__92 = (dtnat__91 - 1) in (match pending with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> ((((((v_coverageCtorTries table) dtb__92) dtb__93) rows) qs) false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match qs with
  | B_dData_dList.C_List_Nil -> (if (v_hasNilRow rows) then C_Witness_WitnessProved else (C_Witness_WitnessMissing (B_dData_dList.C_List_Nil)))
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> (match (((((v_coverageWitness table) dtb__92) B_dData_dMaybe.C_Maybe_Nothing) (v_defaultRows rows)) dtb__95) with
  | C_Witness_WitnessMissing (dtb__96) -> (C_Witness_WitnessMissing ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), dtb__96))))
  | dtb__97 -> dtb__97
)
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match ((v_familyCtors table) dtb__98) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_Witness_WitnessUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (((((v_coverageWitness table) dtb__92) (B_dData_dMaybe.C_Maybe_Just (((v_orderedCtors dtb__100) (v_ctorHeadsOf rows))))) rows) dtb__95)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 322 "Vuna/Compiler/Elab/Coverage.vuna"
and v_coverageCtorTries = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : bool) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (let ar = (B_dData_dTuple_dOps.v_secondOf dtb__101) in (let deeper = (((((v_coverageWitness mc0) mc1) B_dData_dMaybe.C_Maybe_Nothing) (((v_specializeCtor ar) (B_dData_dTuple_dOps.v_firstOf dtb__101)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) in (match deeper with
  | C_Witness_WitnessMissing (dtb__103) -> (C_Witness_WitnessMissing ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon ((B_dData_dTuple_dOps.v_firstOf dtb__101), ((v_takePats ar) dtb__103), (Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), ((v_dropPats ar) dtb__103)))))
  | C_Witness_WitnessProved -> ((((((v_coverageCtorTries mc0) mc1) dtb__102) mc3) mc4) mc5)
  | C_Witness_WitnessUnknown -> ((((((v_coverageCtorTries mc0) mc1) dtb__102) mc3) mc4) true)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (if mc5 then C_Witness_WitnessUnknown else C_Witness_WitnessProved)
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_clauseCover = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut4 = fuel in (let dtnat__104 = nd_uscrut4 in (if (dtnat__104 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__105 = (dtnat__104 - 1) in (match qs with
  | B_dData_dList.C_List_Nil -> (if (v_hasNilRow rows) then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing)
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match (v_patHead dtb__106) with
  | Frontend_dAst.C_Pat_PCon (dtb__108, dtb__109, dtb__110) -> ((((v_clauseCover table) dtb__105) (((v_specializeCtor (B_dData_dList.v_length dtb__109)) dtb__108) rows)) ((B_dData_dList.v_append dtb__109) dtb__107))
  | Frontend_dAst.C_Pat_PRecord (dtb__111, dtb__112, dtb__113) -> C_CoverVerdict_CoverUnknown
  | Frontend_dAst.C_Pat_PInt (dtb__114, dtb__115) -> (if (v_hasNatCtorHead rows) then (if (dtb__114 = 0) then ((((v_clauseCover table) dtb__105) rows) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natZeroCtor, B_dData_dList.C_List_Nil, dtb__115)), dtb__107))) else ((((v_clauseCover table) dtb__105) rows) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natSuccCtor, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__114 - 1), dtb__115)), B_dData_dList.C_List_Nil)), dtb__115)), dtb__107)))) else ((((v_clauseCover table) dtb__105) (v_defaultRows rows)) dtb__107))
  | Frontend_dAst.C_Pat_PStr (dtb__116, dtb__117) -> ((((v_clauseCover table) dtb__105) (v_defaultRows rows)) dtb__107)
  | Frontend_dAst.C_Pat_PVar (dtb__118, dtb__119) -> ((((v_coverVarColumn table) dtb__105) rows) dtb__107)
  | Frontend_dAst.C_Pat_PWild (dtb__120) -> ((((v_coverVarColumn table) dtb__105) rows) dtb__107)
  | Frontend_dAst.C_Pat_PAs (dtb__121, dtb__122, dtb__123) -> ((((v_coverVarColumn table) dtb__105) rows) dtb__107)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 396 "Vuna/Compiler/Elab/Coverage.vuna"
and v_coverVarColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qsRest : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> (match ((v_familyCtors table) dtb__124) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__126) (v_ctorHeadsOf rows))) rows) qsRest) C_CoverVerdict_CoverProved)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 414 "Vuna/Compiler/Elab/Coverage.vuna"
and v_clauseCoverCtorsGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : t_CoverVerdict) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__127, dtb__128) -> (let ar = (B_dData_dTuple_dOps.v_secondOf dtb__127) in (match ((((v_clauseCover mc0) mc1) (((v_specializeCtor ar) (B_dData_dTuple_dOps.v_firstOf dtb__127)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) with
  | C_CoverVerdict_CoverMissing -> C_CoverVerdict_CoverMissing
  | C_CoverVerdict_CoverUnknown -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__128) mc3) mc4) C_CoverVerdict_CoverUnknown)
  | C_CoverVerdict_CoverProved -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__128) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_filterReachable = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (if ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf dtb__129)) mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__129, ((v_filterReachable mc0) dtb__130))) else ((v_filterReachable mc0) dtb__130))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Elab/Coverage.vuna"
let v_clauseCoverRootReach = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (reachable : string B_dData_dList.t_List) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qsRest : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | dtb__131 -> (match ((v_filterReachable reachable) ctors) with
  | B_dData_dList.C_List_Nil -> C_CoverVerdict_CoverUnknown
  | dtb__132 -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__132) dtb__131)) rows) qsRest) C_CoverVerdict_CoverProved)
)
))

# 449 "Vuna/Compiler/Elab/Coverage.vuna"
let v_clauseCoverWith = (fun (mc0 : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (match dtb__133 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__134; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__135 } -> (let nd_uscrut11 = mc2 in (let dtnat__136 = nd_uscrut11 in (if (dtnat__136 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__137 = (dtnat__136 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | B_dData_dList.C_List__x58__x58_ (dtb__138, dtb__139) -> (match (v_patHead dtb__138) with
  | Frontend_dAst.C_Pat_PVar (dtb__140, dtb__141) -> ((((((v_clauseCoverRootReach dtb__134) dtb__135) mc1) dtb__137) mc3) dtb__139)
  | Frontend_dAst.C_Pat_PWild (dtb__142) -> ((((((v_clauseCoverRootReach dtb__134) dtb__135) mc1) dtb__137) mc3) dtb__139)
  | Frontend_dAst.C_Pat_PAs (dtb__143, dtb__144, dtb__145) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PCon (dtb__146, dtb__147, dtb__148) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PInt (dtb__149, dtb__150) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PStr (dtb__151, dtb__152) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PRecord (dtb__153, dtb__154, dtb__155) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_patNodes = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__156, dtb__157, dtb__158) -> (1 + (v_patNodesFields dtb__157))
  | Frontend_dAst.C_Pat_PAs (dtb__159, dtb__160, dtb__161) -> (1 + (v_patNodes dtb__160))
  | Frontend_dAst.C_Pat_PCon (dtb__162, dtb__163, dtb__164) -> (1 + (v_patNodesList dtb__163))
  | _ -> 1
))
# 474 "Vuna/Compiler/Elab/Coverage.vuna"
and v_patNodesList = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> ((v_patNodes dtb__165) + (v_patNodesList dtb__166))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 478 "Vuna/Compiler/Elab/Coverage.vuna"
and v_patNodesFields = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match dtb__167 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 } -> ((v_patNodes dtb__170) + (v_patNodesFields dtb__168))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_matrixNodes = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> ((v_patNodesList dtb__171) + (v_matrixNodes dtb__172))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vuna/Compiler/Elab/Coverage.vuna"
let v_coverageFuelMax = 1000000

# 487 "Vuna/Compiler/Elab/Coverage.vuna"
let v_coverageFuelFor = (fun (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (let scaled = (256 + (4 * (v_matrixNodes clauses))) in (if (scaled > v_coverageFuelMax) then v_coverageFuelMax else scaled)))

# 501 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_allSameLen = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (if ((B_dData_dList.v_length dtb__173) = mc0) then ((v_allSameLen mc0) dtb__174) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Elab/Coverage.vuna"
let v_uniformArity = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> ((v_allSameLen (B_dData_dList.v_length dtb__175)) dtb__176)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Elab/Coverage.vuna"
let v_matrixArity = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (B_dData_dList.v_length dtb__177)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Coverage.vuna"
let v_matrixWitness = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (if (v_uniformArity clauses) then (((((v_coverageWitness table) (bi_natFromInt (v_coverageFuelFor clauses))) B_dData_dMaybe.C_Maybe_Nothing) clauses) (v_wilds (v_matrixArity clauses))) else C_Witness_WitnessUnknown))

# 538 "Vuna/Compiler/Elab/Coverage.vuna"
let v_witnessNamesCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (match (v_patHead dtb__179) with
  | Frontend_dAst.C_Pat_PCon (dtb__181, dtb__182, dtb__183) -> true
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_renderPatIn = (fun (fuel : int) (paren : bool) (p : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then "_" else (match (v_patHead p) with
  | Frontend_dAst.C_Pat_PCon (dtb__184, dtb__185, dtb__186) -> (if ((B_dData_dList.v_length dtb__185) = 0) then dtb__184 else (let body = (String.concat "" [dtb__184; " "; ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn (fuel - 1)) true)) dtb__185))]) in (if paren then (String.concat "" ["("; body; ")"]) else body)))
  | Frontend_dAst.C_Pat_PVar (dtb__187, dtb__188) -> "_"
  | Frontend_dAst.C_Pat_PWild (dtb__189) -> "_"
  | Frontend_dAst.C_Pat_PInt (dtb__190, dtb__191) -> (string_of_int dtb__190)
  | Frontend_dAst.C_Pat_PStr (dtb__192, dtb__193) -> (String.concat "" ["\""; dtb__192; "\""])
  | Frontend_dAst.C_Pat_PRecord (dtb__194, dtb__195, dtb__196) -> (String.concat "" ["{ "; dtb__194; " }"])
  | Frontend_dAst.C_Pat_PAs (dtb__197, dtb__198, dtb__199) -> (((v_renderPatIn (fuel - 1)) paren) dtb__198)
  | _ -> failwith "DT: impossible branch"
)))

# 547 "Vuna/Compiler/Elab/Coverage.vuna"
let v_renderPat = (fun (p : Frontend_dAst.t_Pat) -> (((v_renderPatIn 64) false) p))

# 570 "Vuna/Compiler/Elab/Coverage.vuna"
let v_renderWitness = (fun (ws : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn 64) true)) ws)))

# 521 "Vuna/Compiler/Elab/Coverage.vuna"
let v_improveDiag = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (d : Base_dDiagnostic.t_Diagnostic) -> (if ((d).Base_dDiagnostic.f_Diagnostic_diagCode <> "TC_NotExhaustive") then d else (match ((v_matrixWitness table) clauses) with
  | C_Witness_WitnessMissing (dtb__200) -> (if (v_witnessNamesCtor dtb__200) then (let rx = (v_renderWitness dtb__200) in ((Base_dDiagnostic.v_withFallbackSpan sp) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_NotExhaustive (rx))) (((dtp_arrayInsertAt [||]) 0) rx)))) else d)
  | _ -> d
)))

# 517 "Vuna/Compiler/Elab/Coverage.vuna"
let v_improveExhaustive = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : (int) -> Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc2 : Base_dLoc.t_Span) mc3 -> (match mc3 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__201) -> (Base_dDiagnostic.C_Check_ErrC (((((v_improveDiag mc0) (mc1 0)) mc2) dtb__201)))
  | Base_dDiagnostic.C_Check_OkC (dtb__202) -> (Base_dDiagnostic.C_Check_OkC (dtb__202))
  | _ -> failwith "DT: impossible branch"
))
