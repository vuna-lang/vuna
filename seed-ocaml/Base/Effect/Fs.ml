open Vuna_runtime
type t_FsOp = C_FsOp_ReadFile of (string) | C_FsOp_ReadFileRange of (string) * (int) * (int) | C_FsOp_WriteFile of (string) * (string) | C_FsOp_WriteFileAtomic of (string) * (string) | C_FsOp_ReadDir of (string) | C_FsOp_IsDirectory of (string) | C_FsOp_MakeDir of (string) | C_FsOp_RemoveFile of (string) | C_FsOp_FileExists of (string) | C_FsOp_FileMtime of (string) | C_FsOp_FileSize of (string) | C_FsOp_RemoveTree of (string) | C_FsOp_Rename of (string) * (string) | C_FsOp_Symlink of (string) * (string) | C_FsOp_MakeDirExclusive of (string)
and t_FsError = C_FsError_FsMissing of (string) | C_FsError_FsDenied of (string) | C_FsError_FsNoSpace of (string) | C_FsError_FsNotDir of (string) | C_FsError_FsIsDir of (string) | C_FsError_FsExists of (string) | C_FsError_FsIo of (string)
and t_FsErrorOp = C_FsErrorOp_FsFail of (t_FsError)

# 88 "Base/Effect/Fs.vuna"
let v_fsFail = (fun (n : string) (e : t_FsError) -> (((((B_dEffect_dCore.v_sendCoreId "fs-error") n) 1044473165) (dtp_effectId n)) (C_FsErrorOp_FsFail (e))))

# 88 "Base/Effect/Fs.vuna"
let v_fsFail_u_udirect = (fun (n : string) (e : t_FsError) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs-error") n) 1044473165) (dtp_effectId n)) (C_FsErrorOp_FsFail (e))) _u_ueffTok))

# 92 "Base/Effect/Fs.vuna"
let v_fsErrorOfCode = (fun (mc0 : string) (mc1 : int) -> (if (mc1 = 1) then (C_FsError_FsMissing (mc0)) else (if (mc1 = 2) then (C_FsError_FsDenied (mc0)) else (if (mc1 = 3) then (C_FsError_FsNoSpace (mc0)) else (if (mc1 = 4) then (C_FsError_FsNotDir (mc0)) else (if (mc1 = 5) then (C_FsError_FsIsDir (mc0)) else (if (mc1 = 6) then (C_FsError_FsExists (mc0)) else (C_FsError_FsIo (mc0)))))))))

# 102 "Base/Effect/Fs.vuna"
let v_fsErrorText = (fun (mc0 : t_FsError) -> (match mc0 with
  | C_FsError_FsIo (dtb__0) -> (String.concat "" ["fs: "; dtb__0; ": host I/O error"])
  | C_FsError_FsExists (dtb__1) -> (String.concat "" ["fs: "; dtb__1; ": already exists"])
  | C_FsError_FsIsDir (dtb__2) -> (String.concat "" ["fs: "; dtb__2; ": is a directory"])
  | C_FsError_FsNotDir (dtb__3) -> (String.concat "" ["fs: "; dtb__3; ": not a directory"])
  | C_FsError_FsNoSpace (dtb__4) -> (String.concat "" ["fs: "; dtb__4; ": no space left on device"])
  | C_FsError_FsDenied (dtb__5) -> (String.concat "" ["fs: "; dtb__5; ": permission denied"])
  | C_FsError_FsMissing (dtb__6) -> (String.concat "" ["fs: "; dtb__6; ": no such file or directory"])
  | _ -> failwith "DT: impossible branch"
))

# 115 "Base/Effect/Fs.vuna"
let v_isDotEntry = (fun (name : string) -> (if (name = ".") then true else (name = "..")))

# 118 "Base/Effect/Fs.vuna"
let v_sortEntries = (fun (xs : string B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy (fun (a : string) (b : string) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (Obj.magic a)) (Obj.magic b)))) ((B_dData_dList.v_filter (fun (name : string) -> (B_dData_dBool.v_not (v_isDotEntry name)))) xs)))

# 122 "Base/Effect/Fs.vuna"
let v_fsReadFile = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFile (p))))

# 122 "Base/Effect/Fs.vuna"
let v_fsReadFile_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFile (p))) _u_ueffTok))

# 128 "Base/Effect/Fs.vuna"
let v_fsReadFileRange = (fun (n : string) (p : string) (offset : int) (length : int) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFileRange (p, offset, length))))

# 128 "Base/Effect/Fs.vuna"
let v_fsReadFileRange_u_udirect = (fun (n : string) (p : string) (offset : int) (length : int) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFileRange (p, offset, length))) _u_ueffTok))

# 134 "Base/Effect/Fs.vuna"
let v_fsReadAhead = 65536

# 138 "Base/Effect/Fs.vuna"
let v_fsRemaining = (fun (buf : string) (pos : int) -> (let len = (String.length buf) in (if (pos >= len) then 0 else (len - pos))))

# 153 "Base/Effect/Fs.vuna"
let v_fsChunkStep = (fun (dtb_u_u34 : string) (dtb_u_u37 : (string, int, int, string, int) B_dData_dTuple.t_Tuple5) -> (match dtb_u_u37 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple5_t5_u1 = dtb_u_u39; B_dData_dTuple.f_Tuple5_t5_u2 = dtb_u_u40; B_dData_dTuple.f_Tuple5_t5_u3 = dtb_u_u41; B_dData_dTuple.f_Tuple5_t5_u4 = dtb_u_u42 } -> (let dtb_u_u43 = ((v_fsRemaining dtb_u_u41) dtb_u_u42) in (if (dtb_u_u43 > 0) then (let dtb_u_u44 = (if (dtb_u_u43 <= dtb_u_u40) then dtb_u_u43 else dtb_u_u40) in (let dtb_u_u46 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ((((dtp_substring dtb_u_u42) dtb_u_u44) dtb_u_u41))); B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple5_t5_u1 = dtb_u_u39; B_dData_dTuple.f_Tuple5_t5_u2 = dtb_u_u40; B_dData_dTuple.f_Tuple5_t5_u3 = dtb_u_u41; B_dData_dTuple.f_Tuple5_t5_u4 = (dtb_u_u42 + dtb_u_u44) } } in (Obj.repr ((fun (dtb_u_u47 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u46))))) else (let dtb_u_u48 = (if (dtb_u_u40 >= v_fsReadAhead) then dtb_u_u40 else v_fsReadAhead) in (Obj.repr ((fun (dtb_u_u53 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u56 = (((((v_fsReadFileRange_u_udirect dtb_u_u34) dtb_u_u38) dtb_u_u39) dtb_u_u48) dtb_u_u53) in (let dtb_u_u57 = (String.length dtb_u_u56) in (if (dtb_u_u57 <= 0) then (let dtb_u_u59 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u37 } in dtb_u_u59) else (let dtb_u_u61 = (if (dtb_u_u57 <= dtb_u_u40) then dtb_u_u57 else dtb_u_u40) in (let dtb_u_u63 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ((((dtp_substring 0) dtb_u_u61) dtb_u_u56))); B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple5_t5_u1 = (dtb_u_u39 + dtb_u_u57); B_dData_dTuple.f_Tuple5_t5_u2 = dtb_u_u40; B_dData_dTuple.f_Tuple5_t5_u3 = dtb_u_u56; B_dData_dTuple.f_Tuple5_t5_u4 = dtb_u_u61 } } in dtb_u_u63)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 153 "Base/Effect/Fs.vuna"
let v_fsChunkStep_u_udirect = (fun (n : string) (mc0 : (string, int, int, string, int) B_dData_dTuple.t_Tuple5) _u_ueffTok -> (match mc0 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple5_t5_u1 = dtb_u_u39; B_dData_dTuple.f_Tuple5_t5_u2 = dtb_u_u40; B_dData_dTuple.f_Tuple5_t5_u3 = dtb_u_u41; B_dData_dTuple.f_Tuple5_t5_u4 = dtb_u_u42 } -> (let dtb_u_u43 = ((v_fsRemaining dtb_u_u41) dtb_u_u42) in (if (dtb_u_u43 > 0) then (let dtb_u_u44 = (if (dtb_u_u43 <= dtb_u_u40) then dtb_u_u43 else dtb_u_u40) in (let dtb_u_u46 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ((((dtp_substring dtb_u_u42) dtb_u_u44) dtb_u_u41))); B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple5_t5_u1 = dtb_u_u39; B_dData_dTuple.f_Tuple5_t5_u2 = dtb_u_u40; B_dData_dTuple.f_Tuple5_t5_u3 = dtb_u_u41; B_dData_dTuple.f_Tuple5_t5_u4 = (dtb_u_u42 + dtb_u_u44) } } in dtb_u_u46)) else (let dtb_u_u48 = (if (dtb_u_u40 >= v_fsReadAhead) then dtb_u_u40 else v_fsReadAhead) in (let dtb_u_u56 = (((((v_fsReadFileRange_u_udirect n) dtb_u_u38) dtb_u_u39) dtb_u_u48) _u_ueffTok) in (let dtb_u_u57 = (String.length dtb_u_u56) in (if (dtb_u_u57 <= 0) then (let dtb_u_u59 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 } in dtb_u_u59) else (let dtb_u_u61 = (if (dtb_u_u57 <= dtb_u_u40) then dtb_u_u57 else dtb_u_u40) in (let dtb_u_u63 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ((((dtp_substring 0) dtb_u_u61) dtb_u_u56))); B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple5_t5_u1 = (dtb_u_u39 + dtb_u_u57); B_dData_dTuple.f_Tuple5_t5_u2 = dtb_u_u40; B_dData_dTuple.f_Tuple5_t5_u3 = dtb_u_u56; B_dData_dTuple.f_Tuple5_t5_u4 = dtb_u_u61 } } in dtb_u_u63))))))))
  | _ -> failwith "DT: impossible branch"
))

# 149 "Base/Effect/Fs.vuna"
let v_fsFileCursor = (fun (dtb_u_u65 : string) (dtb_u_u68 : string) (dtb_u_u69 : int) -> (let dtb_u_u71 = ((B_dEffect_dCursor.v_cursorOfState { B_dData_dTuple.f_Tuple5_t5_u0 = dtb_u_u68; B_dData_dTuple.f_Tuple5_t5_u1 = 0; B_dData_dTuple.f_Tuple5_t5_u2 = (if (dtb_u_u69 <= 0) then 65536 else dtb_u_u69); B_dData_dTuple.f_Tuple5_t5_u3 = ""; B_dData_dTuple.f_Tuple5_t5_u4 = 0 }) (v_fsChunkStep dtb_u_u65)) in (Obj.repr ((fun (dtb_u_u72 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u71)))))

# 149 "Base/Effect/Fs.vuna"
let v_fsFileCursor_u_udirect = (fun (n : string) (path : string) (chunk : int) _u_ueffTok -> (let dtb_u_u71 = ((B_dEffect_dCursor.v_cursorOfState { B_dData_dTuple.f_Tuple5_t5_u0 = path; B_dData_dTuple.f_Tuple5_t5_u1 = 0; B_dData_dTuple.f_Tuple5_t5_u2 = (if (chunk <= 0) then 65536 else chunk); B_dData_dTuple.f_Tuple5_t5_u3 = ""; B_dData_dTuple.f_Tuple5_t5_u4 = 0 }) (v_fsChunkStep n)) in dtb_u_u71))

# 175 "Base/Effect/Fs.vuna"
let v_fsWriteFile = (fun (n : string) (p : string) (s : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFile (p, s))))

# 175 "Base/Effect/Fs.vuna"
let v_fsWriteFile_u_udirect = (fun (n : string) (p : string) (s : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFile (p, s))) _u_ueffTok))

# 181 "Base/Effect/Fs.vuna"
let v_fsWriteFileAtomic = (fun (n : string) (p : string) (s : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFileAtomic (p, s))))

# 181 "Base/Effect/Fs.vuna"
let v_fsWriteFileAtomic_u_udirect = (fun (n : string) (p : string) (s : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFileAtomic (p, s))) _u_ueffTok))

# 187 "Base/Effect/Fs.vuna"
let v_fsReadDir = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadDir (p))))

# 187 "Base/Effect/Fs.vuna"
let v_fsReadDir_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadDir (p))) _u_ueffTok))

# 193 "Base/Effect/Fs.vuna"
let v_fsIsDirectory = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_IsDirectory (p))))

# 193 "Base/Effect/Fs.vuna"
let v_fsIsDirectory_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_IsDirectory (p))) _u_ueffTok))

# 199 "Base/Effect/Fs.vuna"
let v_fsMakeDir = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDir (p))))

# 199 "Base/Effect/Fs.vuna"
let v_fsMakeDir_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDir (p))) _u_ueffTok))

# 205 "Base/Effect/Fs.vuna"
let v_fsRemoveFile = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveFile (p))))

# 205 "Base/Effect/Fs.vuna"
let v_fsRemoveFile_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveFile (p))) _u_ueffTok))

# 211 "Base/Effect/Fs.vuna"
let v_fsFileExists = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileExists (p))))

# 211 "Base/Effect/Fs.vuna"
let v_fsFileExists_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileExists (p))) _u_ueffTok))

# 215 "Base/Effect/Fs.vuna"
let v_fsFileMtime = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileMtime (p))))

# 215 "Base/Effect/Fs.vuna"
let v_fsFileMtime_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileMtime (p))) _u_ueffTok))

# 219 "Base/Effect/Fs.vuna"
let v_fsFileSize = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileSize (p))))

# 219 "Base/Effect/Fs.vuna"
let v_fsFileSize_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileSize (p))) _u_ueffTok))

# 223 "Base/Effect/Fs.vuna"
let v_fsRemoveTree = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveTree (p))))

# 223 "Base/Effect/Fs.vuna"
let v_fsRemoveTree_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveTree (p))) _u_ueffTok))

# 227 "Base/Effect/Fs.vuna"
let v_fsRename = (fun (n : string) (src : string) (dst : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Rename (src, dst))))

# 227 "Base/Effect/Fs.vuna"
let v_fsRename_u_udirect = (fun (n : string) (src : string) (dst : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Rename (src, dst))) _u_ueffTok))

# 231 "Base/Effect/Fs.vuna"
let v_fsSymlink = (fun (n : string) (target : string) (link : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Symlink (target, link))))

# 231 "Base/Effect/Fs.vuna"
let v_fsSymlink_u_udirect = (fun (n : string) (target : string) (link : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Symlink (target, link))) _u_ueffTok))

# 235 "Base/Effect/Fs.vuna"
let v_fsMakeDirExclusive = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDirExclusive (p))))

# 235 "Base/Effect/Fs.vuna"
let v_fsMakeDirExclusive_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDirExclusive (p))) _u_ueffTok))

# 239 "Base/Effect/Fs.vuna"
let v_handleFs = (fun (n : string) ret opH comp -> (((((((B_dEffect_dCore.v_handleCoreId "fs") n) 371381598) (dtp_effectId n)) ret) (Obj.magic opH)) comp))

# 239 "Base/Effect/Fs.vuna"
let v_handleFs_u_udirect = (fun (n : string) ret opH comp _u_ueffTok -> ((((((((B_dEffect_dCore.v_handleCoreId_u_udirect "fs") n) 371381598) (dtp_effectId n)) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 246 "Base/Effect/Fs.vuna"
let v_fsHostStatus = (B_dEffect_dHost.v_hostSync (Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_hostStatus ()))))

# 250 "Base/Effect/Fs.vuna"
let v_fsFailAt = (fun (e : t_FsError) -> (((((B_dEffect_dCore.v_sendCoreId "fs-error") "fs-error") 1044473165) 1044473165) (C_FsErrorOp_FsFail (e))))

# 250 "Base/Effect/Fs.vuna"
let v_fsFailAt_u_udirect = (fun (e : t_FsError) _u_ueffTok -> ((((((B_dEffect_dCore.v_sendCoreId_u_udirect "fs-error") "fs-error") 1044473165) 1044473165) (C_FsErrorOp_FsFail (e))) _u_ueffTok))

# 254 "Base/Effect/Fs.vuna"
let v_fsOpHIOHost = (fun (dtb_u_u144 : t_FsOp) dtb_u_u145 -> (match dtb_u_u144 with
  | C_FsOp_ReadFile (dtb_u_u146) -> (Obj.repr ((fun (dtb_u_u151 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u154 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFile dtio_0)) dtb_u_u146)) dtb_u_u151) in (let dtb_u_u160 = Obj.obj (v_fsHostStatus) in (let dtb_u_u162 = (dtb_u_u160 dtb_u_u151) in (if (dtb_u_u162 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("readFile " ^ dtb_u_u146)) dtb_u_u162)) dtb_u_u151) else ((Obj.magic ((Obj.magic dtb_u_u145) dtb_u_u154)) dtb_u_u151))))))))
  | C_FsOp_ReadFileRange (dtb_u_u163, dtb_u_u164, dtb_u_u165) -> (Obj.repr ((fun (dtb_u_u170 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u173 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFileRange dtio_0 dtio_1 dtio_2)) dtb_u_u163) dtb_u_u164) dtb_u_u165)) dtb_u_u170) in (let dtb_u_u179 = Obj.obj (v_fsHostStatus) in (let dtb_u_u181 = (dtb_u_u179 dtb_u_u170) in (if (dtb_u_u181 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("readFileRange " ^ dtb_u_u163)) dtb_u_u181)) dtb_u_u170) else ((Obj.magic ((Obj.magic dtb_u_u145) dtb_u_u173)) dtb_u_u170))))))))
  | C_FsOp_WriteFile (dtb_u_u182, dtb_u_u183) -> (Obj.repr ((fun (dtb_u_u188 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u191 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFile dtio_0 dtio_1)) dtb_u_u182) dtb_u_u183)) dtb_u_u188) in (let dtb_u_u197 = Obj.obj (v_fsHostStatus) in (let dtb_u_u199 = (dtb_u_u197 dtb_u_u188) in (if (dtb_u_u199 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("writeFile " ^ dtb_u_u182)) dtb_u_u199)) dtb_u_u188) else ((Obj.magic ((Obj.magic dtb_u_u145) (bi_natFromInt (String.length dtb_u_u183)))) dtb_u_u188))))))))
  | C_FsOp_WriteFileAtomic (dtb_u_u200, dtb_u_u201) -> (Obj.repr ((fun (dtb_u_u206 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u209 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFileAtomic dtio_0 dtio_1)) dtb_u_u200) dtb_u_u201)) dtb_u_u206) in (let dtb_u_u215 = Obj.obj (v_fsHostStatus) in (let dtb_u_u217 = (dtb_u_u215 dtb_u_u206) in (if (dtb_u_u217 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("writeFileAtomic " ^ dtb_u_u200)) dtb_u_u217)) dtb_u_u206) else ((Obj.magic ((Obj.magic dtb_u_u145) (String.length dtb_u_u201))) dtb_u_u206))))))))
  | C_FsOp_ReadDir (dtb_u_u218) -> (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u226 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun p -> B_dData_dList.dtp_listOf (dtp_tryReadDir p)) dtio_0)) dtb_u_u218)) dtb_u_u223) in (let dtb_u_u232 = Obj.obj (v_fsHostStatus) in (let dtb_u_u234 = (dtb_u_u232 dtb_u_u223) in (if (dtb_u_u234 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("readDir " ^ dtb_u_u218)) dtb_u_u234)) dtb_u_u223) else ((Obj.magic ((Obj.magic dtb_u_u145) (v_sortEntries dtb_u_u226))) dtb_u_u223))))))))
  | C_FsOp_IsDirectory (dtb_u_u235) -> (Obj.repr ((fun (dtb_u_u240 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u243 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryIsDirectory dtio_0)) dtb_u_u235)) dtb_u_u240) in (let dtb_u_u249 = Obj.obj (v_fsHostStatus) in (let dtb_u_u251 = (dtb_u_u249 dtb_u_u240) in (if (dtb_u_u251 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("isDirectory " ^ dtb_u_u235)) dtb_u_u251)) dtb_u_u240) else ((Obj.magic ((Obj.magic dtb_u_u145) dtb_u_u243)) dtb_u_u240))))))))
  | C_FsOp_MakeDir (dtb_u_u252) -> (Obj.repr ((fun (dtb_u_u257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u260 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDir dtio_0)) dtb_u_u252)) dtb_u_u257) in (let dtb_u_u266 = Obj.obj (v_fsHostStatus) in (let dtb_u_u268 = (dtb_u_u266 dtb_u_u257) in (if (dtb_u_u268 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("makeDir " ^ dtb_u_u252)) dtb_u_u268)) dtb_u_u257) else ((Obj.magic ((Obj.magic dtb_u_u145) 0)) dtb_u_u257))))))))
  | C_FsOp_RemoveFile (dtb_u_u269) -> (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveFile dtio_0)) dtb_u_u269)) dtb_u_u274) in (let dtb_u_u283 = Obj.obj (v_fsHostStatus) in (let dtb_u_u285 = (dtb_u_u283 dtb_u_u274) in (if (dtb_u_u285 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("removeFile " ^ dtb_u_u269)) dtb_u_u285)) dtb_u_u274) else ((Obj.magic ((Obj.magic dtb_u_u145) 0)) dtb_u_u274))))))))
  | C_FsOp_RemoveTree (dtb_u_u286) -> (Obj.repr ((fun (dtb_u_u291 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u294 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveTree dtio_0)) dtb_u_u286)) dtb_u_u291) in (let dtb_u_u300 = Obj.obj (v_fsHostStatus) in (let dtb_u_u302 = (dtb_u_u300 dtb_u_u291) in (if (dtb_u_u302 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("removeTree " ^ dtb_u_u286)) dtb_u_u302)) dtb_u_u291) else ((Obj.magic ((Obj.magic dtb_u_u145) 0)) dtb_u_u291))))))))
  | C_FsOp_Rename (dtb_u_u303, dtb_u_u304) -> (Obj.repr ((fun (dtb_u_u309 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u312 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRename dtio_0 dtio_1)) dtb_u_u303) dtb_u_u304)) dtb_u_u309) in (let dtb_u_u318 = Obj.obj (v_fsHostStatus) in (let dtb_u_u320 = (dtb_u_u318 dtb_u_u309) in (if (dtb_u_u320 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode (String.concat "" ["rename "; dtb_u_u303; " -> "; dtb_u_u304])) dtb_u_u320)) dtb_u_u309) else ((Obj.magic ((Obj.magic dtb_u_u145) 0)) dtb_u_u309))))))))
  | C_FsOp_Symlink (dtb_u_u321, dtb_u_u322) -> (Obj.repr ((fun (dtb_u_u327 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u330 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_trySymlink dtio_0 dtio_1)) dtb_u_u321) dtb_u_u322)) dtb_u_u327) in (let dtb_u_u336 = Obj.obj (v_fsHostStatus) in (let dtb_u_u338 = (dtb_u_u336 dtb_u_u327) in (if (dtb_u_u338 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode (String.concat "" ["symlink "; dtb_u_u321; " -> "; dtb_u_u322])) dtb_u_u338)) dtb_u_u327) else ((Obj.magic ((Obj.magic dtb_u_u145) 0)) dtb_u_u327))))))))
  | C_FsOp_MakeDirExclusive (dtb_u_u339) -> (Obj.repr ((fun (dtb_u_u344 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u347 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDirExclusive dtio_0)) dtb_u_u339)) dtb_u_u344) in (let dtb_u_u353 = Obj.obj (v_fsHostStatus) in (let dtb_u_u355 = (dtb_u_u353 dtb_u_u344) in (if (dtb_u_u355 = 0) then ((Obj.magic ((Obj.magic dtb_u_u145) true)) dtb_u_u344) else (if (dtb_u_u355 = 6) then ((Obj.magic ((Obj.magic dtb_u_u145) false)) dtb_u_u344) else ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("makeDirExclusive " ^ dtb_u_u339)) dtb_u_u355)) dtb_u_u344)))))))))
  | C_FsOp_FileExists (dtb_u_u356) -> (Obj.repr ((fun (dtb_u_u361 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u364 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileExists dtio_0)) dtb_u_u356)) dtb_u_u361) in ((Obj.magic ((Obj.magic dtb_u_u145) dtb_u_u364)) dtb_u_u361)))))
  | C_FsOp_FileMtime (dtb_u_u365) -> (Obj.repr ((fun (dtb_u_u370 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u373 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileMtime dtio_0)) dtb_u_u365)) dtb_u_u370) in (let dtb_u_u379 = Obj.obj (v_fsHostStatus) in (let dtb_u_u381 = (dtb_u_u379 dtb_u_u370) in (if (dtb_u_u381 <> 0) then ((Obj.magic ((Obj.magic dtb_u_u145) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u370) else ((Obj.magic ((Obj.magic dtb_u_u145) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u373)))) dtb_u_u370))))))))
  | C_FsOp_FileSize (dtb_u_u382) -> (Obj.repr ((fun (dtb_u_u387 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u388 = Obj.obj ((((fun dtb_u_u392 dtb_u_u393 -> (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u395 = Obj.obj (dtb_u_u393) in (dtb_u_u392 (dtb_u_u395 dtb_u_u394))))))) bi_natFromInt) (B_dEffect_dHost.v_hostSync ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileSize dtio_0)) dtb_u_u382)))) in (let dtb_u_u396 = (dtb_u_u388 dtb_u_u387) in (let dtb_u_u402 = Obj.obj (v_fsHostStatus) in (let dtb_u_u404 = (dtb_u_u402 dtb_u_u387) in (if (dtb_u_u404 <> 0) then ((Obj.magic ((Obj.magic dtb_u_u145) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u387) else ((Obj.magic ((Obj.magic dtb_u_u145) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u396)))) dtb_u_u387)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 254 "Base/Effect/Fs.vuna"
let v_fsOpHIOHost_u_udirect = (fun (op : t_FsOp) k _u_ueffTok -> (match op with
  | C_FsOp_ReadFile (dtb_u_u146) -> (let dtb_u_u154 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFile dtio_0)) dtb_u_u146)) _u_ueffTok) in (let dtb_u_u160 = Obj.obj (v_fsHostStatus) in (let dtb_u_u162 = (dtb_u_u160 _u_ueffTok) in (if (dtb_u_u162 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("readFile " ^ dtb_u_u146)) dtb_u_u162)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u154)) _u_ueffTok)))))
  | C_FsOp_ReadFileRange (dtb_u_u163, dtb_u_u164, dtb_u_u165) -> (let dtb_u_u173 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFileRange dtio_0 dtio_1 dtio_2)) dtb_u_u163) dtb_u_u164) dtb_u_u165)) _u_ueffTok) in (let dtb_u_u179 = Obj.obj (v_fsHostStatus) in (let dtb_u_u181 = (dtb_u_u179 _u_ueffTok) in (if (dtb_u_u181 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("readFileRange " ^ dtb_u_u163)) dtb_u_u181)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u173)) _u_ueffTok)))))
  | C_FsOp_WriteFile (dtb_u_u182, dtb_u_u183) -> (let dtb_u_u191 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFile dtio_0 dtio_1)) dtb_u_u182) dtb_u_u183)) _u_ueffTok) in (let dtb_u_u197 = Obj.obj (v_fsHostStatus) in (let dtb_u_u199 = (dtb_u_u197 _u_ueffTok) in (if (dtb_u_u199 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("writeFile " ^ dtb_u_u182)) dtb_u_u199)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (bi_natFromInt (String.length dtb_u_u183)))) _u_ueffTok)))))
  | C_FsOp_WriteFileAtomic (dtb_u_u200, dtb_u_u201) -> (let dtb_u_u209 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFileAtomic dtio_0 dtio_1)) dtb_u_u200) dtb_u_u201)) _u_ueffTok) in (let dtb_u_u215 = Obj.obj (v_fsHostStatus) in (let dtb_u_u217 = (dtb_u_u215 _u_ueffTok) in (if (dtb_u_u217 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("writeFileAtomic " ^ dtb_u_u200)) dtb_u_u217)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (String.length dtb_u_u201))) _u_ueffTok)))))
  | C_FsOp_ReadDir (dtb_u_u218) -> (let dtb_u_u226 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun p -> B_dData_dList.dtp_listOf (dtp_tryReadDir p)) dtio_0)) dtb_u_u218)) _u_ueffTok) in (let dtb_u_u232 = Obj.obj (v_fsHostStatus) in (let dtb_u_u234 = (dtb_u_u232 _u_ueffTok) in (if (dtb_u_u234 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("readDir " ^ dtb_u_u218)) dtb_u_u234)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (v_sortEntries dtb_u_u226))) _u_ueffTok)))))
  | C_FsOp_IsDirectory (dtb_u_u235) -> (let dtb_u_u243 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryIsDirectory dtio_0)) dtb_u_u235)) _u_ueffTok) in (let dtb_u_u249 = Obj.obj (v_fsHostStatus) in (let dtb_u_u251 = (dtb_u_u249 _u_ueffTok) in (if (dtb_u_u251 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("isDirectory " ^ dtb_u_u235)) dtb_u_u251)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u243)) _u_ueffTok)))))
  | C_FsOp_MakeDir (dtb_u_u252) -> (let dtb_u_u260 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDir dtio_0)) dtb_u_u252)) _u_ueffTok) in (let dtb_u_u266 = Obj.obj (v_fsHostStatus) in (let dtb_u_u268 = (dtb_u_u266 _u_ueffTok) in (if (dtb_u_u268 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("makeDir " ^ dtb_u_u252)) dtb_u_u268)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_RemoveFile (dtb_u_u269) -> (let dtb_u_u277 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveFile dtio_0)) dtb_u_u269)) _u_ueffTok) in (let dtb_u_u283 = Obj.obj (v_fsHostStatus) in (let dtb_u_u285 = (dtb_u_u283 _u_ueffTok) in (if (dtb_u_u285 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("removeFile " ^ dtb_u_u269)) dtb_u_u285)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_RemoveTree (dtb_u_u286) -> (let dtb_u_u294 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveTree dtio_0)) dtb_u_u286)) _u_ueffTok) in (let dtb_u_u300 = Obj.obj (v_fsHostStatus) in (let dtb_u_u302 = (dtb_u_u300 _u_ueffTok) in (if (dtb_u_u302 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("removeTree " ^ dtb_u_u286)) dtb_u_u302)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_Rename (dtb_u_u303, dtb_u_u304) -> (let dtb_u_u312 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRename dtio_0 dtio_1)) dtb_u_u303) dtb_u_u304)) _u_ueffTok) in (let dtb_u_u318 = Obj.obj (v_fsHostStatus) in (let dtb_u_u320 = (dtb_u_u318 _u_ueffTok) in (if (dtb_u_u320 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode (String.concat "" ["rename "; dtb_u_u303; " -> "; dtb_u_u304])) dtb_u_u320)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_Symlink (dtb_u_u321, dtb_u_u322) -> (let dtb_u_u330 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_trySymlink dtio_0 dtio_1)) dtb_u_u321) dtb_u_u322)) _u_ueffTok) in (let dtb_u_u336 = Obj.obj (v_fsHostStatus) in (let dtb_u_u338 = (dtb_u_u336 _u_ueffTok) in (if (dtb_u_u338 <> 0) then ((v_fsFailAt_u_udirect ((v_fsErrorOfCode (String.concat "" ["symlink "; dtb_u_u321; " -> "; dtb_u_u322])) dtb_u_u338)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_MakeDirExclusive (dtb_u_u339) -> (let dtb_u_u347 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDirExclusive dtio_0)) dtb_u_u339)) _u_ueffTok) in (let dtb_u_u353 = Obj.obj (v_fsHostStatus) in (let dtb_u_u355 = (dtb_u_u353 _u_ueffTok) in (if (dtb_u_u355 = 0) then ((Obj.magic ((Obj.magic k) true)) _u_ueffTok) else (if (dtb_u_u355 = 6) then ((Obj.magic ((Obj.magic k) false)) _u_ueffTok) else ((v_fsFailAt_u_udirect ((v_fsErrorOfCode ("makeDirExclusive " ^ dtb_u_u339)) dtb_u_u355)) _u_ueffTok))))))
  | C_FsOp_FileExists (dtb_u_u356) -> (let dtb_u_u364 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileExists dtio_0)) dtb_u_u356)) _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u364)) _u_ueffTok))
  | C_FsOp_FileMtime (dtb_u_u365) -> (let dtb_u_u373 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileMtime dtio_0)) dtb_u_u365)) _u_ueffTok) in (let dtb_u_u379 = Obj.obj (v_fsHostStatus) in (let dtb_u_u381 = (dtb_u_u379 _u_ueffTok) in (if (dtb_u_u381 <> 0) then ((Obj.magic ((Obj.magic k) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u373)))) _u_ueffTok)))))
  | C_FsOp_FileSize (dtb_u_u382) -> (let dtb_u_u388 = Obj.obj ((((fun dtb_u_u392 dtb_u_u393 -> (Obj.repr ((fun (dtb_u_u394 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u395 = Obj.obj (dtb_u_u393) in (dtb_u_u392 (dtb_u_u395 dtb_u_u394))))))) bi_natFromInt) (B_dEffect_dHost.v_hostSync ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileSize dtio_0)) dtb_u_u382)))) in (let dtb_u_u396 = (dtb_u_u388 _u_ueffTok) in (let dtb_u_u402 = Obj.obj (v_fsHostStatus) in (let dtb_u_u404 = (dtb_u_u402 _u_ueffTok) in (if (dtb_u_u404 <> 0) then ((Obj.magic ((Obj.magic k) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u396)))) _u_ueffTok))))))
  | _ -> failwith "DT: impossible branch"
))

# 338 "Base/Effect/Fs.vuna"
let v_handleFsHostHost = (fun (dtb_u_u407 : string) dtb_u_u408 -> (((((((B_dEffect_dCore.v_handleCoreAtId "fs") dtb_u_u407) 371381598) (dtp_effectId dtb_u_u407)) (fun dtb_u_u409 -> (let dtb_u_u411 = (Obj.magic dtb_u_u409) in (Obj.repr ((fun (dtb_u_u412 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u411)))))) v_fsOpHIOHost) dtb_u_u408))

# 338 "Base/Effect/Fs.vuna"
let v_handleFsHostHost_u_udirect = (fun (n : string) comp _u_ueffTok -> ((((((((B_dEffect_dCore.v_handleCoreAtId_u_udirect "fs") n) 371381598) (dtp_effectId n)) (fun dtb_u_u409 -> (let dtb_u_u411 = (Obj.magic dtb_u_u409) in (Obj.repr ((fun (dtb_u_u412 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u411)))))) v_fsOpHIOHost) comp) _u_ueffTok))

# 344 "Base/Effect/Fs.vuna"
let v_runFsHost = (fun comp -> (B_dEffect_dCore.v_joinEff ((v_handleFsHostHost "default") comp)))

# 344 "Base/Effect/Fs.vuna"
let v_runFsHost_u_udirect = (fun comp _u_ueffTok -> ((B_dEffect_dCore.v_joinEff_u_udirect ((v_handleFsHostHost "default") comp)) _u_ueffTok))

# 348 "Base/Effect/Fs.vuna"
let v_fsErrorRet = (fun a -> (B_dData_dResult.C_Result_Ok (a)))

# 352 "Base/Effect/Fs.vuna"
let v_fsErrorOpHR = (fun (op : t_FsErrorOp) _u -> (match op with
  | C_FsErrorOp_FsFail (dtb__94) -> (B_dData_dResult.C_Result_Err ((v_fsErrorText dtb__94)))
  | _ -> failwith "DT: impossible branch"
))

# 358 "Base/Effect/Fs.vuna"
let v_runFsError = (fun (n : string) comp -> (((((((B_dEffect_dCore.v_handleCoreAtId "fs-error") n) 1044473165) (dtp_effectId n)) v_fsErrorRet) v_fsErrorOpHR) comp))

# 358 "Base/Effect/Fs.vuna"
let v_runFsError_u_udirect = (fun (n : string) comp _u_ueffTok -> ((((((((B_dEffect_dCore.v_handleCoreAtId_u_udirect "fs-error") n) 1044473165) (dtp_effectId n)) v_fsErrorRet) v_fsErrorOpHR) comp) _u_ueffTok))

# 363 "Base/Effect/Fs.vuna"
let v_runFsIn = (fun dtb_u_u429 -> (Obj.repr ((fun (dtb_u_u434 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u437 = (((v_handleFsHostHost_u_udirect "default") dtb_u_u429) dtb_u_u434) in (((v_runFsError_u_udirect "fs-error") dtb_u_u437) dtb_u_u434))))))

# 363 "Base/Effect/Fs.vuna"
let v_runFsIn_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u437 = (((v_handleFsHostHost_u_udirect "default") comp) _u_ueffTok) in (((v_runFsError_u_udirect "fs-error") dtb_u_u437) _u_ueffTok)))

# 369 "Base/Effect/Fs.vuna"
let v_runFsResult = (fun comp -> ((v_runFsError "fs-error") (v_runFsHost comp)))

# 369 "Base/Effect/Fs.vuna"
let v_runFsResult_u_udirect = (fun comp _u_ueffTok -> (((v_runFsError_u_udirect "fs-error") (v_runFsHost comp)) _u_ueffTok))

# 373 "Base/Effect/Fs.vuna"
let v_runFsErrorHost = (fun dtb_u_u442 -> (Obj.repr ((fun (dtb_u_u447 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u450 = (((v_runFsError_u_udirect "fs-error") dtb_u_u442) dtb_u_u447) in (match dtb_u_u450 with
  | B_dData_dResult.C_Result_Ok (dtb_u_u451) -> (let dtb_u_u453 = dtb_u_u451 in dtb_u_u453)
  | B_dData_dResult.C_Result_Err (dtb_u_u455) -> (let dtb_u_u463 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_eprint dtio_0)) (String.concat "" ["vuna: "; dtb_u_u455; "\n"]))) dtb_u_u447) in (let dtb_u_u471 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_exit dtio_0)) 1)) dtb_u_u447) in ((Obj.magic (
# 382 "Base/Effect/Fs.vuna"
try ((fun msg -> failwith msg) "unreachable: fs error handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Fs.vuna:382:11" dt_at_exn)) dtb_u_u447)))
  | _ -> failwith "DT: impossible branch"
))))))

# 373 "Base/Effect/Fs.vuna"
let v_runFsErrorHost_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u450 = (((v_runFsError_u_udirect "fs-error") comp) _u_ueffTok) in (match dtb_u_u450 with
  | B_dData_dResult.C_Result_Ok (dtb_u_u451) -> (let dtb_u_u453 = dtb_u_u451 in dtb_u_u453)
  | B_dData_dResult.C_Result_Err (dtb_u_u455) -> (let dtb_u_u463 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_eprint dtio_0)) (String.concat "" ["vuna: "; dtb_u_u455; "\n"]))) _u_ueffTok) in (let dtb_u_u471 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_exit dtio_0)) 1)) _u_ueffTok) in ((Obj.magic (
# 382 "Base/Effect/Fs.vuna"
try ((fun msg -> failwith msg) "unreachable: fs error handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Fs.vuna:382:11" dt_at_exn)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))
