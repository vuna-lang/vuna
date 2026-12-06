open Vuna_runtime
type t_StuckPair = { f_StuckPair_pairDepth : int; f_StuckPair_pairSols : int; f_StuckPair_pairLeft : Core_dTerm.t_Value; f_StuckPair_pairRight : Core_dTerm.t_Value }

# 86 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatCtorName = (fun (c : string) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then true else (c = Base_dIntrinsics.v_natSuccCtor)))

# 91 "Vuna/Compiler/Core/Conv.vuna"
let v_sameNatValue = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> (dtb__0 = dtb__1)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatLikeHead = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__2) -> (match dtb__2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__3, dtb__4) -> (dtb__3 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__5, dtb__6) -> (dtb__5 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
))

# 101 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatLikeValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__7, dtb__8) -> (v_isNatLikeHead dtb__7)
  | Core_dTerm.C_Value_VNeutral (dtb__9) -> (match dtb__9 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__10, dtb__11) -> (v_isNatCtorName dtb__10)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__12, dtb__13) -> (v_isNatCtorName dtb__12)
  | Core_dTerm.C_Value_VNat (dtb__14) -> true
  | _ -> false
))

# 124 "Vuna/Compiler/Core/Conv.vuna"
let v_convFuelBase = 4096

# 177 "Vuna/Compiler/Core/Conv.vuna"
let v_isNilList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 181 "Vuna/Compiler/Core/Conv.vuna"
let v_sameNeutralAtom = (fun (mc0 : Core_dTerm.t_Neutral) (mc1 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NVar (dtb__15, dtb__16, dtb__17) -> (match mc1 with
  | Core_dTerm.C_Neutral_NVar (dtb__18, dtb__19, dtb__20) -> (if (if (if (dtb__15 = dtb__18) then (dtb__16 = dtb__19) else false) then (v_isNilList dtb__17) else false) then (v_isNilList dtb__20) else false)
  | _ -> false
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__21, dtb__22) -> (match mc1 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__23, dtb__24) -> (if (if (dtb__21 = dtb__23) then (v_isNilList dtb__22) else false) then (v_isNilList dtb__24) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Core/Conv.vuna"
let v_fastSame = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match a with
  | Core_dTerm.C_Value_VType (dtb__25) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__26) -> ((Core_dTerm.v_levelEq dtb__25) dtb__26)
  | _ -> false
)
  | Core_dTerm.C_Value_VInt (dtb__27) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__28) -> (dtb__27 = dtb__28)
  | _ -> false
)
  | Core_dTerm.C_Value_VNat (dtb__29) -> (match b with
  | Core_dTerm.C_Value_VNat (dtb__30) -> (dtb__29 = dtb__30)
  | _ -> ((v_sameNatValue a) b)
)
  | Core_dTerm.C_Value_VStr (dtb__31) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__32) -> (dtb__31 = dtb__32)
  | _ -> false
)
  | Core_dTerm.C_Value_VFloat (dtb__33) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__34) -> (dtb__33 = dtb__34)
  | _ -> false
)
  | Core_dTerm.C_Value_VBool (dtb__35) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__36) -> (if dtb__35 then dtb__36 else (B_dData_dBool.v_not dtb__36))
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__37) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__38) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((v_sameNatValue a) b) else ((v_sameNeutralAtom dtb__37) dtb__38))
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__39, dtb__40) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__41, dtb__42) -> (if (if (if (dtb__39 = dtb__41) then (v_isNilList dtb__40) else false) then (v_isNilList dtb__42) else false) then true else (if (if (v_isNatCtorName dtb__39) then (v_isNatCtorName dtb__41) else false) then ((v_sameNatValue a) b) else false))
  | _ -> false
)
  | Core_dTerm.C_Value_VApp (dtb__43, dtb__44) -> (match b with
  | Core_dTerm.C_Value_VApp (dtb__45, dtb__46) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((v_sameNatValue a) b) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VPi (dtb__47, dtb__48, dtb__49, dtb__50, dtb__51) -> false
  | Core_dTerm.C_Value_VLam (dtb__52, dtb__53, dtb__54) -> false
  | Core_dTerm.C_Value_VMeta (dtb__55, dtb__56) -> false
  | Core_dTerm.C_Value_VCase (dtb__57, dtb__58) -> false
  | Core_dTerm.C_Value_VProj (dtb__59, dtb__60, dtb__61, dtb__62, dtb__63) -> false
  | Core_dTerm.C_Value_VIf (dtb__64, dtb__65, dtb__66) -> false
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Core/Conv.vuna"
let v_zonkMetaValue = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VMeta (dtb__67, dtb__68) -> (match ((Core_dTerm.v_solsLookup dtb__67) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> ((Core_dEval.v_applySpine dtb__69) dtb__68)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
))

# 203 "Vuna/Compiler/Core/Conv.vuna"
let rec v_sameSpineFast = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (if ((v_fastSame ((v_zonkMetaValue mc0) dtb__70)) ((v_zonkMetaValue mc0) dtb__72)) then (((v_sameSpineFast mc0) dtb__71) dtb__73) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Core/Conv.vuna"
let v_fastSameSols = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VApp (dtb__74, dtb__75) -> (match mc2 with
  | Core_dTerm.C_Value_VApp (dtb__76, dtb__77) -> (if ((v_fastSame ((v_zonkMetaValue mc0) dtb__74)) ((v_zonkMetaValue mc0) dtb__76)) then ((v_fastSame ((v_zonkMetaValue mc0) dtb__75)) ((v_zonkMetaValue mc0) dtb__77)) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__78) -> (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__79) -> (match dtb__78 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__80, dtb__81) -> (match dtb__79 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__82, dtb__83) -> (if (dtb__80 = dtb__82) then (((v_sameSpineFast mc0) dtb__81) dtb__83) else false)
  | _ -> false
)
  | Core_dTerm.C_Neutral_NVar (dtb__84, dtb__85, dtb__86) -> (match dtb__79 with
  | Core_dTerm.C_Neutral_NVar (dtb__87, dtb__88, dtb__89) -> (if (if (dtb__84 = dtb__87) then (dtb__85 = dtb__88) else false) then (((v_sameSpineFast mc0) dtb__86) dtb__89) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 472 "Vuna/Compiler/Core/Conv.vuna"
let rec v_sameStuckAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VCon (dtb__90, dtb__91) -> (match mc3 with
  | Core_dTerm.C_Value_VCon (dtb__92, dtb__93) -> (if (dtb__90 = dtb__92) then ((((v_sameStuckSpineAt mc0) dtb__91) mc2) dtb__93) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VApp (dtb__94, dtb__95) -> (match mc3 with
  | Core_dTerm.C_Value_VApp (dtb__96, dtb__97) -> (if ((((v_sameStuckAt mc0) dtb__94) mc2) dtb__96) then ((((v_sameStuckAt mc0) dtb__95) mc2) dtb__97) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__98) -> (match dtb__98 with
  | Core_dTerm.C_Neutral_NVar (dtb__99, dtb__100, dtb__101) -> (let nd_uscrut8 = mc3 in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__102) -> (match dtb__102 with
  | Core_dTerm.C_Neutral_NVar (dtb__103, dtb__104, dtb__105) -> (if ((dtb__100 - mc0) = (dtb__104 - mc2)) then ((((v_sameStuckSpineAt mc0) dtb__101) mc2) dtb__105) else false)
  | _ -> false
)
  | _ -> false
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__106, dtb__107) -> (let nd_uscrut7 = mc3 in (match nd_uscrut7 with
  | Core_dTerm.C_Value_VNeutral (dtb__108) -> (match dtb__108 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__109, dtb__110) -> (if (dtb__106 = dtb__109) then ((((v_sameStuckSpineAt mc0) dtb__107) mc2) dtb__110) else false)
  | _ -> false
)
  | _ -> false
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))
# 492 "Vuna/Compiler/Core/Conv.vuna"
and v_sameStuckSpineAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (if ((((v_sameStuckAt mc0) dtb__111) mc2) dtb__113) then ((((v_sameStuckSpineAt mc0) dtb__112) mc2) dtb__114) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc3 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Core/Conv.vuna"
let rec v_stuckPairFind = (fun (mc0 : t_StuckPair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (if (if ((((v_sameStuckAt (dtb__115).f_StuckPair_pairDepth) (dtb__115).f_StuckPair_pairLeft) mc1) mc2) then ((((v_sameStuckAt (dtb__115).f_StuckPair_pairDepth) (dtb__115).f_StuckPair_pairRight) mc1) mc3) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__115)) else ((((v_stuckPairFind dtb__116) mc1) mc2) mc3))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 506 "Vuna/Compiler/Core/Conv.vuna"
let v_stuckPairSeen = (fun (pairs : t_StuckPair B_dData_dList.t_List) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match ((((v_stuckPairFind pairs) depth) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> ((dtb__117).f_StuckPair_pairSols = (B_dContainer_dHashMap.v_size (sols).Core_dTerm.f_Sols_solsTbl))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 512 "Vuna/Compiler/Core/Conv.vuna"
let v_stuckPairCons = (fun (depth : int) (sols : Core_dTerm.t_Sols) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) (pairs : t_StuckPair B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ({ f_StuckPair_pairDepth = depth; f_StuckPair_pairSols = (B_dContainer_dHashMap.v_size (sols).Core_dTerm.f_Sols_solsTbl); f_StuckPair_pairLeft = a; f_StuckPair_pairRight = b }, pairs)))

# 604 "Vuna/Compiler/Core/Conv.vuna"
let v_mismatchAt = (fun (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let _u = (((Base_dCompilerObs.v_obsCountAt 3) "vuna.counter.conv.mismatch") 1) in (let sa = ((Core_dEval.v_showValueAt depth) a) in (let sb = ((Core_dEval.v_showValueAt depth) b) in ((Base_dErrorCatalog_dElab.v_tcTypeMismatchNoLoc sa) sb)))))

# 628 "Vuna/Compiler/Core/Conv.vuna"
let v_metaCreatedDepth = (fun (m : int) (sols : Core_dTerm.t_Sols) (depth : int) -> (match ((Core_dTerm.v_solsDepthAt m) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (Base_dDiagnostic.C_Check_OkC (dtb__118))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["conv: meta ?"; (string_of_int m); " has no registered creation depth (solve at depth "; (string_of_int depth); ")"]))
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Core/Conv.vuna"
let v_isNilSpine = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 717 "Vuna/Compiler/Core/Conv.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__121; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 } -> (if (dtb__122 = mc0) then true else ((v_memLevel mc0) dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Core/Conv.vuna"
let rec v_termScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term) -> (match mc4 with
  | Core_dTerm.C_Term_TIf (dtb__123, dtb__124, dtb__125) -> (if (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__123) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__124) else false) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__125) else false)
  | Core_dTerm.C_Term_TBool (dtb__126) -> true
  | Core_dTerm.C_Term_TFloat (dtb__127) -> true
  | Core_dTerm.C_Term_TStr (dtb__128) -> true
  | Core_dTerm.C_Term_TNat (dtb__129) -> true
  | Core_dTerm.C_Term_TInt (dtb__130) -> true
  | Core_dTerm.C_Term_TCase (dtb__131, dtb__132) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__131) then (((((v_altsScopedTo mc0) mc1) mc2) mc3) dtb__132) else false)
  | Core_dTerm.C_Term_TRecUpd (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__133) then (((((v_termScopedTo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__135))) mc3) dtb__137) else false)
  | Core_dTerm.C_Term_TProj (dtb__138, dtb__139, dtb__140, dtb__141, dtb__142) -> (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__138)
  | Core_dTerm.C_Term_TRecord (dtb__143, dtb__144) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__144)
  | Core_dTerm.C_Term_TMk (dtb__145, dtb__146) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__146)
  | Core_dTerm.C_Term_TCon (dtb__147, dtb__148) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__148)
  | Core_dTerm.C_Term_TApp (dtb__149, dtb__150, dtb__151, dtb__152) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__149) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__150) else false)
  | Core_dTerm.C_Term_TLam (dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> (let slotOk = (let nd_uscrut10 = dtb__155 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (match dtb__158 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__159; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__160; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__161 } -> (match dtb__160 with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__162)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)) in (if slotOk then (((((v_termScopedTo mc0) mc1) (mc2 + 1)) mc3) dtb__157) else false))
  | Core_dTerm.C_Term_TPi (dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__166) then (((((v_termScopedTo mc0) mc1) (mc2 + 1)) mc3) dtb__167) else false)
  | Core_dTerm.C_Term_TType (dtb__168) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__169) -> true
  | Core_dTerm.C_Term_TMeta (dtb__170) -> true
  | Core_dTerm.C_Term_TVar (dtb__171, dtb__172, dtb__173) -> (if (dtb__172 < 0) then false else (if (dtb__172 < mc2) then true else (let level = (((mc1 + mc2) - 1) - dtb__172) in (if (level >= 0) then (if (level < mc0) then true else ((v_memLevel level) mc3)) else false))))
  | _ -> failwith "DT: impossible branch"
))
# 685 "Vuna/Compiler/Core/Conv.vuna"
and v_argsScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__176) then (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__175) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 690 "Vuna/Compiler/Core/Conv.vuna"
and v_altsScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (if (((((v_termScopedTo mc0) mc1) (mc2 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders dtb__178)))) mc3) (Core_dTerm.v_caseAltBody dtb__178)) then (((((v_altsScopedTo mc0) mc1) mc2) mc3) dtb__179) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Core/Conv.vuna"
let rec v_patternSpineOf = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (match dtb__180 with
  | Core_dTerm.C_Value_VNeutral (dtb__182) -> (match dtb__182 with
  | Core_dTerm.C_Neutral_NVar (dtb__183, dtb__184, dtb__185) -> (if (v_isNilSpine dtb__185) then (match (v_patternSpineOf dtb__181) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (if ((v_memLevel dtb__184) dtb__186) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 }, dtb__186)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Core/Conv.vuna"
let rec v_levelPosGo = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (if (dtb__187 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_levelPosGo mc0) dtb__188) (mc2 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Core/Conv.vuna"
let v_levelPos = (fun (level : int) (levels : int B_dData_dList.t_List) -> (((v_levelPosGo level) levels) 0))

# 728 "Vuna/Compiler/Core/Conv.vuna"
let[@tail_mod_cons] rec v_spineLevels = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__189), (v_spineLevels dtb__190)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Core/Conv.vuna"
let rec v_absPatternBody = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term) -> (match mc5 with
  | Core_dTerm.C_Term_TIf (dtb__191, dtb__192, dtb__193) -> (Core_dTerm.C_Term_TIf (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__191), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__192), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__193)))
  | Core_dTerm.C_Term_TCase (dtb__194, dtb__195) -> (Core_dTerm.C_Term_TCase (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__194), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> { Core_dTerm.f_CaseAlt_caseAltName = (Core_dTerm.v_caseAltName alt); Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_caseAltBinders alt); Core_dTerm.f_CaseAlt_caseAltBody = ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders alt)))) mc4) (Core_dTerm.v_caseAltBody alt)) })) dtb__195)))
  | Core_dTerm.C_Term_TCon (dtb__196, dtb__197) -> (Core_dTerm.C_Term_TCon (dtb__196, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__197)))
  | Core_dTerm.C_Term_TApp (dtb__198, dtb__199, dtb__200, dtb__201) -> (Core_dTerm.C_Term_TApp (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__198), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__199), dtb__200, dtb__201))
  | Core_dTerm.C_Term_TLam (dtb__202, dtb__203, dtb__204, dtb__205, dtb__206) -> (let slot2 = (let nd_uscrut11 = dtb__204 in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__208; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__209; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__210 } -> (let bt2 = (match dtb__209 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__212)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__210 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__211)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__208; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__202, dtb__203, slot2, dtb__205, ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__206))))
  | Core_dTerm.C_Term_TPi (dtb__213, dtb__214, dtb__215, dtb__216, dtb__217) -> (Core_dTerm.C_Term_TPi (dtb__213, dtb__214, dtb__215, ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__216), ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__217)))
  | Core_dTerm.C_Term_TVar (dtb__218, dtb__219, dtb__220) -> (if (dtb__219 < mc3) then mc5 else (let level = (((mc2 + mc3) - 1) - dtb__219) in (match ((v_levelPos level) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (Core_dTerm.C_Term_TVar (dtb__218, (((mc3 + mc0) - 1) - dtb__221), dtb__220))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TVar (dtb__218, (dtb__219 + mc0), dtb__220))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> mc5
))

# 790 "Vuna/Compiler/Core/Conv.vuna"
let[@tail_mod_cons] rec v_wrapPatternLams = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__224; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__225 } -> (Core_dTerm.C_Term_TLam (dtb__224, Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((v_wrapPatternLams dtb__223) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vuna/Compiler/Core/Conv.vuna"
let rec v_patternEnv = (fun (created : int) (depth : int) -> (if (depth <= 0) then B_dData_dList.C_List_Nil else (let level = (depth - 1) in (let lvl = (if (level < created) then level else 0) in (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_", lvl, B_dData_dList.C_List_Nil)))), ((v_patternEnv created) (depth - 1))))))))

# 810 "Vuna/Compiler/Core/Conv.vuna"
let v_patternSolution = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (match dtb__226 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__228; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__229 } -> (Core_dTerm.C_Value_VLam (dtb__228, Core_dTerm.C_Rig_RigOmega, { Core_dTerm.f_Closure_closureEnv = ((v_patternEnv mc1) mc2); Core_dTerm.f_Closure_closureBody = ((v_wrapPatternLams dtb__227) mc3) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Core_dEval.v_eval ((v_patternEnv mc1) mc2)) mc3)
  | _ -> failwith "DT: impossible branch"
))

# 822 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaEmptyStore = (fun (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (rhs : Core_dTerm.t_Value) -> (match (((v_metaCreatedDepth m) sols) depth) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__230) -> (Base_dDiagnostic.C_Check_ErrC (dtb__230))
  | Base_dDiagnostic.C_Check_OkC (dtb__231) -> (let t = ((Core_dEval.v_quote depth) rhs) in (if (((Core_dTerm.v_hasMeta m) 0) t) then ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveOccurs ((string_of_int m)))) (string_of_int m)) else (if (((((v_termScopedTo dtb__231) depth) 0) B_dData_dList.C_List_Nil) t) then (Base_dDiagnostic.C_Check_OkC ((((Core_dTerm.v_solsCons m) rhs) sols))) else ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveMetavar ((string_of_int m)))) (string_of_int m)))))
  | _ -> failwith "DT: impossible branch"
))

# 817 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaEmpty = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc3 with
  | Core_dTerm.C_Value_VMeta (dtb__232, dtb__233) -> (match dtb__233 with
  | B_dData_dList.C_List_Nil -> (if (dtb__232 = mc2) then (Base_dDiagnostic.C_Check_OkC (mc0)) else ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3))
  | _ -> ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3)
)
  | _ -> ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3)
))

# 840 "Vuna/Compiler/Core/Conv.vuna"
let rec v_splitAtVals = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (mc0 = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 } else (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (match ((v_splitAtVals (mc0 - 1)) dtb__235) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__236; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__237 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__236)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__237 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
)))

# 129 "Vuna/Compiler/Core/Conv.vuna"
let rec v_convNatChains = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) (args2 : Core_dTerm.t_Value B_dData_dList.t_List) (fuel : int) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> (if (dtb__238 = dtb__239) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) args) args2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) args) args2)
  | _ -> failwith "DT: impossible branch"
))
# 140 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatLiteral = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n : int) (other : Core_dTerm.t_Value) -> (match (Core_dNatView.v_natView other) with
  | Core_dNatView.C_NatView_NatZero -> (if (n = 0) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) (Core_dTerm.C_Value_VNat (n))) other))
  | Core_dNatView.C_NatView_NatSucc (dtb__240) -> (if (n <= 0) then (((v_mismatchAt depth) (Core_dTerm.C_Value_VNat (n))) other) else ((((((v_convFuel (fuel - 1)) defs) sols) depth) (Core_dTerm.C_Value_VNat ((n - 1)))) dtb__240))
  | Core_dNatView.C_NatView_NatStuck -> (((v_mismatchAt depth) (Core_dTerm.C_Value_VNat (n))) other)
  | _ -> failwith "DT: impossible branch"
))
# 152 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatNeutral = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n1 : Core_dTerm.t_Neutral) (n2 : Core_dTerm.t_Neutral) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (if (dtb__241 = dtb__242) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) n1) n2) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) n1) n2) a) b)
  | _ -> failwith "DT: impossible branch"
))
# 162 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatApplied = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (f : Core_dTerm.t_Value) (x : Core_dTerm.t_Value) (f2 : Core_dTerm.t_Value) (x2 : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (if (dtb__243 = dtb__244) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) f) f2)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) x) x2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) f) f2)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) x) x2)))
  | _ -> failwith "DT: impossible branch"
))
# 232 "Vuna/Compiler/Core/Conv.vuna"
and v_convFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (if ((v_fastSame a) b) then (Base_dDiagnostic.C_Check_OkC (sols)) else (if (((v_fastSameSols sols) a) b) then (Base_dDiagnostic.C_Check_OkC (sols)) else (let a2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) a) in (let y2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) b) in (match a2 with
  | Core_dTerm.C_Value_VMeta (dtb__245, dtb__246) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__245) dtb__246) y2)
  | _ -> (match y2 with
  | Core_dTerm.C_Value_VMeta (dtb__247, dtb__248) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__247) dtb__248) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) y2)
)
)))))))
# 251 "Vuna/Compiler/Core/Conv.vuna"
and v_convBothFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (match a with
  | Core_dTerm.C_Value_VType (dtb__249) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__250) -> (if ((Core_dTerm.v_levelEq dtb__249) dtb__250) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VPi (dtb__251, dtb__252, dtb__253, dtb__254, dtb__255) -> (match b with
  | Core_dTerm.C_Value_VPi (dtb__256, dtb__257, dtb__258, dtb__259, dtb__260) -> (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__252) dtb__257) then ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__254) dtb__259)) (fun (sols2 : Core_dTerm.t_Sols) -> (let v = ((Core_dEval.v_freshVar dtb__251) depth) in ((((((v_convFuel (fuel - 1)) defs) sols2) (depth + 1)) ((Core_dEval.v_applyClosure dtb__255) v)) ((Core_dEval.v_applyClosure dtb__260) v))))) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VLam (dtb__261, dtb__262, dtb__263) -> (match b with
  | Core_dTerm.C_Value_VLam (dtb__264, dtb__265, dtb__266) -> (let v = ((Core_dEval.v_freshVar dtb__261) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyClosure dtb__263) v)) ((Core_dEval.v_applyClosure dtb__266) v)))
  | _ -> (((((((v_etaRightFuel (fuel - 1)) defs) sols) depth) dtb__261) dtb__263) b)
)
  | Core_dTerm.C_Value_VNeutral (dtb__267) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__268) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((((((((v_convNatNeutral fuel) defs) sols) depth) dtb__267) dtb__268) a) b) else ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) dtb__267) dtb__268) a) b))
  | Core_dTerm.C_Value_VNat (dtb__269) -> ((((((v_convNatLiteral fuel) defs) sols) depth) dtb__269) a)
  | Core_dTerm.C_Value_VLam (dtb__270, dtb__271, dtb__272) -> (((((((v_etaLeftFuel (fuel - 1)) defs) sols) depth) a) dtb__270) dtb__272)
  | Core_dTerm.C_Value_VType (dtb__273) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__274, dtb__275, dtb__276, dtb__277, dtb__278) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__279, dtb__280) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__281, dtb__282) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCon (dtb__283, dtb__284) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__285, dtb__286) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__287, dtb__288, dtb__289, dtb__290, dtb__291) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VInt (dtb__292) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VStr (dtb__293) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__294) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VIf (dtb__295, dtb__296, dtb__297) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VFloat (dtb__298) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VInt (dtb__299) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__300) -> (if (dtb__299 = dtb__300) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VNat (dtb__301) -> ((((((v_convNatLiteral fuel) defs) sols) depth) dtb__301) b)
  | Core_dTerm.C_Value_VStr (dtb__302) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__303) -> (if (dtb__302 = dtb__303) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VFloat (dtb__304) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__305) -> (if (dtb__304 = dtb__305) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VBool (dtb__306) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__307) -> (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__306) dtb__307) then (Base_dDiagnostic.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VCon (dtb__308, dtb__309) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__310, dtb__311) -> (if (dtb__308 = dtb__310) then (if (v_isNatCtorName dtb__308) then ((((((((v_convNatChains defs) sols) depth) a) b) dtb__309) dtb__311) fuel) else ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) dtb__309) dtb__311)) else (((v_mismatchAt depth) a) b))
  | Core_dTerm.C_Value_VNat (dtb__312) -> ((((((v_convNatLiteral fuel) defs) sols) depth) dtb__312) a)
  | Core_dTerm.C_Value_VType (dtb__313) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VLam (dtb__319, dtb__320, dtb__321) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VNeutral (dtb__322) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__323, dtb__324) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__325, dtb__326) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__327, dtb__328) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__329, dtb__330, dtb__331, dtb__332, dtb__333) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VInt (dtb__334) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VStr (dtb__335) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__336) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VIf (dtb__337, dtb__338, dtb__339) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VFloat (dtb__340) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VProj (dtb__341, dtb__342, dtb__343, dtb__344, dtb__345) -> (match b with
  | Core_dTerm.C_Value_VProj (dtb__346, dtb__347, dtb__348, dtb__349, dtb__350) -> (if (if (dtb__342 = dtb__347) then (dtb__344 = dtb__349) else false) then ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__341) dtb__346) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VApp (dtb__351, dtb__352) -> (match b with
  | Core_dTerm.C_Value_VApp (dtb__353, dtb__354) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((((((((((v_convNatApplied fuel) defs) sols) depth) dtb__351) dtb__352) dtb__353) dtb__354) a) b) else (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Core.Conv") then (((dtp_log_emit 3) "Vuna.Compiler.Core.Conv") (String.concat "" ["vapp: "; (Core_dEval.v_showValue a); " <> "; (Core_dEval.v_showValue b); " | x="; (Core_dEval.v_showValue dtb__352); " x2="; (Core_dEval.v_showValue dtb__354)])) else 0) in ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__351) dtb__353)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) dtb__352) dtb__354)))))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VCase (dtb__355, dtb__356) -> (match b with
  | Core_dTerm.C_Value_VCase (dtb__357, dtb__358) -> (((((((((v_convCasePairFuel fuel) B_dData_dList.C_List_Nil) defs) sols) depth) dtb__355) dtb__356) dtb__357) dtb__358)
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VIf (dtb__359, dtb__360, dtb__361) -> (match b with
  | Core_dTerm.C_Value_VIf (dtb__362, dtb__363, dtb__364) -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__359) dtb__362)) (fun (sols2 : Core_dTerm.t_Sols) -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols2) depth) (Core_dEval.v_evalClosure dtb__360)) (Core_dEval.v_evalClosure dtb__363))) (fun (sols3 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols3) depth) (Core_dEval.v_evalClosure dtb__361)) (Core_dEval.v_evalClosure dtb__364))))))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VMeta (dtb__365, dtb__366) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)))
# 357 "Vuna/Compiler/Core/Conv.vuna"
and v_etaLeftFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (name : string) (clo : Core_dTerm.t_Closure) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (let v = ((Core_dEval.v_freshVar name) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyValue a) v)) ((Core_dEval.v_applyClosure clo) v)))))
# 366 "Vuna/Compiler/Core/Conv.vuna"
and v_etaRightFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (name : string) (clo : Core_dTerm.t_Closure) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (let v = ((Core_dEval.v_freshVar name) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyClosure clo) v)) ((Core_dEval.v_applyValue b) v)))))
# 375 "Vuna/Compiler/Core/Conv.vuna"
and v_convNeutralFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n1 : Core_dTerm.t_Neutral) (n2 : Core_dTerm.t_Neutral) (v1 : Core_dTerm.t_Value) (v2 : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (match n1 with
  | Core_dTerm.C_Neutral_NVar (dtb__367, dtb__368, dtb__369) -> (match n2 with
  | Core_dTerm.C_Neutral_NVar (dtb__370, dtb__371, dtb__372) -> (if (dtb__368 = dtb__371) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) dtb__369) dtb__372) v1) v2) else (((v_mismatchAt depth) v1) v2))
  | _ -> (((v_mismatchAt depth) v1) v2)
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__373, dtb__374) -> (match n2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__375, dtb__376) -> (if (dtb__373 = dtb__375) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) dtb__374) dtb__376) v1) v2) else (((v_mismatchAt depth) v1) v2))
  | _ -> (((v_mismatchAt depth) v1) v2)
)
  | _ -> failwith "DT: impossible branch"
)))
# 390 "Vuna/Compiler/Core/Conv.vuna"
and v_convSpinesFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc2 : Core_dTerm.t_Sols) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) (mc6 : Core_dTerm.t_Value) (mc7 : Core_dTerm.t_Value) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (mc0 - 1)) mc1) mc2) mc3) dtb__377) dtb__379)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (mc0 - 1)) mc1) sols2) mc3) dtb__378) dtb__380) mc6) mc7))))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (((v_mismatchAt mc3) mc6) mc7))
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dDiagnostic.C_Check_OkC (mc2)))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (((v_mismatchAt mc3) mc6) mc7))
)
  | _ -> failwith "DT: impossible branch"
))
# 402 "Vuna/Compiler/Core/Conv.vuna"
and v_convValueListsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc2 : Core_dTerm.t_Sols) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__381, dtb__382) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (mc0 - 1)) mc1) mc2) mc3) dtb__381) dtb__383)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convValueListsFuel (mc0 - 1)) mc1) sols2) mc3) dtb__382) dtb__384))))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dErrorCatalog_dElab.v_tcErr0NoLoc Base_dErrorCatalog_dElab.C_TcError_TypeMismatchCtorArity))
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dDiagnostic.C_Check_OkC (mc2)))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dErrorCatalog_dElab.v_tcErr0NoLoc Base_dErrorCatalog_dElab.C_TcError_TypeMismatchCtorArity))
)
  | _ -> failwith "DT: impossible branch"
))
# 416 "Vuna/Compiler/Core/Conv.vuna"
and v_convCaseAltsFuel = (fun (mc0 : int) (mc1 : t_StuckPair B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc3 : Core_dTerm.t_Sols) (mc4 : int) (mc5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (mc6 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__387, dtb__388) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (if ((dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName = (dtb__387).Core_dTerm.f_VCaseAlt_vCaseAltName) then (if ((B_dData_dList.v_length (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltBinders) = (B_dData_dList.v_length (dtb__387).Core_dTerm.f_VCaseAlt_vCaseAltBinders)) then (match (((((((v_convOneAltFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__385) dtb__387) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__389) -> (Base_dDiagnostic.C_Check_ErrC (dtb__389))
  | Base_dDiagnostic.C_Check_OkC (dtb__390) -> (((((((v_convCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__390) mc4) dtb__386) dtb__388)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_TypeMismatchCaseVars ((dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName))) (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName)) else (((Base_dErrorCatalog_dElab.v_tcErr2NoLoc (Base_dErrorCatalog_dElab.C_TcError_TypeMismatchCaseBranch ((dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName, (dtb__387).Core_dTerm.f_VCaseAlt_vCaseAltName))) (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName) (dtb__387).Core_dTerm.f_VCaseAlt_vCaseAltName)))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dErrorCatalog_dElab.v_tcErr0NoLoc Base_dErrorCatalog_dElab.C_TcError_TypeMismatchCaseCount))
)
  | B_dData_dList.C_List_Nil -> (match mc6 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dDiagnostic.C_Check_OkC (mc3)))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (Base_dErrorCatalog_dElab.v_tcErr0NoLoc Base_dErrorCatalog_dElab.C_TcError_TypeMismatchCaseCount))
)
  | _ -> failwith "DT: impossible branch"
))
# 433 "Vuna/Compiler/Core/Conv.vuna"
and v_convCasePairFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (scrut2 : Core_dTerm.t_Value) (alts2 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) scrut) scrut2)) (fun (sols2 : Core_dTerm.t_Sols) -> (((((((v_convCaseAltsFuel (fuel - 1)) pairs) defs) sols2) depth) alts) alts2)))))
# 442 "Vuna/Compiler/Core/Conv.vuna"
and v_convOneAltFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_VCaseAlt) (b : Core_dTerm.t_VCaseAlt) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (let bs = (a).Core_dTerm.f_VCaseAlt_vCaseAltBinders in (let n = (B_dData_dList.v_length bs) in (let args = (((Core_dEval.v_argValsAt bs) depth) 0) in (((((((v_convBranchFuel (fuel - 1)) pairs) defs) sols) (depth + n)) ((Core_dEval.v_applyClosureBinder (a).Core_dTerm.f_VCaseAlt_vCaseAltClosure) args)) ((Core_dEval.v_applyClosureBinder (b).Core_dTerm.f_VCaseAlt_vCaseAltClosure) args)))))))
# 518 "Vuna/Compiler/Core/Conv.vuna"
and v_convBranchFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (if ((v_fastSame a) b) then (Base_dDiagnostic.C_Check_OkC (sols)) else (if (((v_fastSameSols sols) a) b) then (Base_dDiagnostic.C_Check_OkC (sols)) else (if (((((v_stuckPairSeen pairs) sols) depth) a) b) then (Base_dDiagnostic.C_Check_OkC (sols)) else (let a2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) a) in (let b2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) b) in (match a2 with
  | Core_dTerm.C_Value_VMeta (dtb__391, dtb__392) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__391) dtb__392) b2)
  | Core_dTerm.C_Value_VCase (dtb__393, dtb__394) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__395, dtb__396) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__395) dtb__396) a2)
  | Core_dTerm.C_Value_VCase (dtb__397, dtb__398) -> (((((((((v_convCasePairFuel (fuel - 1)) (((((v_stuckPairCons depth) sols) a) b) pairs)) defs) sols) depth) dtb__393) dtb__394) dtb__397) dtb__398)
  | Core_dTerm.C_Value_VType (dtb__399) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VPi (dtb__400, dtb__401, dtb__402, dtb__403, dtb__404) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VLam (dtb__405, dtb__406, dtb__407) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VNeutral (dtb__408) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VApp (dtb__409, dtb__410) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VCon (dtb__411, dtb__412) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VProj (dtb__413, dtb__414, dtb__415, dtb__416, dtb__417) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VInt (dtb__418) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VNat (dtb__419) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VStr (dtb__420) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VBool (dtb__421) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VIf (dtb__422, dtb__423, dtb__424) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VFloat (dtb__425) -> (((v_mismatchAt depth) a2) b2)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VType (dtb__426) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__427, dtb__428) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__427) dtb__428) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VPi (dtb__429, dtb__430, dtb__431, dtb__432, dtb__433) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__434, dtb__435) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__434) dtb__435) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VLam (dtb__436, dtb__437, dtb__438) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__439, dtb__440) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__439) dtb__440) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VNeutral (dtb__441) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__442, dtb__443) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__442) dtb__443) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VApp (dtb__444, dtb__445) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__446, dtb__447) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__446) dtb__447) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VCon (dtb__448, dtb__449) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__450, dtb__451) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__450) dtb__451) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VProj (dtb__452, dtb__453, dtb__454, dtb__455, dtb__456) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__457, dtb__458) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__457) dtb__458) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VInt (dtb__459) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__460, dtb__461) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__460) dtb__461) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VStr (dtb__462) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__463, dtb__464) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__463) dtb__464) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VBool (dtb__465) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__466, dtb__467) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__466) dtb__467) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VIf (dtb__468, dtb__469, dtb__470) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__471, dtb__472) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__471) dtb__472) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VFloat (dtb__473) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__474, dtb__475) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__474) dtb__475) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VNat (dtb__476) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__477, dtb__478) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__477) dtb__478) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | _ -> failwith "DT: impossible branch"
))))))))
# 847 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaHoLegacyFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (match rhs with
  | Core_dTerm.C_Value_VMeta (dtb__479, dtb__480) -> (match ((Core_dTerm.v_solsLookup dtb__479) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> ((((((v_convFuel (fuel - 1)) defs) sols) depth) ((Core_dEval.v_applySpine (Core_dTerm.C_Value_VMeta (m, sp))) B_dData_dList.C_List_Nil)) ((Core_dEval.v_applySpine dtb__481) dtb__480))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (m = dtb__479) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) sp) dtb__480) (Core_dTerm.C_Value_VMeta (m, sp))) rhs) else ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VMeta (dtb__479, B_dData_dList.C_List_Nil)))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__480) (Core_dTerm.C_Value_VMeta (m, sp))) rhs))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VNeutral (dtb__482) -> (match dtb__482 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__483, dtb__484) -> (((((((((v_solveMetaHeadLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) (Core_dTerm.C_Value_VNeutral (dtb__482))) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__483, B_dData_dList.C_List_Nil))))) dtb__484)
  | Core_dTerm.C_Neutral_NVar (dtb__485, dtb__486, dtb__487) -> (((((((((v_solveMetaHeadLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) (Core_dTerm.C_Value_VNeutral (dtb__482))) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__485, dtb__486, B_dData_dList.C_List_Nil))))) dtb__487)
  | _ -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
)
  | Core_dTerm.C_Value_VType (dtb__488) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VPi (dtb__489, dtb__490, dtb__491, dtb__492, dtb__493) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VLam (dtb__494, dtb__495, dtb__496) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VApp (dtb__497, dtb__498) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VCon (dtb__499, dtb__500) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VCase (dtb__501, dtb__502) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VProj (dtb__503, dtb__504, dtb__505, dtb__506, dtb__507) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VInt (dtb__508) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VNat (dtb__509) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VStr (dtb__510) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VBool (dtb__511) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VIf (dtb__512, dtb__513, dtb__514) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VFloat (dtb__515) -> ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | _ -> failwith "DT: impossible branch"
)))
# 876 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaHeadLegacyFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (whole : Core_dTerm.t_Value) (headVal : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (if ((B_dData_dList.v_length args) >= (B_dData_dList.v_length sp)) then (let extra = (bi_natSub (B_dData_dList.v_length args) (B_dData_dList.v_length sp)) in (match ((v_splitAtVals extra) args) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__516; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__517 } -> ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) ((Core_dEval.v_applySpine headVal) dtb__516))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__517) (Core_dTerm.C_Value_VMeta (m, sp))) whole)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m)))))
# 888 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaPattern = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (match (v_patternSpineOf sp) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_solveMetaHoLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) rhs)
  | B_dData_dMaybe.C_Maybe_Just (dtb__518) -> (match (((v_metaCreatedDepth m) sols) depth) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__519) -> (Base_dDiagnostic.C_Check_ErrC (dtb__519))
  | Base_dDiagnostic.C_Check_OkC (dtb__520) -> (let t = ((Core_dEval.v_quote depth) rhs) in (let n = (B_dData_dList.v_length dtb__518) in (let levels = (v_spineLevels dtb__518) in (if (((Core_dTerm.v_hasMeta m) 0) t) then ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveOccurs ((string_of_int m)))) (string_of_int m)) else (if (((((v_termScopedTo dtb__520) depth) 0) dtb__518) t) then (Base_dDiagnostic.C_Check_OkC ((((Core_dTerm.v_solsCons m) ((((v_patternSolution dtb__518) dtb__520) depth) ((((((v_absPatternBody n) dtb__520) depth) 0) levels) t))) sols))) else ((Base_dErrorCatalog_dElab.v_tcErr1NoLoc (Base_dErrorCatalog_dElab.C_TcError_CannotSolveMetavar ((string_of_int m)))) (string_of_int m)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 905 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "conv") else (match ((Core_dTerm.v_solsLookup m) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__521) -> ((((((v_convFuel (fuel - 1)) defs) sols) depth) ((Core_dEval.v_applySpine dtb__521) sp)) rhs)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match sp with
  | B_dData_dList.C_List_Nil -> ((((v_solveMetaEmpty sols) depth) m) rhs)
  | _ -> (match rhs with
  | Core_dTerm.C_Value_VMeta (dtb__522, dtb__523) -> (if (dtb__522 = m) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) sp) dtb__523) (Core_dTerm.C_Value_VMeta (m, sp))) rhs) else (match ((Core_dTerm.v_solsLookup dtb__522) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__524) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) sp) ((Core_dEval.v_applySpine dtb__524) dtb__523))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VMeta (dtb__522, B_dData_dList.C_List_Nil)))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__523) (Core_dTerm.C_Value_VMeta (m, sp))) rhs)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((((v_solveMetaPattern (fuel - 1)) defs) sols) depth) m) sp) rhs)
)
)
  | _ -> failwith "DT: impossible branch"
)))

# 927 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaNew = (fun (_udefs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (rhs : Core_dTerm.t_Value) -> ((((v_solveMetaEmpty sols) depth) m) rhs))

# 930 "Vuna/Compiler/Core/Conv.vuna"
let v_conv = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) -> (let _u = (((Base_dCompilerObs.v_obsCountAt 3) "vuna.counter.core.conv") 1) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Core.Conv") then (((dtp_log_emit 3) "Vuna.Compiler.Core.Conv") (String.concat "" ["conv-in: "; (Core_dTerm.v_showTerm ((Core_dEval.v_quote a3) a4)); " <> "; (Core_dTerm.v_showTerm ((Core_dEval.v_quote a3) a5)); " |v: "; ((Core_dEval.v_showValueAt a3) a4); " <> "; ((Core_dEval.v_showValueAt a3) a5); " @"; (string_of_int a3)])) else 0) in ((((((v_convFuel v_convFuelBase) a1) a2) a3) a4) a5))))

# 940 "Vuna/Compiler/Core/Conv.vuna"
let v_convBoth = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) -> ((((((v_convBothFuel v_convFuelBase) a1) a2) a3) a4) a5))

# 943 "Vuna/Compiler/Core/Conv.vuna"
let v_convCaseAlts = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (a5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((((((v_convCaseAltsFuel v_convFuelBase) B_dData_dList.C_List_Nil) a1) a2) a3) a4) a5))

# 946 "Vuna/Compiler/Core/Conv.vuna"
let v_convOneAlt = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_VCaseAlt) (a5 : Core_dTerm.t_VCaseAlt) -> (((((((v_convOneAltFuel v_convFuelBase) B_dData_dList.C_List_Nil) a1) a2) a3) a4) a5))

# 949 "Vuna/Compiler/Core/Conv.vuna"
let v_convValueLists = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value B_dData_dList.t_List) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) -> ((((((v_convValueListsFuel v_convFuelBase) a1) a2) a3) a4) a5))

# 952 "Vuna/Compiler/Core/Conv.vuna"
let v_convNeutral = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Neutral) (a5 : Core_dTerm.t_Neutral) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) -> ((((((((v_convNeutralFuel v_convFuelBase) a1) a2) a3) a4) a5) a6) a7))

# 955 "Vuna/Compiler/Core/Conv.vuna"
let v_convSpines = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value B_dData_dList.t_List) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) -> ((((((((v_convSpinesFuel v_convFuelBase) a1) a2) a3) a4) a5) a6) a7))

# 958 "Vuna/Compiler/Core/Conv.vuna"
let v_etaLeft = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : string) (a6 : Core_dTerm.t_Closure) -> (((((((v_etaLeftFuel v_convFuelBase) a1) a2) a3) a4) a5) a6))

# 961 "Vuna/Compiler/Core/Conv.vuna"
let v_etaRight = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : string) (a5 : Core_dTerm.t_Closure) (a6 : Core_dTerm.t_Value) -> (((((((v_etaRightFuel v_convFuelBase) a1) a2) a3) a4) a5) a6))

# 964 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMeta = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : int) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) (a6 : Core_dTerm.t_Value) -> (let _u = (((Base_dCompilerObs.v_obsCountAt 2) "vuna.counter.meta.solve") 1) in (((((((v_solveMetaFuel v_convFuelBase) a1) a2) a3) a4) a5) a6)))

# 466 "Vuna/Compiler/Core/Conv.vuna"
let v_pairDepth = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__525; f_StuckPair_pairSols = dtb__526; f_StuckPair_pairLeft = dtb__527; f_StuckPair_pairRight = dtb__528 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 467 "Vuna/Compiler/Core/Conv.vuna"
let v_pairSols = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__529; f_StuckPair_pairSols = dtb__530; f_StuckPair_pairLeft = dtb__531; f_StuckPair_pairRight = dtb__532 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Core/Conv.vuna"
let v_pairLeft = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__533; f_StuckPair_pairSols = dtb__534; f_StuckPair_pairLeft = dtb__535; f_StuckPair_pairRight = dtb__536 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Core/Conv.vuna"
let v_pairRight = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__537; f_StuckPair_pairSols = dtb__538; f_StuckPair_pairLeft = dtb__539; f_StuckPair_pairRight = dtb__540 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))
