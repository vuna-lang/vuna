open Vuna_runtime
# 34 "Vuna/Compiler/Driver/Target.vuna"
let v_backendBinaryName = (fun (target : string) -> ("vuna-target-" ^ target))

# 44 "Vuna/Compiler/Driver/Target.vuna"
let v_dropLast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> (B_dData_dList.v_reverse ((B_dData_dList.v_drop 1) (B_dData_dList.v_reverse mc0)))
))

# 48 "Vuna/Compiler/Driver/Target.vuna"
let v_joinPathSlash = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "/"
  | _ -> ((B_dData_dString.v_join "/") mc0)
))

# 38 "Vuna/Compiler/Driver/Target.vuna"
let v_dirOf = (fun (path : string) -> (match ((B_dData_dString.v_split "/") path) with
  | B_dData_dList.C_List_Nil -> "."
  | dtb__0 -> (v_joinPathSlash (v_dropLast dtb__0))
))

# 60 "Vuna/Compiler/Driver/Target.vuna"
let v_execDirs = (fun (s : string) -> (if (s = "") then B_dData_dList.C_List_Nil else ((B_dData_dString.v_split ":") s)))

# 104 "Vuna/Compiler/Driver/Target.vuna"
let v_stripLocProgram = Vuna_dIr_dSynthetic.v_stripRtLocsProgram

# 124 "Vuna/Compiler/Driver/Target.vuna"
let rec v_isDurationTextGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : bool) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1, dtb__2) -> (if (if (dtb__1 >= 48) then (dtb__1 <= 57) else false) then (((v_isDurationTextGo dtb__2) true) mc2) else (if (if (dtb__1 = 46) then (B_dData_dBool.v_not mc2) else false) then (((v_isDurationTextGo dtb__2) mc1) true) else false))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Driver/Target.vuna"
let v_isDurationText = (fun (s : string) -> (if (s = "") then false else (((v_isDurationTextGo (B_dData_dList.dtp_unpack s)) false) false)))

# 114 "Vuna/Compiler/Driver/Target.vuna"
let v_pluginTimeoutEff = (fun (dtb_u_u13 : string) -> (Obj.repr ((fun (dtb_u_u20 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u23 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u13) "VUNA_PLUGIN_TIMEOUT") dtb_u_u20) in (let dtb_u_u25 = (if (v_isDurationText dtb_u_u23) then dtb_u_u23 else "300") in dtb_u_u25))))))

# 114 "Vuna/Compiler/Driver/Target.vuna"
let v_pluginTimeoutEff_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u23 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_PLUGIN_TIMEOUT") _u_ueffTok) in (let dtb_u_u25 = (if (v_isDurationText dtb_u_u23) then dtb_u_u23 else "300") in dtb_u_u25)))

# 132 "Vuna/Compiler/Driver/Target.vuna"
let v_hasTimeoutCmd = (fun (dtb_u_u27 : string) -> (Obj.repr ((fun (dtb_u_u34 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u37 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u27) ".") (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("-c", (B_dData_dList.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", B_dData_dList.C_List_Nil))))))) dtb_u_u34) in (let dtb_u_u39 = (dtb_u_u37 = 0) in dtb_u_u39))))))

# 132 "Vuna/Compiler/Driver/Target.vuna"
let v_hasTimeoutCmd_u_udirect = (fun (nProcess : string) _u_ueffTok -> (let dtb_u_u37 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) ".") (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("-c", (B_dData_dList.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", B_dData_dList.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u39 = (dtb_u_u37 = 0) in dtb_u_u39)))

# 138 "Vuna/Compiler/Driver/Target.vuna"
let v_pluginTimedOutDiag = (fun (target : string) (duration : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName target); "` timed out after "; duration; "s (raise or disable with VUNA_PLUGIN_TIMEOUT)"])))

# 153 "Vuna/Compiler/Driver/Target.vuna"
let v_pluginTimedOutPath = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-plugin-timeout-"; target]))

# 202 "Vuna/Compiler/Driver/Target.vuna"
let v_decodedDiags = (fun (payload : string) -> (match (Base_dDiagnostic_dCodec.v_decDiagnostics payload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Driver/Target.vuna"
let v_firstDiagOr = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName mc1); "` failed with exit code "; (string_of_int mc2)]))
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Driver/Target.vuna"
let v_missingBackendDiag = (fun (target : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend plugin `"; (v_backendBinaryName target); "` is not installed (expected next to `vuna`)"])))

# 228 "Vuna/Compiler/Driver/Target.vuna"
let v_splitNames = (fun (payload : string) -> ((B_dData_dList.v_filter (fun (s : string) -> (s <> ""))) ((B_dData_dString.v_split "\n") payload)))

# 231 "Vuna/Compiler/Driver/Target.vuna"
let v_backendPath = (fun (dir : string) (target : string) -> (String.concat "" [dir; "/"; (v_backendBinaryName target)]))

# 63 "Vuna/Compiler/Driver/Target.vuna"
let rec v_searchBackend = (fun (dtb_u_u57 : string) (dtb_u_u58 : string) (dtb_u_u62 : string B_dData_dList.t_List) (dtb_u_u63 : string) -> (match dtb_u_u62 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u64, dtb_u_u65) -> (if (dtb_u_u64 = "") then ((((v_searchBackend dtb_u_u57) dtb_u_u58) dtb_u_u65) dtb_u_u63) else (Obj.repr ((fun (dtb_u_u70 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u73 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u58) ((v_backendPath dtb_u_u64) dtb_u_u63)) dtb_u_u70) in (if dtb_u_u73 then (let dtb_u_u75 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u64) dtb_u_u63))) in dtb_u_u75) else (((((v_searchBackend_u_udirect dtb_u_u57) dtb_u_u58) dtb_u_u65) dtb_u_u63) dtb_u_u70)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u78 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u79 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u78))))
  | _ -> failwith "DT: impossible branch"
))
# 63 "Vuna/Compiler/Driver/Target.vuna"
and v_searchBackend_u_udirect = (fun (nEnv : string) (nFs : string) (mc0 : string B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u64, dtb_u_u65) -> (if (dtb_u_u64 = "") then (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u65) mc1) _u_ueffTok) else (let dtb_u_u73 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_backendPath dtb_u_u64) mc1)) _u_ueffTok) in (if dtb_u_u73 then (let dtb_u_u75 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u64) mc1))) in dtb_u_u75) else (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u65) mc1) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u78 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u78)
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Driver/Target.vuna"
let v_findBackend = (fun (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u85 : string) -> (Obj.repr ((fun (dtb_u_u90 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u93 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u80) dtb_u_u90) in (let dtb_u_u101 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u80) "VUNA_EXEC_PATH") dtb_u_u90) in (((((v_searchBackend_u_udirect dtb_u_u80) dtb_u_u81) ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ((v_dirOf dtb_u_u93), B_dData_dList.C_List_Nil))) (v_execDirs dtb_u_u101))) dtb_u_u85) dtb_u_u90)))))))

# 53 "Vuna/Compiler/Driver/Target.vuna"
let v_findBackend_u_udirect = (fun (nEnv : string) (nFs : string) (target : string) _u_ueffTok -> (let dtb_u_u93 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u101 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_EXEC_PATH") _u_ueffTok) in (((((v_searchBackend_u_udirect nEnv) nFs) ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ((v_dirOf dtb_u_u93), B_dData_dList.C_List_Nil))) (v_execDirs dtb_u_u101))) target) _u_ueffTok))))

# 234 "Vuna/Compiler/Driver/Target.vuna"
let v_irPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-ir-"; target]))

# 237 "Vuna/Compiler/Driver/Target.vuna"
let v_diagPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-diag-"; target]))

# 240 "Vuna/Compiler/Driver/Target.vuna"
let v_filesPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-files-"; target]))

# 147 "Vuna/Compiler/Driver/Target.vuna"
let v_pluginArgv = (fun (bin : string) (target : string) (outDir : string) (printResult : bool) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (bin, (B_dData_dList.C_List__x58__x58_ ("--ir", (B_dData_dList.C_List__x58__x58_ (((v_irPathOf outDir) target), (B_dData_dList.C_List__x58__x58_ ("--out", (B_dData_dList.C_List__x58__x58_ (outDir, (B_dData_dList.C_List__x58__x58_ ("--diag", (B_dData_dList.C_List__x58__x58_ (((v_diagPathOf outDir) target), (B_dData_dList.C_List__x58__x58_ ("--files", (B_dData_dList.C_List__x58__x58_ (((v_filesPathOf outDir) target), B_dData_dList.C_List_Nil))))))))))))))))))) (if printResult then (B_dData_dList.C_List__x58__x58_ ("--print", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)))

# 159 "Vuna/Compiler/Driver/Target.vuna"
let v_pluginRunArgv = (fun (bin : string) (target : string) (outDir : string) (duration : string) (printResult : bool) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("-c", (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["timeout -s KILL "; duration; "s \"$@\"\ncode=$?\nif [ $code -eq 137 ] || [ $code -eq 124 ]; then printf timeout > \""; ((v_pluginTimedOutPath outDir) target); "\"; fi\nexit $code\n"]), (B_dData_dList.C_List__x58__x58_ ("sh", B_dData_dList.C_List_Nil))))))))) ((((v_pluginArgv bin) target) outDir) printResult)))

# 166 "Vuna/Compiler/Driver/Target.vuna"
let v_runBackend = (fun (dtb_u_u117 : string) (dtb_u_u118 : string) (dtb_u_u119 : string) (dtb_u_u124 : string) (dtb_u_u125 : string) (dtb_u_u126 : string) (dtb_u_u127 : bool) (dtb_u_u128 : string) -> (Obj.repr ((fun (dtb_u_u133 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u136 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u117) ((v_irPathOf dtb_u_u128) dtb_u_u124)) dtb_u_u126) dtb_u_u133) in (let dtb_u_u144 = ((v_pluginTimeoutEff_u_udirect dtb_u_u118) dtb_u_u133) in (let dtb_u_u150 = Obj.obj ((if (dtb_u_u144 = "0") then (let dtb_u_u153 = false in (Obj.repr ((fun (dtb_u_u154 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u153)))) else (v_hasTimeoutCmd dtb_u_u119))) in (let dtb_u_u155 = (dtb_u_u150 dtb_u_u133) in (let dtb_u_u163 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u117) ((v_pluginTimedOutPath dtb_u_u128) dtb_u_u124)) dtb_u_u133) in (let dtb_u_u169 = Obj.obj ((if dtb_u_u163 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u117) ((v_pluginTimedOutPath dtb_u_u128) dtb_u_u124)) else (let dtb_u_u172 = 0 in (Obj.repr ((fun (dtb_u_u173 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u172)))))) in (let dtb_u_u174 = (dtb_u_u169 dtb_u_u133) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u155 then (let dtb_u_u183 = (((((v_pluginRunArgv dtb_u_u125) dtb_u_u124) dtb_u_u128) dtb_u_u144) dtb_u_u127) in (Obj.repr ((fun (dtb_u_u184 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u183)))) else (let dtb_u_u186 = ((((v_pluginArgv dtb_u_u125) dtb_u_u124) dtb_u_u128) dtb_u_u127) in (Obj.repr ((fun (dtb_u_u187 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u186)))))) in (let dtb_u_u188 = (dtb_u_u180 dtb_u_u133) in (let dtb_u_u196 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u119) ".") dtb_u_u188) dtb_u_u133) in (let dtb_u_u202 = Obj.obj ((if dtb_u_u155 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u117) ((v_pluginTimedOutPath dtb_u_u128) dtb_u_u124)) else (let dtb_u_u205 = false in (Obj.repr ((fun (dtb_u_u206 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u205)))))) in (let dtb_u_u207 = (dtb_u_u202 dtb_u_u133) in (let dtb_u_u213 = Obj.obj ((if dtb_u_u207 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u117) ((v_pluginTimedOutPath dtb_u_u128) dtb_u_u124)) else (let dtb_u_u216 = 0 in (Obj.repr ((fun (dtb_u_u217 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u216)))))) in (let dtb_u_u218 = (dtb_u_u213 dtb_u_u133) in (let dtb_u_u226 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u117) ((v_diagPathOf dtb_u_u128) dtb_u_u124)) dtb_u_u133) in (let dtb_u_u232 = Obj.obj ((if dtb_u_u226 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u117) ((v_diagPathOf dtb_u_u128) dtb_u_u124)) else (let dtb_u_u235 = "" in (Obj.repr ((fun (dtb_u_u236 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u235)))))) in (let dtb_u_u237 = (dtb_u_u232 dtb_u_u133) in (let dtb_u_u245 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u117) ((v_filesPathOf dtb_u_u128) dtb_u_u124)) dtb_u_u133) in (let dtb_u_u251 = Obj.obj ((if dtb_u_u245 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u117) ((v_filesPathOf dtb_u_u128) dtb_u_u124)) else (let dtb_u_u254 = "" in (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u254)))))) in (let dtb_u_u256 = (dtb_u_u251 dtb_u_u133) in (let dtb_u_u264 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u118) "VUNA_KEEP_PLUGIN_IR") dtb_u_u133) in (let dtb_u_u270 = Obj.obj ((if (dtb_u_u264 = "") then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u117) ((v_irPathOf dtb_u_u128) dtb_u_u124)) else (let dtb_u_u273 = 0 in (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u273)))))) in (let dtb_u_u275 = (dtb_u_u270 dtb_u_u133) in (let dtb_u_u281 = Obj.obj ((if dtb_u_u245 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u117) ((v_filesPathOf dtb_u_u128) dtb_u_u124)) else (let dtb_u_u284 = 0 in (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u284)))))) in (let dtb_u_u286 = (dtb_u_u281 dtb_u_u133) in (let dtb_u_u292 = Obj.obj ((if dtb_u_u226 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u117) ((v_diagPathOf dtb_u_u128) dtb_u_u124)) else (let dtb_u_u295 = 0 in (Obj.repr ((fun (dtb_u_u296 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u295)))))) in (let dtb_u_u297 = (dtb_u_u292 dtb_u_u133) in (if dtb_u_u207 then (let dtb_u_u299 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag dtb_u_u124) dtb_u_u144))) in dtb_u_u299) else (if (dtb_u_u196 = 0) then (let dtb_u_u301 = (v_splitNames dtb_u_u256) in (let dtb_u_u302 = (v_decodedDiags dtb_u_u237) in (let dtb_u_u304 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u302 })) in dtb_u_u304))) else (let dtb_u_u307 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u237)) dtb_u_u124) dtb_u_u196))) in dtb_u_u307))))))))))))))))))))))))))))))))))

# 166 "Vuna/Compiler/Driver/Target.vuna"
let v_runBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (irText : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u136 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) irText) _u_ueffTok) in (let dtb_u_u144 = ((v_pluginTimeoutEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u150 = Obj.obj ((if (dtb_u_u144 = "0") then (let dtb_u_u153 = false in (Obj.repr ((fun (dtb_u_u154 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u153)))) else (v_hasTimeoutCmd nProcess))) in (let dtb_u_u155 = (dtb_u_u150 _u_ueffTok) in (let dtb_u_u163 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_pluginTimedOutPath outDir) target)) _u_ueffTok) in (let dtb_u_u169 = Obj.obj ((if dtb_u_u163 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u172 = 0 in (Obj.repr ((fun (dtb_u_u173 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u172)))))) in (let dtb_u_u174 = (dtb_u_u169 _u_ueffTok) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u155 then (let dtb_u_u183 = (((((v_pluginRunArgv bin) target) outDir) dtb_u_u144) printResult) in (Obj.repr ((fun (dtb_u_u184 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u183)))) else (let dtb_u_u186 = ((((v_pluginArgv bin) target) outDir) printResult) in (Obj.repr ((fun (dtb_u_u187 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u186)))))) in (let dtb_u_u188 = (dtb_u_u180 _u_ueffTok) in (let dtb_u_u196 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) ".") dtb_u_u188) _u_ueffTok) in (let dtb_u_u202 = Obj.obj ((if dtb_u_u155 then ((B_dEffect_dFs.v_fsFileExists nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u205 = false in (Obj.repr ((fun (dtb_u_u206 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u205)))))) in (let dtb_u_u207 = (dtb_u_u202 _u_ueffTok) in (let dtb_u_u213 = Obj.obj ((if dtb_u_u207 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u216 = 0 in (Obj.repr ((fun (dtb_u_u217 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u216)))))) in (let dtb_u_u218 = (dtb_u_u213 _u_ueffTok) in (let dtb_u_u226 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_diagPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u232 = Obj.obj ((if dtb_u_u226 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u235 = "" in (Obj.repr ((fun (dtb_u_u236 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u235)))))) in (let dtb_u_u237 = (dtb_u_u232 _u_ueffTok) in (let dtb_u_u245 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_filesPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u251 = Obj.obj ((if dtb_u_u245 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u254 = "" in (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u254)))))) in (let dtb_u_u256 = (dtb_u_u251 _u_ueffTok) in (let dtb_u_u264 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (let dtb_u_u270 = Obj.obj ((if (dtb_u_u264 = "") then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_irPathOf outDir) target)) else (let dtb_u_u273 = 0 in (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u273)))))) in (let dtb_u_u275 = (dtb_u_u270 _u_ueffTok) in (let dtb_u_u281 = Obj.obj ((if dtb_u_u245 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u284 = 0 in (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u284)))))) in (let dtb_u_u286 = (dtb_u_u281 _u_ueffTok) in (let dtb_u_u292 = Obj.obj ((if dtb_u_u226 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u295 = 0 in (Obj.repr ((fun (dtb_u_u296 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u295)))))) in (let dtb_u_u297 = (dtb_u_u292 _u_ueffTok) in (if dtb_u_u207 then (let dtb_u_u299 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag target) dtb_u_u144))) in dtb_u_u299) else (if (dtb_u_u196 = 0) then (let dtb_u_u301 = (v_splitNames dtb_u_u256) in (let dtb_u_u302 = (v_decodedDiags dtb_u_u237) in (let dtb_u_u304 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u302 })) in dtb_u_u304))) else (let dtb_u_u307 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u237)) target) dtb_u_u196))) in dtb_u_u307)))))))))))))))))))))))))))))))

# 108 "Vuna/Compiler/Driver/Target.vuna"
let v_dispatchWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) -> ((((((((v_runBackend nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir))

# 108 "Vuna/Compiler/Driver/Target.vuna"
let v_dispatchWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((v_runBackend_u_udirect nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir) _u_ueffTok))

# 88 "Vuna/Compiler/Driver/Target.vuna"
let v_dispatch = (fun (dtb_u_u321 : string) (dtb_u_u322 : string) (dtb_u_u323 : string) (dtb_u_u328 : string) (dtb_u_u329 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u330 : bool) (dtb_u_u331 : string) -> (let dtb_u_u332 = (if (dtb_u_u328 = "ocaml") then dtb_u_u329 else (v_stripLocProgram dtb_u_u329)) in (match ((Vuna_dIr_dValidate.v_validateTarget dtb_u_u328) (dtb_u_u332).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u333) -> (let dtb_u_u335 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u333)) in (Obj.repr ((fun (dtb_u_u336 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u335))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u337) -> (Obj.repr ((fun (dtb_u_u342 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u345 = ((((v_findBackend_u_udirect dtb_u_u322) dtb_u_u321) dtb_u_u328) dtb_u_u342) in (match dtb_u_u345 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag dtb_u_u328))) in dtb_u_u347)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u349) -> (((((((((v_dispatchWith_u_udirect dtb_u_u321) dtb_u_u322) dtb_u_u323) dtb_u_u328) dtb_u_u349) dtb_u_u332) dtb_u_u330) dtb_u_u331) dtb_u_u342)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 88 "Vuna/Compiler/Driver/Target.vuna"
let v_dispatch_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u332 = (if (target = "ocaml") then program else (v_stripLocProgram program)) in (match ((Vuna_dIr_dValidate.v_validateTarget target) (dtb_u_u332).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u333) -> (let dtb_u_u335 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u333)) in dtb_u_u335)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u337) -> (let dtb_u_u345 = ((((v_findBackend_u_udirect nEnv) nFs) target) _u_ueffTok) in (match dtb_u_u345 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u347 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag target))) in dtb_u_u347)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u349) -> (((((((((v_dispatchWith_u_udirect nFs) nEnv) nProcess) target) dtb_u_u349) dtb_u_u332) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 74 "Vuna/Compiler/Driver/Target.vuna"
let v_compileBackend = (fun (dtb_u_u350 : string) (dtb_u_u351 : string) (dtb_u_u352 : string) (dtb_u_u357 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u358 : string) (dtb_u_u359 : string) (dtb_u_u360 : bool) (dtb_u_u361 : string) -> (Obj.repr ((fun (dtb_u_u366 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u369 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u350) dtb_u_u352) dtb_u_u361) dtb_u_u366) in (let dtb_u_u377 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u350) dtb_u_u351) dtb_u_u352) dtb_u_u357) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u359))) dtb_u_u366) in (match dtb_u_u377 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u378) -> (let dtb_u_u380 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u378)) in dtb_u_u380)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u382) -> (let dtb_u_u383 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u382) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u383).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u383).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u383).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u384) -> (let dtb_u_u386 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u384)) in dtb_u_u386)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u388) -> ((((((((v_dispatch_u_udirect dtb_u_u350) dtb_u_u351) dtb_u_u352) dtb_u_u358) dtb_u_u388) dtb_u_u360) dtb_u_u361) dtb_u_u366)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 74 "Vuna/Compiler/Driver/Target.vuna"
let v_compileBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u369 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u377 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u377 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u378) -> (let dtb_u_u380 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u378)) in dtb_u_u380)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u382) -> (let dtb_u_u383 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u382) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u383).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u383).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u383).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u384) -> (let dtb_u_u386 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u384)) in dtb_u_u386)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u388) -> ((((((((v_dispatch_u_udirect nFs) nEnv) nProcess) target) dtb_u_u388) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
