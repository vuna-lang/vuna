open Vuna_runtime
# 39 "app/Vunac/Driver/Target.vuna"
let v_backendBinaryName = (fun (target : string) -> ("vuna-target-" ^ target))

# 49 "app/Vunac/Driver/Target.vuna"
let v_dropLast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (B_dData_dList.v_reverse ((B_dData_dList.v_drop 1) (B_dData_dList.v_reverse mc0)))
))

# 53 "app/Vunac/Driver/Target.vuna"
let v_joinPathSlash = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "/"
  | _ -> ((B_dData_dString.v_join "/") mc0)
))

# 43 "app/Vunac/Driver/Target.vuna"
let v_dirOf = (fun (path : string) -> (match ((B_dData_dString.v_split "/") path) with
  | Core.C_List_Nil -> "."
  | dtb__0 -> (v_joinPathSlash (v_dropLast dtb__0))
))

# 65 "app/Vunac/Driver/Target.vuna"
let v_execDirs = (fun (s : string) -> (if (s = "") then Core.C_List_Nil else ((B_dData_dString.v_split ":") s)))

# 147 "app/Vunac/Driver/Target.vuna"
let rec v_writeNativeFiles = (fun (dtb_u_u7 : string) (dtb_u_u8 : string) (dtb_u_u12 : string) (dtb_u_u13 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u13 with
  | Core.C_List__x58__x58_ (dtb_u_u14, dtb_u_u15) -> (Obj.repr ((fun dtb_u_u20 -> (let dtb_u_u23 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u7) dtb_u_u8) (Base_dLoc.v_parentOfPath (String.concat "" [dtb_u_u12; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)]))) dtb_u_u20) in (let dtb_u_u31 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u7) (String.concat "" [dtb_u_u12; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u14)) dtb_u_u20) in (((((v_writeNativeFiles_u_udirect dtb_u_u7) dtb_u_u8) dtb_u_u12) dtb_u_u15) dtb_u_u20))))))
  | Core.C_List_Nil -> (let dtb_u_u33 = 0 in (Obj.repr ((fun dtb_u_u34 -> dtb_u_u33))))
  | _ -> failwith "DT: impossible branch"
))
# 147 "app/Vunac/Driver/Target.vuna"
and v_writeNativeFiles_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u14, dtb_u_u15) -> (let dtb_u_u23 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (Base_dLoc.v_parentOfPath (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)]))) _u_ueffTok) in (let dtb_u_u31 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u14)) _u_ueffTok) in (((((v_writeNativeFiles_u_udirect nFs) nProcess) mc0) dtb_u_u15) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u33 = 0 in dtb_u_u33)
  | _ -> failwith "DT: impossible branch"
))

# 156 "app/Vunac/Driver/Target.vuna"
let v_stripLocProgram = Vuna_dIr_dSynthetic.v_stripRtLocsProgram

# 176 "app/Vunac/Driver/Target.vuna"
let rec v_isDurationTextGo = (fun (mc0 : int Core.t_List) (mc1 : bool) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (if (if (dtb__7 >= 48) then (dtb__7 <= 57) else false) then (((v_isDurationTextGo dtb__8) true) mc2) else (if (if (dtb__7 = 46) then (Core.v_not mc2) else false) then (((v_isDurationTextGo dtb__8) mc1) true) else false))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 173 "app/Vunac/Driver/Target.vuna"
let v_isDurationText = (fun (s : string) -> (if (s = "") then false else (((v_isDurationTextGo (Core.dtp_unpack s)) false) false)))

# 166 "app/Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff = (fun (dtb_u_u41 : string) -> (Obj.repr ((fun dtb_u_u48 -> (let dtb_u_u51 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u41) "VUNA_PLUGIN_TIMEOUT") dtb_u_u48) in (let dtb_u_u53 = (if (v_isDurationText dtb_u_u51) then dtb_u_u51 else "300") in dtb_u_u53))))))

# 166 "app/Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u51 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_PLUGIN_TIMEOUT") _u_ueffTok) in (let dtb_u_u53 = (if (v_isDurationText dtb_u_u51) then dtb_u_u51 else "300") in dtb_u_u53)))

# 184 "app/Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd = (fun (dtb_u_u55 : string) -> (Obj.repr ((fun dtb_u_u62 -> (let dtb_u_u65 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u55) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) dtb_u_u62) in (let dtb_u_u67 = (dtb_u_u65 = 0) in dtb_u_u67))))))

# 184 "app/Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd_u_udirect = (fun (nProcess : string) _u_ueffTok -> (let dtb_u_u65 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u67 = (dtb_u_u65 = 0) in dtb_u_u67)))

# 190 "app/Vunac/Driver/Target.vuna"
let v_pluginTimedOutDiag = (fun (target : string) (duration : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName target); "` timed out after "; duration; "s (raise or disable with VUNA_PLUGIN_TIMEOUT)"])))

# 205 "app/Vunac/Driver/Target.vuna"
let v_pluginTimedOutPath = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-plugin-timeout-"; target]))

# 254 "app/Vunac/Driver/Target.vuna"
let v_decodedDiags = (fun (payload : string) -> (match (Base_dDiagnostic_dCodec.v_decDiagnostics payload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> dtb__13
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 260 "app/Vunac/Driver/Target.vuna"
let v_firstDiagOr = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List_Nil -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName mc1); "` failed with exit code "; (string_of_int mc2)]))
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 270 "app/Vunac/Driver/Target.vuna"
let v_missingBackendDiag = (fun (target : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend plugin `"; (v_backendBinaryName target); "` is not installed (expected next to `vuna`)"])))

# 280 "app/Vunac/Driver/Target.vuna"
let v_splitNames = (fun (payload : string) -> ((B_dData_dList.v_filter (fun (s : string) -> (s <> ""))) ((B_dData_dString.v_split "\n") payload)))

# 283 "app/Vunac/Driver/Target.vuna"
let v_backendPath = (fun (dir : string) (target : string) -> (String.concat "" [dir; "/"; (v_backendBinaryName target)]))

# 68 "app/Vunac/Driver/Target.vuna"
let rec v_searchBackend = (fun (dtb_u_u85 : string) (dtb_u_u86 : string) (dtb_u_u90 : string Core.t_List) (dtb_u_u91 : string) -> (match dtb_u_u90 with
  | Core.C_List__x58__x58_ (dtb_u_u92, dtb_u_u93) -> (if (dtb_u_u92 = "") then ((((v_searchBackend dtb_u_u85) dtb_u_u86) dtb_u_u93) dtb_u_u91) else (Obj.repr ((fun dtb_u_u98 -> (let dtb_u_u101 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u86) ((v_backendPath dtb_u_u92) dtb_u_u91)) dtb_u_u98) in (if dtb_u_u101 then (let dtb_u_u103 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u92) dtb_u_u91))) in dtb_u_u103) else (((((v_searchBackend_u_udirect dtb_u_u85) dtb_u_u86) dtb_u_u93) dtb_u_u91) dtb_u_u98)))))))
  | Core.C_List_Nil -> (let dtb_u_u106 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u107 -> dtb_u_u106))))
  | _ -> failwith "DT: impossible branch"
))
# 68 "app/Vunac/Driver/Target.vuna"
and v_searchBackend_u_udirect = (fun (nEnv : string) (nFs : string) (mc0 : string Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u92, dtb_u_u93) -> (if (dtb_u_u92 = "") then (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u93) mc1) _u_ueffTok) else (let dtb_u_u101 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_backendPath dtb_u_u92) mc1)) _u_ueffTok) in (if dtb_u_u101 then (let dtb_u_u103 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u92) mc1))) in dtb_u_u103) else (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u93) mc1) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u106 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u106)
  | _ -> failwith "DT: impossible branch"
))

# 58 "app/Vunac/Driver/Target.vuna"
let v_findBackend = (fun (dtb_u_u108 : string) (dtb_u_u109 : string) (dtb_u_u113 : string) -> (Obj.repr ((fun dtb_u_u118 -> (let dtb_u_u121 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u108) dtb_u_u118) in (let dtb_u_u129 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u108) "VUNA_EXEC_PATH") dtb_u_u118) in (((((v_searchBackend_u_udirect dtb_u_u108) dtb_u_u109) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u121), Core.C_List_Nil))) (v_execDirs dtb_u_u129))) dtb_u_u113) dtb_u_u118)))))))

# 58 "app/Vunac/Driver/Target.vuna"
let v_findBackend_u_udirect = (fun (nEnv : string) (nFs : string) (target : string) _u_ueffTok -> (let dtb_u_u121 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u129 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_EXEC_PATH") _u_ueffTok) in (((((v_searchBackend_u_udirect nEnv) nFs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u121), Core.C_List_Nil))) (v_execDirs dtb_u_u129))) target) _u_ueffTok))))

# 286 "app/Vunac/Driver/Target.vuna"
let v_irPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-ir-"; target]))

# 135 "app/Vunac/Driver/Target.vuna"
let v_keepPluginIr = (fun (dtb_u_u132 : string) (dtb_u_u133 : string) (dtb_u_u137 : string) (dtb_u_u138 : string) (dtb_u_u139 : Vuna_dIr_dModel.t_IrProgram) -> (Obj.repr ((fun dtb_u_u144 -> (let dtb_u_u147 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u133) "VUNA_KEEP_PLUGIN_IR") dtb_u_u144) in (if (dtb_u_u147 = "") then (let dtb_u_u149 = 0 in dtb_u_u149) else (let dtb_u_u158 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u132) ((v_irPathOf dtb_u_u137) dtb_u_u138)) (Vuna_dIr_dCodec.v_encodeProgram dtb_u_u139)) dtb_u_u144) in (let dtb_u_u160 = 0 in dtb_u_u160))))))))

# 135 "app/Vunac/Driver/Target.vuna"
let v_keepPluginIr_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (target : string) (program : Vuna_dIr_dModel.t_IrProgram) _u_ueffTok -> (let dtb_u_u147 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (if (dtb_u_u147 = "") then (let dtb_u_u149 = 0 in dtb_u_u149) else (let dtb_u_u158 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) (Vuna_dIr_dCodec.v_encodeProgram program)) _u_ueffTok) in (let dtb_u_u160 = 0 in dtb_u_u160)))))

# 117 "app/Vunac/Driver/Target.vuna"
let v_dispatchNative = (fun (dtb_u_u162 : string) (dtb_u_u163 : string) (dtb_u_u164 : string) (dtb_u_u169 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u170 : bool) (dtb_u_u171 : string) -> (Obj.repr ((fun dtb_u_u176 -> (let dtb_u_u179 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u163) "VUNA_STAGE_CHECK") dtb_u_u176) in (let dtb_u_u180 = (dtb_u_u179 = "all") in (match (((Vuna_dTarget_dNative_dModule.v_buildWith dtb_u_u180) dtb_u_u169) dtb_u_u170) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u181) -> (let dtb_u_u183 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u181)))) in dtb_u_u183)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u185) -> (let dtb_u_u186 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u185) in (let dtb_u_u194 = ((((((v_keepPluginIr_u_udirect dtb_u_u162) dtb_u_u163) dtb_u_u171) "native") dtb_u_u169) dtb_u_u176) in (let dtb_u_u202 = (((((v_writeNativeFiles_u_udirect dtb_u_u162) dtb_u_u164) dtb_u_u171) dtb_u_u186) dtb_u_u176) in (let dtb_u_u204 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u186); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") dtb_u_u169) })) in dtb_u_u204))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 117 "app/Vunac/Driver/Target.vuna"
let v_dispatchNative_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u179 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_STAGE_CHECK") _u_ueffTok) in (let dtb_u_u180 = (dtb_u_u179 = "all") in (match (((Vuna_dTarget_dNative_dModule.v_buildWith dtb_u_u180) program) printResult) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u181) -> (let dtb_u_u183 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u181)))) in dtb_u_u183)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u185) -> (let dtb_u_u186 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u185) in (let dtb_u_u194 = ((((((v_keepPluginIr_u_udirect nFs) nEnv) outDir) "native") program) _u_ueffTok) in (let dtb_u_u202 = (((((v_writeNativeFiles_u_udirect nFs) nProcess) outDir) dtb_u_u186) _u_ueffTok) in (let dtb_u_u204 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u186); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") program) })) in dtb_u_u204))))
  | _ -> failwith "DT: impossible branch"
))))

# 289 "app/Vunac/Driver/Target.vuna"
let v_diagPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-diag-"; target]))

# 292 "app/Vunac/Driver/Target.vuna"
let v_filesPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-files-"; target]))

# 199 "app/Vunac/Driver/Target.vuna"
let v_pluginArgv = (fun (bin : string) (target : string) (outDir : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (bin, (Core.C_List__x58__x58_ ("--ir", (Core.C_List__x58__x58_ (((v_irPathOf outDir) target), (Core.C_List__x58__x58_ ("--out", (Core.C_List__x58__x58_ (outDir, (Core.C_List__x58__x58_ ("--diag", (Core.C_List__x58__x58_ (((v_diagPathOf outDir) target), (Core.C_List__x58__x58_ ("--files", (Core.C_List__x58__x58_ (((v_filesPathOf outDir) target), Core.C_List_Nil))))))))))))))))))) (if printResult then (Core.C_List__x58__x58_ ("--print", Core.C_List_Nil)) else Core.C_List_Nil)))

# 211 "app/Vunac/Driver/Target.vuna"
let v_pluginRunArgv = (fun (bin : string) (target : string) (outDir : string) (duration : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ((String.concat "" ["timeout -s KILL "; duration; "s \"$@\"\ncode=$?\nif [ $code -eq 137 ] || [ $code -eq 124 ]; then printf timeout > \""; ((v_pluginTimedOutPath outDir) target); "\"; fi\nexit $code\n"]), (Core.C_List__x58__x58_ ("sh", Core.C_List_Nil))))))))) ((((v_pluginArgv bin) target) outDir) printResult)))

# 218 "app/Vunac/Driver/Target.vuna"
let v_runBackend = (fun (dtb_u_u219 : string) (dtb_u_u220 : string) (dtb_u_u221 : string) (dtb_u_u226 : string) (dtb_u_u227 : string) (dtb_u_u228 : string) (dtb_u_u229 : bool) (dtb_u_u230 : string) -> (Obj.repr ((fun dtb_u_u235 -> (let dtb_u_u238 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u219) ((v_irPathOf dtb_u_u230) dtb_u_u226)) dtb_u_u228) dtb_u_u235) in (let dtb_u_u246 = ((v_pluginTimeoutEff_u_udirect dtb_u_u220) dtb_u_u235) in (let dtb_u_u252 = Obj.obj ((if (dtb_u_u246 = "0") then (let dtb_u_u255 = false in (Obj.repr ((fun dtb_u_u256 -> dtb_u_u255)))) else (v_hasTimeoutCmd dtb_u_u221))) in (let dtb_u_u257 = (dtb_u_u252 dtb_u_u235) in (let dtb_u_u265 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u219) ((v_pluginTimedOutPath dtb_u_u230) dtb_u_u226)) dtb_u_u235) in (let dtb_u_u271 = Obj.obj ((if dtb_u_u265 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u219) ((v_pluginTimedOutPath dtb_u_u230) dtb_u_u226)) else (let dtb_u_u274 = 0 in (Obj.repr ((fun dtb_u_u275 -> dtb_u_u274)))))) in (let dtb_u_u276 = (dtb_u_u271 dtb_u_u235) in (let dtb_u_u282 = Obj.obj ((if dtb_u_u257 then (let dtb_u_u285 = (((((v_pluginRunArgv dtb_u_u227) dtb_u_u226) dtb_u_u230) dtb_u_u246) dtb_u_u229) in (Obj.repr ((fun dtb_u_u286 -> dtb_u_u285)))) else (let dtb_u_u288 = ((((v_pluginArgv dtb_u_u227) dtb_u_u226) dtb_u_u230) dtb_u_u229) in (Obj.repr ((fun dtb_u_u289 -> dtb_u_u288)))))) in (let dtb_u_u290 = (dtb_u_u282 dtb_u_u235) in (let dtb_u_u298 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u221) ".") dtb_u_u290) dtb_u_u235) in (let dtb_u_u304 = Obj.obj ((if dtb_u_u257 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u219) ((v_pluginTimedOutPath dtb_u_u230) dtb_u_u226)) else (let dtb_u_u307 = false in (Obj.repr ((fun dtb_u_u308 -> dtb_u_u307)))))) in (let dtb_u_u309 = (dtb_u_u304 dtb_u_u235) in (let dtb_u_u315 = Obj.obj ((if dtb_u_u309 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u219) ((v_pluginTimedOutPath dtb_u_u230) dtb_u_u226)) else (let dtb_u_u318 = 0 in (Obj.repr ((fun dtb_u_u319 -> dtb_u_u318)))))) in (let dtb_u_u320 = (dtb_u_u315 dtb_u_u235) in (let dtb_u_u328 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u219) ((v_diagPathOf dtb_u_u230) dtb_u_u226)) dtb_u_u235) in (let dtb_u_u334 = Obj.obj ((if dtb_u_u328 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u219) ((v_diagPathOf dtb_u_u230) dtb_u_u226)) else (let dtb_u_u337 = "" in (Obj.repr ((fun dtb_u_u338 -> dtb_u_u337)))))) in (let dtb_u_u339 = (dtb_u_u334 dtb_u_u235) in (let dtb_u_u347 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u219) ((v_filesPathOf dtb_u_u230) dtb_u_u226)) dtb_u_u235) in (let dtb_u_u353 = Obj.obj ((if dtb_u_u347 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u219) ((v_filesPathOf dtb_u_u230) dtb_u_u226)) else (let dtb_u_u356 = "" in (Obj.repr ((fun dtb_u_u357 -> dtb_u_u356)))))) in (let dtb_u_u358 = (dtb_u_u353 dtb_u_u235) in (let dtb_u_u366 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u220) "VUNA_KEEP_PLUGIN_IR") dtb_u_u235) in (let dtb_u_u372 = Obj.obj ((if (dtb_u_u366 = "") then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u219) ((v_irPathOf dtb_u_u230) dtb_u_u226)) else (let dtb_u_u375 = 0 in (Obj.repr ((fun dtb_u_u376 -> dtb_u_u375)))))) in (let dtb_u_u377 = (dtb_u_u372 dtb_u_u235) in (let dtb_u_u383 = Obj.obj ((if dtb_u_u347 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u219) ((v_filesPathOf dtb_u_u230) dtb_u_u226)) else (let dtb_u_u386 = 0 in (Obj.repr ((fun dtb_u_u387 -> dtb_u_u386)))))) in (let dtb_u_u388 = (dtb_u_u383 dtb_u_u235) in (let dtb_u_u394 = Obj.obj ((if dtb_u_u328 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u219) ((v_diagPathOf dtb_u_u230) dtb_u_u226)) else (let dtb_u_u397 = 0 in (Obj.repr ((fun dtb_u_u398 -> dtb_u_u397)))))) in (let dtb_u_u399 = (dtb_u_u394 dtb_u_u235) in (if dtb_u_u309 then (let dtb_u_u401 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag dtb_u_u226) dtb_u_u246))) in dtb_u_u401) else (if (dtb_u_u298 = 0) then (let dtb_u_u403 = (v_splitNames dtb_u_u358) in (let dtb_u_u404 = (v_decodedDiags dtb_u_u339) in (let dtb_u_u406 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u403; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u404 })) in dtb_u_u406))) else (let dtb_u_u409 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u339)) dtb_u_u226) dtb_u_u298))) in dtb_u_u409))))))))))))))))))))))))))))))))))

# 218 "app/Vunac/Driver/Target.vuna"
let v_runBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (irText : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u238 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) irText) _u_ueffTok) in (let dtb_u_u246 = ((v_pluginTimeoutEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u252 = Obj.obj ((if (dtb_u_u246 = "0") then (let dtb_u_u255 = false in (Obj.repr ((fun dtb_u_u256 -> dtb_u_u255)))) else (v_hasTimeoutCmd nProcess))) in (let dtb_u_u257 = (dtb_u_u252 _u_ueffTok) in (let dtb_u_u265 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_pluginTimedOutPath outDir) target)) _u_ueffTok) in (let dtb_u_u271 = Obj.obj ((if dtb_u_u265 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u274 = 0 in (Obj.repr ((fun dtb_u_u275 -> dtb_u_u274)))))) in (let dtb_u_u276 = (dtb_u_u271 _u_ueffTok) in (let dtb_u_u282 = Obj.obj ((if dtb_u_u257 then (let dtb_u_u285 = (((((v_pluginRunArgv bin) target) outDir) dtb_u_u246) printResult) in (Obj.repr ((fun dtb_u_u286 -> dtb_u_u285)))) else (let dtb_u_u288 = ((((v_pluginArgv bin) target) outDir) printResult) in (Obj.repr ((fun dtb_u_u289 -> dtb_u_u288)))))) in (let dtb_u_u290 = (dtb_u_u282 _u_ueffTok) in (let dtb_u_u298 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") dtb_u_u290) _u_ueffTok) in (let dtb_u_u304 = Obj.obj ((if dtb_u_u257 then ((B_dEffect_dFs.v_fsFileExists nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u307 = false in (Obj.repr ((fun dtb_u_u308 -> dtb_u_u307)))))) in (let dtb_u_u309 = (dtb_u_u304 _u_ueffTok) in (let dtb_u_u315 = Obj.obj ((if dtb_u_u309 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u318 = 0 in (Obj.repr ((fun dtb_u_u319 -> dtb_u_u318)))))) in (let dtb_u_u320 = (dtb_u_u315 _u_ueffTok) in (let dtb_u_u328 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_diagPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u334 = Obj.obj ((if dtb_u_u328 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u337 = "" in (Obj.repr ((fun dtb_u_u338 -> dtb_u_u337)))))) in (let dtb_u_u339 = (dtb_u_u334 _u_ueffTok) in (let dtb_u_u347 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_filesPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u353 = Obj.obj ((if dtb_u_u347 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u356 = "" in (Obj.repr ((fun dtb_u_u357 -> dtb_u_u356)))))) in (let dtb_u_u358 = (dtb_u_u353 _u_ueffTok) in (let dtb_u_u366 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (let dtb_u_u372 = Obj.obj ((if (dtb_u_u366 = "") then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_irPathOf outDir) target)) else (let dtb_u_u375 = 0 in (Obj.repr ((fun dtb_u_u376 -> dtb_u_u375)))))) in (let dtb_u_u377 = (dtb_u_u372 _u_ueffTok) in (let dtb_u_u383 = Obj.obj ((if dtb_u_u347 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u386 = 0 in (Obj.repr ((fun dtb_u_u387 -> dtb_u_u386)))))) in (let dtb_u_u388 = (dtb_u_u383 _u_ueffTok) in (let dtb_u_u394 = Obj.obj ((if dtb_u_u328 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u397 = 0 in (Obj.repr ((fun dtb_u_u398 -> dtb_u_u397)))))) in (let dtb_u_u399 = (dtb_u_u394 _u_ueffTok) in (if dtb_u_u309 then (let dtb_u_u401 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag target) dtb_u_u246))) in dtb_u_u401) else (if (dtb_u_u298 = 0) then (let dtb_u_u403 = (v_splitNames dtb_u_u358) in (let dtb_u_u404 = (v_decodedDiags dtb_u_u339) in (let dtb_u_u406 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u403; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u404 })) in dtb_u_u406))) else (let dtb_u_u409 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u339)) target) dtb_u_u298))) in dtb_u_u409)))))))))))))))))))))))))))))))

# 160 "app/Vunac/Driver/Target.vuna"
let v_dispatchWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) -> ((((((((v_runBackend nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir))

# 160 "app/Vunac/Driver/Target.vuna"
let v_dispatchWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((v_runBackend_u_udirect nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir) _u_ueffTok))

# 93 "app/Vunac/Driver/Target.vuna"
let v_dispatch = (fun (dtb_u_u423 : string) (dtb_u_u424 : string) (dtb_u_u425 : string) (dtb_u_u430 : string) (dtb_u_u431 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u432 : bool) (dtb_u_u433 : string) -> (if (dtb_u_u430 = "native") then (let dtb_u_u434 = (v_stripLocProgram dtb_u_u431) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u434).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u435) -> (let dtb_u_u437 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u435)) in (Obj.repr ((fun dtb_u_u438 -> dtb_u_u437))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u439) -> ((((((v_dispatchNative dtb_u_u423) dtb_u_u424) dtb_u_u425) dtb_u_u434) dtb_u_u432) dtb_u_u433)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u440 = (if (dtb_u_u430 = "ocaml") then dtb_u_u431 else (v_stripLocProgram dtb_u_u431)) in (match ((Vuna_dIr_dValidate.v_validateTarget dtb_u_u430) (dtb_u_u440).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u441) -> (let dtb_u_u443 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u441)) in (Obj.repr ((fun dtb_u_u444 -> dtb_u_u443))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u445) -> (Obj.repr ((fun dtb_u_u450 -> (let dtb_u_u453 = ((((v_findBackend_u_udirect dtb_u_u424) dtb_u_u423) dtb_u_u430) dtb_u_u450) in (match dtb_u_u453 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u455 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag dtb_u_u430))) in dtb_u_u455)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u457) -> (((((((((v_dispatchWith_u_udirect dtb_u_u423) dtb_u_u424) dtb_u_u425) dtb_u_u430) dtb_u_u457) dtb_u_u440) dtb_u_u432) dtb_u_u433) dtb_u_u450)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))

# 93 "app/Vunac/Driver/Target.vuna"
let v_dispatch_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrProgram) (mc2 : bool) (mc3 : string) _u_ueffTok -> (if (mc0 = "native") then (let dtb_u_u434 = (v_stripLocProgram mc1) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u434).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u435) -> (let dtb_u_u437 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u435)) in dtb_u_u437)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u439) -> (((((((v_dispatchNative_u_udirect nFs) nEnv) nProcess) dtb_u_u434) mc2) mc3) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u440 = (if (mc0 = "ocaml") then mc1 else (v_stripLocProgram mc1)) in (match ((Vuna_dIr_dValidate.v_validateTarget mc0) (dtb_u_u440).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u441) -> (let dtb_u_u443 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u441)) in dtb_u_u443)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u445) -> (let dtb_u_u453 = ((((v_findBackend_u_udirect nEnv) nFs) mc0) _u_ueffTok) in (match dtb_u_u453 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u455 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag mc0))) in dtb_u_u455)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u457) -> (((((((((v_dispatchWith_u_udirect nFs) nEnv) nProcess) mc0) dtb_u_u457) dtb_u_u440) mc2) mc3) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 79 "app/Vunac/Driver/Target.vuna"
let v_compileBackend = (fun (dtb_u_u458 : string) (dtb_u_u459 : string) (dtb_u_u460 : string) (dtb_u_u465 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u466 : string) (dtb_u_u467 : string) (dtb_u_u468 : bool) (dtb_u_u469 : string) -> (Obj.repr ((fun dtb_u_u474 -> (let dtb_u_u477 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u458) dtb_u_u460) dtb_u_u469) dtb_u_u474) in (let dtb_u_u485 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u458) dtb_u_u459) dtb_u_u460) dtb_u_u465) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u467))) dtb_u_u474) in (match dtb_u_u485 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u486) -> (let dtb_u_u488 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u486)) in dtb_u_u488)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u490) -> (let dtb_u_u491 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u490) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u491).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u491).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u491).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u492) -> (let dtb_u_u494 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u492)) in dtb_u_u494)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u496) -> ((((((((v_dispatch_u_udirect dtb_u_u458) dtb_u_u459) dtb_u_u460) dtb_u_u466) dtb_u_u496) dtb_u_u468) dtb_u_u469) dtb_u_u474)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 79 "app/Vunac/Driver/Target.vuna"
let v_compileBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u477 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u485 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u485 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u486) -> (let dtb_u_u488 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u486)) in dtb_u_u488)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u490) -> (let dtb_u_u491 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u490) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u491).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u491).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u491).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u492) -> (let dtb_u_u494 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u492)) in dtb_u_u494)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u496) -> ((((((((v_dispatch_u_udirect nFs) nEnv) nProcess) target) dtb_u_u496) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
