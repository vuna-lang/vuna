open Vuna_runtime
type t_PassScope = C_PassScope_PsTerm | C_PassScope_PsDef | C_PassScope_PsGroup | C_PassScope_PsUnit | C_PassScope_PsProgram
and t_PassCache = C_PassCache_PcNone | C_PassCache_PcModule | C_PassCache_PcProgram
and t_OptLevel = C_OptLevel_Opt0 | C_OptLevel_Opt1 | C_OptLevel_Opt2 | C_OptLevel_Opt3
and t_OptConfig = { f_OptConfig_ocLevel : t_OptLevel; f_OptConfig_ocInlineSize : int; f_OptConfig_ocScalarInlineSize : int; f_OptConfig_ocInlineBudget : int; f_OptConfig_ocTailInlineSize : int; f_OptConfig_ocTailInlineBudget : int; f_OptConfig_ocSpecClonesPerDef : int; f_OptConfig_ocSpecClonesPerProgram : int }
and t_PassSpec = { f_PassSpec_psName : string; f_PassSpec_psLayer : string; f_PassSpec_psKind : string; f_PassSpec_psScope : t_PassScope; f_PassSpec_psCache : t_PassCache; f_PassSpec_psCheckBefore : bool; f_PassSpec_psCheckAfter : bool; f_PassSpec_psDump : bool }

# 50 "Vuna/Ir/PassTable.vuna"
let v_optLevelToInt = (fun (mc0 : t_OptLevel) -> (match mc0 with
  | C_OptLevel_Opt3 -> 3
  | C_OptLevel_Opt2 -> 2
  | C_OptLevel_Opt1 -> 1
  | C_OptLevel_Opt0 -> 0
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Ir/PassTable.vuna"
let v_optLevelOfInt = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (C_OptLevel_Opt0)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (C_OptLevel_Opt1)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (C_OptLevel_Opt2)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (C_OptLevel_Opt3)) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 77 "Vuna/Ir/PassTable.vuna"
let v_defaultOptConfig = { f_OptConfig_ocLevel = C_OptLevel_Opt2; f_OptConfig_ocInlineSize = 16; f_OptConfig_ocScalarInlineSize = 64; f_OptConfig_ocInlineBudget = 600; f_OptConfig_ocTailInlineSize = 128; f_OptConfig_ocTailInlineBudget = 32; f_OptConfig_ocSpecClonesPerDef = 8; f_OptConfig_ocSpecClonesPerProgram = 64 }

# 81 "Vuna/Ir/PassTable.vuna"
let v_optConfigOf = (fun (mc0 : t_OptLevel) -> (match mc0 with
  | C_OptLevel_Opt3 -> { f_OptConfig_ocLevel = C_OptLevel_Opt3; f_OptConfig_ocInlineSize = 24; f_OptConfig_ocScalarInlineSize = 96; f_OptConfig_ocInlineBudget = 1000; f_OptConfig_ocTailInlineSize = 192; f_OptConfig_ocTailInlineBudget = 48; f_OptConfig_ocSpecClonesPerDef = 12; f_OptConfig_ocSpecClonesPerProgram = 96 }
  | C_OptLevel_Opt2 -> v_defaultOptConfig
  | C_OptLevel_Opt1 -> { f_OptConfig_ocLevel = C_OptLevel_Opt1; f_OptConfig_ocInlineSize = 16; f_OptConfig_ocScalarInlineSize = 64; f_OptConfig_ocInlineBudget = 200; f_OptConfig_ocTailInlineSize = 128; f_OptConfig_ocTailInlineBudget = 32; f_OptConfig_ocSpecClonesPerDef = 8; f_OptConfig_ocSpecClonesPerProgram = 64 }
  | C_OptLevel_Opt0 -> { f_OptConfig_ocLevel = C_OptLevel_Opt0; f_OptConfig_ocInlineSize = 0; f_OptConfig_ocScalarInlineSize = 0; f_OptConfig_ocInlineBudget = 0; f_OptConfig_ocTailInlineSize = 0; f_OptConfig_ocTailInlineBudget = 0; f_OptConfig_ocSpecClonesPerDef = 0; f_OptConfig_ocSpecClonesPerProgram = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Ir/PassTable.vuna"
let v_passEventName = (fun (name : string) -> ("vuna.pass." ^ name))

# 105 "Vuna/Ir/PassTable.vuna"
let v_passSpan = (fun (spec : t_PassSpec) f -> ((Base_dCompilerObs.v_obsPure (v_passEventName (spec).f_PassSpec_psName)) f))

# 111 "Vuna/Ir/PassTable.vuna"
let v_irCps = { f_PassSpec_psName = "ir.cps"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = true; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 114 "Vuna/Ir/PassTable.vuna"
let v_irMachineHandlers = { f_PassSpec_psName = "ir.machine.handlers"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 117 "Vuna/Ir/PassTable.vuna"
let v_irMachineMark = { f_PassSpec_psName = "ir.machine.mark"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "mark"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 120 "Vuna/Ir/PassTable.vuna"
let v_irMachineApply = { f_PassSpec_psName = "ir.machine.apply"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 123 "Vuna/Ir/PassTable.vuna"
let v_irMachineSteps = { f_PassSpec_psName = "ir.machine.steps"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "mark"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 126 "Vuna/Ir/PassTable.vuna"
let v_irTailAnnotate = { f_PassSpec_psName = "ir.tail.annotate"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "mark"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 129 "Vuna/Ir/PassTable.vuna"
let v_irPasses = (Core.C_List__x58__x58_ (v_irCps, (Core.C_List__x58__x58_ (v_irMachineHandlers, (Core.C_List__x58__x58_ (v_irMachineMark, (Core.C_List__x58__x58_ (v_irMachineApply, (Core.C_List__x58__x58_ (v_irMachineSteps, (Core.C_List__x58__x58_ (v_irTailAnnotate, Core.C_List_Nil))))))))))))

# 135 "Vuna/Ir/PassTable.vuna"
let v_nativeCps = { f_PassSpec_psName = "native.cps"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = true; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 140 "Vuna/Ir/PassTable.vuna"
let v_nativeIrSimplify = { f_PassSpec_psName = "native.ir-simplify"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 145 "Vuna/Ir/PassTable.vuna"
let v_nativeIrSimplifyAgain = { f_PassSpec_psName = "native.ir-simplify.again"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 149 "Vuna/Ir/PassTable.vuna"
let v_nativeSpecialize = { f_PassSpec_psName = "native.specialize"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 153 "Vuna/Ir/PassTable.vuna"
let v_nativeLsr = { f_PassSpec_psName = "native.lsr"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 156 "Vuna/Ir/PassTable.vuna"
let v_nativeInline = { f_PassSpec_psName = "native.inline"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 159 "Vuna/Ir/PassTable.vuna"
let v_nativeInlineAgain = { f_PassSpec_psName = "native.inline.again"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 164 "Vuna/Ir/PassTable.vuna"
let v_nativeDevirt = { f_PassSpec_psName = "native.devirt"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 167 "Vuna/Ir/PassTable.vuna"
let v_nativeLetFloat = { f_PassSpec_psName = "native.let-float"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 170 "Vuna/Ir/PassTable.vuna"
let v_nativeCse = { f_PassSpec_psName = "native.cse"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 173 "Vuna/Ir/PassTable.vuna"
let v_nativeInlineTail = { f_PassSpec_psName = "native.inline.tail"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psScope = C_PassScope_PsGroup; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 176 "Vuna/Ir/PassTable.vuna"
let v_nativeSimplify = { f_PassSpec_psName = "native.simplify"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 179 "Vuna/Ir/PassTable.vuna"
let v_nativeMergeTailIf = { f_PassSpec_psName = "native.merge-tail-if"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 182 "Vuna/Ir/PassTable.vuna"
let v_nativeAlias = { f_PassSpec_psName = "native.alias"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 185 "Vuna/Ir/PassTable.vuna"
let v_nativeFoldNatSums = { f_PassSpec_psName = "native.fold-nat-sums"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 188 "Vuna/Ir/PassTable.vuna"
let v_nativeFoldAffine = { f_PassSpec_psName = "native.fold-affine"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 191 "Vuna/Ir/PassTable.vuna"
let v_nativePrune = { f_PassSpec_psName = "native.prune"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "prune"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 194 "Vuna/Ir/PassTable.vuna"
let v_nativeAliasAgain = { f_PassSpec_psName = "native.alias.again"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 197 "Vuna/Ir/PassTable.vuna"
let v_nativeFloatLets = { f_PassSpec_psName = "native.float-lets"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsTerm; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 201 "Vuna/Ir/PassTable.vuna"
let v_nativeReach = { f_PassSpec_psName = "native.reach"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "prune"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 205 "Vuna/Ir/PassTable.vuna"
let v_nativeParams = { f_PassSpec_psName = "native.params"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 210 "Vuna/Ir/PassTable.vuna"
let v_nativeValidate = { f_PassSpec_psName = "native.validate"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "mark"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 214 "Vuna/Ir/PassTable.vuna"
let v_nativeEmit = { f_PassSpec_psName = "native.emit"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 218 "Vuna/Ir/PassTable.vuna"
let v_nativeInit = { f_PassSpec_psName = "native.init"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "prune"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 221 "Vuna/Ir/PassTable.vuna"
let v_nativePasses = (Core.C_List__x58__x58_ (v_nativeCps, (Core.C_List__x58__x58_ (v_nativeIrSimplify, (Core.C_List__x58__x58_ (v_nativeSpecialize, (Core.C_List__x58__x58_ (v_nativeLsr, (Core.C_List__x58__x58_ (v_nativeInline, (Core.C_List__x58__x58_ (v_nativeInlineAgain, (Core.C_List__x58__x58_ (v_nativeDevirt, (Core.C_List__x58__x58_ (v_nativeLetFloat, (Core.C_List__x58__x58_ (v_nativeCse, (Core.C_List__x58__x58_ (v_nativeInlineTail, (Core.C_List__x58__x58_ (v_nativeSimplify, (Core.C_List__x58__x58_ (v_nativeIrSimplifyAgain, (Core.C_List__x58__x58_ (v_nativeMergeTailIf, (Core.C_List__x58__x58_ (v_nativeAlias, (Core.C_List__x58__x58_ (v_nativeFoldNatSums, (Core.C_List__x58__x58_ (v_nativeFoldAffine, (Core.C_List__x58__x58_ (v_nativePrune, (Core.C_List__x58__x58_ (v_nativeAliasAgain, (Core.C_List__x58__x58_ (v_nativeFloatLets, (Core.C_List__x58__x58_ (v_nativeReach, (Core.C_List__x58__x58_ (v_nativeParams, (Core.C_List__x58__x58_ (v_nativeValidate, (Core.C_List__x58__x58_ (v_nativeEmit, (Core.C_List__x58__x58_ (v_nativeInit, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))

# 253 "Vuna/Ir/PassTable.vuna"
let v_wasmCps = { f_PassSpec_psName = "wasm.cps"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 256 "Vuna/Ir/PassTable.vuna"
let v_wasmHostRewrite = { f_PassSpec_psName = "wasm.host-rewrite"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = true; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 259 "Vuna/Ir/PassTable.vuna"
let v_wasmPrune = { f_PassSpec_psName = "wasm.prune"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "prune"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 262 "Vuna/Ir/PassTable.vuna"
let v_wasmAnf = { f_PassSpec_psName = "wasm.anf"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "lower"; f_PassSpec_psScope = C_PassScope_PsDef; f_PassSpec_psCache = C_PassCache_PcModule; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 265 "Vuna/Ir/PassTable.vuna"
let v_wasmTailAnnotate = { f_PassSpec_psName = "wasm.tail.annotate"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "mark"; f_PassSpec_psScope = C_PassScope_PsProgram; f_PassSpec_psCache = C_PassCache_PcProgram; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 268 "Vuna/Ir/PassTable.vuna"
let v_wasmPasses = (Core.C_List__x58__x58_ (v_wasmHostRewrite, (Core.C_List__x58__x58_ (v_wasmPrune, (Core.C_List__x58__x58_ (v_wasmCps, (Core.C_List__x58__x58_ (v_wasmAnf, (Core.C_List__x58__x58_ (v_wasmTailAnnotate, Core.C_List_Nil))))))))))

# 275 "Vuna/Ir/PassTable.vuna"
let v_psNameOf = (fun (spec : t_PassSpec) -> (spec).f_PassSpec_psName)

# 272 "Vuna/Ir/PassTable.vuna"
let v_allPassNames = ((B_dData_dList.v_map v_psNameOf) ((B_dData_dList.v_append v_irPasses) ((B_dData_dList.v_append v_nativePasses) v_wasmPasses)))

# 279 "Vuna/Ir/PassTable.vuna"
let rec v_findPass = (fun (mc0 : string) (mc1 : t_PassSpec Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).f_PassSpec_psName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findPass mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Ir/PassTable.vuna"
let v_checkPassAfter = (fun (spec : t_PassSpec) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (spec).f_PassSpec_psCheckAfter then (match (Vuna_dIr_dValidate.v_validateScopedDefs ds) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2) -> (B_dData_dResult.C_Result_Err ((String.concat "" ["pass "; (spec).f_PassSpec_psName; ": "; (Base_dDiagnostic.v_diagText dtb__2)])))
  | Base_dDiagnostic.C_Check_OkC (dtb__3) -> (B_dData_dResult.C_Result_Ok (dtb__3))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dResult.C_Result_Ok (0))))

# 297 "Vuna/Ir/PassTable.vuna"
let v_checkPassBefore = (fun (spec : t_PassSpec) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (spec).f_PassSpec_psCheckBefore then (match (Vuna_dIr_dValidate.v_validateScopedDefs ds) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__4) -> (B_dData_dResult.C_Result_Err ((String.concat "" ["pass "; (spec).f_PassSpec_psName; " (before): "; (Base_dDiagnostic.v_diagText dtb__4)])))
  | Base_dDiagnostic.C_Check_OkC (dtb__5) -> (B_dData_dResult.C_Result_Ok (dtb__5))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dResult.C_Result_Ok (0))))

# 309 "Vuna/Ir/PassTable.vuna"
let v_checkHeadBefore = (fun (mc0 : (t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> ((v_checkPassBefore dtb__8) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (0))
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Ir/PassTable.vuna"
let rec v_checkAfterAll = (fun (mc0 : (t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> (match ((v_checkPassAfter dtb__12) dtb__13) with
  | B_dData_dResult.C_Result_Err (dtb__14) -> (B_dData_dResult.C_Result_Err (dtb__14))
  | B_dData_dResult.C_Result_Ok (dtb__15) -> (v_checkAfterAll dtb__11)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (0))
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Ir/PassTable.vuna"
let v_takeLast = (fun (n : int) xs -> ((B_dData_dList.v_take n) (B_dData_dList.v_reverse xs)))

# 323 "Vuna/Ir/PassTable.vuna"
let v_selectStages = (fun (full : bool) (stages : (t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if full then stages else (match stages with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (Core.C_List__x58__x58_ (dtb__16, ((v_takeLast 1) dtb__17)))
  | _ -> failwith "DT: impossible branch"
)))

# 66 "Vuna/Ir/PassTable.vuna"
let v_ocLevel = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__18; f_OptConfig_ocInlineSize = dtb__19; f_OptConfig_ocScalarInlineSize = dtb__20; f_OptConfig_ocInlineBudget = dtb__21; f_OptConfig_ocTailInlineSize = dtb__22; f_OptConfig_ocTailInlineBudget = dtb__23; f_OptConfig_ocSpecClonesPerDef = dtb__24; f_OptConfig_ocSpecClonesPerProgram = dtb__25 } -> dtb__18
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Ir/PassTable.vuna"
let v_ocInlineSize = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__26; f_OptConfig_ocInlineSize = dtb__27; f_OptConfig_ocScalarInlineSize = dtb__28; f_OptConfig_ocInlineBudget = dtb__29; f_OptConfig_ocTailInlineSize = dtb__30; f_OptConfig_ocTailInlineBudget = dtb__31; f_OptConfig_ocSpecClonesPerDef = dtb__32; f_OptConfig_ocSpecClonesPerProgram = dtb__33 } -> dtb__27
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Ir/PassTable.vuna"
let v_ocScalarInlineSize = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__34; f_OptConfig_ocInlineSize = dtb__35; f_OptConfig_ocScalarInlineSize = dtb__36; f_OptConfig_ocInlineBudget = dtb__37; f_OptConfig_ocTailInlineSize = dtb__38; f_OptConfig_ocTailInlineBudget = dtb__39; f_OptConfig_ocSpecClonesPerDef = dtb__40; f_OptConfig_ocSpecClonesPerProgram = dtb__41 } -> dtb__36
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Ir/PassTable.vuna"
let v_ocInlineBudget = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__42; f_OptConfig_ocInlineSize = dtb__43; f_OptConfig_ocScalarInlineSize = dtb__44; f_OptConfig_ocInlineBudget = dtb__45; f_OptConfig_ocTailInlineSize = dtb__46; f_OptConfig_ocTailInlineBudget = dtb__47; f_OptConfig_ocSpecClonesPerDef = dtb__48; f_OptConfig_ocSpecClonesPerProgram = dtb__49 } -> dtb__45
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Ir/PassTable.vuna"
let v_ocTailInlineSize = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__50; f_OptConfig_ocInlineSize = dtb__51; f_OptConfig_ocScalarInlineSize = dtb__52; f_OptConfig_ocInlineBudget = dtb__53; f_OptConfig_ocTailInlineSize = dtb__54; f_OptConfig_ocTailInlineBudget = dtb__55; f_OptConfig_ocSpecClonesPerDef = dtb__56; f_OptConfig_ocSpecClonesPerProgram = dtb__57 } -> dtb__54
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Ir/PassTable.vuna"
let v_ocTailInlineBudget = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__58; f_OptConfig_ocInlineSize = dtb__59; f_OptConfig_ocScalarInlineSize = dtb__60; f_OptConfig_ocInlineBudget = dtb__61; f_OptConfig_ocTailInlineSize = dtb__62; f_OptConfig_ocTailInlineBudget = dtb__63; f_OptConfig_ocSpecClonesPerDef = dtb__64; f_OptConfig_ocSpecClonesPerProgram = dtb__65 } -> dtb__63
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Ir/PassTable.vuna"
let v_ocSpecClonesPerDef = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__66; f_OptConfig_ocInlineSize = dtb__67; f_OptConfig_ocScalarInlineSize = dtb__68; f_OptConfig_ocInlineBudget = dtb__69; f_OptConfig_ocTailInlineSize = dtb__70; f_OptConfig_ocTailInlineBudget = dtb__71; f_OptConfig_ocSpecClonesPerDef = dtb__72; f_OptConfig_ocSpecClonesPerProgram = dtb__73 } -> dtb__72
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Ir/PassTable.vuna"
let v_ocSpecClonesPerProgram = (fun (p : t_OptConfig) -> (match p with
  | { f_OptConfig_ocLevel = dtb__74; f_OptConfig_ocInlineSize = dtb__75; f_OptConfig_ocScalarInlineSize = dtb__76; f_OptConfig_ocInlineBudget = dtb__77; f_OptConfig_ocTailInlineSize = dtb__78; f_OptConfig_ocTailInlineBudget = dtb__79; f_OptConfig_ocSpecClonesPerDef = dtb__80; f_OptConfig_ocSpecClonesPerProgram = dtb__81 } -> dtb__81
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Ir/PassTable.vuna"
let v_psName = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__82; f_PassSpec_psLayer = dtb__83; f_PassSpec_psKind = dtb__84; f_PassSpec_psScope = dtb__85; f_PassSpec_psCache = dtb__86; f_PassSpec_psCheckBefore = dtb__87; f_PassSpec_psCheckAfter = dtb__88; f_PassSpec_psDump = dtb__89 } -> dtb__82
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Ir/PassTable.vuna"
let v_psLayer = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__90; f_PassSpec_psLayer = dtb__91; f_PassSpec_psKind = dtb__92; f_PassSpec_psScope = dtb__93; f_PassSpec_psCache = dtb__94; f_PassSpec_psCheckBefore = dtb__95; f_PassSpec_psCheckAfter = dtb__96; f_PassSpec_psDump = dtb__97 } -> dtb__91
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Ir/PassTable.vuna"
let v_psKind = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__98; f_PassSpec_psLayer = dtb__99; f_PassSpec_psKind = dtb__100; f_PassSpec_psScope = dtb__101; f_PassSpec_psCache = dtb__102; f_PassSpec_psCheckBefore = dtb__103; f_PassSpec_psCheckAfter = dtb__104; f_PassSpec_psDump = dtb__105 } -> dtb__100
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Ir/PassTable.vuna"
let v_psScope = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__106; f_PassSpec_psLayer = dtb__107; f_PassSpec_psKind = dtb__108; f_PassSpec_psScope = dtb__109; f_PassSpec_psCache = dtb__110; f_PassSpec_psCheckBefore = dtb__111; f_PassSpec_psCheckAfter = dtb__112; f_PassSpec_psDump = dtb__113 } -> dtb__109
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Ir/PassTable.vuna"
let v_psCache = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__114; f_PassSpec_psLayer = dtb__115; f_PassSpec_psKind = dtb__116; f_PassSpec_psScope = dtb__117; f_PassSpec_psCache = dtb__118; f_PassSpec_psCheckBefore = dtb__119; f_PassSpec_psCheckAfter = dtb__120; f_PassSpec_psDump = dtb__121 } -> dtb__118
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Ir/PassTable.vuna"
let v_psCheckBefore = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__122; f_PassSpec_psLayer = dtb__123; f_PassSpec_psKind = dtb__124; f_PassSpec_psScope = dtb__125; f_PassSpec_psCache = dtb__126; f_PassSpec_psCheckBefore = dtb__127; f_PassSpec_psCheckAfter = dtb__128; f_PassSpec_psDump = dtb__129 } -> dtb__127
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Ir/PassTable.vuna"
let v_psCheckAfter = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__130; f_PassSpec_psLayer = dtb__131; f_PassSpec_psKind = dtb__132; f_PassSpec_psScope = dtb__133; f_PassSpec_psCache = dtb__134; f_PassSpec_psCheckBefore = dtb__135; f_PassSpec_psCheckAfter = dtb__136; f_PassSpec_psDump = dtb__137 } -> dtb__136
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Ir/PassTable.vuna"
let v_psDump = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__138; f_PassSpec_psLayer = dtb__139; f_PassSpec_psKind = dtb__140; f_PassSpec_psScope = dtb__141; f_PassSpec_psCache = dtb__142; f_PassSpec_psCheckBefore = dtb__143; f_PassSpec_psCheckAfter = dtb__144; f_PassSpec_psDump = dtb__145 } -> dtb__145
  | _ -> failwith "DT: impossible branch"
))
