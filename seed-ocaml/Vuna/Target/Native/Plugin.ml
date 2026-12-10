open Vuna_runtime
type t_Flags = { f_Flags_flagIr : string; f_Flags_flagOut : string; f_Flags_flagDiag : string; f_Flags_flagFiles : string; f_Flags_flagPrint : bool }

# 32 "Vuna/Target/Native/Plugin.vuna"
let v_nativeErrDiag = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeErr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_NativeErr_NativeNoMain -> ((Base_dErrorCatalog_dCodegen.v_cgMsg Base_dErrorCatalog_dCodegen.C_CgError_NoMain) [||])
  | _ -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) "") (Vuna_dTarget_dNative_dModel.v_nativeErrText mc0))
))

# 39 "Vuna/Target/Native/Plugin.vuna"
let v_entryCapabilityWarnings = (fun (target : string) (program : Vuna_dIr_dModel.t_IrProgram) -> (match ((program).Vuna_dIr_dModel.f_IrProgram_irProgUnit).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((Base_dCapabilities.v_rowCapabilityWarnings target) (dtb__0).Vuna_dIr_dModel.f_IrEntry_irEntryRowTags)
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Target/Native/Plugin.vuna"
let v_defaultFlags = { f_Flags_flagIr = ""; f_Flags_flagOut = ""; f_Flags_flagDiag = ""; f_Flags_flagFiles = ""; f_Flags_flagPrint = false }

# 63 "Vuna/Target/Native/Plugin.vuna"
let rec v_parseFlags = (fun (mc0 : string Core.t_List) (mc1 : t_Flags) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1, dtb__2) -> (if (dtb__1 = "--ir") then (match dtb__2 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> ((v_parseFlags dtb__4) { f_Flags_flagIr = dtb__3; f_Flags_flagOut = (mc1).f_Flags_flagOut; f_Flags_flagDiag = (mc1).f_Flags_flagDiag; f_Flags_flagFiles = (mc1).f_Flags_flagFiles; f_Flags_flagPrint = (mc1).f_Flags_flagPrint })
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__1 = "--out") then (match dtb__2 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> ((v_parseFlags dtb__6) { f_Flags_flagIr = (mc1).f_Flags_flagIr; f_Flags_flagOut = dtb__5; f_Flags_flagDiag = (mc1).f_Flags_flagDiag; f_Flags_flagFiles = (mc1).f_Flags_flagFiles; f_Flags_flagPrint = (mc1).f_Flags_flagPrint })
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__1 = "--diag") then (match dtb__2 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> ((v_parseFlags dtb__8) { f_Flags_flagIr = (mc1).f_Flags_flagIr; f_Flags_flagOut = (mc1).f_Flags_flagOut; f_Flags_flagDiag = dtb__7; f_Flags_flagFiles = (mc1).f_Flags_flagFiles; f_Flags_flagPrint = (mc1).f_Flags_flagPrint })
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__1 = "--files") then (match dtb__2 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> ((v_parseFlags dtb__10) { f_Flags_flagIr = (mc1).f_Flags_flagIr; f_Flags_flagOut = (mc1).f_Flags_flagOut; f_Flags_flagDiag = (mc1).f_Flags_flagDiag; f_Flags_flagFiles = dtb__9; f_Flags_flagPrint = (mc1).f_Flags_flagPrint })
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__1 = "--print") then ((v_parseFlags dtb__2) { f_Flags_flagIr = (mc1).f_Flags_flagIr; f_Flags_flagOut = (mc1).f_Flags_flagOut; f_Flags_flagDiag = (mc1).f_Flags_flagDiag; f_Flags_flagFiles = (mc1).f_Flags_flagFiles; f_Flags_flagPrint = true }) else ((v_parseFlags dtb__2) mc1))))))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Target/Native/Plugin.vuna"
let v_stageChecksWanted = (fun (dtb_u_u17 : string) -> (Obj.repr ((fun dtb_u_u24 -> (let dtb_u_u27 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u17) "VUNA_STAGE_CHECK") dtb_u_u24) in (let dtb_u_u29 = (dtb_u_u27 = "all") in dtb_u_u29))))))

# 119 "Vuna/Target/Native/Plugin.vuna"
let v_stageChecksWanted_u_udirect = (fun (nEnv : string) _u_ueffTok -> (let dtb_u_u27 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_STAGE_CHECK") _u_ueffTok) in (let dtb_u_u29 = (dtb_u_u27 = "all") in dtb_u_u29)))

# 132 "Vuna/Target/Native/Plugin.vuna"
let v_writeDiagnostics = (fun (dtb_u_u31 : t_Flags) (dtb_u_u32 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if ((dtb_u_u31).f_Flags_flagDiag = "") then (let dtb_u_u34 = 0 in (Obj.repr ((fun dtb_u_u35 -> dtb_u_u34)))) else (Obj.repr ((fun dtb_u_u40 -> (let dtb_u_u43 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect "default") (dtb_u_u31).f_Flags_flagDiag) (Base_dDiagnostic_dCodec.v_encDiagnostics dtb_u_u32)) dtb_u_u40) in (let dtb_u_u45 = 0 in dtb_u_u45)))))))

# 132 "Vuna/Target/Native/Plugin.vuna"
let v_writeDiagnostics_u_udirect = (fun (f : t_Flags) (diags : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (if ((f).f_Flags_flagDiag = "") then (let dtb_u_u34 = 0 in dtb_u_u34) else (let dtb_u_u43 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect "default") (f).f_Flags_flagDiag) (Base_dDiagnostic_dCodec.v_encDiagnostics diags)) _u_ueffTok) in (let dtb_u_u45 = 0 in dtb_u_u45))))

# 126 "Vuna/Target/Native/Plugin.vuna"
let v_failWith = (fun (dtb_u_u47 : t_Flags) (dtb_u_u48 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Obj.repr ((fun dtb_u_u53 -> (let dtb_u_u56 = (((v_writeDiagnostics_u_udirect dtb_u_u47) dtb_u_u48) dtb_u_u53) in (let dtb_u_u58 = 2 in dtb_u_u58))))))

# 126 "Vuna/Target/Native/Plugin.vuna"
let v_failWith_u_udirect = (fun (f : t_Flags) (diags : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (let dtb_u_u56 = (((v_writeDiagnostics_u_udirect f) diags) _u_ueffTok) in (let dtb_u_u58 = 2 in dtb_u_u58)))

# 155 "Vuna/Target/Native/Plugin.vuna"
let[@tail_mod_cons] rec v_dropLast = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__18 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (Core.C_List__x58__x58_ (dtb__17, (v_dropLast dtb__18)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Target/Native/Plugin.vuna"
let v_parentDirOf = (fun (path : string) -> (match (v_dropLast ((B_dData_dString.v_split "/") path)) with
  | Core.C_List_Nil -> "."
  | dtb__19 -> ((B_dData_dString.v_join "/") dtb__19)
))

# 161 "Vuna/Target/Native/Plugin.vuna"
let rec v_ensureDirPath = (fun (dtb_u_u66 : int) (dtb_u_u67 : string) -> (if (dtb_u_u66 <= 0) then (let dtb_u_u69 = 0 in (Obj.repr ((fun dtb_u_u70 -> dtb_u_u69)))) else (if (if (if (dtb_u_u67 = "") then true else (dtb_u_u67 = ".")) then true else (dtb_u_u67 = "/")) then (let dtb_u_u72 = 0 in (Obj.repr ((fun dtb_u_u73 -> dtb_u_u72)))) else (Obj.repr ((fun dtb_u_u78 -> (let dtb_u_u81 = (((B_dEffect_dFs.v_fsFileExists_u_udirect "default") dtb_u_u67) dtb_u_u78) in (if dtb_u_u81 then (let dtb_u_u83 = 0 in dtb_u_u83) else (let dtb_u_u92 = (((v_ensureDirPath_u_udirect (dtb_u_u66 - 1)) (v_parentDirOf dtb_u_u67)) dtb_u_u78) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect "default") dtb_u_u67) dtb_u_u78))))))))))
# 161 "Vuna/Target/Native/Plugin.vuna"
and v_ensureDirPath_u_udirect = (fun (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u69 = 0 in dtb_u_u69) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u72 = 0 in dtb_u_u72) else (let dtb_u_u81 = (((B_dEffect_dFs.v_fsFileExists_u_udirect "default") path) _u_ueffTok) in (if dtb_u_u81 then (let dtb_u_u83 = 0 in dtb_u_u83) else (let dtb_u_u92 = (((v_ensureDirPath_u_udirect (fuel - 1)) (v_parentDirOf path)) _u_ueffTok) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect "default") path) _u_ueffTok)))))))

# 141 "Vuna/Target/Native/Plugin.vuna"
let rec v_writeFiles = (fun (dtb_u_u93 : string) (dtb_u_u94 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u94 with
  | Core.C_List__x58__x58_ (dtb_u_u95, dtb_u_u96) -> (Obj.repr ((fun dtb_u_u101 -> (let dtb_u_u104 = (((v_ensureDirPath_u_udirect 256) (v_parentDirOf (String.concat "" [dtb_u_u93; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u95)]))) dtb_u_u101) in (let dtb_u_u112 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect "default") (String.concat "" [dtb_u_u93; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u95)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u95)) dtb_u_u101) in (((v_writeFiles_u_udirect dtb_u_u93) dtb_u_u96) dtb_u_u101))))))
  | Core.C_List_Nil -> (let dtb_u_u114 = 0 in (Obj.repr ((fun dtb_u_u115 -> dtb_u_u114))))
  | _ -> failwith "DT: impossible branch"
))
# 141 "Vuna/Target/Native/Plugin.vuna"
and v_writeFiles_u_udirect = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u95, dtb_u_u96) -> (let dtb_u_u104 = (((v_ensureDirPath_u_udirect 256) (v_parentDirOf (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u95)]))) _u_ueffTok) in (let dtb_u_u112 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect "default") (String.concat "" [mc0; "/"; (B_dData_dTuple_dOps.v_firstOf dtb_u_u95)])) (B_dData_dTuple_dOps.v_secondOf dtb_u_u95)) _u_ueffTok) in (((v_writeFiles_u_udirect mc0) dtb_u_u96) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u114 = 0 in dtb_u_u114)
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Target/Native/Plugin.vuna"
let v_writeFileList = (fun (dtb_u_u116 : t_Flags) (dtb_u_u117 : string Core.t_List) -> (if ((dtb_u_u116).f_Flags_flagFiles = "") then (let dtb_u_u119 = 0 in (Obj.repr ((fun dtb_u_u120 -> dtb_u_u119)))) else (Obj.repr ((fun dtb_u_u125 -> (let dtb_u_u128 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect "default") (dtb_u_u116).f_Flags_flagFiles) ((B_dData_dString.v_join "\n") dtb_u_u117)) dtb_u_u125) in (let dtb_u_u130 = 0 in dtb_u_u130)))))))

# 178 "Vuna/Target/Native/Plugin.vuna"
let v_writeFileList_u_udirect = (fun (f : t_Flags) (names : string Core.t_List) _u_ueffTok -> (if ((f).f_Flags_flagFiles = "") then (let dtb_u_u119 = 0 in dtb_u_u119) else (let dtb_u_u128 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect "default") (f).f_Flags_flagFiles) ((B_dData_dString.v_join "\n") names)) _u_ueffTok) in (let dtb_u_u130 = 0 in dtb_u_u130))))

# 102 "Vuna/Target/Native/Plugin.vuna"
let v_execute = (fun (dtb_u_u132 : t_Flags) (dtb_u_u133 : Vuna_dIr_dModel.t_IrProgram) -> (Obj.repr ((fun dtb_u_u138 -> (let dtb_u_u141 = (((v_ensureDirPath_u_udirect 256) (dtb_u_u132).f_Flags_flagOut) dtb_u_u138) in (let dtb_u_u149 = ((v_stageChecksWanted_u_udirect "default") dtb_u_u138) in (match (((Vuna_dTarget_dNative_dModule.v_buildWith dtb_u_u149) dtb_u_u133) (dtb_u_u132).f_Flags_flagPrint) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u150) -> (((v_failWith_u_udirect dtb_u_u132) (Core.C_List__x58__x58_ ((v_nativeErrDiag dtb_u_u150), Core.C_List_Nil))) dtb_u_u138)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u151) -> (let dtb_u_u152 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u151) in (let dtb_u_u160 = (((v_writeFiles_u_udirect (dtb_u_u132).f_Flags_flagOut) dtb_u_u152) dtb_u_u138) in (let dtb_u_u168 = (((v_writeFileList_u_udirect dtb_u_u132) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u152)) dtb_u_u138) in (let dtb_u_u176 = (((v_writeDiagnostics_u_udirect dtb_u_u132) ((v_entryCapabilityWarnings "native") dtb_u_u133)) dtb_u_u138) in (let dtb_u_u178 = 0 in dtb_u_u178)))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 102 "Vuna/Target/Native/Plugin.vuna"
let v_execute_u_udirect = (fun (f : t_Flags) (program : Vuna_dIr_dModel.t_IrProgram) _u_ueffTok -> (let dtb_u_u141 = (((v_ensureDirPath_u_udirect 256) (f).f_Flags_flagOut) _u_ueffTok) in (let dtb_u_u149 = ((v_stageChecksWanted_u_udirect "default") _u_ueffTok) in (match (((Vuna_dTarget_dNative_dModule.v_buildWith dtb_u_u149) program) (f).f_Flags_flagPrint) with
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (dtb_u_u150) -> (((v_failWith_u_udirect f) (Core.C_List__x58__x58_ ((v_nativeErrDiag dtb_u_u150), Core.C_List_Nil))) _u_ueffTok)
  | Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk (dtb_u_u151) -> (let dtb_u_u152 = (Vuna_dTarget_dNative_dRender.v_renderFiles dtb_u_u151) in (let dtb_u_u160 = (((v_writeFiles_u_udirect (f).f_Flags_flagOut) dtb_u_u152) _u_ueffTok) in (let dtb_u_u168 = (((v_writeFileList_u_udirect f) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb_u_u152)) _u_ueffTok) in (let dtb_u_u176 = (((v_writeDiagnostics_u_udirect f) ((v_entryCapabilityWarnings "native") program)) _u_ueffTok) in (let dtb_u_u178 = 0 in dtb_u_u178)))))
  | _ -> failwith "DT: impossible branch"
))))

# 86 "Vuna/Target/Native/Plugin.vuna"
let v_runWith = (fun (dtb_u_u180 : t_Flags) -> (if (if ((dtb_u_u180).f_Flags_flagIr = "") then true else ((dtb_u_u180).f_Flags_flagOut = "")) then (Obj.repr ((fun dtb_u_u185 -> (let dtb_u_u188 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect "default") "usage: vuna-target-native --ir FILE --out DIR [--print] [--diag FILE]\n") dtb_u_u185) in (let dtb_u_u190 = 3 in dtb_u_u190))))) else (Obj.repr ((fun dtb_u_u196 -> (let dtb_u_u199 = (((B_dEffect_dFs.v_fsReadFile_u_udirect "default") (dtb_u_u180).f_Flags_flagIr) dtb_u_u196) in (match ((Vuna_dIr_dCodec.v_decodeProgram ((String.length dtb_u_u199) + 1)) dtb_u_u199) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect "default") "vuna-target-native: invalid IR payload\n") dtb_u_u196) in (let dtb_u_u209 = 3 in dtb_u_u209))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u211) -> (((v_execute_u_udirect dtb_u_u180) dtb_u_u211) dtb_u_u196)
  | _ -> failwith "DT: impossible branch"
)))))))

# 86 "Vuna/Target/Native/Plugin.vuna"
let v_runWith_u_udirect = (fun (f : t_Flags) _u_ueffTok -> (if (if ((f).f_Flags_flagIr = "") then true else ((f).f_Flags_flagOut = "")) then (let dtb_u_u188 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect "default") "usage: vuna-target-native --ir FILE --out DIR [--print] [--diag FILE]\n") _u_ueffTok) in (let dtb_u_u190 = 3 in dtb_u_u190)) else (let dtb_u_u199 = (((B_dEffect_dFs.v_fsReadFile_u_udirect "default") (f).f_Flags_flagIr) _u_ueffTok) in (match ((Vuna_dIr_dCodec.v_decodeProgram ((String.length dtb_u_u199) + 1)) dtb_u_u199) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u207 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect "default") "vuna-target-native: invalid IR payload\n") _u_ueffTok) in (let dtb_u_u209 = 3 in dtb_u_u209))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u211) -> (((v_execute_u_udirect f) dtb_u_u211) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 57 "Vuna/Target/Native/Plugin.vuna"
let v_runPlugin = (Obj.repr ((fun dtb_u_u216 -> (let dtb_u_u219 = ((B_dEffect_dProcess.v_selfArgs_u_udirect "default") dtb_u_u216) in ((v_runWith_u_udirect ((v_parseFlags dtb_u_u219) v_defaultFlags)) dtb_u_u216)))))

# 46 "Vuna/Target/Native/Plugin.vuna"
let v_flagIr = (fun (p : t_Flags) -> (match p with
  | { f_Flags_flagIr = dtb__53; f_Flags_flagOut = dtb__54; f_Flags_flagDiag = dtb__55; f_Flags_flagFiles = dtb__56; f_Flags_flagPrint = dtb__57 } -> dtb__53
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Target/Native/Plugin.vuna"
let v_flagOut = (fun (p : t_Flags) -> (match p with
  | { f_Flags_flagIr = dtb__58; f_Flags_flagOut = dtb__59; f_Flags_flagDiag = dtb__60; f_Flags_flagFiles = dtb__61; f_Flags_flagPrint = dtb__62 } -> dtb__59
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Target/Native/Plugin.vuna"
let v_flagDiag = (fun (p : t_Flags) -> (match p with
  | { f_Flags_flagIr = dtb__63; f_Flags_flagOut = dtb__64; f_Flags_flagDiag = dtb__65; f_Flags_flagFiles = dtb__66; f_Flags_flagPrint = dtb__67 } -> dtb__65
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Target/Native/Plugin.vuna"
let v_flagFiles = (fun (p : t_Flags) -> (match p with
  | { f_Flags_flagIr = dtb__68; f_Flags_flagOut = dtb__69; f_Flags_flagDiag = dtb__70; f_Flags_flagFiles = dtb__71; f_Flags_flagPrint = dtb__72 } -> dtb__71
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Target/Native/Plugin.vuna"
let v_flagPrint = (fun (p : t_Flags) -> (match p with
  | { f_Flags_flagIr = dtb__73; f_Flags_flagOut = dtb__74; f_Flags_flagDiag = dtb__75; f_Flags_flagFiles = dtb__76; f_Flags_flagPrint = dtb__77 } -> dtb__77
  | _ -> failwith "DT: impossible branch"
))
