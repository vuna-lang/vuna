open Vuna_runtime
type t_FsOp = C_FsOp_ReadFile of (string) | C_FsOp_ReadFileRange of (string) * (int) * (int) | C_FsOp_WriteFile of (string) * (string) | C_FsOp_WriteFileAtomic of (string) * (string) | C_FsOp_ReadDir of (string) | C_FsOp_IsDirectory of (string) | C_FsOp_MakeDir of (string) | C_FsOp_RemoveFile of (string) | C_FsOp_FileExists of (string) | C_FsOp_FileMtime of (string) | C_FsOp_FileSize of (string) | C_FsOp_RemoveTree of (string) | C_FsOp_Rename of (string) * (string) | C_FsOp_Symlink of (string) * (string) | C_FsOp_MakeDirExclusive of (string)
and t_FsError = C_FsError_FsMissing of (string) | C_FsError_FsDenied of (string) | C_FsError_FsNoSpace of (string) | C_FsError_FsNotDir of (string) | C_FsError_FsIsDir of (string) | C_FsError_FsExists of (string) | C_FsError_FsIo of (string)
and t_FsErrorOp = C_FsErrorOp_FsFail of (t_FsError)

# 88 "Base/Effect/Fs.vuna"
let v_fsFail = (fun (n : string) (e : t_FsError) -> (((((B_dEffect_dCore.v_sendCoreId "fs-error") n) 1044473165) (dtp_effectId n)) (C_FsErrorOp_FsFail (e))))

# 88 "Base/Effect/Fs.vuna"
let v_fsFail_u_udirect = (fun (n : string) (e : t_FsError) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs-error") n) 1044473165) (dtp_effectId n)) (C_FsErrorOp_FsFail (e)))) _u_ueffTok))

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
let v_fsReadFile_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFile (p)))) _u_ueffTok))

# 128 "Base/Effect/Fs.vuna"
let v_fsReadFileRange = (fun (n : string) (p : string) (offset : int) (length : int) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFileRange (p, offset, length))))

# 128 "Base/Effect/Fs.vuna"
let v_fsReadFileRange_u_udirect = (fun (n : string) (p : string) (offset : int) (length : int) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadFileRange (p, offset, length)))) _u_ueffTok))

# 140 "Base/Effect/Fs.vuna"
let v_fsChunkStep = (fun (dtb_u_u31 : string) (dtb_u_u34 : (string, int, int) B_dData_dTuple.t_Tuple3) -> (match dtb_u_u34 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u35; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u36; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u37 } -> (Obj.repr ((fun (dtb_u_u42 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u45 = (((((v_fsReadFileRange_u_udirect dtb_u_u31) dtb_u_u35) dtb_u_u36) dtb_u_u37) dtb_u_u42) in (if ((String.length dtb_u_u45) <= 0) then (let dtb_u_u47 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u34 } in dtb_u_u47) else (let dtb_u_u50 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u45)); B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u35; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u36 + (String.length dtb_u_u45)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u37 } } in dtb_u_u50))))))
  | _ -> failwith "DT: impossible branch"
))

# 140 "Base/Effect/Fs.vuna"
let v_fsChunkStep_u_udirect = (fun (n : string) (mc0 : (string, int, int) B_dData_dTuple.t_Tuple3) _u_ueffTok -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u35; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u36; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u37 } -> (let dtb_u_u45 = (((((v_fsReadFileRange_u_udirect n) dtb_u_u35) dtb_u_u36) dtb_u_u37) _u_ueffTok) in (if ((String.length dtb_u_u45) <= 0) then (let dtb_u_u47 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 } in dtb_u_u47) else (let dtb_u_u50 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u45)); B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u35; B_dData_dTuple.f_Tuple3_t3_u1 = (dtb_u_u36 + (String.length dtb_u_u45)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u37 } } in dtb_u_u50)))
  | _ -> failwith "DT: impossible branch"
))

# 136 "Base/Effect/Fs.vuna"
let v_fsFileCursor = (fun (dtb_u_u52 : string) (dtb_u_u55 : string) (dtb_u_u56 : int) -> (let dtb_u_u58 = ((B_dEffect_dCursor.v_cursorOfState { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u55; B_dData_dTuple.f_Tuple3_t3_u1 = 0; B_dData_dTuple.f_Tuple3_t3_u2 = (if (dtb_u_u56 <= 0) then 65536 else dtb_u_u56) }) (v_fsChunkStep dtb_u_u52)) in (Obj.repr ((fun (dtb_u_u59 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u58)))))

# 136 "Base/Effect/Fs.vuna"
let v_fsFileCursor_u_udirect = (fun (n : string) (path : string) (chunk : int) _u_ueffTok -> (let dtb_u_u58 = ((B_dEffect_dCursor.v_cursorOfState { B_dData_dTuple.f_Tuple3_t3_u0 = path; B_dData_dTuple.f_Tuple3_t3_u1 = 0; B_dData_dTuple.f_Tuple3_t3_u2 = (if (chunk <= 0) then 65536 else chunk) }) (v_fsChunkStep n)) in dtb_u_u58))

# 150 "Base/Effect/Fs.vuna"
let v_fsWriteFile = (fun (n : string) (p : string) (s : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFile (p, s))))

# 150 "Base/Effect/Fs.vuna"
let v_fsWriteFile_u_udirect = (fun (n : string) (p : string) (s : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFile (p, s)))) _u_ueffTok))

# 156 "Base/Effect/Fs.vuna"
let v_fsWriteFileAtomic = (fun (n : string) (p : string) (s : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFileAtomic (p, s))))

# 156 "Base/Effect/Fs.vuna"
let v_fsWriteFileAtomic_u_udirect = (fun (n : string) (p : string) (s : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_WriteFileAtomic (p, s)))) _u_ueffTok))

# 162 "Base/Effect/Fs.vuna"
let v_fsReadDir = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadDir (p))))

# 162 "Base/Effect/Fs.vuna"
let v_fsReadDir_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_ReadDir (p)))) _u_ueffTok))

# 168 "Base/Effect/Fs.vuna"
let v_fsIsDirectory = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_IsDirectory (p))))

# 168 "Base/Effect/Fs.vuna"
let v_fsIsDirectory_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_IsDirectory (p)))) _u_ueffTok))

# 174 "Base/Effect/Fs.vuna"
let v_fsMakeDir = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDir (p))))

# 174 "Base/Effect/Fs.vuna"
let v_fsMakeDir_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDir (p)))) _u_ueffTok))

# 180 "Base/Effect/Fs.vuna"
let v_fsRemoveFile = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveFile (p))))

# 180 "Base/Effect/Fs.vuna"
let v_fsRemoveFile_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveFile (p)))) _u_ueffTok))

# 186 "Base/Effect/Fs.vuna"
let v_fsFileExists = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileExists (p))))

# 186 "Base/Effect/Fs.vuna"
let v_fsFileExists_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileExists (p)))) _u_ueffTok))

# 190 "Base/Effect/Fs.vuna"
let v_fsFileMtime = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileMtime (p))))

# 190 "Base/Effect/Fs.vuna"
let v_fsFileMtime_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileMtime (p)))) _u_ueffTok))

# 194 "Base/Effect/Fs.vuna"
let v_fsFileSize = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileSize (p))))

# 194 "Base/Effect/Fs.vuna"
let v_fsFileSize_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_FileSize (p)))) _u_ueffTok))

# 198 "Base/Effect/Fs.vuna"
let v_fsRemoveTree = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveTree (p))))

# 198 "Base/Effect/Fs.vuna"
let v_fsRemoveTree_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_RemoveTree (p)))) _u_ueffTok))

# 202 "Base/Effect/Fs.vuna"
let v_fsRename = (fun (n : string) (src : string) (dst : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Rename (src, dst))))

# 202 "Base/Effect/Fs.vuna"
let v_fsRename_u_udirect = (fun (n : string) (src : string) (dst : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Rename (src, dst)))) _u_ueffTok))

# 206 "Base/Effect/Fs.vuna"
let v_fsSymlink = (fun (n : string) (target : string) (link : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Symlink (target, link))))

# 206 "Base/Effect/Fs.vuna"
let v_fsSymlink_u_udirect = (fun (n : string) (target : string) (link : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_Symlink (target, link)))) _u_ueffTok))

# 210 "Base/Effect/Fs.vuna"
let v_fsMakeDirExclusive = (fun (n : string) (p : string) -> (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDirExclusive (p))))

# 210 "Base/Effect/Fs.vuna"
let v_fsMakeDirExclusive_u_udirect = (fun (n : string) (p : string) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs") n) 371381598) (dtp_effectId n)) (C_FsOp_MakeDirExclusive (p)))) _u_ueffTok))

# 214 "Base/Effect/Fs.vuna"
let v_handleFs = (fun (n : string) ret opH comp -> (((((((B_dEffect_dCore.v_handleCoreId "fs") n) 371381598) (dtp_effectId n)) ret) (Obj.magic opH)) comp))

# 214 "Base/Effect/Fs.vuna"
let v_handleFs_u_udirect = (fun (n : string) ret opH comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreId "fs") n) 371381598) (dtp_effectId n)) ret) (Obj.magic opH)) comp)) _u_ueffTok))

# 221 "Base/Effect/Fs.vuna"
let v_fsHostStatus = (B_dEffect_dHost.v_hostSync (Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (dtp_hostStatus ()))))

# 225 "Base/Effect/Fs.vuna"
let v_fsFailAt = (fun (e : t_FsError) -> (((((B_dEffect_dCore.v_sendCoreId "fs-error") "fs-error") 1044473165) 1044473165) (C_FsErrorOp_FsFail (e))))

# 225 "Base/Effect/Fs.vuna"
let v_fsFailAt_u_udirect = (fun (e : t_FsError) _u_ueffTok -> ((Obj.magic (((((B_dEffect_dCore.v_sendCoreId "fs-error") "fs-error") 1044473165) 1044473165) (C_FsErrorOp_FsFail (e)))) _u_ueffTok))

# 229 "Base/Effect/Fs.vuna"
let v_fsOpHIOHost = (fun (dtb_u_u131 : t_FsOp) dtb_u_u132 -> (match dtb_u_u131 with
  | C_FsOp_ReadFile (dtb_u_u133) -> (Obj.repr ((fun (dtb_u_u138 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u141 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFile dtio_0)) dtb_u_u133)) dtb_u_u138) in (let dtb_u_u147 = Obj.obj (v_fsHostStatus) in (let dtb_u_u149 = (dtb_u_u147 dtb_u_u138) in (if (dtb_u_u149 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("readFile " ^ dtb_u_u133)) dtb_u_u149))) dtb_u_u138) else ((Obj.magic ((Obj.magic dtb_u_u132) dtb_u_u141)) dtb_u_u138))))))))
  | C_FsOp_ReadFileRange (dtb_u_u150, dtb_u_u151, dtb_u_u152) -> (Obj.repr ((fun (dtb_u_u157 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u160 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFileRange dtio_0 dtio_1 dtio_2)) dtb_u_u150) dtb_u_u151) dtb_u_u152)) dtb_u_u157) in (let dtb_u_u166 = Obj.obj (v_fsHostStatus) in (let dtb_u_u168 = (dtb_u_u166 dtb_u_u157) in (if (dtb_u_u168 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("readFileRange " ^ dtb_u_u150)) dtb_u_u168))) dtb_u_u157) else ((Obj.magic ((Obj.magic dtb_u_u132) dtb_u_u160)) dtb_u_u157))))))))
  | C_FsOp_WriteFile (dtb_u_u169, dtb_u_u170) -> (Obj.repr ((fun (dtb_u_u175 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u178 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFile dtio_0 dtio_1)) dtb_u_u169) dtb_u_u170)) dtb_u_u175) in (let dtb_u_u184 = Obj.obj (v_fsHostStatus) in (let dtb_u_u186 = (dtb_u_u184 dtb_u_u175) in (if (dtb_u_u186 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("writeFile " ^ dtb_u_u169)) dtb_u_u186))) dtb_u_u175) else ((Obj.magic ((Obj.magic dtb_u_u132) (bi_natFromInt (String.length dtb_u_u170)))) dtb_u_u175))))))))
  | C_FsOp_WriteFileAtomic (dtb_u_u187, dtb_u_u188) -> (Obj.repr ((fun (dtb_u_u193 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u196 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFileAtomic dtio_0 dtio_1)) dtb_u_u187) dtb_u_u188)) dtb_u_u193) in (let dtb_u_u202 = Obj.obj (v_fsHostStatus) in (let dtb_u_u204 = (dtb_u_u202 dtb_u_u193) in (if (dtb_u_u204 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("writeFileAtomic " ^ dtb_u_u187)) dtb_u_u204))) dtb_u_u193) else ((Obj.magic ((Obj.magic dtb_u_u132) (String.length dtb_u_u188))) dtb_u_u193))))))))
  | C_FsOp_ReadDir (dtb_u_u205) -> (Obj.repr ((fun (dtb_u_u210 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u213 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun p -> B_dData_dList.dtp_listOf (dtp_tryReadDir p)) dtio_0)) dtb_u_u205)) dtb_u_u210) in (let dtb_u_u219 = Obj.obj (v_fsHostStatus) in (let dtb_u_u221 = (dtb_u_u219 dtb_u_u210) in (if (dtb_u_u221 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("readDir " ^ dtb_u_u205)) dtb_u_u221))) dtb_u_u210) else ((Obj.magic ((Obj.magic dtb_u_u132) (v_sortEntries dtb_u_u213))) dtb_u_u210))))))))
  | C_FsOp_IsDirectory (dtb_u_u222) -> (Obj.repr ((fun (dtb_u_u227 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u230 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryIsDirectory dtio_0)) dtb_u_u222)) dtb_u_u227) in (let dtb_u_u236 = Obj.obj (v_fsHostStatus) in (let dtb_u_u238 = (dtb_u_u236 dtb_u_u227) in (if (dtb_u_u238 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("isDirectory " ^ dtb_u_u222)) dtb_u_u238))) dtb_u_u227) else ((Obj.magic ((Obj.magic dtb_u_u132) dtb_u_u230)) dtb_u_u227))))))))
  | C_FsOp_MakeDir (dtb_u_u239) -> (Obj.repr ((fun (dtb_u_u244 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u247 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDir dtio_0)) dtb_u_u239)) dtb_u_u244) in (let dtb_u_u253 = Obj.obj (v_fsHostStatus) in (let dtb_u_u255 = (dtb_u_u253 dtb_u_u244) in (if (dtb_u_u255 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("makeDir " ^ dtb_u_u239)) dtb_u_u255))) dtb_u_u244) else ((Obj.magic ((Obj.magic dtb_u_u132) 0)) dtb_u_u244))))))))
  | C_FsOp_RemoveFile (dtb_u_u256) -> (Obj.repr ((fun (dtb_u_u261 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u264 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveFile dtio_0)) dtb_u_u256)) dtb_u_u261) in (let dtb_u_u270 = Obj.obj (v_fsHostStatus) in (let dtb_u_u272 = (dtb_u_u270 dtb_u_u261) in (if (dtb_u_u272 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("removeFile " ^ dtb_u_u256)) dtb_u_u272))) dtb_u_u261) else ((Obj.magic ((Obj.magic dtb_u_u132) 0)) dtb_u_u261))))))))
  | C_FsOp_RemoveTree (dtb_u_u273) -> (Obj.repr ((fun (dtb_u_u278 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u281 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveTree dtio_0)) dtb_u_u273)) dtb_u_u278) in (let dtb_u_u287 = Obj.obj (v_fsHostStatus) in (let dtb_u_u289 = (dtb_u_u287 dtb_u_u278) in (if (dtb_u_u289 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("removeTree " ^ dtb_u_u273)) dtb_u_u289))) dtb_u_u278) else ((Obj.magic ((Obj.magic dtb_u_u132) 0)) dtb_u_u278))))))))
  | C_FsOp_Rename (dtb_u_u290, dtb_u_u291) -> (Obj.repr ((fun (dtb_u_u296 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u299 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRename dtio_0 dtio_1)) dtb_u_u290) dtb_u_u291)) dtb_u_u296) in (let dtb_u_u305 = Obj.obj (v_fsHostStatus) in (let dtb_u_u307 = (dtb_u_u305 dtb_u_u296) in (if (dtb_u_u307 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode (String.concat "" ["rename "; dtb_u_u290; " -> "; dtb_u_u291])) dtb_u_u307))) dtb_u_u296) else ((Obj.magic ((Obj.magic dtb_u_u132) 0)) dtb_u_u296))))))))
  | C_FsOp_Symlink (dtb_u_u308, dtb_u_u309) -> (Obj.repr ((fun (dtb_u_u314 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u317 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_trySymlink dtio_0 dtio_1)) dtb_u_u308) dtb_u_u309)) dtb_u_u314) in (let dtb_u_u323 = Obj.obj (v_fsHostStatus) in (let dtb_u_u325 = (dtb_u_u323 dtb_u_u314) in (if (dtb_u_u325 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode (String.concat "" ["symlink "; dtb_u_u308; " -> "; dtb_u_u309])) dtb_u_u325))) dtb_u_u314) else ((Obj.magic ((Obj.magic dtb_u_u132) 0)) dtb_u_u314))))))))
  | C_FsOp_MakeDirExclusive (dtb_u_u326) -> (Obj.repr ((fun (dtb_u_u331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u334 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDirExclusive dtio_0)) dtb_u_u326)) dtb_u_u331) in (let dtb_u_u340 = Obj.obj (v_fsHostStatus) in (let dtb_u_u342 = (dtb_u_u340 dtb_u_u331) in (if (dtb_u_u342 = 0) then ((Obj.magic ((Obj.magic dtb_u_u132) true)) dtb_u_u331) else (if (dtb_u_u342 = 6) then ((Obj.magic ((Obj.magic dtb_u_u132) false)) dtb_u_u331) else ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("makeDirExclusive " ^ dtb_u_u326)) dtb_u_u342))) dtb_u_u331)))))))))
  | C_FsOp_FileExists (dtb_u_u343) -> (Obj.repr ((fun (dtb_u_u348 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u351 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileExists dtio_0)) dtb_u_u343)) dtb_u_u348) in ((Obj.magic ((Obj.magic dtb_u_u132) dtb_u_u351)) dtb_u_u348)))))
  | C_FsOp_FileMtime (dtb_u_u352) -> (Obj.repr ((fun (dtb_u_u357 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u360 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileMtime dtio_0)) dtb_u_u352)) dtb_u_u357) in (let dtb_u_u366 = Obj.obj (v_fsHostStatus) in (let dtb_u_u368 = (dtb_u_u366 dtb_u_u357) in (if (dtb_u_u368 <> 0) then ((Obj.magic ((Obj.magic dtb_u_u132) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u357) else ((Obj.magic ((Obj.magic dtb_u_u132) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u360)))) dtb_u_u357))))))))
  | C_FsOp_FileSize (dtb_u_u369) -> (Obj.repr ((fun (dtb_u_u374 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u375 = Obj.obj ((((fun dtb_u_u379 dtb_u_u380 -> (Obj.repr ((fun (dtb_u_u381 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u382 = Obj.obj (dtb_u_u380) in (dtb_u_u379 (dtb_u_u382 dtb_u_u381))))))) bi_natFromInt) (B_dEffect_dHost.v_hostSync ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileSize dtio_0)) dtb_u_u369)))) in (let dtb_u_u383 = (dtb_u_u375 dtb_u_u374) in (let dtb_u_u389 = Obj.obj (v_fsHostStatus) in (let dtb_u_u391 = (dtb_u_u389 dtb_u_u374) in (if (dtb_u_u391 <> 0) then ((Obj.magic ((Obj.magic dtb_u_u132) B_dData_dMaybe.C_Maybe_Nothing)) dtb_u_u374) else ((Obj.magic ((Obj.magic dtb_u_u132) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u383)))) dtb_u_u374)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 229 "Base/Effect/Fs.vuna"
let v_fsOpHIOHost_u_udirect = (fun (op : t_FsOp) k _u_ueffTok -> (match op with
  | C_FsOp_ReadFile (dtb_u_u133) -> (let dtb_u_u141 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFile dtio_0)) dtb_u_u133)) _u_ueffTok) in (let dtb_u_u147 = Obj.obj (v_fsHostStatus) in (let dtb_u_u149 = (dtb_u_u147 _u_ueffTok) in (if (dtb_u_u149 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("readFile " ^ dtb_u_u133)) dtb_u_u149))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u141)) _u_ueffTok)))))
  | C_FsOp_ReadFileRange (dtb_u_u150, dtb_u_u151, dtb_u_u152) -> (let dtb_u_u160 = ((B_dEffect_dHost.v_hostSync_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryReadFileRange dtio_0 dtio_1 dtio_2)) dtb_u_u150) dtb_u_u151) dtb_u_u152)) _u_ueffTok) in (let dtb_u_u166 = Obj.obj (v_fsHostStatus) in (let dtb_u_u168 = (dtb_u_u166 _u_ueffTok) in (if (dtb_u_u168 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("readFileRange " ^ dtb_u_u150)) dtb_u_u168))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u160)) _u_ueffTok)))))
  | C_FsOp_WriteFile (dtb_u_u169, dtb_u_u170) -> (let dtb_u_u178 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFile dtio_0 dtio_1)) dtb_u_u169) dtb_u_u170)) _u_ueffTok) in (let dtb_u_u184 = Obj.obj (v_fsHostStatus) in (let dtb_u_u186 = (dtb_u_u184 _u_ueffTok) in (if (dtb_u_u186 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("writeFile " ^ dtb_u_u169)) dtb_u_u186))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (bi_natFromInt (String.length dtb_u_u170)))) _u_ueffTok)))))
  | C_FsOp_WriteFileAtomic (dtb_u_u187, dtb_u_u188) -> (let dtb_u_u196 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryWriteFileAtomic dtio_0 dtio_1)) dtb_u_u187) dtb_u_u188)) _u_ueffTok) in (let dtb_u_u202 = Obj.obj (v_fsHostStatus) in (let dtb_u_u204 = (dtb_u_u202 _u_ueffTok) in (if (dtb_u_u204 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("writeFileAtomic " ^ dtb_u_u187)) dtb_u_u204))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (String.length dtb_u_u188))) _u_ueffTok)))))
  | C_FsOp_ReadDir (dtb_u_u205) -> (let dtb_u_u213 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> (fun p -> B_dData_dList.dtp_listOf (dtp_tryReadDir p)) dtio_0)) dtb_u_u205)) _u_ueffTok) in (let dtb_u_u219 = Obj.obj (v_fsHostStatus) in (let dtb_u_u221 = (dtb_u_u219 _u_ueffTok) in (if (dtb_u_u221 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("readDir " ^ dtb_u_u205)) dtb_u_u221))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (v_sortEntries dtb_u_u213))) _u_ueffTok)))))
  | C_FsOp_IsDirectory (dtb_u_u222) -> (let dtb_u_u230 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryIsDirectory dtio_0)) dtb_u_u222)) _u_ueffTok) in (let dtb_u_u236 = Obj.obj (v_fsHostStatus) in (let dtb_u_u238 = (dtb_u_u236 _u_ueffTok) in (if (dtb_u_u238 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("isDirectory " ^ dtb_u_u222)) dtb_u_u238))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) dtb_u_u230)) _u_ueffTok)))))
  | C_FsOp_MakeDir (dtb_u_u239) -> (let dtb_u_u247 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDir dtio_0)) dtb_u_u239)) _u_ueffTok) in (let dtb_u_u253 = Obj.obj (v_fsHostStatus) in (let dtb_u_u255 = (dtb_u_u253 _u_ueffTok) in (if (dtb_u_u255 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("makeDir " ^ dtb_u_u239)) dtb_u_u255))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_RemoveFile (dtb_u_u256) -> (let dtb_u_u264 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveFile dtio_0)) dtb_u_u256)) _u_ueffTok) in (let dtb_u_u270 = Obj.obj (v_fsHostStatus) in (let dtb_u_u272 = (dtb_u_u270 _u_ueffTok) in (if (dtb_u_u272 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("removeFile " ^ dtb_u_u256)) dtb_u_u272))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_RemoveTree (dtb_u_u273) -> (let dtb_u_u281 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRemoveTree dtio_0)) dtb_u_u273)) _u_ueffTok) in (let dtb_u_u287 = Obj.obj (v_fsHostStatus) in (let dtb_u_u289 = (dtb_u_u287 _u_ueffTok) in (if (dtb_u_u289 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("removeTree " ^ dtb_u_u273)) dtb_u_u289))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_Rename (dtb_u_u290, dtb_u_u291) -> (let dtb_u_u299 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryRename dtio_0 dtio_1)) dtb_u_u290) dtb_u_u291)) _u_ueffTok) in (let dtb_u_u305 = Obj.obj (v_fsHostStatus) in (let dtb_u_u307 = (dtb_u_u305 _u_ueffTok) in (if (dtb_u_u307 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode (String.concat "" ["rename "; dtb_u_u290; " -> "; dtb_u_u291])) dtb_u_u307))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_Symlink (dtb_u_u308, dtb_u_u309) -> (let dtb_u_u317 = ((B_dEffect_dHost.v_hostSync_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_trySymlink dtio_0 dtio_1)) dtb_u_u308) dtb_u_u309)) _u_ueffTok) in (let dtb_u_u323 = Obj.obj (v_fsHostStatus) in (let dtb_u_u325 = (dtb_u_u323 _u_ueffTok) in (if (dtb_u_u325 <> 0) then ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode (String.concat "" ["symlink "; dtb_u_u308; " -> "; dtb_u_u309])) dtb_u_u325))) _u_ueffTok) else ((Obj.magic ((Obj.magic k) 0)) _u_ueffTok)))))
  | C_FsOp_MakeDirExclusive (dtb_u_u326) -> (let dtb_u_u334 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_tryMakeDirExclusive dtio_0)) dtb_u_u326)) _u_ueffTok) in (let dtb_u_u340 = Obj.obj (v_fsHostStatus) in (let dtb_u_u342 = (dtb_u_u340 _u_ueffTok) in (if (dtb_u_u342 = 0) then ((Obj.magic ((Obj.magic k) true)) _u_ueffTok) else (if (dtb_u_u342 = 6) then ((Obj.magic ((Obj.magic k) false)) _u_ueffTok) else ((Obj.magic (v_fsFailAt ((v_fsErrorOfCode ("makeDirExclusive " ^ dtb_u_u326)) dtb_u_u342))) _u_ueffTok))))))
  | C_FsOp_FileExists (dtb_u_u343) -> (let dtb_u_u351 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileExists dtio_0)) dtb_u_u343)) _u_ueffTok) in ((Obj.magic ((Obj.magic k) dtb_u_u351)) _u_ueffTok))
  | C_FsOp_FileMtime (dtb_u_u352) -> (let dtb_u_u360 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileMtime dtio_0)) dtb_u_u352)) _u_ueffTok) in (let dtb_u_u366 = Obj.obj (v_fsHostStatus) in (let dtb_u_u368 = (dtb_u_u366 _u_ueffTok) in (if (dtb_u_u368 <> 0) then ((Obj.magic ((Obj.magic k) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u360)))) _u_ueffTok)))))
  | C_FsOp_FileSize (dtb_u_u369) -> (let dtb_u_u375 = Obj.obj ((((fun dtb_u_u379 dtb_u_u380 -> (Obj.repr ((fun (dtb_u_u381 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u382 = Obj.obj (dtb_u_u380) in (dtb_u_u379 (dtb_u_u382 dtb_u_u381))))))) bi_natFromInt) (B_dEffect_dHost.v_hostSync ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_fileSize dtio_0)) dtb_u_u369)))) in (let dtb_u_u383 = (dtb_u_u375 _u_ueffTok) in (let dtb_u_u389 = Obj.obj (v_fsHostStatus) in (let dtb_u_u391 = (dtb_u_u389 _u_ueffTok) in (if (dtb_u_u391 <> 0) then ((Obj.magic ((Obj.magic k) B_dData_dMaybe.C_Maybe_Nothing)) _u_ueffTok) else ((Obj.magic ((Obj.magic k) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u383)))) _u_ueffTok))))))
  | _ -> failwith "DT: impossible branch"
))

# 313 "Base/Effect/Fs.vuna"
let v_handleFsHostHost = (fun (dtb_u_u394 : string) dtb_u_u395 -> (((((((B_dEffect_dCore.v_handleCoreAtId "fs") dtb_u_u394) 371381598) (dtp_effectId dtb_u_u394)) (fun dtb_u_u396 -> (let dtb_u_u398 = (Obj.magic dtb_u_u396) in (Obj.repr ((fun (dtb_u_u399 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u398)))))) v_fsOpHIOHost) dtb_u_u395))

# 313 "Base/Effect/Fs.vuna"
let v_handleFsHostHost_u_udirect = (fun (n : string) comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreAtId "fs") n) 371381598) (dtp_effectId n)) (fun dtb_u_u396 -> (let dtb_u_u398 = (Obj.magic dtb_u_u396) in (Obj.repr ((fun (dtb_u_u399 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u398)))))) v_fsOpHIOHost) comp)) _u_ueffTok))

# 319 "Base/Effect/Fs.vuna"
let v_runFsHost = (fun comp -> (B_dEffect_dCore.v_joinEff ((v_handleFsHostHost "default") comp)))

# 319 "Base/Effect/Fs.vuna"
let v_runFsHost_u_udirect = (fun comp _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_joinEff ((v_handleFsHostHost "default") comp))) _u_ueffTok))

# 323 "Base/Effect/Fs.vuna"
let v_fsErrorRet = (fun a -> (B_dData_dResult.C_Result_Ok (a)))

# 327 "Base/Effect/Fs.vuna"
let v_fsErrorOpHR = (fun (op : t_FsErrorOp) _u -> (match op with
  | C_FsErrorOp_FsFail (dtb__92) -> (B_dData_dResult.C_Result_Err ((v_fsErrorText dtb__92)))
  | _ -> failwith "DT: impossible branch"
))

# 333 "Base/Effect/Fs.vuna"
let v_runFsError = (fun (n : string) comp -> (((((((B_dEffect_dCore.v_handleCoreAtId "fs-error") n) 1044473165) (dtp_effectId n)) v_fsErrorRet) v_fsErrorOpHR) comp))

# 333 "Base/Effect/Fs.vuna"
let v_runFsError_u_udirect = (fun (n : string) comp _u_ueffTok -> ((Obj.magic (((((((B_dEffect_dCore.v_handleCoreAtId "fs-error") n) 1044473165) (dtp_effectId n)) v_fsErrorRet) v_fsErrorOpHR) comp)) _u_ueffTok))

# 338 "Base/Effect/Fs.vuna"
let v_runFsIn = (fun dtb_u_u416 -> (Obj.repr ((fun (dtb_u_u421 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u424 = (((v_handleFsHostHost_u_udirect "default") dtb_u_u416) dtb_u_u421) in ((Obj.magic (B_dEffect_dCore.v_raise ((v_runFsError "fs-error") dtb_u_u424))) dtb_u_u421))))))

# 338 "Base/Effect/Fs.vuna"
let v_runFsIn_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u424 = (((v_handleFsHostHost_u_udirect "default") comp) _u_ueffTok) in ((Obj.magic (B_dEffect_dCore.v_raise ((v_runFsError "fs-error") dtb_u_u424))) _u_ueffTok)))

# 344 "Base/Effect/Fs.vuna"
let v_runFsResult = (fun comp -> ((v_runFsError "fs-error") (v_runFsHost comp)))

# 344 "Base/Effect/Fs.vuna"
let v_runFsResult_u_udirect = (fun comp _u_ueffTok -> ((Obj.magic ((v_runFsError "fs-error") (v_runFsHost comp))) _u_ueffTok))

# 348 "Base/Effect/Fs.vuna"
let v_runFsErrorHost = (fun dtb_u_u429 -> (Obj.repr ((fun (dtb_u_u434 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u437 = (((v_runFsError_u_udirect "fs-error") dtb_u_u429) dtb_u_u434) in (match dtb_u_u437 with
  | B_dData_dResult.C_Result_Ok (dtb_u_u438) -> (let dtb_u_u440 = dtb_u_u438 in dtb_u_u440)
  | B_dData_dResult.C_Result_Err (dtb_u_u442) -> (let dtb_u_u450 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_eprint dtio_0)) (String.concat "" ["vuna: "; dtb_u_u442; "\n"]))) dtb_u_u434) in (let dtb_u_u458 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_exit dtio_0)) 1)) dtb_u_u434) in ((Obj.magic (
# 357 "Base/Effect/Fs.vuna"
try ((fun msg -> failwith msg) "unreachable: fs error handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Fs.vuna:357:11" dt_at_exn)) dtb_u_u434)))
  | _ -> failwith "DT: impossible branch"
))))))

# 348 "Base/Effect/Fs.vuna"
let v_runFsErrorHost_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u437 = (((v_runFsError_u_udirect "fs-error") comp) _u_ueffTok) in (match dtb_u_u437 with
  | B_dData_dResult.C_Result_Ok (dtb_u_u438) -> (let dtb_u_u440 = dtb_u_u438 in dtb_u_u440)
  | B_dData_dResult.C_Result_Err (dtb_u_u442) -> (let dtb_u_u450 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_eprint dtio_0)) (String.concat "" ["vuna: "; dtb_u_u442; "\n"]))) _u_ueffTok) in (let dtb_u_u458 = ((B_dEffect_dHost.v_hostSync_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_exit dtio_0)) 1)) _u_ueffTok) in ((Obj.magic (
# 357 "Base/Effect/Fs.vuna"
try ((fun msg -> failwith msg) "unreachable: fs error handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Fs.vuna:357:11" dt_at_exn)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))
