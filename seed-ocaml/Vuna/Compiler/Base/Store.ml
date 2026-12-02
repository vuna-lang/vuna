open Vuna_runtime
type t_Frame = { f_Frame_fTag : string; f_Frame_fCodec : string; f_Frame_fPayload : string }
and t_Header = { f_Header_hTag : string; f_Header_hCodec : string; f_Header_hLen : int; f_Header_hDigest : string }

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

# 149 "Vuna/Compiler/Base/Store.vuna"
let v_storeHeaderOfRaw = (fun (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (match (v_headerFields (B_dData_dPair.v_firstOf dtb__24)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (let magic = (B_dData_dPair.v_firstOf dtb__25) in (let rest1 = (B_dData_dPair.v_secondOf dtb__25) in (let tag = (B_dData_dPair.v_firstOf rest1) in (let rest2 = (B_dData_dPair.v_secondOf rest1) in (let codec = (B_dData_dPair.v_firstOf rest2) in (let rest3 = (B_dData_dPair.v_secondOf rest2) in (let lenText = (B_dData_dPair.v_firstOf rest3) in (let digest = (B_dData_dPair.v_secondOf rest3) in (if (magic = v_storeMagic) then (match (B_dData_dString.v_parseInt lenText) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Header_hTag = tag; f_Header_hCodec = codec; f_Header_hLen = dtb__26; f_Header_hDigest = digest }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadHeaderEff = (fun (dtb_u_u73 : string) (dtb_u_u76 : string) -> (Obj.repr ((fun (dtb_u_u81 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u84 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u73) dtb_u_u76) dtb_u_u81) in (if dtb_u_u84 then (let dtb_u_u92 = (((((B_dEffect_dFs.v_fsReadFileRange_u_udirect dtb_u_u73) dtb_u_u76) 0) 512) dtb_u_u81) in (let dtb_u_u94 = (v_storeHeaderOfRaw dtb_u_u92) in dtb_u_u94)) else (let dtb_u_u97 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u97)))))))

# 174 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadHeaderEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u84 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u84 then (let dtb_u_u92 = (((((B_dEffect_dFs.v_fsReadFileRange_u_udirect nFs) path) 0) 512) _u_ueffTok) in (let dtb_u_u94 = (v_storeHeaderOfRaw dtb_u_u92) in dtb_u_u94)) else (let dtb_u_u97 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u97))))

# 186 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecode = (fun (tag : string) (codec : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (let payload = (B_dData_dPair.v_secondOf dtb__31) in (if (if ((((v_headerOk tag) codec) (B_dData_dPair.v_firstOf dtb__31)) payload) then (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (v_headerDigestOf (B_dData_dPair.v_firstOf dtb__31))) (B_dData_dMaybe.C_Maybe_Just ((Base_dHash.v_contentAddress payload)))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecodeAs = (fun (tag : string) (codec : string) (digest : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (let payload = (B_dData_dPair.v_secondOf dtb__32) in (if (if ((((v_headerOk tag) codec) (B_dData_dPair.v_firstOf dtb__32)) payload) then (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (v_headerDigestOf (B_dData_dPair.v_firstOf dtb__32))) (B_dData_dMaybe.C_Maybe_Just (digest))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff = (fun (dtb_u_u110 : string) (dtb_u_u113 : string) (dtb_u_u114 : string) (dtb_u_u115 : string) -> (Obj.repr ((fun (dtb_u_u120 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u110) dtb_u_u115) dtb_u_u120) in (if dtb_u_u123 then (let dtb_u_u131 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u110) dtb_u_u115) dtb_u_u120) in (let dtb_u_u133 = (((v_storeDecode dtb_u_u113) dtb_u_u114) dtb_u_u131) in dtb_u_u133)) else (let dtb_u_u136 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u136)))))))

# 216 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) _u_ueffTok -> (let dtb_u_u123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u123 then (let dtb_u_u131 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u133 = (((v_storeDecode tag) codec) dtb_u_u131) in dtb_u_u133)) else (let dtb_u_u136 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u136))))

# 228 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff = (fun (dtb_u_u138 : string) (dtb_u_u141 : string) (dtb_u_u142 : string) (dtb_u_u143 : string) (dtb_u_u144 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u149 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u152 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u138) dtb_u_u144) dtb_u_u149) in (if dtb_u_u152 then (let dtb_u_u160 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u138) dtb_u_u144) dtb_u_u149) in (let dtb_u_u162 = ((((v_storeDecodeAs dtb_u_u141) dtb_u_u142) dtb_u_u143) dtb_u_u160) in dtb_u_u162)) else (let dtb_u_u165 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u165))))))))

# 228 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u149 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u152 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) dtb_u_u149) in (if dtb_u_u152 then (let dtb_u_u160 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) dtb_u_u149) in (let dtb_u_u162 = ((((v_storeDecodeAs tag) codec) digest) dtb_u_u160) in dtb_u_u162)) else (let dtb_u_u165 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u165)))))))) _u_ueffTok))

# 242 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload)))

# 242 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload))) _u_ueffTok))

# 246 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload)))

# 246 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload))) _u_ueffTok))

# 251 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff = (fun (dtb_u_u182 : string) (dtb_u_u185 : string) (dtb_u_u186 : string) (dtb_u_u187 : string) (dtb_u_u188 : string) -> (let dtb_u_u189 = (((v_storeEncode dtb_u_u185) dtb_u_u186) dtb_u_u188) in (Obj.repr ((fun (dtb_u_u194 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u182) dtb_u_u187) dtb_u_u194) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u182) dtb_u_u187) dtb_u_u194) in (if (dtb_u_u205 = dtb_u_u189) then (let dtb_u_u207 = 0 in dtb_u_u207) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u182) dtb_u_u187) dtb_u_u189)) dtb_u_u194))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u182) dtb_u_u187) dtb_u_u189)) dtb_u_u194))))))))

# 251 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u189 = (((v_storeEncode tag) codec) payload) in (let dtb_u_u197 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u197 then (let dtb_u_u205 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u205 = dtb_u_u189) then (let dtb_u_u207 = 0 in dtb_u_u207) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u189)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u189)) _u_ueffTok)))))

# 265 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff = (fun (dtb_u_u209 : string) (dtb_u_u212 : string) (dtb_u_u213 : string) (dtb_u_u214 : string) (dtb_u_u215 : string) (dtb_u_u216 : string) -> (let dtb_u_u217 = ((((v_storeEncodeAs dtb_u_u212) dtb_u_u213) dtb_u_u214) dtb_u_u216) in (Obj.repr ((fun (dtb_u_u222 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u225 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u209) dtb_u_u215) dtb_u_u222) in (if dtb_u_u225 then (let dtb_u_u233 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u209) dtb_u_u215) dtb_u_u222) in (if (dtb_u_u233 = dtb_u_u217) then (let dtb_u_u235 = 0 in dtb_u_u235) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u209) dtb_u_u215) dtb_u_u217)) dtb_u_u222))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u209) dtb_u_u215) dtb_u_u217)) dtb_u_u222))))))))

# 265 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u217 = ((((v_storeEncodeAs tag) codec) digest) payload) in (let dtb_u_u225 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u225 then (let dtb_u_u233 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u233 = dtb_u_u217) then (let dtb_u_u235 = 0 in dtb_u_u235) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u217)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u217)) _u_ueffTok)))))

# 278 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) path))

# 278 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) path)) _u_ueffTok))

# 281 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsRemoveFile nFs) path))

# 281 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveFile nFs) path)) _u_ueffTok))

# 325 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeDropPastSlash = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (dtb__49 = 47) then dtb__50 else (v_storeDropPastSlash dtb__50))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentOf = (fun (path : string) -> (let rev = (B_dData_dList.dtp_unpack path) in (let after = (v_storeDropPastSlash (B_dData_dList.v_reverse rev)) in (if ((B_dData_dList.v_length after) = (B_dData_dList.v_length (B_dData_dList.v_reverse rev))) then "." else (let p = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse after)) in (if (p = "") then (if ((B_dData_dString.v_startsWith "/") path) then "/" else ".") else (if (if ((B_dData_dString.v_startsWith "/") path) then (B_dData_dBool.v_not ((B_dData_dString.v_startsWith "/") p)) else false) then ("/" ^ p) else p)))))))

# 293 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeEnsureDirFuel = (fun (dtb_u_u252 : string) (dtb_u_u253 : string) (dtb_u_u257 : int) (dtb_u_u258 : string) -> (if (dtb_u_u257 <= 0) then (let dtb_u_u260 = 0 in (Obj.repr ((fun (dtb_u_u261 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u260)))) else (if (if (if (dtb_u_u258 = "") then true else (dtb_u_u258 = ".")) then true else (dtb_u_u258 = "/")) then (let dtb_u_u263 = 0 in (Obj.repr ((fun (dtb_u_u264 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u263)))) else (Obj.repr ((fun (dtb_u_u269 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u272 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u252) dtb_u_u258) dtb_u_u269) in (if dtb_u_u272 then (let dtb_u_u274 = 0 in dtb_u_u274) else (let dtb_u_u283 = (((((v_storeEnsureDirFuel_u_udirect dtb_u_u252) dtb_u_u253) (dtb_u_u257 - 1)) (v_storeParentOf dtb_u_u258)) dtb_u_u269) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u252) dtb_u_u258)) dtb_u_u269))))))))))
# 293 "Vuna/Compiler/Base/Store.vuna"
and v_storeEnsureDirFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u260 = 0 in dtb_u_u260) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u263 = 0 in dtb_u_u263) else (let dtb_u_u272 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u272 then (let dtb_u_u274 = 0 in dtb_u_u274) else (let dtb_u_u283 = (((((v_storeEnsureDirFuel_u_udirect nFs) nProcess) (fuel - 1)) (v_storeParentOf path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 285 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_storeEnsureDirFuel nFs) nProcess) 256) path))

# 285 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_storeEnsureDirFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 322 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentPathOf = v_storeParentOf

# 51 "Vuna/Compiler/Base/Store.vuna"
let v_fTag = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__55; f_Frame_fCodec = dtb__56; f_Frame_fPayload = dtb__57 } -> dtb__55
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Base/Store.vuna"
let v_fCodec = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__58; f_Frame_fCodec = dtb__59; f_Frame_fPayload = dtb__60 } -> dtb__59
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Base/Store.vuna"
let v_fPayload = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__61; f_Frame_fCodec = dtb__62; f_Frame_fPayload = dtb__63 } -> dtb__63
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Base/Store.vuna"
let v_hTag = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__64; f_Header_hCodec = dtb__65; f_Header_hLen = dtb__66; f_Header_hDigest = dtb__67 } -> dtb__64
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Base/Store.vuna"
let v_hCodec = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__68; f_Header_hCodec = dtb__69; f_Header_hLen = dtb__70; f_Header_hDigest = dtb__71 } -> dtb__69
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vuna/Compiler/Base/Store.vuna"
let v_hLen = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__72; f_Header_hCodec = dtb__73; f_Header_hLen = dtb__74; f_Header_hDigest = dtb__75 } -> dtb__74
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Base/Store.vuna"
let v_hDigest = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__76; f_Header_hCodec = dtb__77; f_Header_hLen = dtb__78; f_Header_hDigest = dtb__79 } -> dtb__79
  | _ -> failwith "DT: impossible branch"
))
