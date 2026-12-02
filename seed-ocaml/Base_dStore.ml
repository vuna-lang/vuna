open Vuna_runtime
type t_Frame = { f_Frame_fTag : string; f_Frame_fCodec : string; f_Frame_fPayload : string }

# 47 "Vuna/Compiler/Base/Store.vuna"
let v_storeMagic = "vuna-cache-frame 2"

# 56 "Vuna/Compiler/Base/Store.vuna"
let v_fTagOf = (fun (mc0 : t_Frame) -> (match mc0 with
  | { f_Frame_fTag = dtb__0; f_Frame_fCodec = dtb__1; f_Frame_fPayload = dtb__2 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Base/Store.vuna"
let v_fCodecOf = (fun (mc0 : t_Frame) -> (match mc0 with
  | { f_Frame_fTag = dtb__3; f_Frame_fCodec = dtb__4; f_Frame_fPayload = dtb__5 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Base/Store.vuna"
let v_fPayloadOf = (fun (mc0 : t_Frame) -> (match mc0 with
  | { f_Frame_fTag = dtb__6; f_Frame_fCodec = dtb__7; f_Frame_fPayload = dtb__8 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Base/Store.vuna"
let v_frameHeader = (fun (tag : string) (codec : string) (len : int) (digest : string) -> (String.concat "" [v_storeMagic; "|"; tag; "|"; codec; "|"; (string_of_int len); "|"; digest; "\n"]))

# 70 "Vuna/Compiler/Base/Store.vuna"
let v_storeEncode = (fun (tag : string) (codec : string) (payload : string) -> (((((v_frameHeader tag) codec) (String.length payload)) (Base_dHash.v_contentAddress payload)) ^ payload))

# 78 "Vuna/Compiler/Base/Store.vuna"
let v_storeEncodeAs = (fun (tag : string) (codec : string) (digest : string) (payload : string) -> (((((v_frameHeader tag) codec) (String.length payload)) digest) ^ payload))

# 82 "Vuna/Compiler/Base/Store.vuna"
let v_storeObjectTag = (fun (kind : string) -> ("vuna-object 1/" ^ kind))

# 86 "Vuna/Compiler/Base/Store.vuna"
let v_headerFields = (fun (line : string) -> (let nd_uscrut1 = ((B_dData_dString.v_split "|") line) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (match dtb__10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__14 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (match dtb__16 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__18 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__9; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__11; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__13; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__15; B_dData_dPair.f_Pair_second = dtb__17 } } } }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 92 "Vuna/Compiler/Base/Store.vuna"
let rec v_breakFirstNewline = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = 10) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)); B_dData_dPair.f_Pair_second = (B_dData_dList.dtp_pack dtb__20) })) else ((v_breakFirstNewline dtb__20) (B_dData_dList.C_List__x58__x58_ (dtb__19, mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Base/Store.vuna"
let v_frameSplit = (fun (raw : string) -> (let n = (String.length raw) in (let headLen = (if (n < 512) then n else 512) in (match ((v_breakFirstNewline (B_dData_dList.dtp_unpack (((dtp_substring 0) headLen) raw))) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (let header = (B_dData_dPair.v_firstOf dtb__21) in (let start = ((String.length header) + 1) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = header; B_dData_dPair.f_Pair_second = (((dtp_substring start) (n - start)) raw) }))))
  | _ -> failwith "DT: impossible branch"
))))

# 114 "Vuna/Compiler/Base/Store.vuna"
let v_headerOk = (fun (tag : string) (codec : string) (header : string) (payload : string) -> (match (v_headerFields header) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (let magic = (B_dData_dPair.v_firstOf dtb__22) in (let rest1 = (B_dData_dPair.v_secondOf dtb__22) in (let gotTag = (B_dData_dPair.v_firstOf rest1) in (let rest2 = (B_dData_dPair.v_secondOf rest1) in (let gotCodec = (B_dData_dPair.v_firstOf rest2) in (let rest3 = (B_dData_dPair.v_secondOf rest2) in (let gotLen = (B_dData_dPair.v_firstOf rest3) in (if (if (if (magic = v_storeMagic) then (gotTag = tag) else false) then (gotCodec = codec) else false) then (gotLen = (string_of_int (String.length payload))) else false))))))))
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Base/Store.vuna"
let v_headerDigestOf = (fun (header : string) -> (match (v_headerFields header) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__23))))))
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecode = (fun (tag : string) (codec : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (let payload = (B_dData_dPair.v_secondOf dtb__24) in (if (if ((((v_headerOk tag) codec) (B_dData_dPair.v_firstOf dtb__24)) payload) then (((B_dTrait_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) (v_headerDigestOf (B_dData_dPair.v_firstOf dtb__24))) (B_dData_dMaybe.C_Maybe_Just ((Base_dHash.v_contentAddress payload)))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecodeAs = (fun (tag : string) (codec : string) (digest : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (let payload = (B_dData_dPair.v_secondOf dtb__25) in (if (if ((((v_headerOk tag) codec) (B_dData_dPair.v_firstOf dtb__25)) payload) then (((B_dTrait_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) (v_headerDigestOf (B_dData_dPair.v_firstOf dtb__25))) (B_dData_dMaybe.C_Maybe_Just (digest))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff = (fun (dtb_u_u72 : string) (dtb_u_u75 : string) (dtb_u_u76 : string) (dtb_u_u77 : string) -> (Obj.repr ((fun (dtb_u_u82 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u85 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u72) dtb_u_u77) dtb_u_u82) in (if dtb_u_u85 then (let dtb_u_u93 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u72) dtb_u_u77) dtb_u_u82) in (let dtb_u_u95 = (((v_storeDecode dtb_u_u75) dtb_u_u76) dtb_u_u93) in dtb_u_u95)) else (let dtb_u_u98 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u98)))))))

# 169 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) _u_ueffTok -> (let dtb_u_u85 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u85 then (let dtb_u_u93 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u95 = (((v_storeDecode tag) codec) dtb_u_u93) in dtb_u_u95)) else (let dtb_u_u98 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u98))))

# 181 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff = (fun (dtb_u_u100 : string) (dtb_u_u103 : string) (dtb_u_u104 : string) (dtb_u_u105 : string) (dtb_u_u106 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u111 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u114 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u100) dtb_u_u106) dtb_u_u111) in (if dtb_u_u114 then (let dtb_u_u122 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u100) dtb_u_u106) dtb_u_u111) in (let dtb_u_u124 = ((((v_storeDecodeAs dtb_u_u103) dtb_u_u104) dtb_u_u105) dtb_u_u122) in dtb_u_u124)) else (let dtb_u_u127 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u127))))))))

# 181 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u111 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u114 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) dtb_u_u111) in (if dtb_u_u114 then (let dtb_u_u122 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) dtb_u_u111) in (let dtb_u_u124 = ((((v_storeDecodeAs tag) codec) digest) dtb_u_u122) in dtb_u_u124)) else (let dtb_u_u127 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u127)))))))) _u_ueffTok))

# 195 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload)))

# 195 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload))) _u_ueffTok))

# 199 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload)))

# 199 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload))) _u_ueffTok))

# 204 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff = (fun (dtb_u_u144 : string) (dtb_u_u147 : string) (dtb_u_u148 : string) (dtb_u_u149 : string) (dtb_u_u150 : string) -> (let dtb_u_u151 = (((v_storeEncode dtb_u_u147) dtb_u_u148) dtb_u_u150) in (Obj.repr ((fun (dtb_u_u156 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u159 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u144) dtb_u_u149) dtb_u_u156) in (if dtb_u_u159 then (let dtb_u_u167 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u144) dtb_u_u149) dtb_u_u156) in (if (dtb_u_u167 = dtb_u_u151) then (let dtb_u_u169 = 0 in dtb_u_u169) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u144) dtb_u_u149) dtb_u_u151)) dtb_u_u156))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u144) dtb_u_u149) dtb_u_u151)) dtb_u_u156))))))))

# 204 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u151 = (((v_storeEncode tag) codec) payload) in (let dtb_u_u159 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u159 then (let dtb_u_u167 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u167 = dtb_u_u151) then (let dtb_u_u169 = 0 in dtb_u_u169) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u151)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u151)) _u_ueffTok)))))

# 218 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff = (fun (dtb_u_u171 : string) (dtb_u_u174 : string) (dtb_u_u175 : string) (dtb_u_u176 : string) (dtb_u_u177 : string) (dtb_u_u178 : string) -> (let dtb_u_u179 = ((((v_storeEncodeAs dtb_u_u174) dtb_u_u175) dtb_u_u176) dtb_u_u178) in (Obj.repr ((fun (dtb_u_u184 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u187 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u171) dtb_u_u177) dtb_u_u184) in (if dtb_u_u187 then (let dtb_u_u195 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u171) dtb_u_u177) dtb_u_u184) in (if (dtb_u_u195 = dtb_u_u179) then (let dtb_u_u197 = 0 in dtb_u_u197) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u171) dtb_u_u177) dtb_u_u179)) dtb_u_u184))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u171) dtb_u_u177) dtb_u_u179)) dtb_u_u184))))))))

# 218 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u179 = ((((v_storeEncodeAs tag) codec) digest) payload) in (let dtb_u_u187 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u187 then (let dtb_u_u195 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u195 = dtb_u_u179) then (let dtb_u_u197 = 0 in dtb_u_u197) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u179)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u179)) _u_ueffTok)))))

# 231 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) path))

# 231 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) path)) _u_ueffTok))

# 234 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsRemoveFile nFs) path))

# 234 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveFile nFs) path)) _u_ueffTok))

# 278 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeDropPastSlash = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (dtb__42 = 47) then dtb__43 else (v_storeDropPastSlash dtb__43))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentOf = (fun (path : string) -> (let rev = (B_dData_dList.dtp_unpack path) in (let after = (v_storeDropPastSlash (B_dData_dList.v_reverse rev)) in (if ((B_dData_dList.v_length after) = (B_dData_dList.v_length (B_dData_dList.v_reverse rev))) then "." else (let p = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse after)) in (if (p = "") then (if ((B_dData_dString.v_startsWith "/") path) then "/" else ".") else (if (if ((B_dData_dString.v_startsWith "/") path) then (B_dData_dBool.v_not ((B_dData_dString.v_startsWith "/") p)) else false) then ("/" ^ p) else p)))))))

# 246 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeEnsureDirFuel = (fun (dtb_u_u214 : string) (dtb_u_u215 : string) (dtb_u_u219 : int) (dtb_u_u220 : string) -> (if (dtb_u_u219 <= 0) then (let dtb_u_u222 = 0 in (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u222)))) else (if (if (if (dtb_u_u220 = "") then true else (dtb_u_u220 = ".")) then true else (dtb_u_u220 = "/")) then (let dtb_u_u225 = 0 in (Obj.repr ((fun (dtb_u_u226 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u225)))) else (Obj.repr ((fun (dtb_u_u231 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u234 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u214) dtb_u_u220) dtb_u_u231) in (if dtb_u_u234 then (let dtb_u_u236 = 0 in dtb_u_u236) else (let dtb_u_u245 = (((((v_storeEnsureDirFuel_u_udirect dtb_u_u214) dtb_u_u215) (dtb_u_u219 - 1)) (v_storeParentOf dtb_u_u220)) dtb_u_u231) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u214) dtb_u_u220)) dtb_u_u231))))))))))
# 246 "Vuna/Compiler/Base/Store.vuna"
and v_storeEnsureDirFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u222 = 0 in dtb_u_u222) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u225 = 0 in dtb_u_u225) else (let dtb_u_u234 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u234 then (let dtb_u_u236 = 0 in dtb_u_u236) else (let dtb_u_u245 = (((((v_storeEnsureDirFuel_u_udirect nFs) nProcess) (fuel - 1)) (v_storeParentOf path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 238 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_storeEnsureDirFuel nFs) nProcess) 256) path))

# 238 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_storeEnsureDirFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 275 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentPathOf = v_storeParentOf

# 51 "Vuna/Compiler/Base/Store.vuna"
let v_fTag = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__48; f_Frame_fCodec = dtb__49; f_Frame_fPayload = dtb__50 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Base/Store.vuna"
let v_fCodec = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__51; f_Frame_fCodec = dtb__52; f_Frame_fPayload = dtb__53 } -> dtb__52
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Base/Store.vuna"
let v_fPayload = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__54; f_Frame_fCodec = dtb__55; f_Frame_fPayload = dtb__56 } -> dtb__56
  | _ -> failwith "DT: impossible branch"
))
