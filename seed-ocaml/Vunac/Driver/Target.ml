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

# 153 "app/Vunac/Driver/Target.vuna"
let rec v_writeNativeFiles = (fun (dtb_u_u7 : string) (dtb_u_u8 : string) (dtb_u_u12 : string) (dtb_u_u13 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u13 with
  | Core.C_List__x58__x58_ (dtb_u_u14, dtb_u_u15) -> (Obj.repr ((fun dtb_u_u20 -> (let dtb_u_u23 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u7) dtb_u_u8) (Base_dLoc.v_parentOfPath (String.concat "" [dtb_u_u12; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)]))) dtb_u_u20) in (let dtb_u_u31 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u7) (String.concat "" [dtb_u_u12; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u14)) dtb_u_u20) in (((((v_writeNativeFiles_u_udirect dtb_u_u7) dtb_u_u8) dtb_u_u12) dtb_u_u15) dtb_u_u20))))))
  | Core.C_List_Nil -> (let dtb_u_u33 = 0 in (Obj.repr ((fun dtb_u_u34 -> dtb_u_u33))))
  | _ -> failwith "DT: impossible branch"
))
# 153 "app/Vunac/Driver/Target.vuna"
and v_writeNativeFiles_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u14, dtb_u_u15) -> (let dtb_u_u23 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (Base_dLoc.v_parentOfPath (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)]))) _u_ueffTok) in (let dtb_u_u31 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u14)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u14)) _u_ueffTok) in (((((v_writeNativeFiles_u_udirect nFs) nProcess) mc0) dtb_u_u15) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u33 = 0 in dtb_u_u33)
  | _ -> failwith "DT: impossible branch"
))

# 162 "app/Vunac/Driver/Target.vuna"
let v_stripLocProgram = Vuna_dIr_dSynthetic.v_stripRtLocsProgram

# 182 "app/Vunac/Driver/Target.vuna"
let rec v_isDurationTextGo = (fun (mc0 : int Core.t_List) (mc1 : bool) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (if (if (dtb__7 >= 48) then (dtb__7 <= 57) else false) then (((v_isDurationTextGo dtb__8) true) mc2) else (if (if (dtb__7 = 46) then (Core.v_not mc2) else false) then (((v_isDurationTextGo dtb__8) mc1) true) else false))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 179 "app/Vunac/Driver/Target.vuna"
let v_isDurationText = (fun (s : string) -> (if (s = "") then false else (((v_isDurationTextGo (Core.dtp_unpack s)) false) false)))

# 172 "app/Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff = (fun (dtb_u_u41 : string) -> (Obj.repr ((fun dtb_u_u48 -> (let dtb_u_u51 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u41) "VUNA_PLUGIN_TIMEOUT") dtb_u_u48) in (let dtb_u_u53 = (if (v_isDurationText dtb_u_u51) then dtb_u_u51 else "300") in dtb_u_u53))))))

# 172 "app/Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u51 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_PLUGIN_TIMEOUT") _u_ueffTok) in (let dtb_u_u53 = (if (v_isDurationText dtb_u_u51) then dtb_u_u51 else "300") in dtb_u_u53)))

# 190 "app/Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd = (fun (dtb_u_u55 : string) -> (Obj.repr ((fun dtb_u_u62 -> (let dtb_u_u65 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u55) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) dtb_u_u62) in (let dtb_u_u67 = (dtb_u_u65 = 0) in dtb_u_u67))))))

# 190 "app/Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd_u_udirect = (fun (nProcess : string) _u_ueffTok -> (let dtb_u_u65 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u67 = (dtb_u_u65 = 0) in dtb_u_u67)))

# 196 "app/Vunac/Driver/Target.vuna"
let v_pluginTimedOutDiag = (fun (target : string) (duration : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName target); "` timed out after "; duration; "s (raise or disable with VUNA_PLUGIN_TIMEOUT)"])))

# 211 "app/Vunac/Driver/Target.vuna"
let v_pluginTimedOutPath = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-plugin-timeout-"; target]))

# 260 "app/Vunac/Driver/Target.vuna"
let v_decodedDiags = (fun (payload : string) -> (match (Base_dDiagnostic_dCodec.v_decDiagnostics payload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> dtb__13
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 266 "app/Vunac/Driver/Target.vuna"
let v_firstDiagOr = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List_Nil -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName mc1); "` failed with exit code "; (string_of_int mc2)]))
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 276 "app/Vunac/Driver/Target.vuna"
let v_missingBackendDiag = (fun (target : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend plugin `"; (v_backendBinaryName target); "` is not installed (expected next to `vuna`)"])))

# 286 "app/Vunac/Driver/Target.vuna"
let v_splitNames = (fun (payload : string) -> ((B_dData_dList.v_filter (fun (s : string) -> (s <> ""))) ((B_dData_dString.v_split "\n") payload)))

# 289 "app/Vunac/Driver/Target.vuna"
let v_backendPath = (fun (dir : string) (target : string) -> (String.concat "" [dir; "/"; (v_backendBinaryName target)]))

# 69 "app/Vunac/Driver/Target.vuna"
let rec v_searchBackend = (fun (dtb_u_u85 : string) (dtb_u_u86 : string) (dtb_u_u90 : string Core.t_List) (dtb_u_u91 : string) -> (match dtb_u_u90 with
  | Core.C_List__x58__x58_ (dtb_u_u92, dtb_u_u93) -> (if (dtb_u_u92 = "") then ((((v_searchBackend dtb_u_u85) dtb_u_u86) dtb_u_u93) dtb_u_u91) else (Obj.repr ((fun dtb_u_u98 -> (let dtb_u_u101 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u86) ((v_backendPath dtb_u_u92) dtb_u_u91)) dtb_u_u98) in (if dtb_u_u101 then (let dtb_u_u103 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u92) dtb_u_u91))) in dtb_u_u103) else (((((v_searchBackend_u_udirect dtb_u_u85) dtb_u_u86) dtb_u_u93) dtb_u_u91) dtb_u_u98)))))))
  | Core.C_List_Nil -> (let dtb_u_u106 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u107 -> dtb_u_u106))))
  | _ -> failwith "DT: impossible branch"
))
# 69 "app/Vunac/Driver/Target.vuna"
and v_searchBackend_u_udirect = (fun (nEnv : string) (nFs : string) (mc0 : string Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u92, dtb_u_u93) -> (if (dtb_u_u92 = "") then (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u93) mc1) _u_ueffTok) else (let dtb_u_u101 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_backendPath dtb_u_u92) mc1)) _u_ueffTok) in (if dtb_u_u101 then (let dtb_u_u103 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u92) mc1))) in dtb_u_u103) else (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u93) mc1) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u106 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u106)
  | _ -> failwith "DT: impossible branch"
))

# 59 "app/Vunac/Driver/Target.vuna"
let v_findBackend = (fun (dtb_u_u108 : string) (dtb_u_u109 : string) (dtb_u_u113 : string) -> (Obj.repr ((fun dtb_u_u118 -> (let dtb_u_u121 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u108) dtb_u_u118) in (let dtb_u_u129 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u108) "VUNA_EXEC_PATH") dtb_u_u118) in (((((v_searchBackend_u_udirect dtb_u_u108) dtb_u_u109) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u121), Core.C_List_Nil))) (v_execDirs dtb_u_u129))) dtb_u_u113) dtb_u_u118)))))))

# 59 "app/Vunac/Driver/Target.vuna"
let v_findBackend_u_udirect = (fun (nEnv : string) (nFs : string) (target : string) _u_ueffTok -> (let dtb_u_u121 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u129 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_EXEC_PATH") _u_ueffTok) in (((((v_searchBackend_u_udirect nEnv) nFs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u121), Core.C_List_Nil))) (v_execDirs dtb_u_u129))) target) _u_ueffTok))))

# 292 "app/Vunac/Driver/Target.vuna"
let v_irPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-ir-"; target]))

# 141 "app/Vunac/Driver/Target.vuna"
let v_keepPluginIr = (fun (dtb_u_u132 : string) (dtb_u_u133 : string) (dtb_u_u137 : string) (dtb_u_u138 : string) (dtb_u_u139 : Vuna_dIr_dModel.t_IrProgram) -> (Obj.repr ((fun dtb_u_u144 -> (let dtb_u_u147 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u133) "VUNA_KEEP_PLUGIN_IR") dtb_u_u144) in (if (dtb_u_u147 = "") then (let dtb_u_u149 = 0 in dtb_u_u149) else (let dtb_u_u158 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u132) ((v_irPathOf dtb_u_u137) dtb_u_u138)) (Vuna_dIr_dCodec.v_encodeProgram dtb_u_u139)) dtb_u_u144) in (let dtb_u_u160 = 0 in dtb_u_u160))))))))

# 141 "app/Vunac/Driver/Target.vuna"
let v_keepPluginIr_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (target : string) (program : Vuna_dIr_dModel.t_IrProgram) _u_ueffTok -> (let dtb_u_u147 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (if (dtb_u_u147 = "") then (let dtb_u_u149 = 0 in dtb_u_u149) else (let dtb_u_u158 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) (Vuna_dIr_dCodec.v_encodeProgram program)) _u_ueffTok) in (let dtb_u_u160 = 0 in dtb_u_u160)))))

# 123 "app/Vunac/Driver/Target.vuna"
let v_dispatchNative = (fun (dtb_u_u162 : string) (dtb_u_u163 : string) (dtb_u_u164 : string) (dtb_u_u169 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u170 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u171 : bool) (dtb_u_u172 : string) -> (Obj.repr ((fun dtb_u_u177 -> (let dtb_u_u180 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u163) "VUNA_STAGE_CHECK") dtb_u_u177) in (let dtb_u_u181 = (dtb_u_u180 = "all") in (match ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel dtb_u_u169) dtb_u_u181) dtb_u_u170) dtb_u_u171) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u182) -> (let dtb_u_u184 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u182)))) in dtb_u_u184)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u186) -> (let dtb_u_u187 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u186) in (let dtb_u_u195 = ((((((v_keepPluginIr_u_udirect dtb_u_u162) dtb_u_u163) dtb_u_u172) "native") dtb_u_u170) dtb_u_u177) in (let dtb_u_u203 = (((((v_writeNativeFiles_u_udirect dtb_u_u162) dtb_u_u164) dtb_u_u172) dtb_u_u187) dtb_u_u177) in (let dtb_u_u205 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u187); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") dtb_u_u170) })) in dtb_u_u205))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 123 "app/Vunac/Driver/Target.vuna"
let v_dispatchNative_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u180 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_STAGE_CHECK") _u_ueffTok) in (let dtb_u_u181 = (dtb_u_u180 = "all") in (match ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel level) dtb_u_u181) program) printResult) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u182) -> (let dtb_u_u184 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u182)))) in dtb_u_u184)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u186) -> (let dtb_u_u187 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u186) in (let dtb_u_u195 = ((((((v_keepPluginIr_u_udirect nFs) nEnv) outDir) "native") program) _u_ueffTok) in (let dtb_u_u203 = (((((v_writeNativeFiles_u_udirect nFs) nProcess) outDir) dtb_u_u187) _u_ueffTok) in (let dtb_u_u205 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u187); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") program) })) in dtb_u_u205))))
  | _ -> failwith "DT: impossible branch"
))))

# 295 "app/Vunac/Driver/Target.vuna"
let v_diagPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-diag-"; target]))

# 298 "app/Vunac/Driver/Target.vuna"
let v_filesPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-files-"; target]))

# 205 "app/Vunac/Driver/Target.vuna"
let v_pluginArgv = (fun (bin : string) (target : string) (outDir : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (bin, (Core.C_List__x58__x58_ ("--ir", (Core.C_List__x58__x58_ (((v_irPathOf outDir) target), (Core.C_List__x58__x58_ ("--out", (Core.C_List__x58__x58_ (outDir, (Core.C_List__x58__x58_ ("--diag", (Core.C_List__x58__x58_ (((v_diagPathOf outDir) target), (Core.C_List__x58__x58_ ("--files", (Core.C_List__x58__x58_ (((v_filesPathOf outDir) target), Core.C_List_Nil))))))))))))))))))) (if printResult then (Core.C_List__x58__x58_ ("--print", Core.C_List_Nil)) else Core.C_List_Nil)))

# 217 "app/Vunac/Driver/Target.vuna"
let v_pluginRunArgv = (fun (bin : string) (target : string) (outDir : string) (duration : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ((String.concat "" ["timeout -s KILL "; duration; "s \"$@\"\ncode=$?\nif [ $code -eq 137 ] || [ $code -eq 124 ]; then printf timeout > \""; ((v_pluginTimedOutPath outDir) target); "\"; fi\nexit $code\n"]), (Core.C_List__x58__x58_ ("sh", Core.C_List_Nil))))))))) ((((v_pluginArgv bin) target) outDir) printResult)))

# 224 "app/Vunac/Driver/Target.vuna"
let v_runBackend = (fun (dtb_u_u220 : string) (dtb_u_u221 : string) (dtb_u_u222 : string) (dtb_u_u227 : string) (dtb_u_u228 : string) (dtb_u_u229 : string) (dtb_u_u230 : bool) (dtb_u_u231 : string) -> (Obj.repr ((fun dtb_u_u236 -> (let dtb_u_u239 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u220) ((v_irPathOf dtb_u_u231) dtb_u_u227)) dtb_u_u229) dtb_u_u236) in (let dtb_u_u247 = ((v_pluginTimeoutEff_u_udirect dtb_u_u221) dtb_u_u236) in (let dtb_u_u253 = Obj.obj ((if (dtb_u_u247 = "0") then (let dtb_u_u256 = false in (Obj.repr ((fun dtb_u_u257 -> dtb_u_u256)))) else (v_hasTimeoutCmd dtb_u_u222))) in (let dtb_u_u258 = (dtb_u_u253 dtb_u_u236) in (let dtb_u_u266 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u220) ((v_pluginTimedOutPath dtb_u_u231) dtb_u_u227)) dtb_u_u236) in (let dtb_u_u272 = Obj.obj ((if dtb_u_u266 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u220) ((v_pluginTimedOutPath dtb_u_u231) dtb_u_u227)) else (let dtb_u_u275 = 0 in (Obj.repr ((fun dtb_u_u276 -> dtb_u_u275)))))) in (let dtb_u_u277 = (dtb_u_u272 dtb_u_u236) in (let dtb_u_u283 = Obj.obj ((if dtb_u_u258 then (let dtb_u_u286 = (((((v_pluginRunArgv dtb_u_u228) dtb_u_u227) dtb_u_u231) dtb_u_u247) dtb_u_u230) in (Obj.repr ((fun dtb_u_u287 -> dtb_u_u286)))) else (let dtb_u_u289 = ((((v_pluginArgv dtb_u_u228) dtb_u_u227) dtb_u_u231) dtb_u_u230) in (Obj.repr ((fun dtb_u_u290 -> dtb_u_u289)))))) in (let dtb_u_u291 = (dtb_u_u283 dtb_u_u236) in (let dtb_u_u299 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u222) ".") dtb_u_u291) dtb_u_u236) in (let dtb_u_u305 = Obj.obj ((if dtb_u_u258 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u220) ((v_pluginTimedOutPath dtb_u_u231) dtb_u_u227)) else (let dtb_u_u308 = false in (Obj.repr ((fun dtb_u_u309 -> dtb_u_u308)))))) in (let dtb_u_u310 = (dtb_u_u305 dtb_u_u236) in (let dtb_u_u316 = Obj.obj ((if dtb_u_u310 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u220) ((v_pluginTimedOutPath dtb_u_u231) dtb_u_u227)) else (let dtb_u_u319 = 0 in (Obj.repr ((fun dtb_u_u320 -> dtb_u_u319)))))) in (let dtb_u_u321 = (dtb_u_u316 dtb_u_u236) in (let dtb_u_u329 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u220) ((v_diagPathOf dtb_u_u231) dtb_u_u227)) dtb_u_u236) in (let dtb_u_u335 = Obj.obj ((if dtb_u_u329 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u220) ((v_diagPathOf dtb_u_u231) dtb_u_u227)) else (let dtb_u_u338 = "" in (Obj.repr ((fun dtb_u_u339 -> dtb_u_u338)))))) in (let dtb_u_u340 = (dtb_u_u335 dtb_u_u236) in (let dtb_u_u348 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u220) ((v_filesPathOf dtb_u_u231) dtb_u_u227)) dtb_u_u236) in (let dtb_u_u354 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u220) ((v_filesPathOf dtb_u_u231) dtb_u_u227)) else (let dtb_u_u357 = "" in (Obj.repr ((fun dtb_u_u358 -> dtb_u_u357)))))) in (let dtb_u_u359 = (dtb_u_u354 dtb_u_u236) in (let dtb_u_u367 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u221) "VUNA_KEEP_PLUGIN_IR") dtb_u_u236) in (let dtb_u_u373 = Obj.obj ((if (dtb_u_u367 = "") then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u220) ((v_irPathOf dtb_u_u231) dtb_u_u227)) else (let dtb_u_u376 = 0 in (Obj.repr ((fun dtb_u_u377 -> dtb_u_u376)))))) in (let dtb_u_u378 = (dtb_u_u373 dtb_u_u236) in (let dtb_u_u384 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u220) ((v_filesPathOf dtb_u_u231) dtb_u_u227)) else (let dtb_u_u387 = 0 in (Obj.repr ((fun dtb_u_u388 -> dtb_u_u387)))))) in (let dtb_u_u389 = (dtb_u_u384 dtb_u_u236) in (let dtb_u_u395 = Obj.obj ((if dtb_u_u329 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u220) ((v_diagPathOf dtb_u_u231) dtb_u_u227)) else (let dtb_u_u398 = 0 in (Obj.repr ((fun dtb_u_u399 -> dtb_u_u398)))))) in (let dtb_u_u400 = (dtb_u_u395 dtb_u_u236) in (if dtb_u_u310 then (let dtb_u_u402 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag dtb_u_u227) dtb_u_u247))) in dtb_u_u402) else (if (dtb_u_u299 = 0) then (let dtb_u_u404 = (v_splitNames dtb_u_u359) in (let dtb_u_u405 = (v_decodedDiags dtb_u_u340) in (let dtb_u_u407 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u404; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u405 })) in dtb_u_u407))) else (let dtb_u_u410 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u340)) dtb_u_u227) dtb_u_u299))) in dtb_u_u410))))))))))))))))))))))))))))))))))

# 224 "app/Vunac/Driver/Target.vuna"
let v_runBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (irText : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u239 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) irText) _u_ueffTok) in (let dtb_u_u247 = ((v_pluginTimeoutEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u253 = Obj.obj ((if (dtb_u_u247 = "0") then (let dtb_u_u256 = false in (Obj.repr ((fun dtb_u_u257 -> dtb_u_u256)))) else (v_hasTimeoutCmd nProcess))) in (let dtb_u_u258 = (dtb_u_u253 _u_ueffTok) in (let dtb_u_u266 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_pluginTimedOutPath outDir) target)) _u_ueffTok) in (let dtb_u_u272 = Obj.obj ((if dtb_u_u266 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u275 = 0 in (Obj.repr ((fun dtb_u_u276 -> dtb_u_u275)))))) in (let dtb_u_u277 = (dtb_u_u272 _u_ueffTok) in (let dtb_u_u283 = Obj.obj ((if dtb_u_u258 then (let dtb_u_u286 = (((((v_pluginRunArgv bin) target) outDir) dtb_u_u247) printResult) in (Obj.repr ((fun dtb_u_u287 -> dtb_u_u286)))) else (let dtb_u_u289 = ((((v_pluginArgv bin) target) outDir) printResult) in (Obj.repr ((fun dtb_u_u290 -> dtb_u_u289)))))) in (let dtb_u_u291 = (dtb_u_u283 _u_ueffTok) in (let dtb_u_u299 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") dtb_u_u291) _u_ueffTok) in (let dtb_u_u305 = Obj.obj ((if dtb_u_u258 then ((B_dEffect_dFs.v_fsFileExists nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u308 = false in (Obj.repr ((fun dtb_u_u309 -> dtb_u_u308)))))) in (let dtb_u_u310 = (dtb_u_u305 _u_ueffTok) in (let dtb_u_u316 = Obj.obj ((if dtb_u_u310 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u319 = 0 in (Obj.repr ((fun dtb_u_u320 -> dtb_u_u319)))))) in (let dtb_u_u321 = (dtb_u_u316 _u_ueffTok) in (let dtb_u_u329 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_diagPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u335 = Obj.obj ((if dtb_u_u329 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u338 = "" in (Obj.repr ((fun dtb_u_u339 -> dtb_u_u338)))))) in (let dtb_u_u340 = (dtb_u_u335 _u_ueffTok) in (let dtb_u_u348 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_filesPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u354 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u357 = "" in (Obj.repr ((fun dtb_u_u358 -> dtb_u_u357)))))) in (let dtb_u_u359 = (dtb_u_u354 _u_ueffTok) in (let dtb_u_u367 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (let dtb_u_u373 = Obj.obj ((if (dtb_u_u367 = "") then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_irPathOf outDir) target)) else (let dtb_u_u376 = 0 in (Obj.repr ((fun dtb_u_u377 -> dtb_u_u376)))))) in (let dtb_u_u378 = (dtb_u_u373 _u_ueffTok) in (let dtb_u_u384 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u387 = 0 in (Obj.repr ((fun dtb_u_u388 -> dtb_u_u387)))))) in (let dtb_u_u389 = (dtb_u_u384 _u_ueffTok) in (let dtb_u_u395 = Obj.obj ((if dtb_u_u329 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u398 = 0 in (Obj.repr ((fun dtb_u_u399 -> dtb_u_u398)))))) in (let dtb_u_u400 = (dtb_u_u395 _u_ueffTok) in (if dtb_u_u310 then (let dtb_u_u402 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag target) dtb_u_u247))) in dtb_u_u402) else (if (dtb_u_u299 = 0) then (let dtb_u_u404 = (v_splitNames dtb_u_u359) in (let dtb_u_u405 = (v_decodedDiags dtb_u_u340) in (let dtb_u_u407 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u404; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u405 })) in dtb_u_u407))) else (let dtb_u_u410 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u340)) target) dtb_u_u299))) in dtb_u_u410)))))))))))))))))))))))))))))))

# 166 "app/Vunac/Driver/Target.vuna"
let v_dispatchWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) -> ((((((((v_runBackend nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir))

# 166 "app/Vunac/Driver/Target.vuna"
let v_dispatchWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((v_runBackend_u_udirect nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir) _u_ueffTok))

# 99 "app/Vunac/Driver/Target.vuna"
let v_dispatch = (fun (dtb_u_u424 : string) (dtb_u_u425 : string) (dtb_u_u426 : string) (dtb_u_u431 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u432 : string) (dtb_u_u433 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u434 : bool) (dtb_u_u435 : string) -> (if (dtb_u_u432 = "native") then (let dtb_u_u436 = (v_stripLocProgram dtb_u_u433) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u436).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u437) -> (let dtb_u_u439 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u437)) in (Obj.repr ((fun dtb_u_u440 -> dtb_u_u439))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u441) -> (((((((v_dispatchNative dtb_u_u424) dtb_u_u425) dtb_u_u426) dtb_u_u431) dtb_u_u436) dtb_u_u434) dtb_u_u435)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u442 = (if (dtb_u_u432 = "ocaml") then dtb_u_u433 else (v_stripLocProgram dtb_u_u433)) in (match ((Vuna_dIr_dValidate.v_validateTarget dtb_u_u432) (dtb_u_u442).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u443) -> (let dtb_u_u445 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u443)) in (Obj.repr ((fun dtb_u_u446 -> dtb_u_u445))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u447) -> (Obj.repr ((fun dtb_u_u452 -> (let dtb_u_u455 = ((((v_findBackend_u_udirect dtb_u_u425) dtb_u_u424) dtb_u_u432) dtb_u_u452) in (match dtb_u_u455 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u457 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag dtb_u_u432))) in dtb_u_u457)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u459) -> (((((((((v_dispatchWith_u_udirect dtb_u_u424) dtb_u_u425) dtb_u_u426) dtb_u_u432) dtb_u_u459) dtb_u_u442) dtb_u_u434) dtb_u_u435) dtb_u_u452)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))

# 99 "app/Vunac/Driver/Target.vuna"
let v_dispatch_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Vuna_dIr_dPassTable.t_OptLevel) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrProgram) (mc3 : bool) (mc4 : string) _u_ueffTok -> (if (mc1 = "native") then (let dtb_u_u436 = (v_stripLocProgram mc2) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u436).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u437) -> (let dtb_u_u439 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u437)) in dtb_u_u439)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u441) -> ((((((((v_dispatchNative_u_udirect nFs) nEnv) nProcess) mc0) dtb_u_u436) mc3) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u442 = (if (mc1 = "ocaml") then mc2 else (v_stripLocProgram mc2)) in (match ((Vuna_dIr_dValidate.v_validateTarget mc1) (dtb_u_u442).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u443) -> (let dtb_u_u445 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u443)) in dtb_u_u445)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u447) -> (let dtb_u_u455 = ((((v_findBackend_u_udirect nEnv) nFs) mc1) _u_ueffTok) in (match dtb_u_u455 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u457 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag mc1))) in dtb_u_u457)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u459) -> (((((((((v_dispatchWith_u_udirect nFs) nEnv) nProcess) mc1) dtb_u_u459) dtb_u_u442) mc3) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 85 "app/Vunac/Driver/Target.vuna"
let v_compileBackendWith = (fun (dtb_u_u460 : string) (dtb_u_u461 : string) (dtb_u_u462 : string) (dtb_u_u467 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u468 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u469 : string) (dtb_u_u470 : string) (dtb_u_u471 : bool) (dtb_u_u472 : string) -> (Obj.repr ((fun dtb_u_u477 -> (let dtb_u_u480 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u460) dtb_u_u462) dtb_u_u472) dtb_u_u477) in (let dtb_u_u488 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u460) dtb_u_u461) dtb_u_u462) dtb_u_u468) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u470))) dtb_u_u477) in (match dtb_u_u488 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u489) -> (let dtb_u_u491 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u489)) in dtb_u_u491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u493) -> (let dtb_u_u494 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u493) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u494).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u494).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u494).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u495) -> (let dtb_u_u497 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u495)) in dtb_u_u497)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u499) -> (((((((((v_dispatch_u_udirect dtb_u_u460) dtb_u_u461) dtb_u_u462) dtb_u_u467) dtb_u_u469) dtb_u_u499) dtb_u_u471) dtb_u_u472) dtb_u_u477)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 85 "app/Vunac/Driver/Target.vuna"
let v_compileBackendWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u480 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u488 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u488 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u489) -> (let dtb_u_u491 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u489)) in dtb_u_u491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u493) -> (let dtb_u_u494 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u493) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u494).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u494).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u494).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u495) -> (let dtb_u_u497 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u495)) in dtb_u_u497)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u499) -> (((((((((v_dispatch_u_udirect nFs) nEnv) nProcess) level) target) dtb_u_u499) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 81 "app/Vunac/Driver/Target.vuna"
let v_compileBackend = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> (((((((((v_compileBackendWith nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir))

# 81 "app/Vunac/Driver/Target.vuna"
let v_compileBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((((((((((v_compileBackendWith_u_udirect nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir) _u_ueffTok))
