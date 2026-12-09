open Vuna_runtime
# 40 "app/Vunac/Driver/Target.vuna"
let v_backendBinaryName = (fun (target : string) -> ("vuna-target-" ^ target))

# 50 "app/Vunac/Driver/Target.vuna"
let v_dropLast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (B_dData_dList.v_reverse ((B_dData_dList.v_drop 1) (B_dData_dList.v_reverse mc0)))
))

# 54 "app/Vunac/Driver/Target.vuna"
let v_joinPathSlash = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "/"
  | _ -> ((B_dData_dString.v_join "/") mc0)
))

# 44 "app/Vunac/Driver/Target.vuna"
let v_dirOf = (fun (path : string) -> (match ((B_dData_dString.v_split "/") path) with
  | Core.C_List_Nil -> "."
  | dtb__0 -> (v_joinPathSlash (v_dropLast dtb__0))
))

# 66 "app/Vunac/Driver/Target.vuna"
let v_execDirs = (fun (s : string) -> (if (s = "") then Core.C_List_Nil else ((B_dData_dString.v_split ":") s)))

# 104 "app/Vunac/Driver/Target.vuna"
let v_forceObsProgram = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_IrProgram) -> (if mc0 then { mc1 with Vuna_dIr_dModel.f_IrProgram_irProgShared = { (mc1).Vuna_dIr_dModel.f_IrProgram_irProgShared with Vuna_dIr_dModel.f_IrShared_irSharedUsesObs = true } } else mc1))

# 162 "app/Vunac/Driver/Target.vuna"
let rec v_writeNativeFiles = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u14 : string) (dtb_u_u15 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u15 with
  | Core.C_List__x58__x58_ (dtb_u_u16, dtb_u_u17) -> (Obj.repr ((fun dtb_u_u22 -> (let dtb_u_u25 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u9) dtb_u_u10) (Base_dLoc.v_parentOfPath (String.concat "" [dtb_u_u14; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)]))) dtb_u_u22) in (let dtb_u_u33 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u9) (String.concat "" [dtb_u_u14; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u16)) dtb_u_u22) in (((((v_writeNativeFiles_u_udirect dtb_u_u9) dtb_u_u10) dtb_u_u14) dtb_u_u17) dtb_u_u22))))))
  | Core.C_List_Nil -> (let dtb_u_u35 = 0 in (Obj.repr ((fun dtb_u_u36 -> dtb_u_u35))))
  | _ -> failwith "DT: impossible branch"
))
# 162 "app/Vunac/Driver/Target.vuna"
and v_writeNativeFiles_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u16, dtb_u_u17) -> (let dtb_u_u25 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (Base_dLoc.v_parentOfPath (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)]))) _u_ueffTok) in (let dtb_u_u33 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u16)) _u_ueffTok) in (((((v_writeNativeFiles_u_udirect nFs) nProcess) mc0) dtb_u_u17) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u35 = 0 in dtb_u_u35)
  | _ -> failwith "DT: impossible branch"
))

# 171 "app/Vunac/Driver/Target.vuna"
let v_stripLocProgram = Vuna_dIr_dSynthetic.v_stripRtLocsProgram

# 191 "app/Vunac/Driver/Target.vuna"
let rec v_isDurationTextGo = (fun (mc0 : int Core.t_List) (mc1 : bool) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (if (if (dtb__7 >= 48) then (dtb__7 <= 57) else false) then (((v_isDurationTextGo dtb__8) true) mc2) else (if (if (dtb__7 = 46) then (Core.v_not mc2) else false) then (((v_isDurationTextGo dtb__8) mc1) true) else false))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 188 "app/Vunac/Driver/Target.vuna"
let v_isDurationText = (fun (s : string) -> (if (s = "") then false else (((v_isDurationTextGo (Core.dtp_unpack s)) false) false)))

# 181 "app/Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff = (fun (dtb_u_u43 : string) -> (Obj.repr ((fun dtb_u_u50 -> (let dtb_u_u53 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u43) "VUNA_PLUGIN_TIMEOUT") dtb_u_u50) in (let dtb_u_u55 = (if (v_isDurationText dtb_u_u53) then dtb_u_u53 else "300") in dtb_u_u55))))))

# 181 "app/Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u53 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_PLUGIN_TIMEOUT") _u_ueffTok) in (let dtb_u_u55 = (if (v_isDurationText dtb_u_u53) then dtb_u_u53 else "300") in dtb_u_u55)))

# 199 "app/Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd = (fun (dtb_u_u57 : string) -> (Obj.repr ((fun dtb_u_u64 -> (let dtb_u_u67 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u57) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) dtb_u_u64) in (let dtb_u_u69 = (dtb_u_u67 = 0) in dtb_u_u69))))))

# 199 "app/Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd_u_udirect = (fun (nProcess : string) _u_ueffTok -> (let dtb_u_u67 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u69 = (dtb_u_u67 = 0) in dtb_u_u69)))

# 205 "app/Vunac/Driver/Target.vuna"
let v_pluginTimedOutDiag = (fun (target : string) (duration : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName target); "` timed out after "; duration; "s (raise or disable with VUNA_PLUGIN_TIMEOUT)"])))

# 220 "app/Vunac/Driver/Target.vuna"
let v_pluginTimedOutPath = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-plugin-timeout-"; target]))

# 269 "app/Vunac/Driver/Target.vuna"
let v_decodedDiags = (fun (payload : string) -> (match (Base_dDiagnostic_dCodec.v_decDiagnostics payload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> dtb__13
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 275 "app/Vunac/Driver/Target.vuna"
let v_firstDiagOr = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List_Nil -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName mc1); "` failed with exit code "; (string_of_int mc2)]))
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 285 "app/Vunac/Driver/Target.vuna"
let v_missingBackendDiag = (fun (target : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend plugin `"; (v_backendBinaryName target); "` is not installed (expected next to `vuna`)"])))

# 295 "app/Vunac/Driver/Target.vuna"
let v_splitNames = (fun (payload : string) -> ((B_dData_dList.v_filter (fun (s : string) -> (s <> ""))) ((B_dData_dString.v_split "\n") payload)))

# 298 "app/Vunac/Driver/Target.vuna"
let v_backendPath = (fun (dir : string) (target : string) -> (String.concat "" [dir; "/"; (v_backendBinaryName target)]))

# 69 "app/Vunac/Driver/Target.vuna"
let rec v_searchBackend = (fun (dtb_u_u87 : string) (dtb_u_u88 : string) (dtb_u_u92 : string Core.t_List) (dtb_u_u93 : string) -> (match dtb_u_u92 with
  | Core.C_List__x58__x58_ (dtb_u_u94, dtb_u_u95) -> (if (dtb_u_u94 = "") then ((((v_searchBackend dtb_u_u87) dtb_u_u88) dtb_u_u95) dtb_u_u93) else (Obj.repr ((fun dtb_u_u100 -> (let dtb_u_u103 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u88) ((v_backendPath dtb_u_u94) dtb_u_u93)) dtb_u_u100) in (if dtb_u_u103 then (let dtb_u_u105 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u94) dtb_u_u93))) in dtb_u_u105) else (((((v_searchBackend_u_udirect dtb_u_u87) dtb_u_u88) dtb_u_u95) dtb_u_u93) dtb_u_u100)))))))
  | Core.C_List_Nil -> (let dtb_u_u108 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u109 -> dtb_u_u108))))
  | _ -> failwith "DT: impossible branch"
))
# 69 "app/Vunac/Driver/Target.vuna"
and v_searchBackend_u_udirect = (fun (nEnv : string) (nFs : string) (mc0 : string Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u94, dtb_u_u95) -> (if (dtb_u_u94 = "") then (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u95) mc1) _u_ueffTok) else (let dtb_u_u103 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_backendPath dtb_u_u94) mc1)) _u_ueffTok) in (if dtb_u_u103 then (let dtb_u_u105 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u94) mc1))) in dtb_u_u105) else (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u95) mc1) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u108 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u108)
  | _ -> failwith "DT: impossible branch"
))

# 59 "app/Vunac/Driver/Target.vuna"
let v_findBackend = (fun (dtb_u_u110 : string) (dtb_u_u111 : string) (dtb_u_u115 : string) -> (Obj.repr ((fun dtb_u_u120 -> (let dtb_u_u123 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u110) dtb_u_u120) in (let dtb_u_u131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u110) "VUNA_EXEC_PATH") dtb_u_u120) in (((((v_searchBackend_u_udirect dtb_u_u110) dtb_u_u111) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u123), Core.C_List_Nil))) (v_execDirs dtb_u_u131))) dtb_u_u115) dtb_u_u120)))))))

# 59 "app/Vunac/Driver/Target.vuna"
let v_findBackend_u_udirect = (fun (nEnv : string) (nFs : string) (target : string) _u_ueffTok -> (let dtb_u_u123 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_EXEC_PATH") _u_ueffTok) in (((((v_searchBackend_u_udirect nEnv) nFs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u123), Core.C_List_Nil))) (v_execDirs dtb_u_u131))) target) _u_ueffTok))))

# 301 "app/Vunac/Driver/Target.vuna"
let v_irPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-ir-"; target]))

# 150 "app/Vunac/Driver/Target.vuna"
let v_keepPluginIr = (fun (dtb_u_u134 : string) (dtb_u_u135 : string) (dtb_u_u139 : string) (dtb_u_u140 : string) (dtb_u_u141 : Vuna_dIr_dModel.t_IrProgram) -> (Obj.repr ((fun dtb_u_u146 -> (let dtb_u_u149 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u135) "VUNA_KEEP_PLUGIN_IR") dtb_u_u146) in (if (dtb_u_u149 = "") then (let dtb_u_u151 = 0 in dtb_u_u151) else (let dtb_u_u160 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u134) ((v_irPathOf dtb_u_u139) dtb_u_u140)) (Vuna_dIr_dCodec.v_encodeProgram dtb_u_u141)) dtb_u_u146) in (let dtb_u_u162 = 0 in dtb_u_u162))))))))

# 150 "app/Vunac/Driver/Target.vuna"
let v_keepPluginIr_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (target : string) (program : Vuna_dIr_dModel.t_IrProgram) _u_ueffTok -> (let dtb_u_u149 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (if (dtb_u_u149 = "") then (let dtb_u_u151 = 0 in dtb_u_u151) else (let dtb_u_u160 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) (Vuna_dIr_dCodec.v_encodeProgram program)) _u_ueffTok) in (let dtb_u_u162 = 0 in dtb_u_u162)))))

# 132 "app/Vunac/Driver/Target.vuna"
let v_dispatchNative = (fun (dtb_u_u164 : string) (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u171 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u172 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u173 : bool) (dtb_u_u174 : string) -> (Obj.repr ((fun dtb_u_u179 -> (let dtb_u_u182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u165) "VUNA_STAGE_CHECK") dtb_u_u179) in (let dtb_u_u183 = (dtb_u_u182 = "all") in (match ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel dtb_u_u171) dtb_u_u183) dtb_u_u172) dtb_u_u173) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u184) -> (let dtb_u_u186 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u184)))) in dtb_u_u186)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u188) -> (let dtb_u_u189 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u188) in (let dtb_u_u197 = ((((((v_keepPluginIr_u_udirect dtb_u_u164) dtb_u_u165) dtb_u_u174) "native") dtb_u_u172) dtb_u_u179) in (let dtb_u_u205 = (((((v_writeNativeFiles_u_udirect dtb_u_u164) dtb_u_u166) dtb_u_u174) dtb_u_u189) dtb_u_u179) in (let dtb_u_u207 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u189); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") dtb_u_u172) })) in dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 132 "app/Vunac/Driver/Target.vuna"
let v_dispatchNative_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_STAGE_CHECK") _u_ueffTok) in (let dtb_u_u183 = (dtb_u_u182 = "all") in (match ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel level) dtb_u_u183) program) printResult) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u184) -> (let dtb_u_u186 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u184)))) in dtb_u_u186)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u188) -> (let dtb_u_u189 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u188) in (let dtb_u_u197 = ((((((v_keepPluginIr_u_udirect nFs) nEnv) outDir) "native") program) _u_ueffTok) in (let dtb_u_u205 = (((((v_writeNativeFiles_u_udirect nFs) nProcess) outDir) dtb_u_u189) _u_ueffTok) in (let dtb_u_u207 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u189); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") program) })) in dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
))))

# 304 "app/Vunac/Driver/Target.vuna"
let v_diagPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-diag-"; target]))

# 307 "app/Vunac/Driver/Target.vuna"
let v_filesPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-files-"; target]))

# 214 "app/Vunac/Driver/Target.vuna"
let v_pluginArgv = (fun (bin : string) (target : string) (outDir : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (bin, (Core.C_List__x58__x58_ ("--ir", (Core.C_List__x58__x58_ (((v_irPathOf outDir) target), (Core.C_List__x58__x58_ ("--out", (Core.C_List__x58__x58_ (outDir, (Core.C_List__x58__x58_ ("--diag", (Core.C_List__x58__x58_ (((v_diagPathOf outDir) target), (Core.C_List__x58__x58_ ("--files", (Core.C_List__x58__x58_ (((v_filesPathOf outDir) target), Core.C_List_Nil))))))))))))))))))) (if printResult then (Core.C_List__x58__x58_ ("--print", Core.C_List_Nil)) else Core.C_List_Nil)))

# 226 "app/Vunac/Driver/Target.vuna"
let v_pluginRunArgv = (fun (bin : string) (target : string) (outDir : string) (duration : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ((String.concat "" ["timeout -s KILL "; duration; "s \"$@\"\ncode=$?\nif [ $code -eq 137 ] || [ $code -eq 124 ]; then printf timeout > \""; ((v_pluginTimedOutPath outDir) target); "\"; fi\nexit $code\n"]), (Core.C_List__x58__x58_ ("sh", Core.C_List_Nil))))))))) ((((v_pluginArgv bin) target) outDir) printResult)))

# 233 "app/Vunac/Driver/Target.vuna"
let v_runBackend = (fun (dtb_u_u222 : string) (dtb_u_u223 : string) (dtb_u_u224 : string) (dtb_u_u229 : string) (dtb_u_u230 : string) (dtb_u_u231 : string) (dtb_u_u232 : bool) (dtb_u_u233 : string) -> (Obj.repr ((fun dtb_u_u238 -> (let dtb_u_u241 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u222) ((v_irPathOf dtb_u_u233) dtb_u_u229)) dtb_u_u231) dtb_u_u238) in (let dtb_u_u249 = ((v_pluginTimeoutEff_u_udirect dtb_u_u223) dtb_u_u238) in (let dtb_u_u255 = Obj.obj ((if (dtb_u_u249 = "0") then (let dtb_u_u258 = false in (Obj.repr ((fun dtb_u_u259 -> dtb_u_u258)))) else (v_hasTimeoutCmd dtb_u_u224))) in (let dtb_u_u260 = (dtb_u_u255 dtb_u_u238) in (let dtb_u_u268 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u222) ((v_pluginTimedOutPath dtb_u_u233) dtb_u_u229)) dtb_u_u238) in (let dtb_u_u274 = Obj.obj ((if dtb_u_u268 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u222) ((v_pluginTimedOutPath dtb_u_u233) dtb_u_u229)) else (let dtb_u_u277 = 0 in (Obj.repr ((fun dtb_u_u278 -> dtb_u_u277)))))) in (let dtb_u_u279 = (dtb_u_u274 dtb_u_u238) in (let dtb_u_u285 = Obj.obj ((if dtb_u_u260 then (let dtb_u_u288 = (((((v_pluginRunArgv dtb_u_u230) dtb_u_u229) dtb_u_u233) dtb_u_u249) dtb_u_u232) in (Obj.repr ((fun dtb_u_u289 -> dtb_u_u288)))) else (let dtb_u_u291 = ((((v_pluginArgv dtb_u_u230) dtb_u_u229) dtb_u_u233) dtb_u_u232) in (Obj.repr ((fun dtb_u_u292 -> dtb_u_u291)))))) in (let dtb_u_u293 = (dtb_u_u285 dtb_u_u238) in (let dtb_u_u301 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u224) ".") dtb_u_u293) dtb_u_u238) in (let dtb_u_u307 = Obj.obj ((if dtb_u_u260 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u222) ((v_pluginTimedOutPath dtb_u_u233) dtb_u_u229)) else (let dtb_u_u310 = false in (Obj.repr ((fun dtb_u_u311 -> dtb_u_u310)))))) in (let dtb_u_u312 = (dtb_u_u307 dtb_u_u238) in (let dtb_u_u318 = Obj.obj ((if dtb_u_u312 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u222) ((v_pluginTimedOutPath dtb_u_u233) dtb_u_u229)) else (let dtb_u_u321 = 0 in (Obj.repr ((fun dtb_u_u322 -> dtb_u_u321)))))) in (let dtb_u_u323 = (dtb_u_u318 dtb_u_u238) in (let dtb_u_u331 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u222) ((v_diagPathOf dtb_u_u233) dtb_u_u229)) dtb_u_u238) in (let dtb_u_u337 = Obj.obj ((if dtb_u_u331 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u222) ((v_diagPathOf dtb_u_u233) dtb_u_u229)) else (let dtb_u_u340 = "" in (Obj.repr ((fun dtb_u_u341 -> dtb_u_u340)))))) in (let dtb_u_u342 = (dtb_u_u337 dtb_u_u238) in (let dtb_u_u350 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u222) ((v_filesPathOf dtb_u_u233) dtb_u_u229)) dtb_u_u238) in (let dtb_u_u356 = Obj.obj ((if dtb_u_u350 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u222) ((v_filesPathOf dtb_u_u233) dtb_u_u229)) else (let dtb_u_u359 = "" in (Obj.repr ((fun dtb_u_u360 -> dtb_u_u359)))))) in (let dtb_u_u361 = (dtb_u_u356 dtb_u_u238) in (let dtb_u_u369 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u223) "VUNA_KEEP_PLUGIN_IR") dtb_u_u238) in (let dtb_u_u375 = Obj.obj ((if (dtb_u_u369 = "") then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u222) ((v_irPathOf dtb_u_u233) dtb_u_u229)) else (let dtb_u_u378 = 0 in (Obj.repr ((fun dtb_u_u379 -> dtb_u_u378)))))) in (let dtb_u_u380 = (dtb_u_u375 dtb_u_u238) in (let dtb_u_u386 = Obj.obj ((if dtb_u_u350 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u222) ((v_filesPathOf dtb_u_u233) dtb_u_u229)) else (let dtb_u_u389 = 0 in (Obj.repr ((fun dtb_u_u390 -> dtb_u_u389)))))) in (let dtb_u_u391 = (dtb_u_u386 dtb_u_u238) in (let dtb_u_u397 = Obj.obj ((if dtb_u_u331 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u222) ((v_diagPathOf dtb_u_u233) dtb_u_u229)) else (let dtb_u_u400 = 0 in (Obj.repr ((fun dtb_u_u401 -> dtb_u_u400)))))) in (let dtb_u_u402 = (dtb_u_u397 dtb_u_u238) in (if dtb_u_u312 then (let dtb_u_u404 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag dtb_u_u229) dtb_u_u249))) in dtb_u_u404) else (if (dtb_u_u301 = 0) then (let dtb_u_u406 = (v_splitNames dtb_u_u361) in (let dtb_u_u407 = (v_decodedDiags dtb_u_u342) in (let dtb_u_u409 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u406; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u407 })) in dtb_u_u409))) else (let dtb_u_u412 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u342)) dtb_u_u229) dtb_u_u301))) in dtb_u_u412))))))))))))))))))))))))))))))))))

# 233 "app/Vunac/Driver/Target.vuna"
let v_runBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (irText : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u241 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) irText) _u_ueffTok) in (let dtb_u_u249 = ((v_pluginTimeoutEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u255 = Obj.obj ((if (dtb_u_u249 = "0") then (let dtb_u_u258 = false in (Obj.repr ((fun dtb_u_u259 -> dtb_u_u258)))) else (v_hasTimeoutCmd nProcess))) in (let dtb_u_u260 = (dtb_u_u255 _u_ueffTok) in (let dtb_u_u268 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_pluginTimedOutPath outDir) target)) _u_ueffTok) in (let dtb_u_u274 = Obj.obj ((if dtb_u_u268 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u277 = 0 in (Obj.repr ((fun dtb_u_u278 -> dtb_u_u277)))))) in (let dtb_u_u279 = (dtb_u_u274 _u_ueffTok) in (let dtb_u_u285 = Obj.obj ((if dtb_u_u260 then (let dtb_u_u288 = (((((v_pluginRunArgv bin) target) outDir) dtb_u_u249) printResult) in (Obj.repr ((fun dtb_u_u289 -> dtb_u_u288)))) else (let dtb_u_u291 = ((((v_pluginArgv bin) target) outDir) printResult) in (Obj.repr ((fun dtb_u_u292 -> dtb_u_u291)))))) in (let dtb_u_u293 = (dtb_u_u285 _u_ueffTok) in (let dtb_u_u301 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") dtb_u_u293) _u_ueffTok) in (let dtb_u_u307 = Obj.obj ((if dtb_u_u260 then ((B_dEffect_dFs.v_fsFileExists nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u310 = false in (Obj.repr ((fun dtb_u_u311 -> dtb_u_u310)))))) in (let dtb_u_u312 = (dtb_u_u307 _u_ueffTok) in (let dtb_u_u318 = Obj.obj ((if dtb_u_u312 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u321 = 0 in (Obj.repr ((fun dtb_u_u322 -> dtb_u_u321)))))) in (let dtb_u_u323 = (dtb_u_u318 _u_ueffTok) in (let dtb_u_u331 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_diagPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u337 = Obj.obj ((if dtb_u_u331 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u340 = "" in (Obj.repr ((fun dtb_u_u341 -> dtb_u_u340)))))) in (let dtb_u_u342 = (dtb_u_u337 _u_ueffTok) in (let dtb_u_u350 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_filesPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u356 = Obj.obj ((if dtb_u_u350 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u359 = "" in (Obj.repr ((fun dtb_u_u360 -> dtb_u_u359)))))) in (let dtb_u_u361 = (dtb_u_u356 _u_ueffTok) in (let dtb_u_u369 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (let dtb_u_u375 = Obj.obj ((if (dtb_u_u369 = "") then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_irPathOf outDir) target)) else (let dtb_u_u378 = 0 in (Obj.repr ((fun dtb_u_u379 -> dtb_u_u378)))))) in (let dtb_u_u380 = (dtb_u_u375 _u_ueffTok) in (let dtb_u_u386 = Obj.obj ((if dtb_u_u350 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u389 = 0 in (Obj.repr ((fun dtb_u_u390 -> dtb_u_u389)))))) in (let dtb_u_u391 = (dtb_u_u386 _u_ueffTok) in (let dtb_u_u397 = Obj.obj ((if dtb_u_u331 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u400 = 0 in (Obj.repr ((fun dtb_u_u401 -> dtb_u_u400)))))) in (let dtb_u_u402 = (dtb_u_u397 _u_ueffTok) in (if dtb_u_u312 then (let dtb_u_u404 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag target) dtb_u_u249))) in dtb_u_u404) else (if (dtb_u_u301 = 0) then (let dtb_u_u406 = (v_splitNames dtb_u_u361) in (let dtb_u_u407 = (v_decodedDiags dtb_u_u342) in (let dtb_u_u409 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u406; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u407 })) in dtb_u_u409))) else (let dtb_u_u412 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u342)) target) dtb_u_u301))) in dtb_u_u412)))))))))))))))))))))))))))))))

# 175 "app/Vunac/Driver/Target.vuna"
let v_dispatchWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) -> ((((((((v_runBackend nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir))

# 175 "app/Vunac/Driver/Target.vuna"
let v_dispatchWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((v_runBackend_u_udirect nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir) _u_ueffTok))

# 108 "app/Vunac/Driver/Target.vuna"
let v_dispatch = (fun (dtb_u_u426 : string) (dtb_u_u427 : string) (dtb_u_u428 : string) (dtb_u_u433 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u434 : string) (dtb_u_u435 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u436 : bool) (dtb_u_u437 : string) -> (if (dtb_u_u434 = "native") then (let dtb_u_u438 = (v_stripLocProgram dtb_u_u435) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u438).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u439) -> (let dtb_u_u441 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u439)) in (Obj.repr ((fun dtb_u_u442 -> dtb_u_u441))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u443) -> (((((((v_dispatchNative dtb_u_u426) dtb_u_u427) dtb_u_u428) dtb_u_u433) dtb_u_u438) dtb_u_u436) dtb_u_u437)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u444 = (if (dtb_u_u434 = "ocaml") then dtb_u_u435 else (v_stripLocProgram dtb_u_u435)) in (match ((Vuna_dIr_dValidate.v_validateTarget dtb_u_u434) (dtb_u_u444).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u445) -> (let dtb_u_u447 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u445)) in (Obj.repr ((fun dtb_u_u448 -> dtb_u_u447))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u449) -> (Obj.repr ((fun dtb_u_u454 -> (let dtb_u_u457 = ((((v_findBackend_u_udirect dtb_u_u427) dtb_u_u426) dtb_u_u434) dtb_u_u454) in (match dtb_u_u457 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u459 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag dtb_u_u434))) in dtb_u_u459)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u461) -> (((((((((v_dispatchWith_u_udirect dtb_u_u426) dtb_u_u427) dtb_u_u428) dtb_u_u434) dtb_u_u461) dtb_u_u444) dtb_u_u436) dtb_u_u437) dtb_u_u454)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))

# 108 "app/Vunac/Driver/Target.vuna"
let v_dispatch_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Vuna_dIr_dPassTable.t_OptLevel) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrProgram) (mc3 : bool) (mc4 : string) _u_ueffTok -> (if (mc1 = "native") then (let dtb_u_u438 = (v_stripLocProgram mc2) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u438).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u439) -> (let dtb_u_u441 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u439)) in dtb_u_u441)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u443) -> ((((((((v_dispatchNative_u_udirect nFs) nEnv) nProcess) mc0) dtb_u_u438) mc3) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u444 = (if (mc1 = "ocaml") then mc2 else (v_stripLocProgram mc2)) in (match ((Vuna_dIr_dValidate.v_validateTarget mc1) (dtb_u_u444).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u445) -> (let dtb_u_u447 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u445)) in dtb_u_u447)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u449) -> (let dtb_u_u457 = ((((v_findBackend_u_udirect nEnv) nFs) mc1) _u_ueffTok) in (match dtb_u_u457 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u459 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag mc1))) in dtb_u_u459)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u461) -> (((((((((v_dispatchWith_u_udirect nFs) nEnv) nProcess) mc1) dtb_u_u461) dtb_u_u444) mc3) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 90 "app/Vunac/Driver/Target.vuna"
let v_compileBackendWithObs = (fun (dtb_u_u462 : string) (dtb_u_u463 : string) (dtb_u_u464 : string) (dtb_u_u469 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u470 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u471 : string) (dtb_u_u472 : string) (dtb_u_u473 : bool) (dtb_u_u474 : string) (dtb_u_u475 : bool) -> (Obj.repr ((fun dtb_u_u480 -> (let dtb_u_u483 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u462) dtb_u_u464) dtb_u_u474) dtb_u_u480) in (let dtb_u_u491 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u462) dtb_u_u463) dtb_u_u464) dtb_u_u470) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u472))) dtb_u_u480) in (match dtb_u_u491 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u492) -> (let dtb_u_u494 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u492)) in dtb_u_u494)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u496) -> (let dtb_u_u497 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u496) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u497).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u497).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u497).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u498) -> (let dtb_u_u500 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u498)) in dtb_u_u500)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u502) -> (((((((((v_dispatch_u_udirect dtb_u_u462) dtb_u_u463) dtb_u_u464) dtb_u_u469) dtb_u_u471) ((v_forceObsProgram dtb_u_u475) dtb_u_u502)) dtb_u_u473) dtb_u_u474) dtb_u_u480)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 90 "app/Vunac/Driver/Target.vuna"
let v_compileBackendWithObs_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) (forceObs : bool) _u_ueffTok -> (let dtb_u_u483 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u491 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u491 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u492) -> (let dtb_u_u494 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u492)) in dtb_u_u494)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u496) -> (let dtb_u_u497 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u496) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u497).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u497).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u497).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u498) -> (let dtb_u_u500 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u498)) in dtb_u_u500)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u502) -> (((((((((v_dispatch_u_udirect nFs) nEnv) nProcess) level) target) ((v_forceObsProgram forceObs) dtb_u_u502)) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 85 "app/Vunac/Driver/Target.vuna"
let v_compileBackendWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_compileBackendWithObs nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) false))

# 85 "app/Vunac/Driver/Target.vuna"
let v_compileBackendWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) false) _u_ueffTok))

# 81 "app/Vunac/Driver/Target.vuna"
let v_compileBackend = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> (((((((((v_compileBackendWith nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir))

# 81 "app/Vunac/Driver/Target.vuna"
let v_compileBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((((((((((v_compileBackendWith_u_udirect nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir) _u_ueffTok))
