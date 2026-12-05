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
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple5_t5_u0 = dtb__9; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__11; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__13; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__15; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__17 }))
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
let rec v_breakFirstNewline = (fun (fuel : int) (i : int) (limit : int) (raw : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (i >= limit) then B_dData_dMaybe.C_Maybe_Nothing else (if ((let b = raw in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 10) then (B_dData_dMaybe.C_Maybe_Just (i)) else ((((v_breakFirstNewline (fuel - 1)) (i + 1)) limit) raw)))))

# 103 "Vuna/Compiler/Base/Store.vuna"
let v_frameSplit = (fun (raw : string) -> (let n = (String.length raw) in (let headLen = (if (n < 512) then n else 512) in (match ((((v_breakFirstNewline (headLen + 1)) 0) headLen) raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((dtp_substring 0) dtb__19) raw); B_dData_dTuple.f_Tuple2_t2_u1 = (((dtp_substring (dtb__19 + 1)) ((n - dtb__19) - 1)) raw) }))
  | _ -> failwith "DT: impossible branch"
))))

# 113 "Vuna/Compiler/Base/Store.vuna"
let v_headerOk = (fun (tag : string) (codec : string) (header : string) (payload : string) -> (let nd_uscrut4 = (v_headerFields header) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (match dtb__20 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__21; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__22; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__23; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__24; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__25 } -> (if (if (if (dtb__21 = v_storeMagic) then (dtb__22 = tag) else false) then (dtb__23 = codec) else false) then (dtb__24 = (string_of_int (String.length payload))) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))

# 123 "Vuna/Compiler/Base/Store.vuna"
let v_headerDigestOf = (fun (header : string) -> (let nd_uscrut1 = (v_headerFields header) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (match dtb__26 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__27; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__28; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__29; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__30; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__31 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__31))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 140 "Vuna/Compiler/Base/Store.vuna"
let v_storeHeaderOfRaw = (fun (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (let nd_uscrut3 = (v_headerFields (B_dData_dTuple_dOps.v_firstOf dtb__32)) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__34; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__35; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__36; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__37; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__38 } -> (if (dtb__34 = v_storeMagic) then (match (B_dData_dString.v_parseInt dtb__37) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Header_hTag = dtb__35; f_Header_hCodec = dtb__36; f_Header_hLen = dtb__39; f_Header_hDigest = dtb__38 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadHeaderEff = (fun (dtb_u_u74 : string) (dtb_u_u77 : string) -> (Obj.repr ((fun (dtb_u_u82 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u85 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u74) dtb_u_u77) dtb_u_u82) in (if dtb_u_u85 then (let dtb_u_u93 = (((((B_dEffect_dFs.v_fsReadFileRange_u_udirect dtb_u_u74) dtb_u_u77) 0) 512) dtb_u_u82) in (let dtb_u_u95 = (v_storeHeaderOfRaw dtb_u_u93) in dtb_u_u95)) else (let dtb_u_u98 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u98)))))))

# 156 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadHeaderEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u85 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u85 then (let dtb_u_u93 = (((((B_dEffect_dFs.v_fsReadFileRange_u_udirect nFs) path) 0) 512) _u_ueffTok) in (let dtb_u_u95 = (v_storeHeaderOfRaw dtb_u_u93) in dtb_u_u95)) else (let dtb_u_u98 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u98))))

# 168 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecode = (fun (tag : string) (codec : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (let payload = (B_dData_dTuple_dOps.v_secondOf dtb__44) in (if (if ((((v_headerOk tag) codec) (B_dData_dTuple_dOps.v_firstOf dtb__44)) payload) then (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (v_headerDigestOf (B_dData_dTuple_dOps.v_firstOf dtb__44))) (B_dData_dMaybe.C_Maybe_Just ((Base_dHash.v_contentAddress payload)))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecodeAs = (fun (tag : string) (codec : string) (digest : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (let payload = (B_dData_dTuple_dOps.v_secondOf dtb__45) in (if (if ((((v_headerOk tag) codec) (B_dData_dTuple_dOps.v_firstOf dtb__45)) payload) then (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (v_headerDigestOf (B_dData_dTuple_dOps.v_firstOf dtb__45))) (B_dData_dMaybe.C_Maybe_Just (digest))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff = (fun (dtb_u_u111 : string) (dtb_u_u114 : string) (dtb_u_u115 : string) (dtb_u_u116 : string) -> (Obj.repr ((fun (dtb_u_u121 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u124 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u111) dtb_u_u116) dtb_u_u121) in (if dtb_u_u124 then (let dtb_u_u132 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u111) dtb_u_u116) dtb_u_u121) in (let dtb_u_u134 = (((v_storeDecode dtb_u_u114) dtb_u_u115) dtb_u_u132) in dtb_u_u134)) else (let dtb_u_u137 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u137)))))))

# 198 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) _u_ueffTok -> (let dtb_u_u124 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u124 then (let dtb_u_u132 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u134 = (((v_storeDecode tag) codec) dtb_u_u132) in dtb_u_u134)) else (let dtb_u_u137 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u137))))

# 210 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff = (fun (dtb_u_u139 : string) (dtb_u_u142 : string) (dtb_u_u143 : string) (dtb_u_u144 : string) (dtb_u_u145 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u150 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u153 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u139) dtb_u_u145) dtb_u_u150) in (if dtb_u_u153 then (let dtb_u_u161 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u139) dtb_u_u145) dtb_u_u150) in (let dtb_u_u163 = ((((v_storeDecodeAs dtb_u_u142) dtb_u_u143) dtb_u_u144) dtb_u_u161) in dtb_u_u163)) else (let dtb_u_u166 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u166))))))))

# 210 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u150 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u153 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) dtb_u_u150) in (if dtb_u_u153 then (let dtb_u_u161 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) dtb_u_u150) in (let dtb_u_u163 = ((((v_storeDecodeAs tag) codec) digest) dtb_u_u161) in dtb_u_u163)) else (let dtb_u_u166 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u166)))))))) _u_ueffTok))

# 224 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload)))

# 224 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload))) _u_ueffTok))

# 228 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload)))

# 228 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload))) _u_ueffTok))

# 233 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff = (fun (dtb_u_u183 : string) (dtb_u_u186 : string) (dtb_u_u187 : string) (dtb_u_u188 : string) (dtb_u_u189 : string) -> (let dtb_u_u190 = (((v_storeEncode dtb_u_u186) dtb_u_u187) dtb_u_u189) in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u198 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u183) dtb_u_u188) dtb_u_u195) in (if dtb_u_u198 then (let dtb_u_u206 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u183) dtb_u_u188) dtb_u_u195) in (if (dtb_u_u206 = dtb_u_u190) then (let dtb_u_u208 = 0 in dtb_u_u208) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u183) dtb_u_u188) dtb_u_u190)) dtb_u_u195))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u183) dtb_u_u188) dtb_u_u190)) dtb_u_u195))))))))

# 233 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u190 = (((v_storeEncode tag) codec) payload) in (let dtb_u_u198 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u198 then (let dtb_u_u206 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u206 = dtb_u_u190) then (let dtb_u_u208 = 0 in dtb_u_u208) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u190)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u190)) _u_ueffTok)))))

# 247 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff = (fun (dtb_u_u210 : string) (dtb_u_u213 : string) (dtb_u_u214 : string) (dtb_u_u215 : string) (dtb_u_u216 : string) (dtb_u_u217 : string) -> (let dtb_u_u218 = ((((v_storeEncodeAs dtb_u_u213) dtb_u_u214) dtb_u_u215) dtb_u_u217) in (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u226 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u210) dtb_u_u216) dtb_u_u223) in (if dtb_u_u226 then (let dtb_u_u234 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u210) dtb_u_u216) dtb_u_u223) in (if (dtb_u_u234 = dtb_u_u218) then (let dtb_u_u236 = 0 in dtb_u_u236) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u210) dtb_u_u216) dtb_u_u218)) dtb_u_u223))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u210) dtb_u_u216) dtb_u_u218)) dtb_u_u223))))))))

# 247 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u218 = ((((v_storeEncodeAs tag) codec) digest) payload) in (let dtb_u_u226 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u226 then (let dtb_u_u234 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u234 = dtb_u_u218) then (let dtb_u_u236 = 0 in dtb_u_u236) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u218)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u218)) _u_ueffTok)))))

# 260 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) path))

# 260 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) path)) _u_ueffTok))

# 263 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsRemoveFile nFs) path))

# 263 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveFile nFs) path)) _u_ueffTok))

# 307 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeDropPastSlash = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (if (dtb__62 = 47) then dtb__63 else (v_storeDropPastSlash dtb__63))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentOf = (fun (path : string) -> (let rev = (B_dData_dList.dtp_unpack path) in (let after = (v_storeDropPastSlash (B_dData_dList.v_reverse rev)) in (if ((B_dData_dList.v_length after) = (B_dData_dList.v_length (B_dData_dList.v_reverse rev))) then "." else (let p = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse after)) in (if (p = "") then (if ((B_dData_dString.v_startsWith "/") path) then "/" else ".") else (if (if ((B_dData_dString.v_startsWith "/") path) then (B_dData_dBool.v_not ((B_dData_dString.v_startsWith "/") p)) else false) then ("/" ^ p) else p)))))))

# 275 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeEnsureDirFuel = (fun (dtb_u_u253 : string) (dtb_u_u254 : string) (dtb_u_u258 : int) (dtb_u_u259 : string) -> (if (dtb_u_u258 <= 0) then (let dtb_u_u261 = 0 in (Obj.repr ((fun (dtb_u_u262 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u261)))) else (if (if (if (dtb_u_u259 = "") then true else (dtb_u_u259 = ".")) then true else (dtb_u_u259 = "/")) then (let dtb_u_u264 = 0 in (Obj.repr ((fun (dtb_u_u265 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u264)))) else (Obj.repr ((fun (dtb_u_u270 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u273 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u253) dtb_u_u259) dtb_u_u270) in (if dtb_u_u273 then (let dtb_u_u275 = 0 in dtb_u_u275) else (let dtb_u_u284 = (((((v_storeEnsureDirFuel_u_udirect dtb_u_u253) dtb_u_u254) (dtb_u_u258 - 1)) (v_storeParentOf dtb_u_u259)) dtb_u_u270) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u253) dtb_u_u259)) dtb_u_u270))))))))))
# 275 "Vuna/Compiler/Base/Store.vuna"
and v_storeEnsureDirFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u261 = 0 in dtb_u_u261) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u264 = 0 in dtb_u_u264) else (let dtb_u_u273 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u273 then (let dtb_u_u275 = 0 in dtb_u_u275) else (let dtb_u_u284 = (((((v_storeEnsureDirFuel_u_udirect nFs) nProcess) (fuel - 1)) (v_storeParentOf path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 267 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_storeEnsureDirFuel nFs) nProcess) 256) path))

# 267 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_storeEnsureDirFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 304 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentPathOf = v_storeParentOf

# 51 "Vuna/Compiler/Base/Store.vuna"
let v_fTag = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__68; f_Frame_fCodec = dtb__69; f_Frame_fPayload = dtb__70 } -> dtb__68
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Base/Store.vuna"
let v_fCodec = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__71; f_Frame_fCodec = dtb__72; f_Frame_fPayload = dtb__73 } -> dtb__72
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Base/Store.vuna"
let v_fPayload = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__74; f_Frame_fCodec = dtb__75; f_Frame_fPayload = dtb__76 } -> dtb__76
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Base/Store.vuna"
let v_hTag = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__77; f_Header_hCodec = dtb__78; f_Header_hLen = dtb__79; f_Header_hDigest = dtb__80 } -> dtb__77
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Base/Store.vuna"
let v_hCodec = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__81; f_Header_hCodec = dtb__82; f_Header_hLen = dtb__83; f_Header_hDigest = dtb__84 } -> dtb__82
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Base/Store.vuna"
let v_hLen = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__85; f_Header_hCodec = dtb__86; f_Header_hLen = dtb__87; f_Header_hDigest = dtb__88 } -> dtb__87
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vuna/Compiler/Base/Store.vuna"
let v_hDigest = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__89; f_Header_hCodec = dtb__90; f_Header_hLen = dtb__91; f_Header_hDigest = dtb__92 } -> dtb__92
  | _ -> failwith "DT: impossible branch"
))
