open Vuna_runtime
# 41 "Vunac/Driver/Target.vuna"
let v_backendBinaryName = (fun (target : string) -> ("vuna-target-" ^ target))

# 51 "Vunac/Driver/Target.vuna"
let v_dropLast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (B_dData_dList.v_reverse ((B_dData_dList.v_drop 1) (B_dData_dList.v_reverse mc0)))
))

# 55 "Vunac/Driver/Target.vuna"
let v_joinPathSlash = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "/"
  | _ -> ((B_dData_dString.v_join "/") mc0)
))

# 45 "Vunac/Driver/Target.vuna"
let v_dirOf = (fun (path : string) -> (match ((B_dData_dString.v_split "/") path) with
  | Core.C_List_Nil -> "."
  | dtb__0 -> (v_joinPathSlash (v_dropLast dtb__0))
))

# 67 "Vunac/Driver/Target.vuna"
let v_execDirs = (fun (s : string) -> (if (s = "") then Core.C_List_Nil else ((B_dData_dString.v_split ":") s)))

# 105 "Vunac/Driver/Target.vuna"
let v_forceObsProgram = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_IrProgram) -> (if mc0 then { mc1 with Vuna_dIr_dModel.f_IrProgram_irProgShared = { (mc1).Vuna_dIr_dModel.f_IrProgram_irProgShared with Vuna_dIr_dModel.f_IrShared_irSharedUsesObs = true } } else mc1))

# 168 "Vunac/Driver/Target.vuna"
let rec v_writeNativeFiles = (fun (dtb_u_u9 : string) (dtb_u_u10 : string) (dtb_u_u14 : string) (dtb_u_u15 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u15 with
  | Core.C_List__x58__x58_ (dtb_u_u16, dtb_u_u17) -> (Obj.repr ((fun dtb_u_u22 -> (let dtb_u_u25 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u9) dtb_u_u10) (Base_dLoc.v_parentOfPath (String.concat "" [dtb_u_u14; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)]))) dtb_u_u22) in (let dtb_u_u33 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u9) (String.concat "" [dtb_u_u14; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u16)) dtb_u_u22) in (((((v_writeNativeFiles_u_udirect dtb_u_u9) dtb_u_u10) dtb_u_u14) dtb_u_u17) dtb_u_u22))))))
  | Core.C_List_Nil -> (let dtb_u_u35 = 0 in (Obj.repr ((fun dtb_u_u36 -> dtb_u_u35))))
  | _ -> failwith "DT: impossible branch"
))
# 168 "Vunac/Driver/Target.vuna"
and v_writeNativeFiles_u_udirect = (fun (nFs : string) (nProcess : string) (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u16, dtb_u_u17) -> (let dtb_u_u25 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (Base_dLoc.v_parentOfPath (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)]))) _u_ueffTok) in (let dtb_u_u33 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u16)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u16)) _u_ueffTok) in (((((v_writeNativeFiles_u_udirect nFs) nProcess) mc0) dtb_u_u17) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u35 = 0 in dtb_u_u35)
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vunac/Driver/Target.vuna"
let v_stripLocProgram = Vuna_dIr_dSynthetic.v_stripRtLocsProgram

# 197 "Vunac/Driver/Target.vuna"
let rec v_isDurationTextGo = (fun (mc0 : int Core.t_List) (mc1 : bool) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (if (if (dtb__7 >= 48) then (dtb__7 <= 57) else false) then (((v_isDurationTextGo dtb__8) true) mc2) else (if (if (dtb__7 = 46) then (Core.v_not mc2) else false) then (((v_isDurationTextGo dtb__8) mc1) true) else false))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vunac/Driver/Target.vuna"
let v_isDurationText = (fun (s : string) -> (if (s = "") then false else (((v_isDurationTextGo (Core.dtp_unpack s)) false) false)))

# 187 "Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff = (fun (dtb_u_u43 : string) -> (Obj.repr ((fun dtb_u_u50 -> (let dtb_u_u53 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u43) "VUNA_PLUGIN_TIMEOUT") dtb_u_u50) in (let dtb_u_u55 = (if (v_isDurationText dtb_u_u53) then dtb_u_u53 else "300") in dtb_u_u55))))))

# 187 "Vunac/Driver/Target.vuna"
let v_pluginTimeoutEff_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u53 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_PLUGIN_TIMEOUT") _u_ueffTok) in (let dtb_u_u55 = (if (v_isDurationText dtb_u_u53) then dtb_u_u53 else "300") in dtb_u_u55)))

# 205 "Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd = (fun (dtb_u_u57 : string) -> (Obj.repr ((fun dtb_u_u64 -> (let dtb_u_u67 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u57) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) dtb_u_u64) in (let dtb_u_u69 = (dtb_u_u67 = 0) in dtb_u_u69))))))

# 205 "Vunac/Driver/Target.vuna"
let v_hasTimeoutCmd_u_udirect = (fun (nProcess : string) _u_ueffTok -> (let dtb_u_u67 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ("command -v timeout >/dev/null 2>&1", Core.C_List_Nil))))))) _u_ueffTok) in (let dtb_u_u69 = (dtb_u_u67 = 0) in dtb_u_u69)))

# 211 "Vunac/Driver/Target.vuna"
let v_pluginTimedOutDiag = (fun (target : string) (duration : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName target); "` timed out after "; duration; "s (raise or disable with VUNA_PLUGIN_TIMEOUT)"])))

# 226 "Vunac/Driver/Target.vuna"
let v_pluginTimedOutPath = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-plugin-timeout-"; target]))

# 275 "Vunac/Driver/Target.vuna"
let v_decodedDiags = (fun (payload : string) -> (match (Base_dDiagnostic_dCodec.v_decDiagnostics payload) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> dtb__13
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vunac/Driver/Target.vuna"
let v_firstDiagOr = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List_Nil -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend `"; (v_backendBinaryName mc1); "` failed with exit code "; (string_of_int mc2)]))
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vunac/Driver/Target.vuna"
let v_missingBackendDiag = (fun (target : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (String.concat "" ["target backend plugin `"; (v_backendBinaryName target); "` is not installed (expected next to `vuna`)"])))

# 301 "Vunac/Driver/Target.vuna"
let v_splitNames = (fun (payload : string) -> ((B_dData_dList.v_filter (fun (s : string) -> (s <> ""))) ((B_dData_dString.v_split "\n") payload)))

# 304 "Vunac/Driver/Target.vuna"
let v_backendPath = (fun (dir : string) (target : string) -> (String.concat "" [dir; "/"; (v_backendBinaryName target)]))

# 70 "Vunac/Driver/Target.vuna"
let rec v_searchBackend = (fun (dtb_u_u87 : string) (dtb_u_u88 : string) (dtb_u_u92 : string Core.t_List) (dtb_u_u93 : string) -> (match dtb_u_u92 with
  | Core.C_List__x58__x58_ (dtb_u_u94, dtb_u_u95) -> (if (dtb_u_u94 = "") then ((((v_searchBackend dtb_u_u87) dtb_u_u88) dtb_u_u95) dtb_u_u93) else (Obj.repr ((fun dtb_u_u100 -> (let dtb_u_u103 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u88) ((v_backendPath dtb_u_u94) dtb_u_u93)) dtb_u_u100) in (if dtb_u_u103 then (let dtb_u_u105 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u94) dtb_u_u93))) in dtb_u_u105) else (((((v_searchBackend_u_udirect dtb_u_u87) dtb_u_u88) dtb_u_u95) dtb_u_u93) dtb_u_u100)))))))
  | Core.C_List_Nil -> (let dtb_u_u108 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u109 -> dtb_u_u108))))
  | _ -> failwith "DT: impossible branch"
))
# 70 "Vunac/Driver/Target.vuna"
and v_searchBackend_u_udirect = (fun (nEnv : string) (nFs : string) (mc0 : string Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u94, dtb_u_u95) -> (if (dtb_u_u94 = "") then (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u95) mc1) _u_ueffTok) else (let dtb_u_u103 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_backendPath dtb_u_u94) mc1)) _u_ueffTok) in (if dtb_u_u103 then (let dtb_u_u105 = (B_dData_dMaybe.C_Maybe_Just (((v_backendPath dtb_u_u94) mc1))) in dtb_u_u105) else (((((v_searchBackend_u_udirect nEnv) nFs) dtb_u_u95) mc1) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u108 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u108)
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vunac/Driver/Target.vuna"
let v_findBackend = (fun (dtb_u_u110 : string) (dtb_u_u111 : string) (dtb_u_u115 : string) -> (Obj.repr ((fun dtb_u_u120 -> (let dtb_u_u123 = ((B_dEffect_dEnv.v_envExecPath_u_udirect dtb_u_u110) dtb_u_u120) in (let dtb_u_u131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u110) "VUNA_EXEC_PATH") dtb_u_u120) in (((((v_searchBackend_u_udirect dtb_u_u110) dtb_u_u111) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u123), Core.C_List_Nil))) (v_execDirs dtb_u_u131))) dtb_u_u115) dtb_u_u120)))))))

# 60 "Vunac/Driver/Target.vuna"
let v_findBackend_u_udirect = (fun (nEnv : string) (nFs : string) (target : string) _u_ueffTok -> (let dtb_u_u123 = ((B_dEffect_dEnv.v_envExecPath_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u131 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_EXEC_PATH") _u_ueffTok) in (((((v_searchBackend_u_udirect nEnv) nFs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_dirOf dtb_u_u123), Core.C_List_Nil))) (v_execDirs dtb_u_u131))) target) _u_ueffTok))))

# 307 "Vunac/Driver/Target.vuna"
let v_irPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-ir-"; target]))

# 156 "Vunac/Driver/Target.vuna"
let v_keepPluginIr = (fun (dtb_u_u134 : string) (dtb_u_u135 : string) (dtb_u_u139 : string) (dtb_u_u140 : string) (dtb_u_u141 : Vuna_dIr_dModel.t_IrProgram) -> (Obj.repr ((fun dtb_u_u146 -> (let dtb_u_u149 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u135) "VUNA_KEEP_PLUGIN_IR") dtb_u_u146) in (if (dtb_u_u149 = "") then (let dtb_u_u151 = 0 in dtb_u_u151) else (let dtb_u_u160 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u134) ((v_irPathOf dtb_u_u139) dtb_u_u140)) (Vuna_dIr_dCodec.v_encodeProgram dtb_u_u141)) dtb_u_u146) in (let dtb_u_u162 = 0 in dtb_u_u162))))))))

# 156 "Vunac/Driver/Target.vuna"
let v_keepPluginIr_u_udirect = (fun (nFs : string) (nEnv : string) (outDir : string) (target : string) (program : Vuna_dIr_dModel.t_IrProgram) _u_ueffTok -> (let dtb_u_u149 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (if (dtb_u_u149 = "") then (let dtb_u_u151 = 0 in dtb_u_u151) else (let dtb_u_u160 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) (Vuna_dIr_dCodec.v_encodeProgram program)) _u_ueffTok) in (let dtb_u_u162 = 0 in dtb_u_u162)))))

# 137 "Vunac/Driver/Target.vuna"
let v_emitNativeProgram = (fun (dtb_u_u164 : string) (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u171 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u172 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u173 : bool) (dtb_u_u174 : string) -> (Obj.repr ((fun dtb_u_u179 -> (let dtb_u_u182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u165) "VUNA_STAGE_CHECK") dtb_u_u179) in (let dtb_u_u183 = (dtb_u_u182 = "all") in (let dtb_u_u184 = ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel dtb_u_u171) dtb_u_u183) dtb_u_u172) dtb_u_u173) in (match dtb_u_u184 with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u185) -> (let dtb_u_u186 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u185) in (let dtb_u_u194 = ((((((v_keepPluginIr_u_udirect dtb_u_u164) dtb_u_u165) dtb_u_u174) "native") dtb_u_u172) dtb_u_u179) in (let dtb_u_u202 = (((((v_writeNativeFiles_u_udirect dtb_u_u164) dtb_u_u166) dtb_u_u174) dtb_u_u186) dtb_u_u179) in (let dtb_u_u204 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u186); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") dtb_u_u172) })) in dtb_u_u204))))
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u206) -> (match dtb_u_u206 with
  | Vuna_dTarget_dNative_dModel.C_NativeErr_NativeNoMain -> (let dtb_u_u208 = (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dCodegen.v_cgMsg Base_dErrorCatalog_dCodegen.C_CgError_NoMain) [||]))) in dtb_u_u208)
  | _ -> (let dtb_u_u211 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u206)))) in dtb_u_u211)
)
  | _ -> failwith "DT: impossible branch"
))))))))

# 137 "Vunac/Driver/Target.vuna"
let v_emitNativeProgram_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u182 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_STAGE_CHECK") _u_ueffTok) in (let dtb_u_u183 = (dtb_u_u182 = "all") in (let dtb_u_u184 = ((((Vuna_dTarget_dNative_dModule.v_buildWithLevel level) dtb_u_u183) program) printResult) in (match dtb_u_u184 with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u185) -> (let dtb_u_u186 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u185) in (let dtb_u_u194 = ((((((v_keepPluginIr_u_udirect nFs) nEnv) outDir) "native") program) _u_ueffTok) in (let dtb_u_u202 = (((((v_writeNativeFiles_u_udirect nFs) nProcess) outDir) dtb_u_u186) _u_ueffTok) in (let dtb_u_u204 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u186); B_dData_dTuple.f_Tuple2_t2_u1 = ((Vuna_dTarget_dNative_dPlugin.v_entryCapabilityWarnings "native") program) })) in dtb_u_u204))))
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u206) -> (match dtb_u_u206 with
  | Vuna_dTarget_dNative_dModel.C_NativeErr_NativeNoMain -> (let dtb_u_u208 = (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dCodegen.v_cgMsg Base_dErrorCatalog_dCodegen.C_CgError_NoMain) [||]))) in dtb_u_u208)
  | _ -> (let dtb_u_u211 = (Base_dDiagnostic.C_Check_ErrC ((((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText dtb_u_u206)))) in dtb_u_u211)
)
  | _ -> failwith "DT: impossible branch"
)))))

# 129 "Vunac/Driver/Target.vuna"
let v_runNativeBackend = (fun (dtb_u_u213 : string) (dtb_u_u214 : string) (dtb_u_u215 : string) (dtb_u_u220 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u221 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u222 : bool) (dtb_u_u223 : string) -> (let dtb_u_u224 = (v_stripLocProgram dtb_u_u221) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u224).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u225) -> (let dtb_u_u227 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u225)) in (Obj.repr ((fun dtb_u_u228 -> dtb_u_u227))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u229) -> (((((((v_emitNativeProgram dtb_u_u213) dtb_u_u214) dtb_u_u215) dtb_u_u220) dtb_u_u224) dtb_u_u222) dtb_u_u223)
  | _ -> failwith "DT: impossible branch"
)))

# 129 "Vunac/Driver/Target.vuna"
let v_runNativeBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u224 = (v_stripLocProgram program) in (match ((Vuna_dIr_dValidate.v_validateTarget "native") (dtb_u_u224).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u225) -> (let dtb_u_u227 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u225)) in dtb_u_u227)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u229) -> ((((((((v_emitNativeProgram_u_udirect nFs) nEnv) nProcess) level) dtb_u_u224) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 310 "Vunac/Driver/Target.vuna"
let v_diagPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-diag-"; target]))

# 313 "Vunac/Driver/Target.vuna"
let v_filesPathOf = (fun (outDir : string) (target : string) -> (String.concat "" [outDir; "/.vuna-files-"; target]))

# 220 "Vunac/Driver/Target.vuna"
let v_pluginArgv = (fun (bin : string) (target : string) (outDir : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (bin, (Core.C_List__x58__x58_ ("--ir", (Core.C_List__x58__x58_ (((v_irPathOf outDir) target), (Core.C_List__x58__x58_ ("--out", (Core.C_List__x58__x58_ (outDir, (Core.C_List__x58__x58_ ("--diag", (Core.C_List__x58__x58_ (((v_diagPathOf outDir) target), (Core.C_List__x58__x58_ ("--files", (Core.C_List__x58__x58_ (((v_filesPathOf outDir) target), Core.C_List_Nil))))))))))))))))))) (if printResult then (Core.C_List__x58__x58_ ("--print", Core.C_List_Nil)) else Core.C_List_Nil)))

# 232 "Vunac/Driver/Target.vuna"
let v_pluginRunArgv = (fun (bin : string) (target : string) (outDir : string) (duration : string) (printResult : bool) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("-c", (Core.C_List__x58__x58_ ((String.concat "" ["timeout -s KILL "; duration; "s \"$@\"\ncode=$?\nif [ $code -eq 137 ] || [ $code -eq 124 ]; then printf timeout > \""; ((v_pluginTimedOutPath outDir) target); "\"; fi\nexit $code\n"]), (Core.C_List__x58__x58_ ("sh", Core.C_List_Nil))))))))) ((((v_pluginArgv bin) target) outDir) printResult)))

# 239 "Vunac/Driver/Target.vuna"
let v_runBackend = (fun (dtb_u_u243 : string) (dtb_u_u244 : string) (dtb_u_u245 : string) (dtb_u_u250 : string) (dtb_u_u251 : string) (dtb_u_u252 : string) (dtb_u_u253 : bool) (dtb_u_u254 : string) -> (Obj.repr ((fun dtb_u_u259 -> (let dtb_u_u262 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u243) ((v_irPathOf dtb_u_u254) dtb_u_u250)) dtb_u_u252) dtb_u_u259) in (let dtb_u_u270 = ((v_pluginTimeoutEff_u_udirect dtb_u_u244) dtb_u_u259) in (let dtb_u_u276 = Obj.obj ((if (dtb_u_u270 = "0") then (let dtb_u_u279 = false in (Obj.repr ((fun dtb_u_u280 -> dtb_u_u279)))) else (v_hasTimeoutCmd dtb_u_u245))) in (let dtb_u_u281 = (dtb_u_u276 dtb_u_u259) in (let dtb_u_u289 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u243) ((v_pluginTimedOutPath dtb_u_u254) dtb_u_u250)) dtb_u_u259) in (let dtb_u_u295 = Obj.obj ((if dtb_u_u289 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u243) ((v_pluginTimedOutPath dtb_u_u254) dtb_u_u250)) else (let dtb_u_u298 = 0 in (Obj.repr ((fun dtb_u_u299 -> dtb_u_u298)))))) in (let dtb_u_u300 = (dtb_u_u295 dtb_u_u259) in (let dtb_u_u306 = Obj.obj ((if dtb_u_u281 then (let dtb_u_u309 = (((((v_pluginRunArgv dtb_u_u251) dtb_u_u250) dtb_u_u254) dtb_u_u270) dtb_u_u253) in (Obj.repr ((fun dtb_u_u310 -> dtb_u_u309)))) else (let dtb_u_u312 = ((((v_pluginArgv dtb_u_u251) dtb_u_u250) dtb_u_u254) dtb_u_u253) in (Obj.repr ((fun dtb_u_u313 -> dtb_u_u312)))))) in (let dtb_u_u314 = (dtb_u_u306 dtb_u_u259) in (let dtb_u_u322 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u245) ".") dtb_u_u314) dtb_u_u259) in (let dtb_u_u328 = Obj.obj ((if dtb_u_u281 then ((B_dEffect_dFs.v_fsFileExists dtb_u_u243) ((v_pluginTimedOutPath dtb_u_u254) dtb_u_u250)) else (let dtb_u_u331 = false in (Obj.repr ((fun dtb_u_u332 -> dtb_u_u331)))))) in (let dtb_u_u333 = (dtb_u_u328 dtb_u_u259) in (let dtb_u_u339 = Obj.obj ((if dtb_u_u333 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u243) ((v_pluginTimedOutPath dtb_u_u254) dtb_u_u250)) else (let dtb_u_u342 = 0 in (Obj.repr ((fun dtb_u_u343 -> dtb_u_u342)))))) in (let dtb_u_u344 = (dtb_u_u339 dtb_u_u259) in (let dtb_u_u352 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u243) ((v_diagPathOf dtb_u_u254) dtb_u_u250)) dtb_u_u259) in (let dtb_u_u358 = Obj.obj ((if dtb_u_u352 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u243) ((v_diagPathOf dtb_u_u254) dtb_u_u250)) else (let dtb_u_u361 = "" in (Obj.repr ((fun dtb_u_u362 -> dtb_u_u361)))))) in (let dtb_u_u363 = (dtb_u_u358 dtb_u_u259) in (let dtb_u_u371 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u243) ((v_filesPathOf dtb_u_u254) dtb_u_u250)) dtb_u_u259) in (let dtb_u_u377 = Obj.obj ((if dtb_u_u371 then ((B_dEffect_dFs.v_fsReadFile dtb_u_u243) ((v_filesPathOf dtb_u_u254) dtb_u_u250)) else (let dtb_u_u380 = "" in (Obj.repr ((fun dtb_u_u381 -> dtb_u_u380)))))) in (let dtb_u_u382 = (dtb_u_u377 dtb_u_u259) in (let dtb_u_u390 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u244) "VUNA_KEEP_PLUGIN_IR") dtb_u_u259) in (let dtb_u_u396 = Obj.obj ((if (dtb_u_u390 = "") then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u243) ((v_irPathOf dtb_u_u254) dtb_u_u250)) else (let dtb_u_u399 = 0 in (Obj.repr ((fun dtb_u_u400 -> dtb_u_u399)))))) in (let dtb_u_u401 = (dtb_u_u396 dtb_u_u259) in (let dtb_u_u407 = Obj.obj ((if dtb_u_u371 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u243) ((v_filesPathOf dtb_u_u254) dtb_u_u250)) else (let dtb_u_u410 = 0 in (Obj.repr ((fun dtb_u_u411 -> dtb_u_u410)))))) in (let dtb_u_u412 = (dtb_u_u407 dtb_u_u259) in (let dtb_u_u418 = Obj.obj ((if dtb_u_u352 then ((B_dEffect_dFs.v_fsRemoveFile dtb_u_u243) ((v_diagPathOf dtb_u_u254) dtb_u_u250)) else (let dtb_u_u421 = 0 in (Obj.repr ((fun dtb_u_u422 -> dtb_u_u421)))))) in (let dtb_u_u423 = (dtb_u_u418 dtb_u_u259) in (if dtb_u_u333 then (let dtb_u_u425 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag dtb_u_u250) dtb_u_u270))) in dtb_u_u425) else (if (dtb_u_u322 = 0) then (let dtb_u_u427 = (v_splitNames dtb_u_u382) in (let dtb_u_u428 = (v_decodedDiags dtb_u_u363) in (let dtb_u_u430 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u427; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u428 })) in dtb_u_u430))) else (let dtb_u_u433 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u363)) dtb_u_u250) dtb_u_u322))) in dtb_u_u433))))))))))))))))))))))))))))))))))

# 239 "Vunac/Driver/Target.vuna"
let v_runBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (irText : string) (printResult : bool) (outDir : string) _u_ueffTok -> (let dtb_u_u262 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) ((v_irPathOf outDir) target)) irText) _u_ueffTok) in (let dtb_u_u270 = ((v_pluginTimeoutEff_u_udirect nEnv) _u_ueffTok) in (let dtb_u_u276 = Obj.obj ((if (dtb_u_u270 = "0") then (let dtb_u_u279 = false in (Obj.repr ((fun dtb_u_u280 -> dtb_u_u279)))) else (v_hasTimeoutCmd nProcess))) in (let dtb_u_u281 = (dtb_u_u276 _u_ueffTok) in (let dtb_u_u289 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_pluginTimedOutPath outDir) target)) _u_ueffTok) in (let dtb_u_u295 = Obj.obj ((if dtb_u_u289 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u298 = 0 in (Obj.repr ((fun dtb_u_u299 -> dtb_u_u298)))))) in (let dtb_u_u300 = (dtb_u_u295 _u_ueffTok) in (let dtb_u_u306 = Obj.obj ((if dtb_u_u281 then (let dtb_u_u309 = (((((v_pluginRunArgv bin) target) outDir) dtb_u_u270) printResult) in (Obj.repr ((fun dtb_u_u310 -> dtb_u_u309)))) else (let dtb_u_u312 = ((((v_pluginArgv bin) target) outDir) printResult) in (Obj.repr ((fun dtb_u_u313 -> dtb_u_u312)))))) in (let dtb_u_u314 = (dtb_u_u306 _u_ueffTok) in (let dtb_u_u322 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) ".") dtb_u_u314) _u_ueffTok) in (let dtb_u_u328 = Obj.obj ((if dtb_u_u281 then ((B_dEffect_dFs.v_fsFileExists nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u331 = false in (Obj.repr ((fun dtb_u_u332 -> dtb_u_u331)))))) in (let dtb_u_u333 = (dtb_u_u328 _u_ueffTok) in (let dtb_u_u339 = Obj.obj ((if dtb_u_u333 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_pluginTimedOutPath outDir) target)) else (let dtb_u_u342 = 0 in (Obj.repr ((fun dtb_u_u343 -> dtb_u_u342)))))) in (let dtb_u_u344 = (dtb_u_u339 _u_ueffTok) in (let dtb_u_u352 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_diagPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u358 = Obj.obj ((if dtb_u_u352 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u361 = "" in (Obj.repr ((fun dtb_u_u362 -> dtb_u_u361)))))) in (let dtb_u_u363 = (dtb_u_u358 _u_ueffTok) in (let dtb_u_u371 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((v_filesPathOf outDir) target)) _u_ueffTok) in (let dtb_u_u377 = Obj.obj ((if dtb_u_u371 then ((B_dEffect_dFs.v_fsReadFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u380 = "" in (Obj.repr ((fun dtb_u_u381 -> dtb_u_u380)))))) in (let dtb_u_u382 = (dtb_u_u377 _u_ueffTok) in (let dtb_u_u390 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_KEEP_PLUGIN_IR") _u_ueffTok) in (let dtb_u_u396 = Obj.obj ((if (dtb_u_u390 = "") then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_irPathOf outDir) target)) else (let dtb_u_u399 = 0 in (Obj.repr ((fun dtb_u_u400 -> dtb_u_u399)))))) in (let dtb_u_u401 = (dtb_u_u396 _u_ueffTok) in (let dtb_u_u407 = Obj.obj ((if dtb_u_u371 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_filesPathOf outDir) target)) else (let dtb_u_u410 = 0 in (Obj.repr ((fun dtb_u_u411 -> dtb_u_u410)))))) in (let dtb_u_u412 = (dtb_u_u407 _u_ueffTok) in (let dtb_u_u418 = Obj.obj ((if dtb_u_u352 then ((B_dEffect_dFs.v_fsRemoveFile nFs) ((v_diagPathOf outDir) target)) else (let dtb_u_u421 = 0 in (Obj.repr ((fun dtb_u_u422 -> dtb_u_u421)))))) in (let dtb_u_u423 = (dtb_u_u418 _u_ueffTok) in (if dtb_u_u333 then (let dtb_u_u425 = (Base_dDiagnostic.C_Check_ErrC (((v_pluginTimedOutDiag target) dtb_u_u270))) in dtb_u_u425) else (if (dtb_u_u322 = 0) then (let dtb_u_u427 = (v_splitNames dtb_u_u382) in (let dtb_u_u428 = (v_decodedDiags dtb_u_u363) in (let dtb_u_u430 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u427; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u428 })) in dtb_u_u430))) else (let dtb_u_u433 = (Base_dDiagnostic.C_Check_ErrC ((((v_firstDiagOr (v_decodedDiags dtb_u_u363)) target) dtb_u_u322))) in dtb_u_u433)))))))))))))))))))))))))))))))

# 181 "Vunac/Driver/Target.vuna"
let v_dispatchWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) -> ((((((((v_runBackend nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir))

# 181 "Vunac/Driver/Target.vuna"
let v_dispatchWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (target : string) (bin : string) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((v_runBackend_u_udirect nFs) nEnv) nProcess) target) bin) (Vuna_dIr_dCodec.v_encodeProgram program)) printResult) outDir) _u_ueffTok))

# 109 "Vunac/Driver/Target.vuna"
let v_dispatch = (fun (dtb_u_u447 : string) (dtb_u_u448 : string) (dtb_u_u449 : string) (dtb_u_u454 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u455 : string) (dtb_u_u456 : Vuna_dIr_dModel.t_IrProgram) (dtb_u_u457 : bool) (dtb_u_u458 : string) -> (if (dtb_u_u455 = "native") then (((((((v_runNativeBackend dtb_u_u447) dtb_u_u448) dtb_u_u449) dtb_u_u454) dtb_u_u456) dtb_u_u457) dtb_u_u458) else (let dtb_u_u459 = (if (dtb_u_u455 = "ocaml") then dtb_u_u456 else (v_stripLocProgram dtb_u_u456)) in (match ((Vuna_dIr_dValidate.v_validateTarget dtb_u_u455) (dtb_u_u459).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u460) -> (let dtb_u_u462 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u460)) in (Obj.repr ((fun dtb_u_u463 -> dtb_u_u462))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u464) -> (Obj.repr ((fun dtb_u_u469 -> (let dtb_u_u472 = ((((v_findBackend_u_udirect dtb_u_u448) dtb_u_u447) dtb_u_u455) dtb_u_u469) in (match dtb_u_u472 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u474 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag dtb_u_u455))) in dtb_u_u474)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u476) -> (((((((((v_dispatchWith_u_udirect dtb_u_u447) dtb_u_u448) dtb_u_u449) dtb_u_u455) dtb_u_u476) dtb_u_u459) dtb_u_u457) dtb_u_u458) dtb_u_u469)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))

# 109 "Vunac/Driver/Target.vuna"
let v_dispatch_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Vuna_dIr_dPassTable.t_OptLevel) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrProgram) (mc3 : bool) (mc4 : string) _u_ueffTok -> (if (mc1 = "native") then ((((((((v_runNativeBackend_u_udirect nFs) nEnv) nProcess) mc0) mc2) mc3) mc4) _u_ueffTok) else (let dtb_u_u459 = (if (mc1 = "ocaml") then mc2 else (v_stripLocProgram mc2)) in (match ((Vuna_dIr_dValidate.v_validateTarget mc1) (dtb_u_u459).Vuna_dIr_dModel.f_IrProgram_irProgUnit) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u460) -> (let dtb_u_u462 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u460)) in dtb_u_u462)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u464) -> (let dtb_u_u472 = ((((v_findBackend_u_udirect nEnv) nFs) mc1) _u_ueffTok) in (match dtb_u_u472 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u474 = (Base_dDiagnostic.C_Check_ErrC ((v_missingBackendDiag mc1))) in dtb_u_u474)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u476) -> (((((((((v_dispatchWith_u_udirect nFs) nEnv) nProcess) mc1) dtb_u_u476) dtb_u_u459) mc3) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 91 "Vunac/Driver/Target.vuna"
let v_compileBackendWithObs = (fun (dtb_u_u477 : string) (dtb_u_u478 : string) (dtb_u_u479 : string) (dtb_u_u484 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u485 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u486 : string) (dtb_u_u487 : string) (dtb_u_u488 : bool) (dtb_u_u489 : string) (dtb_u_u490 : bool) -> (Obj.repr ((fun dtb_u_u495 -> (let dtb_u_u498 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u477) dtb_u_u479) dtb_u_u489) dtb_u_u495) in (let dtb_u_u506 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect dtb_u_u477) dtb_u_u478) dtb_u_u479) dtb_u_u485) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u487))) dtb_u_u495) in (match dtb_u_u506 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u507) -> (let dtb_u_u509 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u507)) in dtb_u_u509)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u511) -> (let dtb_u_u512 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u511) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u512).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u512).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u512).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u513) -> (let dtb_u_u515 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u513)) in dtb_u_u515)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u517) -> (((((((((v_dispatch_u_udirect dtb_u_u477) dtb_u_u478) dtb_u_u479) dtb_u_u484) dtb_u_u486) ((v_forceObsProgram dtb_u_u490) dtb_u_u517)) dtb_u_u488) dtb_u_u489) dtb_u_u495)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 91 "Vunac/Driver/Target.vuna"
let v_compileBackendWithObs_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) (forceObs : bool) _u_ueffTok -> (let dtb_u_u498 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) outDir) _u_ueffTok) in (let dtb_u_u506 = ((((((Driver_dDt_dCheck.v_dtCheckTargetParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (match dtb_u_u506 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u507) -> (let dtb_u_u509 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u507)) in dtb_u_u509)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u511) -> (let dtb_u_u512 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u511) in (match (((Lowering_dProgram.v_lowerProgramCheckedOf ((dtb_u_u512).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDatas) ((dtb_u_u512).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgDefs) ((dtb_u_u512).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram).Elab_dTypes.f_DtProgram_dtProgGlobals) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u513) -> (let dtb_u_u515 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u513)) in dtb_u_u515)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u517) -> (((((((((v_dispatch_u_udirect nFs) nEnv) nProcess) level) target) ((v_forceObsProgram forceObs) dtb_u_u517)) printResult) outDir) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 86 "Vunac/Driver/Target.vuna"
let v_compileBackendWith = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> ((((((((((v_compileBackendWithObs nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) false))

# 86 "Vunac/Driver/Target.vuna"
let v_compileBackendWith_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> (((((((((((v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) false) _u_ueffTok))

# 82 "Vunac/Driver/Target.vuna"
let v_compileBackend = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) -> (((((((((v_compileBackendWith nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir))

# 82 "Vunac/Driver/Target.vuna"
let v_compileBackend_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (printResult : bool) (outDir : string) _u_ueffTok -> ((((((((((v_compileBackendWith_u_udirect nFs) nEnv) nProcess) Vuna_dIr_dPassTable.C_OptLevel_Opt2) ctx) target) entry) printResult) outDir) _u_ueffTok))
