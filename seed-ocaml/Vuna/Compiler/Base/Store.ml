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
let rec v_breakFirstNewline = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = 10) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.dtp_pack dtb__20) })) else ((v_breakFirstNewline dtb__20) (B_dData_dList.C_List__x58__x58_ (dtb__19, mc1))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Base/Store.vuna"
let v_frameSplit = (fun (raw : string) -> (let n = (String.length raw) in (let headLen = (if (n < 512) then n else 512) in (match ((v_breakFirstNewline (B_dData_dList.dtp_unpack (((dtp_substring 0) headLen) raw))) B_dData_dList.C_List_Nil) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (let header = (B_dData_dTuple_dOps.v_firstOf dtb__21) in (let start = ((String.length header) + 1) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = header; B_dData_dTuple.f_Tuple2_t2_u1 = (((dtp_substring start) (n - start)) raw) }))))
  | _ -> failwith "DT: impossible branch"
))))

# 114 "Vuna/Compiler/Base/Store.vuna"
let v_headerOk = (fun (tag : string) (codec : string) (header : string) (payload : string) -> (let nd_uscrut4 = (v_headerFields header) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (match dtb__22 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__23; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__24; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__25; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__26; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__27 } -> (if (if (if (dtb__23 = v_storeMagic) then (dtb__24 = tag) else false) then (dtb__25 = codec) else false) then (dtb__26 = (string_of_int (String.length payload))) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))

# 124 "Vuna/Compiler/Base/Store.vuna"
let v_headerDigestOf = (fun (header : string) -> (let nd_uscrut1 = (v_headerFields header) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (match dtb__28 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__29; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__30; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__31; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__32; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__33 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__33))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 141 "Vuna/Compiler/Base/Store.vuna"
let v_storeHeaderOfRaw = (fun (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (let nd_uscrut3 = (v_headerFields (B_dData_dTuple_dOps.v_firstOf dtb__34)) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (match dtb__35 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__36; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__37; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__38; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__39; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__40 } -> (if (dtb__36 = v_storeMagic) then (match (B_dData_dString.v_parseInt dtb__39) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just ({ f_Header_hTag = dtb__37; f_Header_hCodec = dtb__38; f_Header_hLen = dtb__41; f_Header_hDigest = dtb__40 }))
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

# 157 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadHeaderEff = (fun (dtb_u_u76 : string) (dtb_u_u79 : string) -> (Obj.repr ((fun (dtb_u_u84 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u87 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u76) dtb_u_u79) dtb_u_u84) in (if dtb_u_u87 then (let dtb_u_u95 = (((((B_dEffect_dFs.v_fsReadFileRange_u_udirect dtb_u_u76) dtb_u_u79) 0) 512) dtb_u_u84) in (let dtb_u_u97 = (v_storeHeaderOfRaw dtb_u_u95) in dtb_u_u97)) else (let dtb_u_u100 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u100)))))))

# 157 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadHeaderEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u87 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u87 then (let dtb_u_u95 = (((((B_dEffect_dFs.v_fsReadFileRange_u_udirect nFs) path) 0) 512) _u_ueffTok) in (let dtb_u_u97 = (v_storeHeaderOfRaw dtb_u_u95) in dtb_u_u97)) else (let dtb_u_u100 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u100))))

# 169 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecode = (fun (tag : string) (codec : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (let payload = (B_dData_dTuple_dOps.v_secondOf dtb__46) in (if (if ((((v_headerOk tag) codec) (B_dData_dTuple_dOps.v_firstOf dtb__46)) payload) then (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (v_headerDigestOf (B_dData_dTuple_dOps.v_firstOf dtb__46))) (B_dData_dMaybe.C_Maybe_Just ((Base_dHash.v_contentAddress payload)))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Base/Store.vuna"
let v_storeDecodeAs = (fun (tag : string) (codec : string) (digest : string) (raw : string) -> (match (v_frameSplit raw) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (let payload = (B_dData_dTuple_dOps.v_secondOf dtb__47) in (if (if ((((v_headerOk tag) codec) (B_dData_dTuple_dOps.v_firstOf dtb__47)) payload) then (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (v_headerDigestOf (B_dData_dTuple_dOps.v_firstOf dtb__47))) (B_dData_dMaybe.C_Maybe_Just (digest))) else false) then (B_dData_dMaybe.C_Maybe_Just (payload)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff = (fun (dtb_u_u113 : string) (dtb_u_u116 : string) (dtb_u_u117 : string) (dtb_u_u118 : string) -> (Obj.repr ((fun (dtb_u_u123 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u126 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u113) dtb_u_u118) dtb_u_u123) in (if dtb_u_u126 then (let dtb_u_u134 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u113) dtb_u_u118) dtb_u_u123) in (let dtb_u_u136 = (((v_storeDecode dtb_u_u116) dtb_u_u117) dtb_u_u134) in dtb_u_u136)) else (let dtb_u_u139 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u139)))))))

# 199 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) _u_ueffTok -> (let dtb_u_u126 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u126 then (let dtb_u_u134 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u136 = (((v_storeDecode tag) codec) dtb_u_u134) in dtb_u_u136)) else (let dtb_u_u139 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u139))))

# 211 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff = (fun (dtb_u_u141 : string) (dtb_u_u144 : string) (dtb_u_u145 : string) (dtb_u_u146 : string) (dtb_u_u147 : string) -> (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u152 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u155 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u141) dtb_u_u147) dtb_u_u152) in (if dtb_u_u155 then (let dtb_u_u163 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u141) dtb_u_u147) dtb_u_u152) in (let dtb_u_u165 = ((((v_storeDecodeAs dtb_u_u144) dtb_u_u145) dtb_u_u146) dtb_u_u163) in dtb_u_u165)) else (let dtb_u_u168 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u168))))))))

# 211 "Vuna/Compiler/Base/Store.vuna"
let v_storeReadAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) _u_ueffTok -> ((Obj.magic (((Base_dObs.v_obsSpanEff "vuna.cache.lookup") "vuna.cache") (Obj.repr ((fun (dtb_u_u152 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u155 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) dtb_u_u152) in (if dtb_u_u155 then (let dtb_u_u163 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) dtb_u_u152) in (let dtb_u_u165 = ((((v_storeDecodeAs tag) codec) digest) dtb_u_u163) in dtb_u_u165)) else (let dtb_u_u168 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u168)))))))) _u_ueffTok))

# 225 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload)))

# 225 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) (((v_storeEncode tag) codec) payload))) _u_ueffTok))

# 229 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) -> (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload)))

# 229 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) ((((v_storeEncodeAs tag) codec) digest) payload))) _u_ueffTok))

# 234 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff = (fun (dtb_u_u185 : string) (dtb_u_u188 : string) (dtb_u_u189 : string) (dtb_u_u190 : string) (dtb_u_u191 : string) -> (let dtb_u_u192 = (((v_storeEncode dtb_u_u188) dtb_u_u189) dtb_u_u191) in (Obj.repr ((fun (dtb_u_u197 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u200 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u185) dtb_u_u190) dtb_u_u197) in (if dtb_u_u200 then (let dtb_u_u208 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u185) dtb_u_u190) dtb_u_u197) in (if (dtb_u_u208 = dtb_u_u192) then (let dtb_u_u210 = 0 in dtb_u_u210) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u185) dtb_u_u190) dtb_u_u192)) dtb_u_u197))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u185) dtb_u_u190) dtb_u_u192)) dtb_u_u197))))))))

# 234 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u192 = (((v_storeEncode tag) codec) payload) in (let dtb_u_u200 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u200 then (let dtb_u_u208 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u208 = dtb_u_u192) then (let dtb_u_u210 = 0 in dtb_u_u210) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u192)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u192)) _u_ueffTok)))))

# 248 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff = (fun (dtb_u_u212 : string) (dtb_u_u215 : string) (dtb_u_u216 : string) (dtb_u_u217 : string) (dtb_u_u218 : string) (dtb_u_u219 : string) -> (let dtb_u_u220 = ((((v_storeEncodeAs dtb_u_u215) dtb_u_u216) dtb_u_u217) dtb_u_u219) in (Obj.repr ((fun (dtb_u_u225 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u228 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u212) dtb_u_u218) dtb_u_u225) in (if dtb_u_u228 then (let dtb_u_u236 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u212) dtb_u_u218) dtb_u_u225) in (if (dtb_u_u236 = dtb_u_u220) then (let dtb_u_u238 = 0 in dtb_u_u238) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u212) dtb_u_u218) dtb_u_u220)) dtb_u_u225))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic dtb_u_u212) dtb_u_u218) dtb_u_u220)) dtb_u_u225))))))))

# 248 "Vuna/Compiler/Base/Store.vuna"
let v_storeWriteIfChangedAsEff_u_udirect = (fun (nFs : string) (tag : string) (codec : string) (digest : string) (path : string) (payload : string) _u_ueffTok -> (let dtb_u_u220 = ((((v_storeEncodeAs tag) codec) digest) payload) in (let dtb_u_u228 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u228 then (let dtb_u_u236 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (if (dtb_u_u236 = dtb_u_u220) then (let dtb_u_u238 = 0 in dtb_u_u238) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u220)) _u_ueffTok))) else ((Obj.magic (((B_dEffect_dFs.v_fsWriteFileAtomic nFs) path) dtb_u_u220)) _u_ueffTok)))))

# 261 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsFileExists nFs) path))

# 261 "Vuna/Compiler/Base/Store.vuna"
let v_storeFileExistsEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsFileExists nFs) path)) _u_ueffTok))

# 264 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff = (fun (nFs : string) (path : string) -> ((B_dEffect_dFs.v_fsRemoveFile nFs) path))

# 264 "Vuna/Compiler/Base/Store.vuna"
let v_storeRemoveEff_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveFile nFs) path)) _u_ueffTok))

# 308 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeDropPastSlash = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (dtb__64 = 47) then dtb__65 else (v_storeDropPastSlash dtb__65))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentOf = (fun (path : string) -> (let rev = (B_dData_dList.dtp_unpack path) in (let after = (v_storeDropPastSlash (B_dData_dList.v_reverse rev)) in (if ((B_dData_dList.v_length after) = (B_dData_dList.v_length (B_dData_dList.v_reverse rev))) then "." else (let p = (B_dData_dList.dtp_pack (B_dData_dList.v_reverse after)) in (if (p = "") then (if ((B_dData_dString.v_startsWith "/") path) then "/" else ".") else (if (if ((B_dData_dString.v_startsWith "/") path) then (B_dData_dBool.v_not ((B_dData_dString.v_startsWith "/") p)) else false) then ("/" ^ p) else p)))))))

# 276 "Vuna/Compiler/Base/Store.vuna"
let rec v_storeEnsureDirFuel = (fun (dtb_u_u255 : string) (dtb_u_u256 : string) (dtb_u_u260 : int) (dtb_u_u261 : string) -> (if (dtb_u_u260 <= 0) then (let dtb_u_u263 = 0 in (Obj.repr ((fun (dtb_u_u264 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u263)))) else (if (if (if (dtb_u_u261 = "") then true else (dtb_u_u261 = ".")) then true else (dtb_u_u261 = "/")) then (let dtb_u_u266 = 0 in (Obj.repr ((fun (dtb_u_u267 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u266)))) else (Obj.repr ((fun (dtb_u_u272 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u275 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u255) dtb_u_u261) dtb_u_u272) in (if dtb_u_u275 then (let dtb_u_u277 = 0 in dtb_u_u277) else (let dtb_u_u286 = (((((v_storeEnsureDirFuel_u_udirect dtb_u_u255) dtb_u_u256) (dtb_u_u260 - 1)) (v_storeParentOf dtb_u_u261)) dtb_u_u272) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u255) dtb_u_u261)) dtb_u_u272))))))))))
# 276 "Vuna/Compiler/Base/Store.vuna"
and v_storeEnsureDirFuel_u_udirect = (fun (nFs : string) (nProcess : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u263 = 0 in dtb_u_u263) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u266 = 0 in dtb_u_u266) else (let dtb_u_u275 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u275 then (let dtb_u_u277 = 0 in dtb_u_u277) else (let dtb_u_u286 = (((((v_storeEnsureDirFuel_u_udirect nFs) nProcess) (fuel - 1)) (v_storeParentOf path)) _u_ueffTok) in ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))

# 268 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff = (fun (nFs : string) (nProcess : string) (path : string) -> ((((v_storeEnsureDirFuel nFs) nProcess) 256) path))

# 268 "Vuna/Compiler/Base/Store.vuna"
let v_storeEnsureDirEff_u_udirect = (fun (nFs : string) (nProcess : string) (path : string) _u_ueffTok -> ((Obj.magic ((((v_storeEnsureDirFuel nFs) nProcess) 256) path)) _u_ueffTok))

# 305 "Vuna/Compiler/Base/Store.vuna"
let v_storeParentPathOf = v_storeParentOf

# 51 "Vuna/Compiler/Base/Store.vuna"
let v_fTag = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__70; f_Frame_fCodec = dtb__71; f_Frame_fPayload = dtb__72 } -> dtb__70
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Base/Store.vuna"
let v_fCodec = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__73; f_Frame_fCodec = dtb__74; f_Frame_fPayload = dtb__75 } -> dtb__74
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Base/Store.vuna"
let v_fPayload = (fun (p : t_Frame) -> (match p with
  | { f_Frame_fTag = dtb__76; f_Frame_fCodec = dtb__77; f_Frame_fPayload = dtb__78 } -> dtb__78
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Base/Store.vuna"
let v_hTag = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__79; f_Header_hCodec = dtb__80; f_Header_hLen = dtb__81; f_Header_hDigest = dtb__82 } -> dtb__79
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Base/Store.vuna"
let v_hCodec = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__83; f_Header_hCodec = dtb__84; f_Header_hLen = dtb__85; f_Header_hDigest = dtb__86 } -> dtb__84
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vuna/Compiler/Base/Store.vuna"
let v_hLen = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__87; f_Header_hCodec = dtb__88; f_Header_hLen = dtb__89; f_Header_hDigest = dtb__90 } -> dtb__89
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Compiler/Base/Store.vuna"
let v_hDigest = (fun (p : t_Header) -> (match p with
  | { f_Header_hTag = dtb__91; f_Header_hCodec = dtb__92; f_Header_hLen = dtb__93; f_Header_hDigest = dtb__94 } -> dtb__94
  | _ -> failwith "DT: impossible branch"
))
