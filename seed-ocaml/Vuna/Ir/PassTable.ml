open Vuna_runtime
type t_PassSpec = { f_PassSpec_psName : string; f_PassSpec_psLayer : string; f_PassSpec_psKind : string; f_PassSpec_psCheckBefore : bool; f_PassSpec_psCheckAfter : bool; f_PassSpec_psDump : bool }

# 28 "Vuna/Ir/PassTable.vuna"
let v_passEventName = (fun (name : string) -> ("vuna.pass." ^ name))

# 33 "Vuna/Ir/PassTable.vuna"
let v_passSpan = (fun (spec : t_PassSpec) f -> ((Base_dCompilerObs.v_obsPure (v_passEventName (spec).f_PassSpec_psName)) f))

# 39 "Vuna/Ir/PassTable.vuna"
let v_irCps = { f_PassSpec_psName = "ir.cps"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = true; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 42 "Vuna/Ir/PassTable.vuna"
let v_irMachineHandlers = { f_PassSpec_psName = "ir.machine.handlers"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 45 "Vuna/Ir/PassTable.vuna"
let v_irMachineMark = { f_PassSpec_psName = "ir.machine.mark"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "mark"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 48 "Vuna/Ir/PassTable.vuna"
let v_irMachineApply = { f_PassSpec_psName = "ir.machine.apply"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 51 "Vuna/Ir/PassTable.vuna"
let v_irMachineSteps = { f_PassSpec_psName = "ir.machine.steps"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "mark"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 54 "Vuna/Ir/PassTable.vuna"
let v_irTailAnnotate = { f_PassSpec_psName = "ir.tail.annotate"; f_PassSpec_psLayer = "ir"; f_PassSpec_psKind = "mark"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 57 "Vuna/Ir/PassTable.vuna"
let v_irPasses = (Core.C_List__x58__x58_ (v_irCps, (Core.C_List__x58__x58_ (v_irMachineHandlers, (Core.C_List__x58__x58_ (v_irMachineMark, (Core.C_List__x58__x58_ (v_irMachineApply, (Core.C_List__x58__x58_ (v_irMachineSteps, (Core.C_List__x58__x58_ (v_irTailAnnotate, Core.C_List_Nil))))))))))))

# 63 "Vuna/Ir/PassTable.vuna"
let v_nativeCps = { f_PassSpec_psName = "native.cps"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = true; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 68 "Vuna/Ir/PassTable.vuna"
let v_nativeIrSimplify = { f_PassSpec_psName = "native.ir-simplify"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 73 "Vuna/Ir/PassTable.vuna"
let v_nativeIrSimplifyAgain = { f_PassSpec_psName = "native.ir-simplify.again"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 76 "Vuna/Ir/PassTable.vuna"
let v_nativeSpecialize = { f_PassSpec_psName = "native.specialize"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 79 "Vuna/Ir/PassTable.vuna"
let v_nativeLsr = { f_PassSpec_psName = "native.lsr"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 82 "Vuna/Ir/PassTable.vuna"
let v_nativeInline = { f_PassSpec_psName = "native.inline"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 85 "Vuna/Ir/PassTable.vuna"
let v_nativeInlineAgain = { f_PassSpec_psName = "native.inline.again"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 88 "Vuna/Ir/PassTable.vuna"
let v_nativeLetFloat = { f_PassSpec_psName = "native.let-float"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 91 "Vuna/Ir/PassTable.vuna"
let v_nativeCse = { f_PassSpec_psName = "native.cse"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 94 "Vuna/Ir/PassTable.vuna"
let v_nativeInlineTail = { f_PassSpec_psName = "native.inline.tail"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "inline"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 97 "Vuna/Ir/PassTable.vuna"
let v_nativeSimplify = { f_PassSpec_psName = "native.simplify"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 100 "Vuna/Ir/PassTable.vuna"
let v_nativeMergeTailIf = { f_PassSpec_psName = "native.merge-tail-if"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 103 "Vuna/Ir/PassTable.vuna"
let v_nativeAlias = { f_PassSpec_psName = "native.alias"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 106 "Vuna/Ir/PassTable.vuna"
let v_nativeFoldNatSums = { f_PassSpec_psName = "native.fold-nat-sums"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 109 "Vuna/Ir/PassTable.vuna"
let v_nativeFoldAffine = { f_PassSpec_psName = "native.fold-affine"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 112 "Vuna/Ir/PassTable.vuna"
let v_nativePrune = { f_PassSpec_psName = "native.prune"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "prune"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 115 "Vuna/Ir/PassTable.vuna"
let v_nativeAliasAgain = { f_PassSpec_psName = "native.alias.again"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 118 "Vuna/Ir/PassTable.vuna"
let v_nativeFloatLets = { f_PassSpec_psName = "native.float-lets"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 122 "Vuna/Ir/PassTable.vuna"
let v_nativeReach = { f_PassSpec_psName = "native.reach"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "prune"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 126 "Vuna/Ir/PassTable.vuna"
let v_nativeParams = { f_PassSpec_psName = "native.params"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "fold"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 131 "Vuna/Ir/PassTable.vuna"
let v_nativeValidate = { f_PassSpec_psName = "native.validate"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "mark"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 135 "Vuna/Ir/PassTable.vuna"
let v_nativeEmit = { f_PassSpec_psName = "native.emit"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 139 "Vuna/Ir/PassTable.vuna"
let v_nativeInit = { f_PassSpec_psName = "native.init"; f_PassSpec_psLayer = "native"; f_PassSpec_psKind = "prune"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = false; f_PassSpec_psDump = true }

# 142 "Vuna/Ir/PassTable.vuna"
let v_nativePasses = (Core.C_List__x58__x58_ (v_nativeCps, (Core.C_List__x58__x58_ (v_nativeIrSimplify, (Core.C_List__x58__x58_ (v_nativeSpecialize, (Core.C_List__x58__x58_ (v_nativeLsr, (Core.C_List__x58__x58_ (v_nativeInline, (Core.C_List__x58__x58_ (v_nativeInlineAgain, (Core.C_List__x58__x58_ (v_nativeLetFloat, (Core.C_List__x58__x58_ (v_nativeCse, (Core.C_List__x58__x58_ (v_nativeInlineTail, (Core.C_List__x58__x58_ (v_nativeSimplify, (Core.C_List__x58__x58_ (v_nativeIrSimplifyAgain, (Core.C_List__x58__x58_ (v_nativeMergeTailIf, (Core.C_List__x58__x58_ (v_nativeAlias, (Core.C_List__x58__x58_ (v_nativeFoldNatSums, (Core.C_List__x58__x58_ (v_nativeFoldAffine, (Core.C_List__x58__x58_ (v_nativePrune, (Core.C_List__x58__x58_ (v_nativeAliasAgain, (Core.C_List__x58__x58_ (v_nativeFloatLets, (Core.C_List__x58__x58_ (v_nativeReach, (Core.C_List__x58__x58_ (v_nativeParams, (Core.C_List__x58__x58_ (v_nativeValidate, (Core.C_List__x58__x58_ (v_nativeEmit, (Core.C_List__x58__x58_ (v_nativeInit, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))

# 173 "Vuna/Ir/PassTable.vuna"
let v_wasmCps = { f_PassSpec_psName = "wasm.cps"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 176 "Vuna/Ir/PassTable.vuna"
let v_wasmHostRewrite = { f_PassSpec_psName = "wasm.host-rewrite"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = true; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 179 "Vuna/Ir/PassTable.vuna"
let v_wasmPrune = { f_PassSpec_psName = "wasm.prune"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "prune"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 182 "Vuna/Ir/PassTable.vuna"
let v_wasmAnf = { f_PassSpec_psName = "wasm.anf"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "lower"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 185 "Vuna/Ir/PassTable.vuna"
let v_wasmTailAnnotate = { f_PassSpec_psName = "wasm.tail.annotate"; f_PassSpec_psLayer = "wasm"; f_PassSpec_psKind = "mark"; f_PassSpec_psCheckBefore = false; f_PassSpec_psCheckAfter = true; f_PassSpec_psDump = true }

# 188 "Vuna/Ir/PassTable.vuna"
let v_wasmPasses = (Core.C_List__x58__x58_ (v_wasmHostRewrite, (Core.C_List__x58__x58_ (v_wasmPrune, (Core.C_List__x58__x58_ (v_wasmCps, (Core.C_List__x58__x58_ (v_wasmAnf, (Core.C_List__x58__x58_ (v_wasmTailAnnotate, Core.C_List_Nil))))))))))

# 195 "Vuna/Ir/PassTable.vuna"
let v_psNameOf = (fun (spec : t_PassSpec) -> (spec).f_PassSpec_psName)

# 192 "Vuna/Ir/PassTable.vuna"
let v_allPassNames = ((B_dData_dList.v_map v_psNameOf) ((B_dData_dList.v_append v_irPasses) ((B_dData_dList.v_append v_nativePasses) v_wasmPasses)))

# 199 "Vuna/Ir/PassTable.vuna"
let rec v_findPass = (fun (mc0 : string) (mc1 : t_PassSpec Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).f_PassSpec_psName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findPass mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Ir/PassTable.vuna"
let v_checkPassAfter = (fun (spec : t_PassSpec) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (spec).f_PassSpec_psCheckAfter then (match (Vuna_dIr_dValidate.v_validateScopedDefs ds) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__2) -> (B_dData_dResult.C_Result_Err ((String.concat "" ["pass "; (spec).f_PassSpec_psName; ": "; (Base_dDiagnostic.v_diagText dtb__2)])))
  | Base_dDiagnostic.C_Check_OkC (dtb__3) -> (B_dData_dResult.C_Result_Ok (dtb__3))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dResult.C_Result_Ok (0))))

# 217 "Vuna/Ir/PassTable.vuna"
let v_checkPassBefore = (fun (spec : t_PassSpec) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (spec).f_PassSpec_psCheckBefore then (match (Vuna_dIr_dValidate.v_validateScopedDefs ds) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__4) -> (B_dData_dResult.C_Result_Err ((String.concat "" ["pass "; (spec).f_PassSpec_psName; " (before): "; (Base_dDiagnostic.v_diagText dtb__4)])))
  | Base_dDiagnostic.C_Check_OkC (dtb__5) -> (B_dData_dResult.C_Result_Ok (dtb__5))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dResult.C_Result_Ok (0))))

# 229 "Vuna/Ir/PassTable.vuna"
let v_checkHeadBefore = (fun (mc0 : (t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> ((v_checkPassBefore dtb__8) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dResult.C_Result_Ok (0))
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Ir/PassTable.vuna"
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

# 252 "Vuna/Ir/PassTable.vuna"
let v_takeLast = (fun (n : int) xs -> ((B_dData_dList.v_take n) (B_dData_dList.v_reverse xs)))

# 243 "Vuna/Ir/PassTable.vuna"
let v_selectStages = (fun (full : bool) (stages : (t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if full then stages else (match stages with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (Core.C_List__x58__x58_ (dtb__16, ((v_takeLast 1) dtb__17)))
  | _ -> failwith "DT: impossible branch"
)))

# 19 "Vuna/Ir/PassTable.vuna"
let v_psName = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__18; f_PassSpec_psLayer = dtb__19; f_PassSpec_psKind = dtb__20; f_PassSpec_psCheckBefore = dtb__21; f_PassSpec_psCheckAfter = dtb__22; f_PassSpec_psDump = dtb__23 } -> dtb__18
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Ir/PassTable.vuna"
let v_psLayer = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__24; f_PassSpec_psLayer = dtb__25; f_PassSpec_psKind = dtb__26; f_PassSpec_psCheckBefore = dtb__27; f_PassSpec_psCheckAfter = dtb__28; f_PassSpec_psDump = dtb__29 } -> dtb__25
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Ir/PassTable.vuna"
let v_psKind = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__30; f_PassSpec_psLayer = dtb__31; f_PassSpec_psKind = dtb__32; f_PassSpec_psCheckBefore = dtb__33; f_PassSpec_psCheckAfter = dtb__34; f_PassSpec_psDump = dtb__35 } -> dtb__32
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Ir/PassTable.vuna"
let v_psCheckBefore = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__36; f_PassSpec_psLayer = dtb__37; f_PassSpec_psKind = dtb__38; f_PassSpec_psCheckBefore = dtb__39; f_PassSpec_psCheckAfter = dtb__40; f_PassSpec_psDump = dtb__41 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vuna/Ir/PassTable.vuna"
let v_psCheckAfter = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__42; f_PassSpec_psLayer = dtb__43; f_PassSpec_psKind = dtb__44; f_PassSpec_psCheckBefore = dtb__45; f_PassSpec_psCheckAfter = dtb__46; f_PassSpec_psDump = dtb__47 } -> dtb__46
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Ir/PassTable.vuna"
let v_psDump = (fun (p : t_PassSpec) -> (match p with
  | { f_PassSpec_psName = dtb__48; f_PassSpec_psLayer = dtb__49; f_PassSpec_psKind = dtb__50; f_PassSpec_psCheckBefore = dtb__51; f_PassSpec_psCheckAfter = dtb__52; f_PassSpec_psDump = dtb__53 } -> dtb__53
  | _ -> failwith "DT: impossible branch"
))
