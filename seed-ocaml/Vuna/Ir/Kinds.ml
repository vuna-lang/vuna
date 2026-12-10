open Vuna_runtime
type t_IrKind = C_IrKind_KInt | C_IrKind_KFloat | C_IrKind_KBool | C_IrKind_KStr | C_IrKind_KRef | C_IrKind_KOpaque | C_IrKind_KMissing | C_IrKind_KVar | C_IrKind_KSymbol
and t_IrRtKind = C_IrRtKind_RtKInt | C_IrRtKind_RtKUnit | C_IrRtKind_RtKBool | C_IrRtKind_RtKFloat | C_IrRtKind_RtKRef | C_IrRtKind_RtKDependent | C_IrRtKind_RtKUnknown

# 164 "Vuna/Ir/Kinds.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Ir_x36_46_x36_Kinds_x36_46_x36_IrRtKind = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Core.C_List__x58__x58_ (C_IrRtKind_RtKInt, (Core.C_List__x58__x58_ (C_IrRtKind_RtKUnit, (Core.C_List__x58__x58_ (C_IrRtKind_RtKBool, (Core.C_List__x58__x58_ (C_IrRtKind_RtKFloat, (Core.C_List__x58__x58_ (C_IrRtKind_RtKRef, (Core.C_List__x58__x58_ (C_IrRtKind_RtKDependent, (Core.C_List__x58__x58_ (C_IrRtKind_RtKUnknown, Core.C_List_Nil))))))))))))))))

# 57 "Vuna/Ir/Kinds.vuna"
let v_irKindText = (fun (mc0 : t_IrKind) -> (match mc0 with
  | C_IrKind_KSymbol -> "unknown:symbol"
  | C_IrKind_KVar -> "unknown:var"
  | C_IrKind_KMissing -> "unknown:missing"
  | C_IrKind_KOpaque -> "unknown:opaque"
  | C_IrKind_KRef -> "ref"
  | C_IrKind_KStr -> "str"
  | C_IrKind_KBool -> "bool"
  | C_IrKind_KFloat -> "float"
  | C_IrKind_KInt -> "int"
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Ir/Kinds.vuna"
let v_irKindIsScalar = (fun (mc0 : t_IrKind) -> (match mc0 with
  | C_IrKind_KBool -> true
  | C_IrKind_KInt -> true
  | _ -> false
))

# 77 "Vuna/Ir/Kinds.vuna"
let v_irKindIsNumeric = (fun (mc0 : t_IrKind) -> (match mc0 with
  | C_IrKind_KBool -> true
  | C_IrKind_KFloat -> true
  | C_IrKind_KInt -> true
  | _ -> false
))

# 84 "Vuna/Ir/Kinds.vuna"
let v_irKindIsKnown = (fun (mc0 : t_IrKind) -> (match mc0 with
  | C_IrKind_KRef -> true
  | C_IrKind_KStr -> true
  | C_IrKind_KBool -> true
  | C_IrKind_KFloat -> true
  | C_IrKind_KInt -> true
  | _ -> false
))

# 93 "Vuna/Ir/Kinds.vuna"
let v_irKindIsHeap = (fun (mc0 : t_IrKind) -> (match mc0 with
  | C_IrKind_KRef -> true
  | C_IrKind_KStr -> true
  | _ -> false
))

# 98 "Vuna/Ir/Kinds.vuna"
let v_irKindIsMissing = (fun (mc0 : t_IrKind) -> (match mc0 with
  | C_IrKind_KMissing -> true
  | _ -> false
))

# 110 "Vuna/Ir/Kinds.vuna"
let rec v_irTyFunSplitGo = (fun (n : int) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (acc : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (if (n <= 0) then (match mty with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__0 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (let nd_uscrut3 = mty in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> (match dtb__1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__2, dtb__3) -> (((v_irTyFunSplitGo (n - 1)) (B_dData_dMaybe.C_Maybe_Just (dtb__3))) (Core.C_List__x58__x58_ (dtb__2, acc)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 107 "Vuna/Ir/Kinds.vuna"
let v_irTyFunSplit = (fun (n : int) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (((v_irTyFunSplitGo n) mty) Core.C_List_Nil))

# 135 "Vuna/Ir/Kinds.vuna"
let rec v_irKindOfTyGo = (fun (fuel : int) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (ty : Vuna_dIr_dModel.t_IrTy) -> (if (fuel <= 0) then C_IrKind_KMissing else (match ty with
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> C_IrKind_KInt
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> C_IrKind_KBool
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> C_IrKind_KStr
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> C_IrKind_KFloat
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__4) -> C_IrKind_KRef
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__5) -> C_IrKind_KRef
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__6, dtb__7) -> C_IrKind_KRef
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__8) -> C_IrKind_KVar
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> C_IrKind_KOpaque
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> C_IrKind_KRef
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__9, dtb__10) -> (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf dtb__9) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (match dtb__11 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__12, dtb__13, dtb__14) -> (((v_irKindOfTyGo (fuel - 1)) decls) ((Vuna_dIr_dModel.v_irTySubstVars dtb__10) dtb__14))
  | _ -> C_IrKind_KRef
)
  | _ -> C_IrKind_KRef
))
  | _ -> failwith "DT: impossible branch"
)))

# 126 "Vuna/Ir/Kinds.vuna"
let v_irKindOfTyFuel = (fun (fuel : int) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then C_IrKind_KMissing else (match mty with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_IrKind_KMissing
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (((v_irKindOfTyGo (fuel - 1)) decls) dtb__15)
  | _ -> failwith "DT: impossible branch"
)))

# 123 "Vuna/Ir/Kinds.vuna"
let v_irKindOfTy = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (((v_irKindOfTyFuel 64) decls) mty))

# 182 "Vuna/Ir/Kinds.vuna"
let v_irRtKindText = (fun (mc0 : t_IrRtKind) -> (match mc0 with
  | C_IrRtKind_RtKUnknown -> "unknown:symbol"
  | C_IrRtKind_RtKDependent -> "unknown:var"
  | C_IrRtKind_RtKRef -> "ref"
  | C_IrRtKind_RtKFloat -> "float"
  | C_IrRtKind_RtKBool -> "bool"
  | C_IrRtKind_RtKUnit -> "unit"
  | C_IrRtKind_RtKInt -> "int"
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Ir/Kinds.vuna"
let v_irRtKindToTy = (fun (mc0 : t_IrRtKind) -> (match mc0 with
  | C_IrRtKind_RtKUnknown -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | C_IrRtKind_RtKDependent -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | C_IrRtKind_RtKRef -> Vuna_dIr_dModel.C_IrTy_IrTyBoxed
  | C_IrRtKind_RtKFloat -> Vuna_dIr_dModel.C_IrTy_IrTyFloat
  | C_IrRtKind_RtKBool -> Vuna_dIr_dModel.C_IrTy_IrTyBool
  | C_IrRtKind_RtKUnit -> Vuna_dIr_dModel.C_IrTy_IrTyInt
  | C_IrRtKind_RtKInt -> Vuna_dIr_dModel.C_IrTy_IrTyInt
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Ir/Kinds.vuna"
let v_irRtKindToValue = (fun (mc0 : t_IrRtKind) -> (match mc0 with
  | C_IrRtKind_RtKUnknown -> C_IrKind_KSymbol
  | C_IrRtKind_RtKDependent -> C_IrKind_KVar
  | C_IrRtKind_RtKRef -> C_IrKind_KRef
  | C_IrRtKind_RtKFloat -> C_IrKind_KFloat
  | C_IrRtKind_RtKBool -> C_IrKind_KBool
  | C_IrRtKind_RtKUnit -> C_IrKind_KInt
  | C_IrRtKind_RtKInt -> C_IrKind_KInt
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Ir/Kinds.vuna"
let v_irRtKindOfContract = (fun (mc0 : Base_dRuntimeSym.t_IrRtContractSym) -> (match mc0 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowBool -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowFloat -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowStr -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowNat -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowInt -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrAt -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildResize -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildClose -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildRead -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildWrite -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawnPty -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawnPiped -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawn -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostGetArgs -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgsProcessHost -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRunIn -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRunIn -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadDir -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgs -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayToList -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrToArray -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromArray -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromList -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayFromList -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstTemplate -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrConcatMany -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrPack -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrUnpack -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanLab -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStop -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStart -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanEnd -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanBegin -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsMark -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsCounter -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpan -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsLevel -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtLogEmit -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtLogOn -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRealPath -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExecPath -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetcwd -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetenv -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffWait -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostReadBytes -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostReadLine -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostExitOp -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExitProcessHost -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostRealPath -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostExecPath -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostGetcwd -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostGetenv -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostSleep -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUsHost -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExit -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostIsTty -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDirExclusive -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTrySymlink -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRename -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveTree -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveFile -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDir -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryIsDirectory -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFileAtomic -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFile -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFileRange -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFile -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffHostStatus -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostFileSize -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostFileMtime -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostFileExists -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadBytes -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadLine -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffEprint -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostPrint -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffPrint -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionRelease -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionFinish -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionNew -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionClear -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppendChar -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppend -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufToString -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufClear -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufLen -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppendChar -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppend -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufNew -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynToArray -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynClear -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynLen -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynPush -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynSet -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynGet -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynNew -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrLen -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrSet -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrGet -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrNew -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefWrite -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefRead -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefNew -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSleep -> C_IrRtKind_RtKUnit
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUs -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeFloat -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtFloat -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeFloat -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtFloat -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtNeqFloat -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqFloat -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtDivFloat -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtMulFloat -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtSubFloat -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtAddFloat -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtFloatSqrt -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtFloatAbs -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtIntFromFloat -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtFloatFromInt -> C_IrRtKind_RtKFloat
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrFromFloat -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeBool -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtBool -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeBool -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtBool -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeStr -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtStr -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeStr -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtStr -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeInt -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtInt -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeInt -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtInt -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtNeqStr -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqStr -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtNeqInt -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqInt -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtTodo -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtAssert -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtFail -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPop -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPush -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> C_IrRtKind_RtKUnknown
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecGet -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecFromArray -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecToArray -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayMake -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayRemoveAt -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayInsertAt -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArraySet -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayEmpty -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayLength -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatMul -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatSub -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> C_IrRtKind_RtKDependent
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrShow -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstring -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrAt -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectId -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrHash -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrLength -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrFromInt -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtOrElse -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtAndThen -> C_IrRtKind_RtKBool
  | Base_dRuntimeSym.C_IrRtContractSym_RtConcat -> C_IrRtKind_RtKRef
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitShr -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitShl -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitNot -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitXor -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitOr -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitAnd -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtMul -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> C_IrRtKind_RtKInt
  | Base_dRuntimeSym.C_IrRtContractSym_RtAdd -> C_IrRtKind_RtKInt
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Ir/Kinds.vuna"
let v_irRtKindOfMachine = (fun (mc0 : Vuna_dIr_dSym.t_IrRtMachineSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleInline -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleA -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResumeNt -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResume -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandle -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDPerform -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRunEff -> C_IrRtKind_RtKRef
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle -> C_IrRtKind_RtKUnknown
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform -> C_IrRtKind_RtKUnknown
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Ir/Kinds.vuna"
let v_irRtKindOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__16) -> (v_irRtKindOfMachine dtb__16)
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__17) -> (v_irRtKindOfContract dtb__17)
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Ir/Kinds.vuna"
let v_irRtKind = (fun (name : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (v_irRtKindOf dtb__18)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_IrRtKind_RtKUnknown
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Ir/Kinds.vuna"
let v_irBinderKind = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (fallback : t_IrKind B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((v_irKindOfTy decls) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | C_IrKind_KMissing -> (match fallback with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> dtb__19
  | B_dData_dMaybe.C_Maybe_Nothing -> C_IrKind_KMissing
  | _ -> failwith "DT: impossible branch"
)
  | dtb__20 -> dtb__20
))

# 463 "Vuna/Ir/Kinds.vuna"
let rec v_irKindEnvLookup = (fun (mc0 : int) (mc1 : (int, t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__21) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__21))) else ((v_irKindEnvLookup mc0) dtb__22))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Ir/Kinds.vuna"
let rec v_irDefTyNamed = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__23) = mc0) then (Vuna_dIr_dModel.v_irDefTy dtb__23) else ((v_irDefTyNamed mc0) dtb__24))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Ir/Kinds.vuna"
let v_irKindOfValue = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__25, dtb__26, dtb__27) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__28) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__29, dtb__30, dtb__31) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KRef))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KStr))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KInt))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__43, dtb__44, dtb__45, dtb__46) -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) dtb__44)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__47, dtb__48, dtb__49) -> (match dtb__47 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__50))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KMissing))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__51, dtb__52, dtb__53) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KRef))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__54) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KFloat))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__55) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KBool))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__56) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KStr))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__57) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KInt))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__58, dtb__59, dtb__60) -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) dtb__59)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__61, dtb__62) -> (B_dData_dMaybe.C_Maybe_Just ((v_irRtKindToValue (v_irRtKind (Vuna_dIr_dSym.v_irRtSymText dtb__61)))))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__63) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KRef))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__64, dtb__65, dtb__66, dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) dtb__67)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__68, dtb__69, dtb__70, dtb__71) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KRef))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__72, dtb__73, dtb__74, dtb__75) -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KRef))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__76) -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) ((v_irDefTyNamed dtb__76) mc1))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__77) -> (match ((v_irKindOfTy mc0) (dtb__77).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | C_IrKind_KMissing -> (match ((v_irKindEnvLookup (dtb__77).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> (B_dData_dMaybe.C_Maybe_Just (dtb__78))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (C_IrKind_KMissing))
  | _ -> failwith "DT: impossible branch"
)
  | dtb__79 -> (B_dData_dMaybe.C_Maybe_Just (dtb__79))
)
  | _ -> failwith "DT: impossible branch"
))

# 530 "Vuna/Ir/Kinds.vuna"
let rec v_ctorFieldsIn = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__80) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__80) else ((v_ctorFieldsIn mc0) dtb__81))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Ir/Kinds.vuna"
let v_ctorFieldTysOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl) (mc1 : string) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__82, dtb__83, dtb__84) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__85, dtb__86, dtb__87, dtb__88) -> dtb__88
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__89, dtb__90, dtb__91) -> ((v_ctorFieldsIn mc1) dtb__91)
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Ir/Kinds.vuna"
let v_irAltBinderKindFallback = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc3 : int) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) mc1)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (match dtb__92 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (match ((Vuna_dIr_dFamilyShape.v_irDeclOf dtb__93) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (match ((Vuna_dIr_dModel.v_irTyAt ((v_ctorFieldTysOf dtb__95) dtb__94)) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) (B_dData_dMaybe.C_Maybe_Just (((Vuna_dIr_dModel.v_irTySubstVars (Vuna_dIr_dModel.v_irTyDataArgsOf mc1)) dtb__96))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (((v_irKindOfTy mc0) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
