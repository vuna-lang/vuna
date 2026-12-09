open Vuna_runtime
# 40 "Vunac/Driver/Target.vuna"
let v_backendBinaryName = (fun (target : string) -> ("vuna-target-" ^ target))

# 50 "Vunac/Driver/Target.vuna"
let v_dropLast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (B_dData_dList.v_reverse ((B_dData_dList.v_drop 1) (B_dData_dList.v_reverse mc0)))
))

# 54 "Vunac/Driver/Target.vuna"
let v_joinPathSlash = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "/"
  | _ -> ((B_dData_dString.v_join "/") mc0)
))

# 44 "Vunac/Driver/Target.vuna"
let v_dirOf = (fun (path : string) -> (match ((B_dData_dString.v_split "/") path) with
  | Core.C_List_Nil -> "."
  | dtb__0 -> (v_joinPathSlash (v_dropLast dtb__0))
))

# 66 "Vunac/Driver/Target.vuna"
let v_execDirs = (fun (s : string) -> (if (s = "") then Core.C_List_Nil else ((B_dData_dString.v_split ":") s)))

# 104 "Vunac/Driver/Target.vuna"
let v_forceObsProgram = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_IrProgram) -> (if mc0 then { mc1 with Vuna_dIr_dModel.f_IrProgram_irProgShared = { (mc1).Vuna_dIr_dModel.f_IrProgram_irProgShared with Vuna_dIr_dModel.f_IrShared_irSharedUsesObs = true } } else mc1))

# 166 "Vunac/Driver/Target.vuna"
let rec v_writeNativeFiles = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u14 : string) (dtb_u_u15 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u15 with
  | Core.C_List__x58__x58_ (dtb_u_u16, dtb_u_u17) -> (Obj.repr ((fun dtb_u_u22 -> (let dtb_u_u25 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u9) dtb_u_u10) (Base_dLoc.v_parentOfPath (String.concat "" [dtb_u_u14; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)]))) dtb_u_u22) in (let dtb_u_u33 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u9) (String.concat "" [dtb_u_u14; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u16)) dtb_u_u22) in (((((v_writeNativeFiles_u_udirect dtb_u_u9) dtb_u_u10) dtb_u_u14) dtb_u_u17) dtb_u_u22))))))
  | Core.C_List_Nil -> (let dtb_u_u35 = 0 in (Obj.repr ((fun dtb_u_u36 -> dtb_u_u35))))
  | _ -> failwith "DT: impossible branch"
))
# 166 "Vunac/Driver/Target.vuna"
and v_writeNativeFiles_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u16, dtb_u_u17) -> (let dtb_u_u25 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (Base_dLoc.v_parentOfPath (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)]))) _u_ueffTok) in (let dtb_u_u33 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u16)) _u_ueffTok) in (((((v_writeNativeFiles_u_udirect nFs) nProcess) mc0) dtb_u_u17) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u35 = 0 in dtb_u_u35)
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vunac/Driver/Target.vuna"
let v_stripLocProgram = Vuna_dIr_dSynthetic.v_stripRtLocsProgram

# 195 "Vunac/Driver/Target.vuna"
let rec v_isDurationTextGo = (fun (mc0 : int Core.t_List) (mc1 : bool) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (if (if (dtb__7 >= 48) then (dtb__7 <= 57) else false) then (((v_isDurationTextGo dtb__8) true) mc2) else (if (if (dtb__7 = 46) then (Core.v_not mc2) else false) then (((v_isDurationTextGo dtb__8) mc1) true) else false))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vunac/Driver/Target.vuna"
let v_isDurationText = (fun (s : string) -> (if (s = "") then false else (((v_isDurationTextGo (Core.dtp_unpack s)) false) false)))

# 185 "Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff = (fun (dtb_u_u43 : string) -> (Obj.repr ((fun dtb_u_u50 -> (let dtb_u_u53 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u43) "VUNA_PLUGIN_TIMEOUT") dtb_u_u50) in (let dtb_u_u55 = (if (v_isDurationText dtb_u_u53) then dtb_u_u53 else "300") in dtb_u_u55))))))

# 185 "Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u53 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_PLUGIN_TIMEOUT") _u_ueffTok) in (let dtb_u_u55 = (if (v_isDurationText dtb_u_u53) then dtb_u_u53 else "300") in dtb_u_u55)))

# 203 "Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd = (fun (dtb_u_u57 : string) -> (Obj.repr ((fun dtb_u_u64 -> (let dtb_u_u67 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u57) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) dtb_u_u64) in (let dtb_u_u69 = (dtb_u_u67 = 0) in dtb_u_u69))))))

# 203 "Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd_u_udirect = (fun (nProcess : string) _u_ueffTok -> (let dtb_u_u67 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u69 = (dtb_u_u67 = 0) in dtb_u_u69)))

# 209 "Vunac/Driver/Target.vuna"
let v_pluginTimedOutDiag = (fun (target : string) (duration : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName target); "` timed out after "; duration; "s (raise or disable with VUNA_PLUGIN_TIMEOUT)"])))

# 224 "Vunac/Driver/Target.vuna"
let v_pluginTimedOutPath = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-plugin-timeout-"; target]))

# 273 "Vunac/Driver/Target.vuna"
let v_decodedDiags = (fun (payload : string) -> (match (Base_dDiagnostic_dCodec.v_decDiagnostics payload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> dtb__13
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vunac/Driver/Target.vuna"
let v_firstDiagOr = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List_Nil -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName mc1); "` failed with exit code "; (string_of_int mc2)]))
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vunac/Driver/Target.vuna"
let v_missingBackendDiag = (fun (target : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend plugin `"; (v_backendBinaryName target); "` is not installed (expected next to `vuna`)"])))

# 299 "Vunac/Driver/Target.vuna"
let v_splitNames = (fun (payload : string) -> ((B_dData_dList.v_filter (fun (s : string) -> (s <> ""))) ((B_dData_dString.v_split "\n") payload)))

# 302 "Vunac/Driver/Target.vuna"
let v_backendPath = (fun (dir : string) (target : string) -> (String.concat "" [dir; "/"; (v_backendBinaryName target)]))

# 69 "Vunac/Driver/Target.vuna"
let rec v_searchBackend = (fun (dtb_u_u87 : string) (dtb_u_u88 : string) (dtb_u_u92 : string Core.t_List) (dtb_u_u93 : string) -> (match dtb_u_u92 with
  | Core.C_List__x58__x58_ (dtb_u_u94, dtb_u_u95) -> (if (dtb_u_u94 = "") then ((((v_searchBackend dtb_u_u87) dtb_u_u88) dtb_u_u95) dtb_u_u93) else (Obj.repr ((fun dtb_u_u100 -> (let dtb_u_u103 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u88) ((v_backendPath dtb_u_u94) dtb_u_u93)) dtb_u_u100) in (if dtb_u_u103 then (let dtb_u_u105 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u94) dtb_u_u93))) in dtb_u_u105) else (((((v_searchBackend_u_udirect dtb_u_u87) dtb_u_u88) dtb_u_u95) dtb_u_u93) dtb_u_u100)))))))
  | Core.C_List_Nil -> (let dtb_u_u108 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u109 -> dtb_u_u108))))
  | _ -> failwith "DT: impossible branch"
))
# 69 "Vunac/Driver/Target.vuna"
and v_searchBackend_u_udirect = (fun (nEnv : string) (nFs : string) (mc0 : string Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u94, dtb_u_u95) -> (if (dtb_u_u94 = "") then (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u95) mc1) _u_ueffTok) else (let dtb_u_u103 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_backendPath dtb_u_u94) mc1)) _u_ueffTok) in (if dtb_u_u103 then (let dtb_u_u105 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u94) mc1))) in dtb_u_u105) else (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u95) mc1) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u108 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u108)
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Driver/Target.vuna"
let v_findBackend = (fun (dtb_u_u110 : string) (dtb_u_u111 : string) (dtb_u_u115 : string) -> (Obj.repr ((fun dtb_u_u120 -> (let dtb_u_u123 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u110) dtb_u_u120) in (let dtb_u_u131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u110) "VUNA_EXEC_PATH") dtb_u_u120) in (((((v_searchBackend_u_udirect dtb_u_u110) dtb_u_u111) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u123), Core.C_List_Nil))) (v_execDirs dtb_u_u131))) dtb_u_u115) dtb_u_u120)))))))

# 59 "Vunac/Driver/Target.vuna"
let v_findBackend_u_udirect = (fun (nEnv : string) (nFs : string) (target : string) _u_ueffTok -> (let dtb_u_u123 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_EXEC_PATH") _u_ueffTok) in (((((v_searchBackend_u_udirect nEnv) nFs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u123), Core.C_List_Nil))) (v_execDirs dtb_u_u131))) target) _u_ueffTok))))

# 305 "Vunac/Driver/Target.vuna"
let v_irPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-ir-"; target]))

# 154 "Vunac/Driver/Target.vuna"
let v_keepPluginIr = (fun (dtb_u_u134 : string) (dtb_u_u135 : string) (dtb_u_u139 : string) (dtb_u_u140 : string) (dtb_u_u141 : Vuna_dIr_dModel.t_IrProgram) -> (Obj.repr ((fun dtb_u_u146 -> (let dtb_u_u149 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u135) "VUNA_KEEP_PLUGIN_IR") dtb_u_u146) in (if (dtb_u_u149 = "") then (let dtb_u_u151 = 0 in dtb_u_u151) else (let dtb_u_u160 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u134) ((v_irPathOf dtb_u_u139) dtb_u_u140)) (Vuna_dIr_dCodec.v_encodeProgram dtb_u_u141)) dtb_u_u146) in (let dtb_u_u162 = 0 in dtb_u_u162))))))))

# 154 "Vunac/Driver/Target.vuna"
let v_keepPluginIr_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (target : string) (program : Vuna_dIr_dModel.t_IrProgram) _u_ueffTok -> (let dtb_u_u149 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (if (dtb_u_u149 = "") then (let dtb_u_u151 = 0 in dtb_u_u151) else (let dtb_u_u160 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) (Vuna_dIr_dCodec.v_encodeProgram program)) _u_ueffTok) in (let dtb_u_u162 = 0 in dtb_u_u162)))))

# 136 "Vunac/Driver/Target.vuna"
let v_emitNativeProgram = (fun (dtb_u_u164 : string) (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u171 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u172 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u173 : bool) (dtb_u_u174 : string) -> (Obj.repr ((fun dtb_u_u179 -> (let dtb_u_u182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u165) "VUNA_STAGE_CHECK") dtb_u_u179) in (let dtb_u_u183 = (dtb_u_u182 = "all") in (match ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel dtb_u_u171) dtb_u_u183) dtb_u_u172) dtb_u_u173) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u184) -> (let dtb_u_u186 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u184)))) in dtb_u_u186)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u188) -> (let dtb_u_u189 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u188) in (let dtb_u_u197 = ((((((v_keepPluginIr_u_udirect dtb_u_u164) dtb_u_u165) dtb_u_u174) "native") dtb_u_u172) dtb_u_u179) in (let dtb_u_u205 = (((((v_writeNativeFiles_u_udirect dtb_u_u164) dtb_u_u166) dtb_u_u174) dtb_u_u189) dtb_u_u179) in (let dtb_u_u207 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u189); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") dtb_u_u172) })) in dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 136 "Vunac/Driver/Target.vuna"
let v_emitNativeProgram_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_STAGE_CHECK") _u_ueffTok) in (let dtb_u_u183 = (dtb_u_u182 = "all") in (match ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel level) dtb_u_u183) program) printResult) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u184) -> (let dtb_u_u186 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u184)))) in dtb_u_u186)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u188) -> (let dtb_u_u189 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u188) in (let dtb_u_u197 = ((((((v_keepPluginIr_u_udirect nFs) nEnv) outDir) "native") program) _u_ueffTok) in (let dtb_u_u205 = (((((v_writeNativeFiles_u_udirect nFs) nProcess) outDir) dtb_u_u189) _u_ueffTok) in (let dtb_u_u207 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u189); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") program) })) in dtb_u_u207))))
  | _ -> failwith "DT: impossible branch"
))))

# 128 "Vunac/Driver/Target.vuna"
let v_runNativeBackend = (fun (dtb_u_u209 : string) (dtb_u_u210 : string) (dtb_u_u211 : string) (dtb_u_u216 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u217 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u218 : bool) (dtb_u_u219 : string) -> (let dtb_u_u220 = (v_stripLocProgram dtb_u_u217) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u220).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u221) -> (let dtb_u_u223 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u221)) in (Obj.repr ((fun dtb_u_u224 -> dtb_u_u223))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u225) -> (((((((v_emitNativeProgram dtb_u_u209) dtb_u_u210) dtb_u_u211) dtb_u_u216) dtb_u_u220) dtb_u_u218) dtb_u_u219)
  | _ -> failwith "DT: impossible branch"
)))

# 128 "Vunac/Driver/Target.vuna"
let v_runNativeBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u220 = (v_stripLocProgram program) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u220).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u221) -> (let dtb_u_u223 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u221)) in dtb_u_u223)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u225) -> ((((((((v_emitNativeProgram_u_udirect nFs) nEnv) nProcess) level) dtb_u_u220) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 308 "Vunac/Driver/Target.vuna"
let v_diagPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-diag-"; target]))

# 311 "Vunac/Driver/Target.vuna"
let v_filesPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-files-"; target]))

# 218 "Vunac/Driver/Target.vuna"
let v_pluginArgv = (fun (bin : string) (target : string) (outDir : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (bin, (Core.C_List__x58__x58_ ("--ir", (Core.C_List__x58__x58_ (((v_irPathOf outDir) target), (Core.C_List__x58__x58_ ("--out", (Core.C_List__x58__x58_ (outDir, (Core.C_List__x58__x58_ ("--diag", (Core.C_List__x58__x58_ (((v_diagPathOf outDir) target), (Core.C_List__x58__x58_ ("--files", (Core.C_List__x58__x58_ (((v_filesPathOf outDir) target), Core.C_List_Nil))))))))))))))))))) (if printResult then (Core.C_List__x58__x58_ ("--print", Core.C_List_Nil)) else Core.C_List_Nil)))

# 230 "Vunac/Driver/Target.vuna"
let v_pluginRunArgv = (fun (bin : string) (target : string) (outDir : string) (duration : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ((String.concat "" ["timeout -s KILL "; duration; "s \"$@\"\ncode=$?\nif [ $code -eq 137 ] || [ $code -eq 124 ]; then printf timeout > \""; ((v_pluginTimedOutPath outDir) target); "\"; fi\nexit $code\n"]), (Core.C_List__x58__x58_ ("sh", Core.C_List_Nil))))))))) ((((v_pluginArgv bin) target) outDir) printResult)))

# 237 "Vunac/Driver/Target.vuna"
let v_runBackend = (fun (dtb_u_u239 : string) (dtb_u_u240 : string) (dtb_u_u241 : string) (dtb_u_u246 : string) (dtb_u_u247 : string) (dtb_u_u248 : string) (dtb_u_u249 : bool) (dtb_u_u250 : string) -> (Obj.repr ((fun dtb_u_u255 -> (let dtb_u_u258 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u239) ((v_irPathOf dtb_u_u250) dtb_u_u246)) dtb_u_u248) dtb_u_u255) in (let dtb_u_u266 = ((v_pluginTimeoutEff_u_udirect dtb_u_u240) dtb_u_u255) in (let dtb_u_u272 = Obj.obj ((if (dtb_u_u266 = "0") then (let dtb_u_u275 = false in (Obj.repr ((fun dtb_u_u276 -> dtb_u_u275)))) else (v_hasTimeoutCmd dtb_u_u241))) in (let dtb_u_u277 = (dtb_u_u272 dtb_u_u255) in (let dtb_u_u285 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u239) ((v_pluginTimedOutPath dtb_u_u250) dtb_u_u246)) dtb_u_u255) in (let dtb_u_u291 = Obj.obj ((if dtb_u_u285 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u239) ((v_pluginTimedOutPath dtb_u_u250) dtb_u_u246)) else (let dtb_u_u294 = 0 in (Obj.repr ((fun dtb_u_u295 -> dtb_u_u294)))))) in (let dtb_u_u296 = (dtb_u_u291 dtb_u_u255) in (let dtb_u_u302 = Obj.obj ((if dtb_u_u277 then (let dtb_u_u305 = (((((v_pluginRunArgv dtb_u_u247) dtb_u_u246) dtb_u_u250) dtb_u_u266) dtb_u_u249) in (Obj.repr ((fun dtb_u_u306 -> dtb_u_u305)))) else (let dtb_u_u308 = ((((v_pluginArgv dtb_u_u247) dtb_u_u246) dtb_u_u250) dtb_u_u249) in (Obj.repr ((fun dtb_u_u309 -> dtb_u_u308)))))) in (let dtb_u_u310 = (dtb_u_u302 dtb_u_u255) in (let dtb_u_u318 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u241) ".") dtb_u_u310) dtb_u_u255) in (let dtb_u_u324 = Obj.obj ((if dtb_u_u277 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u239) ((v_pluginTimedOutPath dtb_u_u250) dtb_u_u246)) else (let dtb_u_u327 = false in (Obj.repr ((fun dtb_u_u328 -> dtb_u_u327)))))) in (let dtb_u_u329 = (dtb_u_u324 dtb_u_u255) in (let dtb_u_u335 = Obj.obj ((if dtb_u_u329 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u239) ((v_pluginTimedOutPath dtb_u_u250) dtb_u_u246)) else (let dtb_u_u338 = 0 in (Obj.repr ((fun dtb_u_u339 -> dtb_u_u338)))))) in (let dtb_u_u340 = (dtb_u_u335 dtb_u_u255) in (let dtb_u_u348 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u239) ((v_diagPathOf dtb_u_u250) dtb_u_u246)) dtb_u_u255) in (let dtb_u_u354 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u239) ((v_diagPathOf dtb_u_u250) dtb_u_u246)) else (let dtb_u_u357 = "" in (Obj.repr ((fun dtb_u_u358 -> dtb_u_u357)))))) in (let dtb_u_u359 = (dtb_u_u354 dtb_u_u255) in (let dtb_u_u367 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u239) ((v_filesPathOf dtb_u_u250) dtb_u_u246)) dtb_u_u255) in (let dtb_u_u373 = Obj.obj ((if dtb_u_u367 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u239) ((v_filesPathOf dtb_u_u250) dtb_u_u246)) else (let dtb_u_u376 = "" in (Obj.repr ((fun dtb_u_u377 -> dtb_u_u376)))))) in (let dtb_u_u378 = (dtb_u_u373 dtb_u_u255) in (let dtb_u_u386 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u240) "VUNA_KEEP_PLUGIN_IR") dtb_u_u255) in (let dtb_u_u392 = Obj.obj ((if (dtb_u_u386 = "") then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u239) ((v_irPathOf dtb_u_u250) dtb_u_u246)) else (let dtb_u_u395 = 0 in (Obj.repr ((fun dtb_u_u396 -> dtb_u_u395)))))) in (let dtb_u_u397 = (dtb_u_u392 dtb_u_u255) in (let dtb_u_u403 = Obj.obj ((if dtb_u_u367 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u239) ((v_filesPathOf dtb_u_u250) dtb_u_u246)) else (let dtb_u_u406 = 0 in (Obj.repr ((fun dtb_u_u407 -> dtb_u_u406)))))) in (let dtb_u_u408 = (dtb_u_u403 dtb_u_u255) in (let dtb_u_u414 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u239) ((v_diagPathOf dtb_u_u250) dtb_u_u246)) else (let dtb_u_u417 = 0 in (Obj.repr ((fun dtb_u_u418 -> dtb_u_u417)))))) in (let dtb_u_u419 = (dtb_u_u414 dtb_u_u255) in (if dtb_u_u329 then (let dtb_u_u421 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag dtb_u_u246) dtb_u_u266))) in dtb_u_u421) else (if (dtb_u_u318 = 0) then (let dtb_u_u423 = (v_splitNames dtb_u_u378) in (let dtb_u_u424 = (v_decodedDiags dtb_u_u359) in (let dtb_u_u426 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u424 })) in dtb_u_u426))) else (let dtb_u_u429 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u359)) dtb_u_u246) dtb_u_u318))) in dtb_u_u429))))))))))))))))))))))))))))))))))

# 237 "Vunac/Driver/Target.vuna"
let v_runBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (irText : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u258 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) irText) _u_ueffTok) in (let dtb_u_u266 = ((v_pluginTimeoutEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u272 = Obj.obj ((if (dtb_u_u266 = "0") then (let dtb_u_u275 = false in (Obj.repr ((fun dtb_u_u276 -> dtb_u_u275)))) else (v_hasTimeoutCmd nProcess))) in (let dtb_u_u277 = (dtb_u_u272 _u_ueffTok) in (let dtb_u_u285 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_pluginTimedOutPath outDir) target)) _u_ueffTok) in (let dtb_u_u291 = Obj.obj ((if dtb_u_u285 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u294 = 0 in (Obj.repr ((fun dtb_u_u295 -> dtb_u_u294)))))) in (let dtb_u_u296 = (dtb_u_u291 _u_ueffTok) in (let dtb_u_u302 = Obj.obj ((if dtb_u_u277 then (let dtb_u_u305 = (((((v_pluginRunArgv bin) target) outDir) dtb_u_u266) printResult) in (Obj.repr ((fun dtb_u_u306 -> dtb_u_u305)))) else (let dtb_u_u308 = ((((v_pluginArgv bin) target) outDir) printResult) in (Obj.repr ((fun dtb_u_u309 -> dtb_u_u308)))))) in (let dtb_u_u310 = (dtb_u_u302 _u_ueffTok) in (let dtb_u_u318 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") dtb_u_u310) _u_ueffTok) in (let dtb_u_u324 = Obj.obj ((if dtb_u_u277 then ((B_dEffect_dFs.v_fsFileExists nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u327 = false in (Obj.repr ((fun dtb_u_u328 -> dtb_u_u327)))))) in (let dtb_u_u329 = (dtb_u_u324 _u_ueffTok) in (let dtb_u_u335 = Obj.obj ((if dtb_u_u329 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u338 = 0 in (Obj.repr ((fun dtb_u_u339 -> dtb_u_u338)))))) in (let dtb_u_u340 = (dtb_u_u335 _u_ueffTok) in (let dtb_u_u348 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_diagPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u354 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u357 = "" in (Obj.repr ((fun dtb_u_u358 -> dtb_u_u357)))))) in (let dtb_u_u359 = (dtb_u_u354 _u_ueffTok) in (let dtb_u_u367 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_filesPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u373 = Obj.obj ((if dtb_u_u367 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u376 = "" in (Obj.repr ((fun dtb_u_u377 -> dtb_u_u376)))))) in (let dtb_u_u378 = (dtb_u_u373 _u_ueffTok) in (let dtb_u_u386 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (let dtb_u_u392 = Obj.obj ((if (dtb_u_u386 = "") then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_irPathOf outDir) target)) else (let dtb_u_u395 = 0 in (Obj.repr ((fun dtb_u_u396 -> dtb_u_u395)))))) in (let dtb_u_u397 = (dtb_u_u392 _u_ueffTok) in (let dtb_u_u403 = Obj.obj ((if dtb_u_u367 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u406 = 0 in (Obj.repr ((fun dtb_u_u407 -> dtb_u_u406)))))) in (let dtb_u_u408 = (dtb_u_u403 _u_ueffTok) in (let dtb_u_u414 = Obj.obj ((if dtb_u_u348 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u417 = 0 in (Obj.repr ((fun dtb_u_u418 -> dtb_u_u417)))))) in (let dtb_u_u419 = (dtb_u_u414 _u_ueffTok) in (if dtb_u_u329 then (let dtb_u_u421 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag target) dtb_u_u266))) in dtb_u_u421) else (if (dtb_u_u318 = 0) then (let dtb_u_u423 = (v_splitNames dtb_u_u378) in (let dtb_u_u424 = (v_decodedDiags dtb_u_u359) in (let dtb_u_u426 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u424 })) in dtb_u_u426))) else (let dtb_u_u429 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u359)) target) dtb_u_u318))) in dtb_u_u429)))))))))))))))))))))))))))))))

# 179 "Vunac/Driver/Target.vuna"
let v_dispatchWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) -> ((((((((v_runBackend nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir))

# 179 "Vunac/Driver/Target.vuna"
let v_dispatchWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((v_runBackend_u_udirect nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir) _u_ueffTok))

# 108 "Vunac/Driver/Target.vuna"
let v_dispatch = (fun (dtb_u_u443 : string) (dtb_u_u444 : string) (dtb_u_u445 : string) (dtb_u_u450 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u451 : string) (dtb_u_u452 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u453 : bool) (dtb_u_u454 : string) -> (if (dtb_u_u451 = "native") then (((((((v_runNativeBackend dtb_u_u443) dtb_u_u444) dtb_u_u445) dtb_u_u450) dtb_u_u452) dtb_u_u453) dtb_u_u454) else (let dtb_u_u455 = (if (dtb_u_u451 = "ocaml") then dtb_u_u452 else (v_stripLocProgram dtb_u_u452)) in (match ((Vuna_dIr_dValidate.v_validateTarget dtb_u_u451) (dtb_u_u455).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u456) -> (let dtb_u_u458 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u456)) in (Obj.repr ((fun dtb_u_u459 -> dtb_u_u458))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u460) -> (Obj.repr ((fun dtb_u_u465 -> (let dtb_u_u468 = ((((v_findBackend_u_udirect dtb_u_u444) dtb_u_u443) dtb_u_u451) dtb_u_u465) in (match dtb_u_u468 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u470 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag dtb_u_u451))) in dtb_u_u470)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u472) -> (((((((((v_dispatchWith_u_udirect dtb_u_u443) dtb_u_u444) dtb_u_u445) dtb_u_u451) dtb_u_u472) dtb_u_u455) dtb_u_u453) dtb_u_u454) dtb_u_u465)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))

# 108 "Vunac/Driver/Target.vuna"
let v_dispatch_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Vuna_dIr_dPassTable.t_OptLevel) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrProgram) (mc3 : bool) (mc4 : string) _u_ueffTok -> (if (mc1 = "native") then ((((((((v_runNativeBackend_u_udirect nFs) nEnv) nProcess) mc0) mc2) mc3) mc4) _u_ueffTok) else (let dtb_u_u455 = (if (mc1 = "ocaml") then mc2 else (v_stripLocProgram mc2)) in (match ((Vuna_dIr_dValidate.v_validateTarget mc1) (dtb_u_u455).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u456) -> (let dtb_u_u458 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u456)) in dtb_u_u458)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u460) -> (let dtb_u_u468 = ((((v_findBackend_u_udirect nEnv) nFs) mc1) _u_ueffTok) in (match dtb_u_u468 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u470 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag mc1))) in dtb_u_u470)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u472) -> (((((((((v_dispatchWith_u_udirect nFs) nEnv) nProcess) mc1) dtb_u_u472) dtb_u_u455) mc3) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 90 "Vunac/Driver/Target.vuna"
let v_compileBackendWithObs = (fun (dtb_u_u473 : string) (dtb_u_u474 : string) (dtb_u_u475 : string) (dtb_u_u480 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u481 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u482 : string) (dtb_u_u483 : string) (dtb_u_u484 : bool) (dtb_u_u485 : string) (dtb_u_u486 : bool) -> (Obj.repr ((fun dtb_u_u491 -> (let dtb_u_u494 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u473) dtb_u_u475) dtb_u_u485) dtb_u_u491) in (let dtb_u_u502 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u473) dtb_u_u474) dtb_u_u475) dtb_u_u481) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u483))) dtb_u_u491) in (match dtb_u_u502 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u503) -> (let dtb_u_u505 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u503)) in dtb_u_u505)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u507) -> (let dtb_u_u508 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u507) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u508).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u508).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u508).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u509) -> (let dtb_u_u511 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u509)) in dtb_u_u511)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u513) -> (((((((((v_dispatch_u_udirect dtb_u_u473) dtb_u_u474) dtb_u_u475) dtb_u_u480) dtb_u_u482) ((v_forceObsProgram dtb_u_u486) dtb_u_u513)) dtb_u_u484) dtb_u_u485) dtb_u_u491)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 90 "Vunac/Driver/Target.vuna"
let v_compileBackendWithObs_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) (forceObs : bool) _u_ueffTok -> (let dtb_u_u494 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u502 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u502 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u503) -> (let dtb_u_u505 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u503)) in dtb_u_u505)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u507) -> (let dtb_u_u508 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u507) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u508).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u508).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u508).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u509) -> (let dtb_u_u511 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u509)) in dtb_u_u511)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u513) -> (((((((((v_dispatch_u_udirect nFs) nEnv) nProcess) level) target) ((v_forceObsProgram forceObs) dtb_u_u513)) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 85 "Vunac/Driver/Target.vuna"
let v_compileBackendWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_compileBackendWithObs nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) false))

# 85 "Vunac/Driver/Target.vuna"
let v_compileBackendWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) false) _u_ueffTok))

# 81 "Vunac/Driver/Target.vuna"
let v_compileBackend = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> (((((((((v_compileBackendWith nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir))

# 81 "Vunac/Driver/Target.vuna"
let v_compileBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((((((((((v_compileBackendWith_u_udirect nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir) _u_ueffTok))
