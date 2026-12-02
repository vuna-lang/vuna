open Vuna_runtime
type t_StuckPair = { f_StuckPair_pairDepth : int; f_StuckPair_pairSols : int; f_StuckPair_pairLeft : Core_dTerm.t_Value; f_StuckPair_pairRight : Core_dTerm.t_Value }

# 84 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatCtorName = (fun (c : string) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then true else (c = Base_dIntrinsics.v_natSuccCtor)))

# 88 "Vuna/Compiler/Core/Conv.vuna"
let v_natChainMaxValue = 4611686018427387903

# 91 "Vuna/Compiler/Core/Conv.vuna"
let v_natChainNextValue = (fun (n : int) -> (if (n >= v_natChainMaxValue) then v_natChainMaxValue else (n + 1)))

# 99 "Vuna/Compiler/Core/Conv.vuna"
let rec v_natFoldGo = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match v with
  | Core_dTerm.C_Value_VCon (dtb__0, dtb__1) -> (((v_natFoldArgs (fuel - 1)) dtb__0) dtb__1)
  | Core_dTerm.C_Value_VNeutral (dtb__2) -> (match dtb__2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__3, dtb__4) -> (((v_natFoldArgs (fuel - 1)) dtb__3) dtb__4)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VApp (dtb__5, dtb__6) -> (((v_natFoldApplied (fuel - 1)) dtb__5) dtb__6)
  | Core_dTerm.C_Value_VType (dtb__7) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VPi (dtb__8, dtb__9, dtb__10, dtb__11, dtb__12) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VLam (dtb__13, dtb__14, dtb__15) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__16, dtb__17) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__18, dtb__19) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__20, dtb__21, dtb__22, dtb__23, dtb__24) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VInt (dtb__25) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VStr (dtb__26) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VBool (dtb__27) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__28, dtb__29, dtb__30) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VFloat (dtb__31) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
# 123 "Vuna/Compiler/Core/Conv.vuna"
and v_natFoldArgs = (fun (fuel : int) (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__33 with
  | B_dData_dList.C_List_Nil -> ((v_natFoldSucc fuel) dtb__32)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))
# 136 "Vuna/Compiler/Core/Conv.vuna"
and v_natFoldApplied = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__34) -> (let nd_uscrut4 = dtb__34 in (match nd_uscrut4 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__35, dtb__36) -> (match dtb__36 with
  | B_dData_dList.C_List_Nil -> (if (dtb__35 = Base_dIntrinsics.v_natSuccCtor) then ((v_natFoldSucc mc0) mc2) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Core_dTerm.C_Value_VCon (dtb__37, dtb__38) -> (match dtb__38 with
  | B_dData_dList.C_List_Nil -> (if (dtb__37 = Base_dIntrinsics.v_natSuccCtor) then ((v_natFoldSucc mc0) mc2) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 144 "Vuna/Compiler/Core/Conv.vuna"
and v_natFoldSucc = (fun (fuel : int) (a : Core_dTerm.t_Value) -> (match ((v_natFoldGo fuel) a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just ((v_natChainNextValue dtb__39)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Core/Conv.vuna"
let v_natFoldValue = (fun (v : Core_dTerm.t_Value) -> ((v_natFoldGo 1000000) v))

# 150 "Vuna/Compiler/Core/Conv.vuna"
let v_sameNatValue = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (v_natFoldValue a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> (match (v_natFoldValue b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (dtb__40 = dtb__41)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatLikeHead = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__42) -> (match dtb__42 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__43, dtb__44) -> (dtb__43 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__45, dtb__46) -> (dtb__45 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
))

# 160 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatLikeValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__47, dtb__48) -> (v_isNatLikeHead dtb__47)
  | Core_dTerm.C_Value_VNeutral (dtb__49) -> (match dtb__49 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__50, dtb__51) -> (v_isNatCtorName dtb__50)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__52, dtb__53) -> (v_isNatCtorName dtb__52)
  | _ -> false
))

# 181 "Vuna/Compiler/Core/Conv.vuna"
let rec v_natPrefixGo = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 100000 else (match v with
  | Core_dTerm.C_Value_VCon (dtb__54, dtb__55) -> (if (dtb__54 = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut4 = dtb__55 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__57 with
  | B_dData_dList.C_List_Nil -> (1 + ((v_natPrefixGo (fuel - 1)) dtb__56))
  | _ -> 0
)
  | _ -> 0
)) else 0)
  | Core_dTerm.C_Value_VNeutral (dtb__58) -> (match dtb__58 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__59, dtb__60) -> (if (dtb__59 = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut5 = dtb__60 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (match dtb__62 with
  | B_dData_dList.C_List_Nil -> (1 + ((v_natPrefixGo (fuel - 1)) dtb__61))
  | _ -> 0
)
  | _ -> 0
)) else 0)
  | _ -> 0
)
  | Core_dTerm.C_Value_VApp (dtb__63, dtb__64) -> (if (v_isNatLikeHead dtb__63) then (1 + ((v_natPrefixGo (fuel - 1)) dtb__64)) else 0)
  | Core_dTerm.C_Value_VType (dtb__65) -> 0
  | Core_dTerm.C_Value_VPi (dtb__66, dtb__67, dtb__68, dtb__69, dtb__70) -> 0
  | Core_dTerm.C_Value_VLam (dtb__71, dtb__72, dtb__73) -> 0
  | Core_dTerm.C_Value_VMeta (dtb__74, dtb__75) -> 0
  | Core_dTerm.C_Value_VCase (dtb__76, dtb__77) -> 0
  | Core_dTerm.C_Value_VProj (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> 0
  | Core_dTerm.C_Value_VInt (dtb__83) -> 0
  | Core_dTerm.C_Value_VStr (dtb__84) -> 0
  | Core_dTerm.C_Value_VBool (dtb__85) -> 0
  | Core_dTerm.C_Value_VIf (dtb__86, dtb__87, dtb__88) -> 0
  | Core_dTerm.C_Value_VFloat (dtb__89) -> 0
  | _ -> failwith "DT: impossible branch"
)))

# 178 "Vuna/Compiler/Core/Conv.vuna"
let v_natPrefixDepth = (fun (v : Core_dTerm.t_Value) -> ((v_natPrefixGo 100000) v))

# 224 "Vuna/Compiler/Core/Conv.vuna"
let v_convFuelBase = 4096

# 254 "Vuna/Compiler/Core/Conv.vuna"
let rec v_natPrefixMax = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (let d = (if (v_isNatLikeValue dtb__90) then (v_natPrefixDepth dtb__90) else 0) in (let r = (v_natPrefixMax dtb__91) in (if (d >= r) then d else r)))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Core/Conv.vuna"
let v_convNatNear = (fun (v : Core_dTerm.t_Value) -> (if (v_isNatLikeValue v) then (v_natPrefixDepth v) else (match v with
  | Core_dTerm.C_Value_VCon (dtb__92, dtb__93) -> (v_natPrefixMax dtb__93)
  | Core_dTerm.C_Value_VNeutral (dtb__94) -> (match dtb__94 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__95, dtb__96) -> (v_natPrefixMax dtb__96)
  | Core_dTerm.C_Neutral_NVar (dtb__97, dtb__98, dtb__99) -> (v_natPrefixMax dtb__99)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VApp (dtb__100, dtb__101) -> (if (v_isNatLikeValue dtb__101) then (v_natPrefixDepth dtb__101) else 0)
  | Core_dTerm.C_Value_VType (dtb__102) -> 0
  | Core_dTerm.C_Value_VPi (dtb__103, dtb__104, dtb__105, dtb__106, dtb__107) -> 0
  | Core_dTerm.C_Value_VLam (dtb__108, dtb__109, dtb__110) -> 0
  | Core_dTerm.C_Value_VMeta (dtb__111, dtb__112) -> 0
  | Core_dTerm.C_Value_VCase (dtb__113, dtb__114) -> 0
  | Core_dTerm.C_Value_VProj (dtb__115, dtb__116, dtb__117, dtb__118, dtb__119) -> 0
  | Core_dTerm.C_Value_VInt (dtb__120) -> 0
  | Core_dTerm.C_Value_VStr (dtb__121) -> 0
  | Core_dTerm.C_Value_VBool (dtb__122) -> 0
  | Core_dTerm.C_Value_VIf (dtb__123, dtb__124, dtb__125) -> 0
  | Core_dTerm.C_Value_VFloat (dtb__126) -> 0
  | _ -> failwith "DT: impossible branch"
)))

# 269 "Vuna/Compiler/Core/Conv.vuna"
let v_convFuelMax = 100000

# 272 "Vuna/Compiler/Core/Conv.vuna"
let v_convNatFuel = (fun (depth : int) -> (let need = (v_convFuelBase + (4 * depth)) in (if (need > v_convFuelMax) then v_convFuelMax else need)))

# 262 "Vuna/Compiler/Core/Conv.vuna"
let v_convFuelFor = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let d = (v_convNatNear a) in (let d2 = (v_convNatNear b) in (v_convNatFuel (if (d >= d2) then d else d2)))))

# 315 "Vuna/Compiler/Core/Conv.vuna"
let v_isNilList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 319 "Vuna/Compiler/Core/Conv.vuna"
let v_sameNeutralAtom = (fun (mc0 : Core_dTerm.t_Neutral) (mc1 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NVar (dtb__127, dtb__128, dtb__129) -> (match mc1 with
  | Core_dTerm.C_Neutral_NVar (dtb__130, dtb__131, dtb__132) -> (if (if (if (dtb__127 = dtb__130) then (dtb__128 = dtb__131) else false) then (v_isNilList dtb__129) else false) then (v_isNilList dtb__132) else false)
  | _ -> false
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__133, dtb__134) -> (match mc1 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__135, dtb__136) -> (if (if (dtb__133 = dtb__135) then (v_isNilList dtb__134) else false) then (v_isNilList dtb__136) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Compiler/Core/Conv.vuna"
let v_fastSame = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match a with
  | Core_dTerm.C_Value_VType (dtb__137) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__138) -> ((Core_dTerm.v_levelEq dtb__137) dtb__138)
  | _ -> false
)
  | Core_dTerm.C_Value_VInt (dtb__139) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__140) -> (dtb__139 = dtb__140)
  | _ -> false
)
  | Core_dTerm.C_Value_VStr (dtb__141) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__142) -> (dtb__141 = dtb__142)
  | _ -> false
)
  | Core_dTerm.C_Value_VFloat (dtb__143) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__144) -> (dtb__143 = dtb__144)
  | _ -> false
)
  | Core_dTerm.C_Value_VBool (dtb__145) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__146) -> (if dtb__145 then dtb__146 else (B_dData_dBool.v_not dtb__146))
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__147) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__148) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((v_sameNatValue a) b) else ((v_sameNeutralAtom dtb__147) dtb__148))
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__149, dtb__150) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__151, dtb__152) -> (if (if (if (dtb__149 = dtb__151) then (v_isNilList dtb__150) else false) then (v_isNilList dtb__152) else false) then true else (if (if (v_isNatCtorName dtb__149) then (v_isNatCtorName dtb__151) else false) then ((v_sameNatValue a) b) else false))
  | _ -> false
)
  | Core_dTerm.C_Value_VApp (dtb__153, dtb__154) -> (match b with
  | Core_dTerm.C_Value_VApp (dtb__155, dtb__156) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((v_sameNatValue a) b) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VPi (dtb__157, dtb__158, dtb__159, dtb__160, dtb__161) -> false
  | Core_dTerm.C_Value_VLam (dtb__162, dtb__163, dtb__164) -> false
  | Core_dTerm.C_Value_VMeta (dtb__165, dtb__166) -> false
  | Core_dTerm.C_Value_VCase (dtb__167, dtb__168) -> false
  | Core_dTerm.C_Value_VProj (dtb__169, dtb__170, dtb__171, dtb__172, dtb__173) -> false
  | Core_dTerm.C_Value_VIf (dtb__174, dtb__175, dtb__176) -> false
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Core/Conv.vuna"
let v_zonkMetaValue = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VMeta (dtb__177, dtb__178) -> (match ((Core_dTerm.v_solsLookup dtb__177) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> ((Core_dEval.v_applySpine dtb__179) dtb__178)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
))

# 341 "Vuna/Compiler/Core/Conv.vuna"
let rec v_sameSpineFast = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (if ((v_fastSame ((v_zonkMetaValue mc0) dtb__180)) ((v_zonkMetaValue mc0) dtb__182)) then (((v_sameSpineFast mc0) dtb__181) dtb__183) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Core/Conv.vuna"
let v_fastSameSols = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VApp (dtb__184, dtb__185) -> (match mc2 with
  | Core_dTerm.C_Value_VApp (dtb__186, dtb__187) -> (if ((v_fastSame ((v_zonkMetaValue mc0) dtb__184)) ((v_zonkMetaValue mc0) dtb__186)) then ((v_fastSame ((v_zonkMetaValue mc0) dtb__185)) ((v_zonkMetaValue mc0) dtb__187)) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__188) -> (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__189) -> (match dtb__188 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__190, dtb__191) -> (match dtb__189 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__192, dtb__193) -> (if (dtb__190 = dtb__192) then (((v_sameSpineFast mc0) dtb__191) dtb__193) else false)
  | _ -> false
)
  | Core_dTerm.C_Neutral_NVar (dtb__194, dtb__195, dtb__196) -> (match dtb__189 with
  | Core_dTerm.C_Neutral_NVar (dtb__197, dtb__198, dtb__199) -> (if (if (dtb__194 = dtb__197) then (dtb__195 = dtb__198) else false) then (((v_sameSpineFast mc0) dtb__196) dtb__199) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 595 "Vuna/Compiler/Core/Conv.vuna"
let rec v_sameStuckAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VCon (dtb__200, dtb__201) -> (match mc3 with
  | Core_dTerm.C_Value_VCon (dtb__202, dtb__203) -> (if (dtb__200 = dtb__202) then ((((v_sameStuckSpineAt mc0) dtb__201) mc2) dtb__203) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VApp (dtb__204, dtb__205) -> (match mc3 with
  | Core_dTerm.C_Value_VApp (dtb__206, dtb__207) -> (if ((((v_sameStuckAt mc0) dtb__204) mc2) dtb__206) then ((((v_sameStuckAt mc0) dtb__205) mc2) dtb__207) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__208) -> (match dtb__208 with
  | Core_dTerm.C_Neutral_NVar (dtb__209, dtb__210, dtb__211) -> (let nd_uscrut8 = mc3 in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__212) -> (match dtb__212 with
  | Core_dTerm.C_Neutral_NVar (dtb__213, dtb__214, dtb__215) -> (if ((dtb__210 - mc0) = (dtb__214 - mc2)) then ((((v_sameStuckSpineAt mc0) dtb__211) mc2) dtb__215) else false)
  | _ -> false
)
  | _ -> false
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__216, dtb__217) -> (let nd_uscrut7 = mc3 in (match nd_uscrut7 with
  | Core_dTerm.C_Value_VNeutral (dtb__218) -> (match dtb__218 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__219, dtb__220) -> (if (dtb__216 = dtb__219) then ((((v_sameStuckSpineAt mc0) dtb__217) mc2) dtb__220) else false)
  | _ -> false
)
  | _ -> false
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))
# 615 "Vuna/Compiler/Core/Conv.vuna"
and v_sameStuckSpineAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__221, dtb__222) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__223, dtb__224) -> (if ((((v_sameStuckAt mc0) dtb__221) mc2) dtb__223) then ((((v_sameStuckSpineAt mc0) dtb__222) mc2) dtb__224) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc3 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Core/Conv.vuna"
let rec v_stuckPairFind = (fun (mc0 : t_StuckPair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__225, dtb__226) -> (if (if ((((v_sameStuckAt (dtb__225).f_StuckPair_pairDepth) (dtb__225).f_StuckPair_pairLeft) mc1) mc2) then ((((v_sameStuckAt (dtb__225).f_StuckPair_pairDepth) (dtb__225).f_StuckPair_pairRight) mc1) mc3) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__225)) else ((((v_stuckPairFind dtb__226) mc1) mc2) mc3))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 629 "Vuna/Compiler/Core/Conv.vuna"
let v_stuckPairSeen = (fun (pairs : t_StuckPair B_dData_dList.t_List) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match ((((v_stuckPairFind pairs) depth) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> ((dtb__227).f_StuckPair_pairSols = (B_dContainer_dHashMap.v_size (sols).Core_dTerm.f_Sols_solsTbl))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Core/Conv.vuna"
let v_stuckPairCons = (fun (depth : int) (sols : Core_dTerm.t_Sols) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) (pairs : t_StuckPair B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ({ f_StuckPair_pairDepth = depth; f_StuckPair_pairSols = (B_dContainer_dHashMap.v_size (sols).Core_dTerm.f_Sols_solsTbl); f_StuckPair_pairLeft = a; f_StuckPair_pairRight = b }, pairs)))

# 722 "Vuna/Compiler/Core/Conv.vuna"
let v_mismatchAt = (fun (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.conv.mismatch") 1) in (let sa = ((Core_dEval.v_showValueAt depth) a) in (let sb = ((Core_dEval.v_showValueAt depth) b) in ((Base_dDiagnostics_dTc.v_tcTypeMismatchNoLoc sa) sb)))))

# 744 "Vuna/Compiler/Core/Conv.vuna"
let v_metaCreatedDepth = (fun (sols : Core_dTerm.t_Sols) (depth : int) (m : int) -> (match ((Core_dTerm.v_solsDepthAt m) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> dtb__228
  | B_dData_dMaybe.C_Maybe_Nothing -> depth
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Compiler/Core/Conv.vuna"
let v_isNilSpine = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 830 "Vuna/Compiler/Core/Conv.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | { B_dData_dPair.f_Pair_first = dtb__231; B_dData_dPair.f_Pair_second = dtb__232 } -> (if (dtb__232 = mc0) then true else ((v_memLevel mc0) dtb__230))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 752 "Vuna/Compiler/Core/Conv.vuna"
let rec v_termScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term) -> (match mc4 with
  | Core_dTerm.C_Term_TIf (dtb__233, dtb__234, dtb__235) -> (if (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__233) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__234) else false) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__235) else false)
  | Core_dTerm.C_Term_TBool (dtb__236) -> true
  | Core_dTerm.C_Term_TFloat (dtb__237) -> true
  | Core_dTerm.C_Term_TStr (dtb__238) -> true
  | Core_dTerm.C_Term_TInt (dtb__239) -> true
  | Core_dTerm.C_Term_TCase (dtb__240, dtb__241) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__240) then (((((v_altsScopedTo mc0) mc1) mc2) mc3) dtb__241) else false)
  | Core_dTerm.C_Term_TRecUpd (dtb__242, dtb__243, dtb__244, dtb__245, dtb__246) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__242) then (((((v_termScopedTo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__244))) mc3) dtb__246) else false)
  | Core_dTerm.C_Term_TProj (dtb__247, dtb__248, dtb__249, dtb__250, dtb__251) -> (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__247)
  | Core_dTerm.C_Term_TRecord (dtb__252, dtb__253) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__253)
  | Core_dTerm.C_Term_TMk (dtb__254, dtb__255) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__255)
  | Core_dTerm.C_Term_TCon (dtb__256, dtb__257) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__257)
  | Core_dTerm.C_Term_TApp (dtb__258, dtb__259, dtb__260) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__258) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__259) else false)
  | Core_dTerm.C_Term_TLam (dtb__261, dtb__262, dtb__263, dtb__264, dtb__265) -> (let slotOk = (let nd_uscrut10 = dtb__263 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (match dtb__266 with
  | { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__268 } -> (match dtb__268 with
  | { B_dData_dPair.f_Pair_first = dtb__269; B_dData_dPair.f_Pair_second = dtb__270 } -> (match dtb__269 with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__271)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)) in (if slotOk then (((((v_termScopedTo mc0) mc1) (mc2 + 1)) mc3) dtb__265) else false))
  | Core_dTerm.C_Term_TPi (dtb__272, dtb__273, dtb__274, dtb__275, dtb__276) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__275) then (((((v_termScopedTo mc0) mc1) (mc2 + 1)) mc3) dtb__276) else false)
  | Core_dTerm.C_Term_TType (dtb__277) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__278) -> true
  | Core_dTerm.C_Term_TMeta (dtb__279) -> true
  | Core_dTerm.C_Term_TVar (dtb__280, dtb__281, dtb__282) -> (if (dtb__281 < 0) then false else (if (dtb__281 < mc2) then true else (let level = (((mc1 + mc2) - 1) - dtb__281) in (if (level >= 0) then (if (level < mc0) then true else ((v_memLevel level) mc3)) else false))))
  | _ -> failwith "DT: impossible branch"
))
# 798 "Vuna/Compiler/Core/Conv.vuna"
and v_argsScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (match dtb__283 with
  | { B_dData_dPair.f_Pair_first = dtb__285; B_dData_dPair.f_Pair_second = dtb__286 } -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__285) then (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__284) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 803 "Vuna/Compiler/Core/Conv.vuna"
and v_altsScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (if (((((v_termScopedTo mc0) mc1) (mc2 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders dtb__287)))) mc3) (Core_dTerm.v_caseAltBody dtb__287)) then (((((v_altsScopedTo mc0) mc1) mc2) mc3) dtb__288) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Compiler/Core/Conv.vuna"
let rec v_patternSpineOf = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (match dtb__289 with
  | Core_dTerm.C_Value_VNeutral (dtb__291) -> (match dtb__291 with
  | Core_dTerm.C_Neutral_NVar (dtb__292, dtb__293, dtb__294) -> (if (v_isNilSpine dtb__294) then (match (v_patternSpineOf dtb__290) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__295) -> (if ((v_memLevel dtb__293) dtb__295) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__292; B_dData_dPair.f_Pair_second = dtb__293 }, dtb__295)))))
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

# 837 "Vuna/Compiler/Core/Conv.vuna"
let rec v_levelPosGo = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__296, dtb__297) -> (if (dtb__296 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_levelPosGo mc0) dtb__297) (mc2 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 834 "Vuna/Compiler/Core/Conv.vuna"
let v_levelPos = (fun (level : int) (levels : int B_dData_dList.t_List) -> (((v_levelPosGo level) levels) 0))

# 841 "Vuna/Compiler/Core/Conv.vuna"
let[@tail_mod_cons] rec v_spineLevels = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_secondOf dtb__298), (v_spineLevels dtb__299)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 849 "Vuna/Compiler/Core/Conv.vuna"
let rec v_absPatternBody = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term) -> (match mc5 with
  | Core_dTerm.C_Term_TIf (dtb__300, dtb__301, dtb__302) -> (Core_dTerm.C_Term_TIf (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__300), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__301), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__302)))
  | Core_dTerm.C_Term_TCase (dtb__303, dtb__304) -> (Core_dTerm.C_Term_TCase (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__303), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> { Core_dTerm.f_CaseAlt_caseAltName = (Core_dTerm.v_caseAltName alt); Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_caseAltBinders alt); Core_dTerm.f_CaseAlt_caseAltBody = ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders alt)))) mc4) (Core_dTerm.v_caseAltBody alt)) })) dtb__304)))
  | Core_dTerm.C_Term_TCon (dtb__305, dtb__306) -> (Core_dTerm.C_Term_TCon (dtb__305, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__306)))
  | Core_dTerm.C_Term_TApp (dtb__307, dtb__308, dtb__309) -> (Core_dTerm.C_Term_TApp (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__307), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__308), dtb__309))
  | Core_dTerm.C_Term_TLam (dtb__310, dtb__311, dtb__312, dtb__313, dtb__314) -> (let slot2 = (let nd_uscrut11 = dtb__312 in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__315) -> (match dtb__315 with
  | { B_dData_dPair.f_Pair_first = dtb__316; B_dData_dPair.f_Pair_second = dtb__317 } -> (match dtb__317 with
  | { B_dData_dPair.f_Pair_first = dtb__318; B_dData_dPair.f_Pair_second = dtb__319 } -> (let bt2 = (match dtb__318 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__321) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__321)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__319 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__320) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__320)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__316; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__310, dtb__311, slot2, dtb__313, ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__314))))
  | Core_dTerm.C_Term_TPi (dtb__322, dtb__323, dtb__324, dtb__325, dtb__326) -> (Core_dTerm.C_Term_TPi (dtb__322, dtb__323, dtb__324, ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__325), ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__326)))
  | Core_dTerm.C_Term_TVar (dtb__327, dtb__328, dtb__329) -> (if (dtb__328 < mc3) then mc5 else (let level = (((mc2 + mc3) - 1) - dtb__328) in (match ((v_levelPos level) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (Core_dTerm.C_Term_TVar (dtb__327, (((mc3 + mc0) - 1) - dtb__330), dtb__329))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TVar (dtb__327, (dtb__328 + mc0), dtb__329))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> mc5
))

# 902 "Vuna/Compiler/Core/Conv.vuna"
let[@tail_mod_cons] rec v_wrapPatternLams = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> (match dtb__331 with
  | { B_dData_dPair.f_Pair_first = dtb__333; B_dData_dPair.f_Pair_second = dtb__334 } -> (Core_dTerm.C_Term_TLam (dtb__333, Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((v_wrapPatternLams dtb__332) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 910 "Vuna/Compiler/Core/Conv.vuna"
let rec v_patternEnv = (fun (created : int) (depth : int) -> (if (depth <= 0) then B_dData_dList.C_List_Nil else (let level = (depth - 1) in (let lvl = (if (level < created) then level else 0) in (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_", lvl, B_dData_dList.C_List_Nil)))), ((v_patternEnv created) (depth - 1))))))))

# 922 "Vuna/Compiler/Core/Conv.vuna"
let v_patternSolution = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (match dtb__335 with
  | { B_dData_dPair.f_Pair_first = dtb__337; B_dData_dPair.f_Pair_second = dtb__338 } -> (Core_dTerm.C_Value_VLam (dtb__337, Core_dTerm.C_Rig_RigOmega, { Core_dTerm.f_Closure_closureEnv = ((v_patternEnv mc1) mc2); Core_dTerm.f_Closure_closureBody = ((v_wrapPatternLams dtb__336) mc3) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Core_dEval.v_eval ((v_patternEnv mc1) mc2)) mc3)
  | _ -> failwith "DT: impossible branch"
))

# 934 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaEmptyStore = (fun (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (rhs : Core_dTerm.t_Value) -> (let created = (((v_metaCreatedDepth sols) depth) m) in (let t = ((Core_dEval.v_quote depth) rhs) in (if (((Core_dTerm.v_hasMeta m) 0) t) then ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveOccurs ((string_of_int m)))) (string_of_int m)) else (if (((((v_termScopedTo created) depth) 0) B_dData_dList.C_List_Nil) t) then (Base_dDiag.C_Check_OkC ((((Core_dTerm.v_solsCons m) rhs) sols))) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveMetavar ((string_of_int m)))) (string_of_int m)))))))

# 929 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaEmpty = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc3 with
  | Core_dTerm.C_Value_VMeta (dtb__339, dtb__340) -> (match dtb__340 with
  | B_dData_dList.C_List_Nil -> (if (dtb__339 = mc2) then (Base_dDiag.C_Check_OkC (mc0)) else ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3))
  | _ -> ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3)
)
  | _ -> ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3)
))

# 950 "Vuna/Compiler/Core/Conv.vuna"
let rec v_splitAtVals = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (mc0 = 0) then { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc1 } else (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__342) -> (match ((v_splitAtVals (mc0 - 1)) dtb__342) with
  | { B_dData_dPair.f_Pair_first = dtb__343; B_dData_dPair.f_Pair_second = dtb__344 } -> { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__343)); B_dData_dPair.f_Pair_second = dtb__344 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
)))

# 280 "Vuna/Compiler/Core/Conv.vuna"
let rec v_convNatChains = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) (args2 : Core_dTerm.t_Value B_dData_dList.t_List) (fuel : int) -> (match (v_natFoldValue a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__345) -> (match (v_natFoldValue b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__346) -> (if (dtb__345 = dtb__346) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) args) args2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) args) args2)
  | _ -> failwith "DT: impossible branch"
))
# 290 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatNeutral = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n1 : Core_dTerm.t_Neutral) (n2 : Core_dTerm.t_Neutral) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (v_natFoldValue a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__347) -> (match (v_natFoldValue b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> (if (dtb__347 = dtb__348) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) n1) n2) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) n1) n2) a) b)
  | _ -> failwith "DT: impossible branch"
))
# 300 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatApplied = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (f : Core_dTerm.t_Value) (x : Core_dTerm.t_Value) (f2 : Core_dTerm.t_Value) (x2 : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (v_natFoldValue a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (match (v_natFoldValue b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> (if (dtb__349 = dtb__350) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) f) f2)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) x) x2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) f) f2)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) x) x2)))
  | _ -> failwith "DT: impossible branch"
))
# 370 "Vuna/Compiler/Core/Conv.vuna"
and v_convFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((v_fastSame a) b) then (Base_dDiag.C_Check_OkC (sols)) else (if (((v_fastSameSols sols) a) b) then (Base_dDiag.C_Check_OkC (sols)) else (let a2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) a) in (let y2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) b) in (match a2 with
  | Core_dTerm.C_Value_VMeta (dtb__351, dtb__352) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__351) dtb__352) y2)
  | _ -> (match y2 with
  | Core_dTerm.C_Value_VMeta (dtb__353, dtb__354) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__353) dtb__354) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) y2)
)
)))))))
# 389 "Vuna/Compiler/Core/Conv.vuna"
and v_convBothFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match a with
  | Core_dTerm.C_Value_VType (dtb__355) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__356) -> (if ((Core_dTerm.v_levelEq dtb__355) dtb__356) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VPi (dtb__357, dtb__358, dtb__359, dtb__360, dtb__361) -> (match b with
  | Core_dTerm.C_Value_VPi (dtb__362, dtb__363, dtb__364, dtb__365, dtb__366) -> (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__358) dtb__363) then ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__360) dtb__365)) (fun (sols2 : Core_dTerm.t_Sols) -> (let v = ((Core_dEval.v_freshVar dtb__357) depth) in ((((((v_convFuel (fuel - 1)) defs) sols2) (depth + 1)) ((Core_dEval.v_applyClosure dtb__361) v)) ((Core_dEval.v_applyClosure dtb__366) v))))) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VLam (dtb__367, dtb__368, dtb__369) -> (match b with
  | Core_dTerm.C_Value_VLam (dtb__370, dtb__371, dtb__372) -> (let v = ((Core_dEval.v_freshVar dtb__367) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyClosure dtb__369) v)) ((Core_dEval.v_applyClosure dtb__372) v)))
  | _ -> (((((((v_etaRightFuel (fuel - 1)) defs) sols) depth) dtb__367) dtb__369) b)
)
  | Core_dTerm.C_Value_VNeutral (dtb__373) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__374) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((((((((v_convNatNeutral fuel) defs) sols) depth) dtb__373) dtb__374) a) b) else ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) dtb__373) dtb__374) a) b))
  | Core_dTerm.C_Value_VLam (dtb__375, dtb__376, dtb__377) -> (((((((v_etaLeftFuel (fuel - 1)) defs) sols) depth) a) dtb__375) dtb__377)
  | Core_dTerm.C_Value_VType (dtb__378) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__379, dtb__380, dtb__381, dtb__382, dtb__383) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__384, dtb__385) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__386, dtb__387) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCon (dtb__388, dtb__389) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__390, dtb__391) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__392, dtb__393, dtb__394, dtb__395, dtb__396) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VInt (dtb__397) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VStr (dtb__398) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__399) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VIf (dtb__400, dtb__401, dtb__402) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VFloat (dtb__403) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VInt (dtb__404) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__405) -> (if (dtb__404 = dtb__405) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VStr (dtb__406) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__407) -> (if (dtb__406 = dtb__407) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VFloat (dtb__408) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__409) -> (if (dtb__408 = dtb__409) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VBool (dtb__410) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__411) -> (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__410) dtb__411) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VCon (dtb__412, dtb__413) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__414, dtb__415) -> (if (dtb__412 = dtb__414) then (if (v_isNatCtorName dtb__412) then ((((((((v_convNatChains defs) sols) depth) a) b) dtb__413) dtb__415) fuel) else ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) dtb__413) dtb__415)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VProj (dtb__416, dtb__417, dtb__418, dtb__419, dtb__420) -> (match b with
  | Core_dTerm.C_Value_VProj (dtb__421, dtb__422, dtb__423, dtb__424, dtb__425) -> (if (if (dtb__417 = dtb__422) then (dtb__419 = dtb__424) else false) then ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__416) dtb__421) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VApp (dtb__426, dtb__427) -> (match b with
  | Core_dTerm.C_Value_VApp (dtb__428, dtb__429) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((((((((((v_convNatApplied fuel) defs) sols) depth) dtb__426) dtb__427) dtb__428) dtb__429) a) b) else (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Core.Conv") then (((dtp_log_emit 3) "Vuna.Compiler.Core.Conv") (String.concat "" ["vapp: "; (Core_dEval.v_showValue a); " <> "; (Core_dEval.v_showValue b); " | x="; (Core_dEval.v_showValue dtb__427); " x2="; (Core_dEval.v_showValue dtb__429)])) else 0) in ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__426) dtb__428)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) dtb__427) dtb__429)))))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VCase (dtb__430, dtb__431) -> (match b with
  | Core_dTerm.C_Value_VCase (dtb__432, dtb__433) -> (((((((((v_convCasePairFuel fuel) B_dData_dList.C_List_Nil) defs) sols) depth) dtb__430) dtb__431) dtb__432) dtb__433)
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VIf (dtb__434, dtb__435, dtb__436) -> (match b with
  | Core_dTerm.C_Value_VIf (dtb__437, dtb__438, dtb__439) -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__434) dtb__437)) (fun (sols2 : Core_dTerm.t_Sols) -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols2) depth) dtb__435) dtb__438)) (fun (sols3 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols3) depth) dtb__436) dtb__439)))))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VMeta (dtb__440, dtb__441) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)))
# 480 "Vuna/Compiler/Core/Conv.vuna"
and v_etaLeftFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (name : string) (clo : Core_dTerm.t_Closure) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (let v = ((Core_dEval.v_freshVar name) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyValue a) v)) ((Core_dEval.v_applyClosure clo) v)))))
# 489 "Vuna/Compiler/Core/Conv.vuna"
and v_etaRightFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (name : string) (clo : Core_dTerm.t_Closure) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (let v = ((Core_dEval.v_freshVar name) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyClosure clo) v)) ((Core_dEval.v_applyValue b) v)))))
# 498 "Vuna/Compiler/Core/Conv.vuna"
and v_convNeutralFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n1 : Core_dTerm.t_Neutral) (n2 : Core_dTerm.t_Neutral) (v1 : Core_dTerm.t_Value) (v2 : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match n1 with
  | Core_dTerm.C_Neutral_NVar (dtb__442, dtb__443, dtb__444) -> (match n2 with
  | Core_dTerm.C_Neutral_NVar (dtb__445, dtb__446, dtb__447) -> (if (dtb__443 = dtb__446) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) dtb__444) dtb__447) v1) v2) else (((v_mismatchAt depth) v1) v2))
  | _ -> (((v_mismatchAt depth) v1) v2)
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__448, dtb__449) -> (match n2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__450, dtb__451) -> (if (dtb__448 = dtb__450) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) dtb__449) dtb__451) v1) v2) else (((v_mismatchAt depth) v1) v2))
  | _ -> (((v_mismatchAt depth) v1) v2)
)
  | _ -> failwith "DT: impossible branch"
)))
# 513 "Vuna/Compiler/Core/Conv.vuna"
and v_convSpinesFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc2 : Core_dTerm.t_Sols) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) (mc6 : Core_dTerm.t_Value) (mc7 : Core_dTerm.t_Value) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__454, dtb__455) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (mc0 - 1)) mc1) mc2) mc3) dtb__452) dtb__454)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (mc0 - 1)) mc1) sols2) mc3) dtb__453) dtb__455) mc6) mc7))))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (((v_mismatchAt mc3) mc6) mc7))
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiag.C_Check_OkC (mc2)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (((v_mismatchAt mc3) mc6) mc7))
)
  | _ -> failwith "DT: impossible branch"
))
# 525 "Vuna/Compiler/Core/Conv.vuna"
and v_convValueListsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc2 : Core_dTerm.t_Sols) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__456, dtb__457) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__458, dtb__459) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (mc0 - 1)) mc1) mc2) mc3) dtb__456) dtb__458)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convValueListsFuel (mc0 - 1)) mc1) sols2) mc3) dtb__457) dtb__459))))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCtorArity))
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiag.C_Check_OkC (mc2)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCtorArity))
)
  | _ -> failwith "DT: impossible branch"
))
# 539 "Vuna/Compiler/Core/Conv.vuna"
and v_convCaseAltsFuel = (fun (mc0 : int) (mc1 : t_StuckPair B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc3 : Core_dTerm.t_Sols) (mc4 : int) (mc5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (mc6 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__460, dtb__461) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((dtb__460).Core_dTerm.f_VCaseAlt_vCaseAltName = (dtb__462).Core_dTerm.f_VCaseAlt_vCaseAltName) then (if ((B_dData_dList.v_length (dtb__460).Core_dTerm.f_VCaseAlt_vCaseAltBinders) = (B_dData_dList.v_length (dtb__462).Core_dTerm.f_VCaseAlt_vCaseAltBinders)) then (match (((((((v_convOneAltFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__460) dtb__462) with
  | Base_dDiag.C_Check_ErrC (dtb__464) -> (Base_dDiag.C_Check_ErrC (dtb__464))
  | Base_dDiag.C_Check_OkC (dtb__465) -> (((((((v_convCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__465) mc4) dtb__461) dtb__463)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseVars ((dtb__460).Core_dTerm.f_VCaseAlt_vCaseAltName))) (dtb__460).Core_dTerm.f_VCaseAlt_vCaseAltName)) else (((Base_dDiagnostics_dTc.v_tcErr2NoLoc (Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseBranch ((dtb__460).Core_dTerm.f_VCaseAlt_vCaseAltName, (dtb__462).Core_dTerm.f_VCaseAlt_vCaseAltName))) (dtb__460).Core_dTerm.f_VCaseAlt_vCaseAltName) (dtb__462).Core_dTerm.f_VCaseAlt_vCaseAltName)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseCount))
)
  | B_dData_dList.C_List_Nil -> (match mc6 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiag.C_Check_OkC (mc3)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseCount))
)
  | _ -> failwith "DT: impossible branch"
))
# 556 "Vuna/Compiler/Core/Conv.vuna"
and v_convCasePairFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (scrut2 : Core_dTerm.t_Value) (alts2 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) scrut) scrut2)) (fun (sols2 : Core_dTerm.t_Sols) -> (((((((v_convCaseAltsFuel (fuel - 1)) pairs) defs) sols2) depth) alts) alts2)))))
# 565 "Vuna/Compiler/Core/Conv.vuna"
and v_convOneAltFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_VCaseAlt) (b : Core_dTerm.t_VCaseAlt) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (let bs = (a).Core_dTerm.f_VCaseAlt_vCaseAltBinders in (let n = (B_dData_dList.v_length bs) in (let args = (((Core_dEval.v_argValsAt bs) depth) 0) in (((((((v_convBranchFuel (fuel - 1)) pairs) defs) sols) (depth + n)) ((Core_dEval.v_applyClosureBinder (a).Core_dTerm.f_VCaseAlt_vCaseAltClosure) args)) ((Core_dEval.v_applyClosureBinder (b).Core_dTerm.f_VCaseAlt_vCaseAltClosure) args)))))))
# 641 "Vuna/Compiler/Core/Conv.vuna"
and v_convBranchFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((v_fastSame a) b) then (Base_dDiag.C_Check_OkC (sols)) else (if (((v_fastSameSols sols) a) b) then (Base_dDiag.C_Check_OkC (sols)) else (if (((((v_stuckPairSeen pairs) sols) depth) a) b) then (Base_dDiag.C_Check_OkC (sols)) else (let a2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) a) in (let b2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) b) in (match a2 with
  | Core_dTerm.C_Value_VMeta (dtb__466, dtb__467) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__466) dtb__467) b2)
  | Core_dTerm.C_Value_VCase (dtb__468, dtb__469) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__470, dtb__471) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__470) dtb__471) a2)
  | Core_dTerm.C_Value_VCase (dtb__472, dtb__473) -> (((((((((v_convCasePairFuel (fuel - 1)) (((((v_stuckPairCons depth) sols) a) b) pairs)) defs) sols) depth) dtb__468) dtb__469) dtb__472) dtb__473)
  | Core_dTerm.C_Value_VType (dtb__474) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VPi (dtb__475, dtb__476, dtb__477, dtb__478, dtb__479) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VLam (dtb__480, dtb__481, dtb__482) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VNeutral (dtb__483) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VApp (dtb__484, dtb__485) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VCon (dtb__486, dtb__487) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VProj (dtb__488, dtb__489, dtb__490, dtb__491, dtb__492) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VInt (dtb__493) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VStr (dtb__494) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VBool (dtb__495) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VIf (dtb__496, dtb__497, dtb__498) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VFloat (dtb__499) -> (((v_mismatchAt depth) a2) b2)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VType (dtb__500) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__501, dtb__502) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__501) dtb__502) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VPi (dtb__503, dtb__504, dtb__505, dtb__506, dtb__507) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__508, dtb__509) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__508) dtb__509) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VLam (dtb__510, dtb__511, dtb__512) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__513, dtb__514) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__513) dtb__514) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VNeutral (dtb__515) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__516, dtb__517) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__516) dtb__517) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VApp (dtb__518, dtb__519) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__520, dtb__521) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__520) dtb__521) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VCon (dtb__522, dtb__523) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__524, dtb__525) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__524) dtb__525) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VProj (dtb__526, dtb__527, dtb__528, dtb__529, dtb__530) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__531, dtb__532) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__531) dtb__532) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VInt (dtb__533) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__534, dtb__535) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__534) dtb__535) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VStr (dtb__536) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__537, dtb__538) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__537) dtb__538) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VBool (dtb__539) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__540, dtb__541) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__540) dtb__541) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VIf (dtb__542, dtb__543, dtb__544) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__545, dtb__546) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__545) dtb__546) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VFloat (dtb__547) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__548, dtb__549) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__548) dtb__549) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | _ -> failwith "DT: impossible branch"
))))))))
# 957 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaHoLegacyFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match rhs with
  | Core_dTerm.C_Value_VMeta (dtb__550, dtb__551) -> (match ((Core_dTerm.v_solsLookup dtb__550) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__552) -> ((((((v_convFuel (fuel - 1)) defs) sols) depth) ((Core_dEval.v_applySpine (Core_dTerm.C_Value_VMeta (m, sp))) B_dData_dList.C_List_Nil)) ((Core_dEval.v_applySpine dtb__552) dtb__551))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (m = dtb__550) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) sp) dtb__551) (Core_dTerm.C_Value_VMeta (m, sp))) rhs) else ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VMeta (dtb__550, B_dData_dList.C_List_Nil)))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__551) (Core_dTerm.C_Value_VMeta (m, sp))) rhs))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VNeutral (dtb__553) -> (match dtb__553 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__554, dtb__555) -> (((((((((v_solveMetaHeadLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) (Core_dTerm.C_Value_VNeutral (dtb__553))) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__554, B_dData_dList.C_List_Nil))))) dtb__555)
  | Core_dTerm.C_Neutral_NVar (dtb__556, dtb__557, dtb__558) -> (((((((((v_solveMetaHeadLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) (Core_dTerm.C_Value_VNeutral (dtb__553))) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__556, dtb__557, B_dData_dList.C_List_Nil))))) dtb__558)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
)
  | Core_dTerm.C_Value_VType (dtb__559) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VPi (dtb__560, dtb__561, dtb__562, dtb__563, dtb__564) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VLam (dtb__565, dtb__566, dtb__567) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VApp (dtb__568, dtb__569) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VCon (dtb__570, dtb__571) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VCase (dtb__572, dtb__573) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VProj (dtb__574, dtb__575, dtb__576, dtb__577, dtb__578) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VInt (dtb__579) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VStr (dtb__580) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VBool (dtb__581) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VIf (dtb__582, dtb__583, dtb__584) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VFloat (dtb__585) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | _ -> failwith "DT: impossible branch"
)))
# 985 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaHeadLegacyFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (whole : Core_dTerm.t_Value) (headVal : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((B_dData_dList.v_length args) >= (B_dData_dList.v_length sp)) then (let extra = (bi_natSub (B_dData_dList.v_length args) (B_dData_dList.v_length sp)) in (match ((v_splitAtVals extra) args) with
  | { B_dData_dPair.f_Pair_first = dtb__586; B_dData_dPair.f_Pair_second = dtb__587 } -> ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) ((Core_dEval.v_applySpine headVal) dtb__586))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__587) (Core_dTerm.C_Value_VMeta (m, sp))) whole)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m)))))
# 997 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaPattern = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match (v_patternSpineOf sp) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_solveMetaHoLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) rhs)
  | B_dData_dMaybe.C_Maybe_Just (dtb__588) -> (let created = (((v_metaCreatedDepth sols) depth) m) in (let t = ((Core_dEval.v_quote depth) rhs) in (let n = (B_dData_dList.v_length dtb__588) in (let levels = (v_spineLevels dtb__588) in (if (((Core_dTerm.v_hasMeta m) 0) t) then ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveOccurs ((string_of_int m)))) (string_of_int m)) else (if (((((v_termScopedTo created) depth) 0) dtb__588) t) then (Base_dDiag.C_Check_OkC ((((Core_dTerm.v_solsCons m) ((((v_patternSolution dtb__588) created) depth) ((((((v_absPatternBody n) created) depth) 0) levels) t))) sols))) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveMetavar ((string_of_int m)))) (string_of_int m))))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1012 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match ((Core_dTerm.v_solsLookup m) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__589) -> ((((((v_convFuel (fuel - 1)) defs) sols) depth) ((Core_dEval.v_applySpine dtb__589) sp)) rhs)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match sp with
  | B_dData_dList.C_List_Nil -> ((((v_solveMetaEmpty sols) depth) m) rhs)
  | _ -> (match rhs with
  | Core_dTerm.C_Value_VMeta (dtb__590, dtb__591) -> (if (dtb__590 = m) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) sp) dtb__591) (Core_dTerm.C_Value_VMeta (m, sp))) rhs) else (match ((Core_dTerm.v_solsLookup dtb__590) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__592) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) sp) ((Core_dEval.v_applySpine dtb__592) dtb__591))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VMeta (dtb__590, B_dData_dList.C_List_Nil)))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__591) (Core_dTerm.C_Value_VMeta (m, sp))) rhs)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((((v_solveMetaPattern (fuel - 1)) defs) sols) depth) m) sp) rhs)
)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1034 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaNew = (fun (_udefs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (rhs : Core_dTerm.t_Value) -> ((((v_solveMetaEmpty sols) depth) m) rhs))

# 1037 "Vuna/Compiler/Core/Conv.vuna"
let v_conv = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.conv") 1) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Core.Conv") then (((dtp_log_emit 3) "Vuna.Compiler.Core.Conv") (String.concat "" ["conv-in: "; (Core_dTerm.v_showTerm ((Core_dEval.v_quote a3) a4)); " <> "; (Core_dTerm.v_showTerm ((Core_dEval.v_quote a3) a5)); " |v: "; ((Core_dEval.v_showValueAt a3) a4); " <> "; ((Core_dEval.v_showValueAt a3) a5); " @"; (string_of_int a3)])) else 0) in ((((((v_convFuel ((v_convFuelFor a4) a5)) a1) a2) a3) a4) a5))))

# 1047 "Vuna/Compiler/Core/Conv.vuna"
let v_convBoth = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) -> ((((((v_convBothFuel ((v_convFuelFor a4) a5)) a1) a2) a3) a4) a5))

# 1050 "Vuna/Compiler/Core/Conv.vuna"
let v_convCaseAlts = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (a5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((((((v_convCaseAltsFuel v_convFuelBase) B_dData_dList.C_List_Nil) a1) a2) a3) a4) a5))

# 1053 "Vuna/Compiler/Core/Conv.vuna"
let v_convOneAlt = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_VCaseAlt) (a5 : Core_dTerm.t_VCaseAlt) -> (((((((v_convOneAltFuel v_convFuelBase) B_dData_dList.C_List_Nil) a1) a2) a3) a4) a5))

# 1056 "Vuna/Compiler/Core/Conv.vuna"
let v_convValueLists = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value B_dData_dList.t_List) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) -> ((((((v_convValueListsFuel v_convFuelBase) a1) a2) a3) a4) a5))

# 1059 "Vuna/Compiler/Core/Conv.vuna"
let v_convNeutral = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Neutral) (a5 : Core_dTerm.t_Neutral) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) -> ((((((((v_convNeutralFuel v_convFuelBase) a1) a2) a3) a4) a5) a6) a7))

# 1062 "Vuna/Compiler/Core/Conv.vuna"
let v_convSpines = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value B_dData_dList.t_List) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) -> ((((((((v_convSpinesFuel v_convFuelBase) a1) a2) a3) a4) a5) a6) a7))

# 1065 "Vuna/Compiler/Core/Conv.vuna"
let v_etaLeft = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : string) (a6 : Core_dTerm.t_Closure) -> (((((((v_etaLeftFuel v_convFuelBase) a1) a2) a3) a4) a5) a6))

# 1068 "Vuna/Compiler/Core/Conv.vuna"
let v_etaRight = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : string) (a5 : Core_dTerm.t_Closure) (a6 : Core_dTerm.t_Value) -> (((((((v_etaRightFuel v_convFuelBase) a1) a2) a3) a4) a5) a6))

# 1071 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMeta = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : int) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) (a6 : Core_dTerm.t_Value) -> (let _u = (((Base_dObs.v_obsCountAt 2) "vuna.counter.meta.solve") 1) in (((((((v_solveMetaFuel v_convFuelBase) a1) a2) a3) a4) a5) a6)))

# 589 "Vuna/Compiler/Core/Conv.vuna"
let v_pairDepth = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__593; f_StuckPair_pairSols = dtb__594; f_StuckPair_pairLeft = dtb__595; f_StuckPair_pairRight = dtb__596 } -> dtb__593
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vuna/Compiler/Core/Conv.vuna"
let v_pairSols = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__597; f_StuckPair_pairSols = dtb__598; f_StuckPair_pairLeft = dtb__599; f_StuckPair_pairRight = dtb__600 } -> dtb__598
  | _ -> failwith "DT: impossible branch"
))

# 591 "Vuna/Compiler/Core/Conv.vuna"
let v_pairLeft = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__601; f_StuckPair_pairSols = dtb__602; f_StuckPair_pairLeft = dtb__603; f_StuckPair_pairRight = dtb__604 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Compiler/Core/Conv.vuna"
let v_pairRight = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__605; f_StuckPair_pairSols = dtb__606; f_StuckPair_pairLeft = dtb__607; f_StuckPair_pairRight = dtb__608 } -> dtb__608
  | _ -> failwith "DT: impossible branch"
))
