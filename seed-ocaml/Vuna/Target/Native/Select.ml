open Vuna_runtime
type t_ScalarOp = C_ScalarOp_ScalarWrap of (string) | C_ScalarOp_ScalarBitOp of (string) | C_ScalarOp_ScalarCmp of (string) | C_ScalarOp_ScalarBitNot | C_ScalarOp_ScalarNatAdd | C_ScalarOp_ScalarNatMul | C_ScalarOp_ScalarNatSub | C_ScalarOp_ScalarNatFromInt | C_ScalarOp_ScalarNatToInt | C_ScalarOp_ScalarConst of (int) | C_ScalarOp_ScalarArrayGet
and t_DivPlan = C_DivPlan_DivShift of (int) | C_DivPlan_DivMagic of (int) * (int) * (int) | C_DivPlan_DivIdiv of (int)

# 55 "Vuna/Target/Native/Select.vuna"
let v_scalarPlanOf = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__0) -> (match dtb__0 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleInline -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleA -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResumeNt -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResume -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandle -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDPerform -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMDone -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRun -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMRunEff -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMApply -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMSelf -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMHandle -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrMPerform -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsSelf -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsHandle -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrCpsPerform -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1) -> (match dtb__1 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowBool -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowNat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrShowInt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrAt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildResize -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildClose -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildRead -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffChildWrite -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawnPty -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawnPiped -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawn -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostGetArgs -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgsProcessHost -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRunIn -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRunIn -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadDir -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgs -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayToList -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrToArray -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromArray -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromList -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayFromList -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstTemplate -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrConcatMany -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrPack -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrUnpack -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanLab -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStop -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStart -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpan -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanEnd -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanBegin -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsMark -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsCounter -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtObsLevel -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtLogEmit -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarConst (0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_emit") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtLogOn -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarConst (0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_on") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRealPath -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExecPath -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetcwd -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetenv -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffWait -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostReadBytes -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostReadLine -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostExitOp -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExitProcessHost -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostRealPath -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostExecPath -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostGetcwd -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostGetenv -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostSleep -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUsHost -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExit -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostIsTty -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDirExclusive -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTrySymlink -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRename -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveTree -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveFile -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDir -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryIsDirectory -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFileAtomic -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFile -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFileRange -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFile -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffHostStatus -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostFileSize -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostFileMtime -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostFileExists -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadBytes -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadLine -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffEprint -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtHostPrint -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffPrint -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionRelease -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionFinish -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionClear -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppendChar -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppend -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufToString -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufClear -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufLen -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppendChar -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppend -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynToArray -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynClear -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynLen -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynPush -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynSet -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynGet -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrLen -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrSet -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrGet -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarArrayGet; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "array_get") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefWrite -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefRead -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefNew -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSleep -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUs -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtNeqFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtDivFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtMulFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtSubFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtAddFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtFloatSqrt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtFloatAbs -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtIntFromFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtFloatFromInt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrFromFloat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeBool -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setge")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "ge_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtBool -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setg")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gt_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeBool -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setle")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "le_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtBool -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setl")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "lt_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtGeInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setge")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "ge_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtGtInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setg")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gt_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setle")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "le_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtLtInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setl")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "lt_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtNeqStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqStr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtNeqInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("setne")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "neq_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarCmp ("sete")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "eq_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtTodo -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtAssert -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtFail -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPop -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPush -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecGet -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarArrayGet; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "array_get") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecFromArray -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecToArray -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayMake -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayRemoveAt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayInsertAt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArraySet -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarArrayGet; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "array_get") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayEmpty -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayLength -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarNatFromInt; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_from_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarNatToInt; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_to_int") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatMul -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarNatMul; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_mul") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatSub -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarNatSub; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_sub") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarNatAdd; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_add") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrShow -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstring -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrAt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectId -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrHash -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrLength -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtStrFromInt -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtOrElse -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtAndThen -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtConcat -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitShr -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitShl -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitNot -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = C_ScalarOp_ScalarBitNot; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_not") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitXor -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarBitOp ("xor")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_xor") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitOr -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarBitOp ("or")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_or") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtBitAnd -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarBitOp ("and")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_and") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dRuntimeSym.C_IrRtContractSym_RtMul -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarWrap ("imul")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "mul") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarWrap ("sub")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sub") }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtAdd -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (C_ScalarOp_ScalarWrap ("add")); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "add") }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Target/Native/Select.vuna"
let v_scalarInstrs = (fun (mc0 : t_ScalarOp) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | C_ScalarOp_ScalarArrayGet -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_array_oob"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (mc1, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_array_oob"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (mc1, mc1, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (mc1, mc2, 8)))), Core.C_List_Nil)))))))))))) }
  | C_ScalarOp_ScalarConst (dtb__2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__2)))), Core.C_List_Nil)) }
  | C_ScalarOp_ScalarNatToInt -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | C_ScalarOp_ScalarNatFromInt -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovl", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), Core.C_List_Nil)))))) }
  | C_ScalarOp_ScalarNatSub -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovl", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), Core.C_List_Nil)))))) }
  | C_ScalarOp_ScalarNatMul -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovno", mc2, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovle", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), Core.C_List_Nil)))))))))))) }
  | C_ScalarOp_ScalarNatAdd -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovg", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), Core.C_List_Nil)))))))) }
  | C_ScalarOp_ScalarBitNot -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 1))))), Core.C_List_Nil)) }
  | C_ScalarOp_ScalarCmp (dtb__3) -> { B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dTarget_dNative_dModel.C_Reg_Rax; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__3, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)))) }
  | C_ScalarOp_ScalarBitOp (dtb__4) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__4, mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), Core.C_List_Nil)) }
  | C_ScalarOp_ScalarWrap (dtb__5) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__5, mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil)))))) }
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Target/Native/Select.vuna"
let v_scalarInstrsNoWrap = (fun (mc0 : t_ScalarOp) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | C_ScalarOp_ScalarWrap (dtb__6) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__6, mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), Core.C_List_Nil)) }
  | _ -> (((v_scalarInstrs mc0) mc1) mc2)
))

# 337 "Vuna/Target/Native/Select.vuna"
let v_scalarInstrsNormalized = (fun (mc0 : t_ScalarOp) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | C_ScalarOp_ScalarBitNot -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil)))))) }
  | C_ScalarOp_ScalarBitOp (dtb__7) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__7, mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc2)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil)))))) }
  | _ -> (((v_scalarInstrs mc0) mc1) mc2)
))

# 415 "Vuna/Target/Native/Select.vuna"
let v_ceilDiv = (fun (a : int) (d : int) -> (let q = (
# 417 "Vuna/Target/Native/Select.vuna"
try (if d = 0 then failwith "division by zero" else a / d) with dt_at_exn -> dt_at_reraise "Vuna/Target/Native/Select.vuna:417:11" dt_at_exn) in (if ((a - (q * d)) = 0) then q else (q + 1))))

# 397 "Vuna/Target/Native/Select.vuna"
let rec v_pickMagicShift = (fun (fuel : int) (s : int) (p2 : int) (q64 : int) (rem : int) (d : int) (best : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then best else (if (if (q64 > (
# 400 "Vuna/Target/Native/Select.vuna"
try (if p2 = 0 then failwith "division by zero" else Vuna_dTarget_dNative_dAbi.v_nativeMaxInt / p2) with dt_at_exn -> dt_at_reraise "Vuna/Target/Native/Select.vuna:400:15" dt_at_exn)) then true else (rem > (
# 400 "Vuna/Target/Native/Select.vuna"
try (if p2 = 0 then failwith "division by zero" else Vuna_dTarget_dNative_dAbi.v_nativeMaxInt / p2) with dt_at_exn -> dt_at_reraise "Vuna/Target/Native/Select.vuna:400:15" dt_at_exn))) then best else (let num = (rem * p2) in (let m = ((q64 * p2) + ((v_ceilDiv num) d)) in (if (m > Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) then best else (let rA = (num - ((
# 410 "Vuna/Target/Native/Select.vuna"
try (if d = 0 then failwith "division by zero" else num / d) with dt_at_exn -> dt_at_reraise "Vuna/Target/Native/Select.vuna:410:25" dt_at_exn) * d)) in (let err = (if (rA = 0) then 0 else (d - rA)) in (if (err <= (4 * p2)) then (((((((v_pickMagicShift (fuel - 1)) (s + 1)) (2 * p2)) q64) rem) d) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = s }))) else (((((((v_pickMagicShift (fuel - 1)) (s + 1)) (2 * p2)) q64) rem) d) best))))))))))

# 379 "Vuna/Target/Native/Select.vuna"
let v_signedMagicOf = (fun (d : int) -> (if (d < 5) then B_dData_dMaybe.C_Maybe_Nothing else (let n62 = 4611686018427387903 in (let q0 = (
# 385 "Vuna/Target/Native/Select.vuna"
try (if d = 0 then failwith "division by zero" else n62 / d) with dt_at_exn -> dt_at_reraise "Vuna/Target/Native/Select.vuna:385:16" dt_at_exn) in (let r0 = (n62 - (q0 * d)) in (let fourR0 = (4 * r0) in (let q1 = (
# 388 "Vuna/Target/Native/Select.vuna"
try (if d = 0 then failwith "division by zero" else fourR0 / d) with dt_at_exn -> dt_at_reraise "Vuna/Target/Native/Select.vuna:388:19" dt_at_exn) in (let r1 = (fourR0 - (q1 * d)) in (let rem0 = (r1 + 4) in (let q64 = (if (rem0 >= d) then (((4 * q0) + q1) + 1) else ((4 * q0) + q1)) in (let rem64 = (if (rem0 >= d) then (rem0 - d) else rem0) in (((((((v_pickMagicShift 32) 0) 1) q64) rem64) d) B_dData_dMaybe.C_Maybe_Nothing))))))))))))

# 421 "Vuna/Target/Native/Select.vuna"
let rec v_pow2Shift = (fun (fuel : int) (d : int) (k : int) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (d = 1) then (B_dData_dMaybe.C_Maybe_Just (k)) else (if ((d - ((if 2 = 0 then failwith "division by zero" else d / 2) * 2)) = 0) then (((v_pow2Shift (fuel - 1)) (if 2 = 0 then failwith "division by zero" else d / 2)) (k + 1)) else B_dData_dMaybe.C_Maybe_Nothing))))

# 358 "Vuna/Target/Native/Select.vuna"
let v_divPlanOf = (fun (d : int) -> (if (if (d = 0) then true else (d = (0 - 1))) then B_dData_dMaybe.C_Maybe_Nothing else (if (d < 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (d > 2147483647) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_pow2Shift 64) d) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (B_dData_dMaybe.C_Maybe_Just ((C_DivPlan_DivShift (dtb__8))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_signedMagicOf d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (B_dData_dMaybe.C_Maybe_Just ((C_DivPlan_DivMagic (d, (B_dData_dTuple_dOps.v_firstOf dtb__9), (B_dData_dTuple_dOps.v_secondOf dtb__9)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((C_DivPlan_DivIdiv (d))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 430 "Vuna/Target/Native/Select.vuna"
let v_branchInverse = (fun (mc0 : string) -> (if (mc0 = "bi_eq_int") then (B_dData_dMaybe.C_Maybe_Just ("jne")) else (if (mc0 = "bi_neq_int") then (B_dData_dMaybe.C_Maybe_Just ("je")) else (if (mc0 = "bi_lt_int") then (B_dData_dMaybe.C_Maybe_Just ("jge")) else (if (mc0 = "bi_le_int") then (B_dData_dMaybe.C_Maybe_Just ("jg")) else (if (mc0 = "bi_gt_int") then (B_dData_dMaybe.C_Maybe_Just ("jle")) else (if (mc0 = "bi_ge_int") then (B_dData_dMaybe.C_Maybe_Just ("jl")) else (if (mc0 = "bi_eq_bool") then (B_dData_dMaybe.C_Maybe_Just ("jne")) else (if (mc0 = "bi_neq_bool") then (B_dData_dMaybe.C_Maybe_Just ("je")) else (if (mc0 = "bi_lt_bool") then (B_dData_dMaybe.C_Maybe_Just ("jge")) else (if (mc0 = "bi_le_bool") then (B_dData_dMaybe.C_Maybe_Just ("jg")) else (if (mc0 = "bi_gt_bool") then (B_dData_dMaybe.C_Maybe_Just ("jle")) else (if (mc0 = "bi_ge_bool") then (B_dData_dMaybe.C_Maybe_Just ("jl")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))

# 450 "Vuna/Target/Native/Select.vuna"
let v_floatOrderedCmpAt = (fun (a : int) (b : int) (cc : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmp (a, b)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc ("setnp", Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (cc, Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil)))))))))))))

# 461 "Vuna/Target/Native/Select.vuna"
let v_floatOrderedCmp = (fun (cc : string) -> (((v_floatOrderedCmpAt 0) 1) cc))

# 465 "Vuna/Target/Native/Select.vuna"
let v_floatNeqCmpAt = (fun (a : int) (b : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmp (a, b)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc ("setne", Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc ("setp", Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("or", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil)))))))))))))

# 476 "Vuna/Target/Native/Select.vuna"
let v_floatNeqCmp = ((v_floatNeqCmpAt 0) 1)

# 480 "Vuna/Target/Native/Select.vuna"
let v_floatCompareInstrsAt = (fun (mc0 : int) (mc1 : int) (mc2 : string) -> (if (mc2 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ((((v_floatOrderedCmpAt mc0) mc1) "sete"))) else (if (mc2 = "bi_neq_float") then (B_dData_dMaybe.C_Maybe_Just (((v_floatNeqCmpAt mc0) mc1))) else (if (mc2 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ((((v_floatOrderedCmpAt mc0) mc1) "setb"))) else (if (mc2 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ((((v_floatOrderedCmpAt mc0) mc1) "setbe"))) else (if (mc2 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ((((v_floatOrderedCmpAt mc0) mc1) "seta"))) else (if (mc2 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ((((v_floatOrderedCmpAt mc0) mc1) "setae"))) else B_dData_dMaybe.C_Maybe_Nothing)))))))

# 489 "Vuna/Target/Native/Select.vuna"
let v_floatCompareInstrs = (fun (sym : string) -> (((v_floatCompareInstrsAt 0) 1) sym))

# 532 "Vuna/Target/Native/Select.vuna"
let v_isScratchReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 577 "Vuna/Target/Native/Select.vuna"
let v_isCopyScratch = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 592 "Vuna/Target/Native/Select.vuna"
let v_scratchKilled = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__10) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__11) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__12) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__13) -> true
  | _ -> false
))

# 654 "Vuna/Target/Native/Select.vuna"
let v_substReadReg = (fun (d : Vuna_dTarget_dNative_dModel.t_Reg) (s : Vuna_dTarget_dNative_dModel.t_Reg) (x : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg d) x) then s else x))

# 646 "Vuna/Target/Native/Select.vuna"
let v_substOpRead = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc2 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__14, dtb__15, dtb__16) -> (Vuna_dTarget_dNative_dModel.C_Operand_OpMemS ((((v_substReadReg mc0) mc1) dtb__14), (((v_substReadReg mc0) mc1) dtb__15), dtb__16))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__17, dtb__18, dtb__19) -> (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX ((((v_substReadReg mc0) mc1) dtb__17), (((v_substReadReg mc0) mc1) dtb__18), dtb__19))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__20, dtb__21) -> (Vuna_dTarget_dNative_dModel.C_Operand_OpMem ((((v_substReadReg mc0) mc1) dtb__20), dtb__21))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__22) -> (Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((((v_substReadReg mc0) mc1) dtb__22)))
  | _ -> mc2
))

# 602 "Vuna/Target/Native/Select.vuna"
let v_replaceReadReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc2 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__23) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned ((((v_substReadReg mc0) mc1) dtb__23)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__24) -> (Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned ((((v_substReadReg mc0) mc1) dtb__24)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__25) -> (Vuna_dTarget_dNative_dModel.C_Instr_IDiv ((((v_substReadReg mc0) mc1) dtb__25)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__26, dtb__27) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((((v_substOpRead mc0) mc1) dtb__26), (((v_substReadReg mc0) mc1) dtb__27)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__28, dtb__29) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((((v_substOpRead mc0) mc1) dtb__28), dtb__29))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__30, dtb__31) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__30, (((v_substReadReg mc0) mc1) dtb__31)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__32) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 ((((v_substOpRead mc0) mc1) dtb__32)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__33) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 ((((v_substOpRead mc0) mc1) dtb__33)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__34) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 ((((v_substOpRead mc0) mc1) dtb__34)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__35, dtb__36) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockBts ((((v_substOpRead mc0) mc1) dtb__35), dtb__36))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__37, dtb__38) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 ((((v_substOpRead mc0) mc1) dtb__37), (((v_substReadReg mc0) mc1) dtb__38)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__39, dtb__40) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 ((((v_substOpRead mc0) mc1) dtb__39), (((v_substReadReg mc0) mc1) dtb__40)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__41, dtb__42) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 ((((v_substOpRead mc0) mc1) dtb__41), (((v_substReadReg mc0) mc1) dtb__42)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__43, dtb__44) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 ((((v_substOpRead mc0) mc1) dtb__43), (((v_substReadReg mc0) mc1) dtb__44)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__45, dtb__46) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 ((((v_substOpRead mc0) mc1) dtb__45), (((v_substReadReg mc0) mc1) dtb__46)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__47, dtb__48) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 ((((v_substOpRead mc0) mc1) dtb__47), dtb__48))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__49, dtb__50) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem ((((v_substOpRead mc0) mc1) dtb__49), (((v_substReadReg mc0) mc1) dtb__50)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__51, dtb__52) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__51, (((v_substOpRead mc0) mc1) dtb__52)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__53) -> (Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem ((((v_substOpRead mc0) mc1) dtb__53)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__54) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICallReg ((((v_substReadReg mc0) mc1) dtb__54)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__55) -> (Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg ((((v_substReadReg mc0) mc1) dtb__55)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__56, dtb__57, dtb__58) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__56, dtb__57, (((v_substOpRead mc0) mc1) dtb__58)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__59, dtb__60, dtb__61) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__59, dtb__60, (((v_substOpRead mc0) mc1) dtb__61)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__62, dtb__63) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg ((((v_substReadReg mc0) mc1) dtb__62), dtb__63))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__64, dtb__65) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__64, (((v_substReadReg mc0) mc1) dtb__65)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__66, dtb__67) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt ((((v_substReadReg mc0) mc1) dtb__66), dtb__67))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__68, dtb__69) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__68, (((v_substReadReg mc0) mc1) dtb__69)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__70, dtb__71) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((((v_substOpRead mc0) mc1) dtb__70), dtb__71))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__72, dtb__73) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__72, (((v_substOpRead mc0) mc1) dtb__73)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__74) -> (Vuna_dTarget_dNative_dModel.C_Instr_IPush ((((v_substReadReg mc0) mc1) dtb__74)))
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__75) -> (Vuna_dTarget_dNative_dModel.C_Instr_INeg ((((v_substReadReg mc0) mc1) dtb__75)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__76) -> (Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 ((((v_substReadReg mc0) mc1) dtb__76)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__77, dtb__78, dtb__79, dtb__80) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__77, (((v_substReadReg mc0) mc1) dtb__78), dtb__79, dtb__80))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__81, dtb__82, dtb__83) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__81, (((v_substReadReg mc0) mc1) dtb__82), dtb__83))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__84, dtb__85, dtb__86) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__84, dtb__85, (((v_substOpRead mc0) mc1) dtb__86)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__87, dtb__88) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__87, (((v_substOpRead mc0) mc1) dtb__88)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__89, dtb__90) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((((v_substOpRead mc0) mc1) dtb__89), (((v_substOpRead mc0) mc1) dtb__90)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__91, dtb__92, dtb__93) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__91, dtb__92, (((v_substOpRead mc0) mc1) dtb__93)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__94, dtb__95) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__94, (((v_substOpRead mc0) mc1) dtb__95)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__96, dtb__97) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((((v_substOpRead mc0) mc1) dtb__96), (((v_substOpRead mc0) mc1) dtb__97)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__98, dtb__99) -> (Vuna_dTarget_dNative_dModel.C_Instr_ITest ((((v_substReadReg mc0) mc1) dtb__98), (((v_substReadReg mc0) mc1) dtb__99)))
  | _ -> mc2
))

# 685 "Vuna/Target/Native/Select.vuna"
let v_isLogicOp = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__100, dtb__101) -> (if (if (dtb__100 = "and") then true else (dtb__100 = "or")) then true else (dtb__100 = "xor"))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__102, dtb__103, dtb__104) -> (if (if (dtb__102 = "and") then true else (dtb__102 = "or")) then true else (dtb__102 = "xor"))
  | _ -> false
))

# 690 "Vuna/Target/Native/Select.vuna"
let v_zfSfJcc = (fun (cc : string) -> (if (if (if (if (if (cc = "je") then true else (cc = "jne")) then true else (cc = "jz")) then true else (cc = "jnz")) then true else (cc = "js")) then true else (cc = "jns")))

# 693 "Vuna/Target/Native/Select.vuna"
let v_signedJcc = (fun (cc : string) -> (if (if (if (if (if (if (if (if (if (cc = "je") then true else (cc = "jne")) then true else (cc = "jz")) then true else (cc = "jnz")) then true else (cc = "jg")) then true else (cc = "jge")) then true else (cc = "jl")) then true else (cc = "jle")) then true else (cc = "js")) then true else (cc = "jns")))

# 709 "Vuna/Target/Native/Select.vuna"
let v_flagOp = (fun (op : string) -> (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")))

# 704 "Vuna/Target/Native/Select.vuna"
let v_setsFlagsFor = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__105, dtb__106) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_flagOp dtb__105) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__107, dtb__108, dtb__109) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__108) then (v_flagOp dtb__107) else false)
  | _ -> false
))

# 682 "Vuna/Target/Native/Select.vuna"
let v_flagReuseSafe = (fun (cc : string) (i : Vuna_dTarget_dNative_dModel.t_Instr) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((v_setsFlagsFor r) i) then (if (if (v_isLogicOp i) then (v_signedJcc cc) else false) then true else (v_zfSfJcc cc)) else false))

# 662 "Vuna/Target/Native/Select.vuna"
let rec v_dropRedundantTests = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (let nd_uscrut5 = dtb__111 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__112, dtb__113) -> (match dtb__112 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__114, dtb__115) -> (match dtb__113 with
  | Core.C_List__x58__x58_ (dtb__116, dtb__117) -> (match dtb__116 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__118, dtb__119) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__114) dtb__115) then (((v_flagReuseSafe dtb__118) dtb__110) dtb__114) else false) then (Core.C_List__x58__x58_ (dtb__110, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__118, dtb__119)), ((v_dropRedundantTests mc0) dtb__117))))) else (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111))))
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__120) -> (let nd_uscrut10 = dtb__113 in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__121, dtb__122) -> (match dtb__121 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__123, dtb__124) -> (match dtb__122 with
  | Core.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__127, dtb__128) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__123) dtb__124) then (Core.v_not ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__120) mc0)) else false) then (((v_flagReuseSafe dtb__127) dtb__110) dtb__123) else false) then (Core.C_List__x58__x58_ (dtb__110, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__120)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__127, dtb__128)), ((v_dropRedundantTests mc0) dtb__126))))))) else (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111))))
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__110, ((v_dropRedundantTests mc0) dtb__111)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Target/Native/Select.vuna"
let rec v_hasJumpTable = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__129, dtb__130) -> (match dtb__129 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__131) -> true
  | _ -> (v_hasJumpTable dtb__130)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 829 "Vuna/Target/Native/Select.vuna"
let v_isSelfXor = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__132, dtb__133, dtb__134) -> (if (dtb__132 = "xor") then (match dtb__133 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__134 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__135) -> (match dtb__135 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> false
)
  | _ -> false
)
  | _ -> false
) else false)
  | _ -> false
))

# 833 "Vuna/Target/Native/Select.vuna"
let v_isCalleeSaved = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rbx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R12)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R13)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R14)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R15)))

# 838 "Vuna/Target/Native/Select.vuna"
let v_switchIndexOk = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rsp)) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)) else false))

# 717 "Vuna/Target/Native/Select.vuna"
let[@tail_mod_cons] rec v_switchCopy = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__136, dtb__137) -> (match dtb__136 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__138, dtb__139) -> (match dtb__138 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__140) -> (match dtb__140 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__139 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__141) -> (match dtb__137 with
  | Core.C_List__x58__x58_ (dtb__142, dtb__143) -> (match dtb__142 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__144, dtb__145) -> (match dtb__144 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__146) -> (match dtb__146 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__145 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__147) -> (match dtb__143 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> (match dtb__149 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__151 with
  | Core.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__152 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__154) -> (match dtb__154 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__155, dtb__156, dtb__157) -> (match dtb__156 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (dtb__157 = 8) then (if (v_switchIndexOk dtb__141) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__141)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__147)))), (Core.C_List__x58__x58_ (dtb__148, (Core.C_List__x58__x58_ (dtb__150, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__155, dtb__141, 8)))), (v_switchCopy dtb__153))))))))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__141)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__147)))), (Core.C_List__x58__x58_ (dtb__148, (Core.C_List__x58__x58_ (dtb__150, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__155, Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (v_switchCopy dtb__153)))))))))))) else (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137))))
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__136, (v_switchCopy dtb__137)))
)
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vuna/Target/Native/Select.vuna"
let[@tail_mod_cons] rec v_dropUnreachableGo = (fun (mc0 : bool) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (match dtb__158 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__160) -> (if (if mc0 then (Core.v_not ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__160) mc1)) else false) then (((v_dropUnreachableGo true) mc1) dtb__159) else (Core.C_List__x58__x58_ (dtb__158, (((v_dropUnreachableGo false) mc1) dtb__159))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__161) -> (Core.C_List__x58__x58_ (dtb__158, (((v_dropUnreachableGo mc0) mc1) dtb__159)))
  | _ -> (if mc0 then (((v_dropUnreachableGo true) mc1) dtb__159) else (match dtb__158 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__162) -> (Core.C_List__x58__x58_ (dtb__158, (((v_dropUnreachableGo true) mc1) dtb__159)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__163) -> (Core.C_List__x58__x58_ (dtb__158, (((v_dropUnreachableGo true) mc1) dtb__159)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (Core.C_List__x58__x58_ (dtb__158, (((v_dropUnreachableGo true) mc1) dtb__159)))
  | _ -> (Core.C_List__x58__x58_ (dtb__158, (((v_dropUnreachableGo false) mc1) dtb__159)))
))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 875 "Vuna/Target/Native/Select.vuna"
let v_addJumpTarget = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__164) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__164) true) mc1)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__165, dtb__166) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__166) true) mc1)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__167, dtb__168) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__168) true) mc1)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__169) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__169) true) mc1)
  | _ -> mc1
))

# 872 "Vuna/Target/Native/Select.vuna"
let v_jumpTargets = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (string, bool) B_dContainer_dHashMap.t_HashMap) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_addJumpTarget i) acc))) (B_dContainer_dHashMap.v_ofNames Core.C_List_Nil)) instrs))

# 843 "Vuna/Target/Native/Select.vuna"
let v_dropUnreachable = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_dropUnreachableGo false) (v_jumpTargets instrs)) instrs))

# 882 "Vuna/Target/Native/Select.vuna"
let v_immFits32 = (fun (n : int) -> (if (n >= (0 - 2147483648)) then (n <= 2147483647) else false))

# 886 "Vuna/Target/Native/Select.vuna"
let v_leaScaleOf = (fun (mc0 : int) -> (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (1)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (2)) else (if (mc0 = 5) then (B_dData_dMaybe.C_Maybe_Just (4)) else (if (mc0 = 9) then (B_dData_dMaybe.C_Maybe_Just (8)) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 902 "Vuna/Target/Native/Select.vuna"
let v_isBlockBoundary = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__170, dtb__171) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__172) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__173) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__174) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__175) -> true
  | _ -> false
))

# 911 "Vuna/Target/Native/Select.vuna"
let v_operandReadsReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__176) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__177) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__178, dtb__179, dtb__180) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__178) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__179))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__181, dtb__182, dtb__183) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__181) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__182))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__184, dtb__185) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__184)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__186) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__186)
  | _ -> failwith "DT: impossible branch"
))

# 921 "Vuna/Target/Native/Select.vuna"
let v_instrReadsReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__187, dtb__188) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__188)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__189, dtb__190) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__190)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__191, dtb__192) -> ((v_operandReadsReg mc0) dtb__191)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__193) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__193)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__194, dtb__195, dtb__196) -> ((v_operandReadsReg mc0) dtb__196)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__197, dtb__198, dtb__199) -> ((v_operandReadsReg mc0) dtb__199)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__200, dtb__201) -> ((v_operandReadsReg mc0) dtb__201)
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__202) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__202)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__203) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__203)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__204) -> ((v_operandReadsReg mc0) dtb__204)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__205) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__205)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdi))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdi))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__206) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__206) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__207) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__207) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__208) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__208) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__209) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__209)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__210, dtb__211) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__210) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__211))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__212, dtb__213, dtb__214) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__213) then true else ((v_operandReadsReg mc0) dtb__214))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__215, dtb__216) -> (if ((v_operandReadsReg mc0) dtb__215) then true else ((v_operandReadsReg mc0) dtb__216))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__217, dtb__218, dtb__219) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__218) then true else ((v_operandReadsReg mc0) dtb__219))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__220, dtb__221) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then true else ((v_operandReadsReg mc0) dtb__221))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__222, dtb__223, dtb__224, dtb__225) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__223)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__226, dtb__227, dtb__228) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__227)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__229, dtb__230) -> ((v_operandReadsReg mc0) dtb__230)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__231, dtb__232) -> (if ((v_operandReadsReg mc0) dtb__231) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__232))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__233, dtb__234) -> ((v_operandReadsReg mc0) dtb__233)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__235, dtb__236) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__236)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__237) -> ((v_operandReadsReg mc0) dtb__237)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__238) -> ((v_operandReadsReg mc0) dtb__238)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__239) -> ((v_operandReadsReg mc0) dtb__239)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__240, dtb__241) -> ((v_operandReadsReg mc0) dtb__240)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__242, dtb__243) -> (if ((v_operandReadsReg mc0) dtb__242) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__243))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__244, dtb__245) -> (if ((v_operandReadsReg mc0) dtb__244) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__245))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__246, dtb__247) -> (if ((v_operandReadsReg mc0) dtb__246) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__247))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__248, dtb__249) -> (if (if ((v_operandReadsReg mc0) dtb__248) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__249)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__250, dtb__251) -> (if (if ((v_operandReadsReg mc0) dtb__250) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__251)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__252, dtb__253) -> ((v_operandReadsReg mc0) dtb__252)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__254, dtb__255) -> (if ((v_operandReadsReg mc0) dtb__254) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__255))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__256, dtb__257) -> ((v_operandReadsReg mc0) dtb__257)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__258, dtb__259) -> ((v_operandReadsReg mc0) dtb__259)
  | _ -> false
))

# 969 "Vuna/Target/Native/Select.vuna"
let v_instrWritesReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx)
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__260) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__261) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__262) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__263) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__264) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdi))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdi))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__265, dtb__266) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__266)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__267, dtb__268) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__269, dtb__270) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__271, dtb__272) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__272)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__273, dtb__274) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__274)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__275, dtb__276) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__275)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__277, dtb__278) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__277)
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__279) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__279)
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__280) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__280)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__281, dtb__282, dtb__283) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__282)
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__284, dtb__285) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__285)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__286, dtb__287, dtb__288) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__287)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__289, dtb__290) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__291, dtb__292) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__291)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__293, dtb__294) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__293)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__295) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__295)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__296, dtb__297, dtb__298, dtb__299) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__296)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__300, dtb__301, dtb__302) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__300)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__303, dtb__304) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__303)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__305, dtb__306) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__305)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__307, dtb__308) -> (match dtb__307 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__309) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__309)
  | _ -> false
)
  | _ -> false
))

# 583 "Vuna/Target/Native/Select.vuna"
let rec v_regDeadAfter = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__310, dtb__311) -> (if ((v_instrReadsReg mc0) dtb__310) then false else (if ((v_instrWritesReg mc0) dtb__310) then true else (if (v_scratchKilled dtb__310) then true else ((v_regDeadAfter mc0) dtb__311))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Target/Native/Select.vuna"
let rec v_copyProp = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__312, dtb__313) -> (let nd_uscrut4 = dtb__312 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__314, dtb__315) -> (match dtb__314 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__316) -> (match dtb__315 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__317) -> (if (if (v_isCopyScratch dtb__316) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__316) dtb__317)) else false) then (match dtb__313 with
  | Core.C_List__x58__x58_ (dtb__318, dtb__319) -> (if (if (if (if (if ((v_instrReadsReg dtb__316) dtb__318) then (Core.v_not ((v_instrWritesReg dtb__316) dtb__318)) else false) then (Core.v_not ((v_instrWritesReg dtb__317) dtb__318)) else false) then (Core.v_not (v_isBlockBoundary dtb__318)) else false) then ((v_regDeadAfter dtb__316) dtb__319) else false) then (let rewritten = (((v_replaceReadReg dtb__316) dtb__317) dtb__318) in (if ((v_instrReadsReg dtb__316) rewritten) then (Core.C_List__x58__x58_ (dtb__312, (v_copyProp dtb__313))) else (Core.C_List__x58__x58_ (rewritten, (v_copyProp dtb__319))))) else (Core.C_List__x58__x58_ (dtb__312, (v_copyProp dtb__313))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__312, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
) else (Core.C_List__x58__x58_ (dtb__312, (v_copyProp dtb__313))))
  | _ -> (Core.C_List__x58__x58_ (dtb__312, (v_copyProp dtb__313)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__312, (v_copyProp dtb__313)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__312, (v_copyProp dtb__313)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Target/Native/Select.vuna"
let rec v_raxSafeAfter = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__320, dtb__321) -> (match dtb__320 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__322, dtb__323) -> (match dtb__321 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> (if (if ((v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__324) then (Core.v_not ((v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__324)) else false) then true else (v_isSelfXor dtb__324))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> false
  | _ -> (let nd_uscrut4 = dtb__320 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__326, dtb__327, dtb__328) -> (if (dtb__326 = "xor") then (match dtb__327 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__328 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__329) -> (match dtb__329 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (if ((v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then false else (if ((v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then true else (if (v_isBlockBoundary dtb__320) then false else (v_raxSafeAfter dtb__321))))
)
  | _ -> (if ((v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then false else (if ((v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then true else (if (v_isBlockBoundary dtb__320) then false else (v_raxSafeAfter dtb__321))))
)
  | _ -> (if ((v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then false else (if ((v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then true else (if (v_isBlockBoundary dtb__320) then false else (v_raxSafeAfter dtb__321))))
) else (if ((v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then false else (if ((v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then true else (if (v_isBlockBoundary dtb__320) then false else (v_raxSafeAfter dtb__321)))))
  | _ -> (if ((v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then false else (if ((v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__320) then true else (if (v_isBlockBoundary dtb__320) then false else (v_raxSafeAfter dtb__321))))
))
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 743 "Vuna/Target/Native/Select.vuna"
let rec v_cleanupOnce = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__330, dtb__331) -> (match dtb__331 with
  | Core.C_List__x58__x58_ (dtb__332, dtb__333) -> (let nd_uscrut7 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__332 } in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__334; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__335 } -> (match dtb__334 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__336, dtb__337) -> (match dtb__336 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__338) -> (match dtb__337 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__339) -> (if (dtb__339 = 0) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__338, dtb__338)), (v_cleanupOnce dtb__331))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__340, dtb__341) -> (match dtb__340 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__342) -> (match dtb__342 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__341 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__343) -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__344, dtb__345) -> (match dtb__344 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__345 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (v_isCalleeSaved dtb__343) then (v_raxSafeAfter dtb__333) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__343, dtb__343)), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__346, dtb__347) -> (match dtb__346 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__348) -> (match dtb__348 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__347 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__349) -> (if (if (v_isCalleeSaved dtb__343) then (v_raxSafeAfter dtb__333) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__343)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__349)))), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__350, dtb__351, dtb__352) -> (if (dtb__350 = "imul") then (match dtb__352 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__353) -> (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__351)) then (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))) else (match (v_leaScaleOf dtb__353) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (let nd_uscrut22 = dtb__333 in (match nd_uscrut22 with
  | Core.C_List__x58__x58_ (dtb__355, dtb__356) -> (match dtb__355 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__357, dtb__358, dtb__359) -> (if (dtb__357 = "add") then (match dtb__359 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__360) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__358) dtb__342) then (v_immFits32 dtb__360) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__343, dtb__354, dtb__360)), (v_cleanupOnce dtb__356))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__343, dtb__354, 0)), (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__343, dtb__354, 0)), (v_cleanupOnce dtb__333)))
) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__343, dtb__354, 0)), (v_cleanupOnce dtb__333))))
  | _ -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__343, dtb__354, 0)), (v_cleanupOnce dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__343, dtb__354, 0)), (v_cleanupOnce dtb__333)))
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
) else (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))))
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__343) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__361, dtb__362) -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__363, dtb__364) -> (match dtb__363 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__365) -> (match dtb__364 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__366) -> (match dtb__366 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__365) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))) else (if (v_raxSafeAfter dtb__333) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__365)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__361, dtb__362)))), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__367) -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__368, dtb__369) -> (match dtb__368 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__370) -> (match dtb__369 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__371) -> (match dtb__371 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__370) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))) else (if (v_raxSafeAfter dtb__333) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__370)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__367)))), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__372, dtb__373, dtb__374) -> (if (dtb__372 = "and") then (match dtb__374 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__375) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__375) dtb__342) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__373) dtb__342)) else false) then (dtb__367 = 4294967295) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__373)), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (match dtb__341 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__376) -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__377, dtb__378, dtb__379) -> (if (dtb__377 = "imul") then (match dtb__379 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__380) -> (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__378)) then (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))) else (match (v_leaScaleOf dtb__380) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__381) -> (let nd_uscrut22 = dtb__333 in (match nd_uscrut22 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> (match dtb__382 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__384, dtb__385, dtb__386) -> (if (dtb__384 = "add") then (match dtb__386 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__387) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__385) dtb__342) then (v_immFits32 dtb__387) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__376, dtb__381, dtb__387)), (v_cleanupOnce dtb__383))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__376, dtb__381, 0)), (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__376, dtb__381, 0)), (v_cleanupOnce dtb__333)))
) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__376, dtb__381, 0)), (v_cleanupOnce dtb__333))))
  | _ -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__376, dtb__381, 0)), (v_cleanupOnce dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__342, dtb__376, dtb__381, 0)), (v_cleanupOnce dtb__333)))
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__376) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
) else (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__376) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))))
  | _ -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__342) dtb__376) then (v_cleanupOnce dtb__331) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__388) -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__389, dtb__390, dtb__391) -> (if (dtb__389 = "and") then (match dtb__391 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__392) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__392) dtb__342) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__390) dtb__342)) else false) then (dtb__388 = 4294967295) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__390)), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__393, dtb__394, dtb__395) -> (if (dtb__393 = "imul") then (match dtb__395 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__396) -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__397, dtb__398, dtb__399) -> (if (dtb__397 = "add") then (match dtb__399 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__400) -> (match (v_leaScaleOf dtb__396) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__394) dtb__398) then (v_immFits32 dtb__400) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__394, dtb__394, dtb__401, dtb__400)), (v_cleanupOnce dtb__333))) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (v_leaScaleOf dtb__396) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__394, dtb__394, dtb__402, 0)), (v_cleanupOnce dtb__331)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
)
) else (match (v_leaScaleOf dtb__396) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__394, dtb__394, dtb__403, 0)), (v_cleanupOnce dtb__331)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match (v_leaScaleOf dtb__396) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__404) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__394, dtb__394, dtb__404, 0)), (v_cleanupOnce dtb__331)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
) else (if (dtb__393 = "imul") then (match dtb__395 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__405) -> (match (v_leaScaleOf dtb__405) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__394, dtb__394, dtb__406, 0)), (v_cleanupOnce dtb__331)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
) else (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))))
  | _ -> (Core.C_List__x58__x58_ (dtb__330, (v_cleanupOnce dtb__331)))
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__330, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Target/Native/Select.vuna"
let rec v_cleanupFix = (fun (fuel : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (let once = (v_cleanupOnce instrs) in (if ((B_dData_dList.v_length once) = (B_dData_dList.v_length instrs)) then once else ((v_cleanupFix (fuel - 1)) once)))))

# 543 "Vuna/Target/Native/Select.vuna"
let v_cleanup = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let folded = ((v_cleanupFix 8) instrs) in (let copied = (v_copyProp folded) in (let switched = (v_switchCopy copied) in (let tested = ((v_dropRedundantTests (v_jumpTargets switched)) switched) in (if (v_hasJumpTable tested) then tested else (v_dropUnreachable tested)))))))

# 895 "Vuna/Target/Native/Select.vuna"
let rec v_regFreeAhead = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__407, dtb__408) -> (if ((v_instrReadsReg mc0) dtb__407) then false else (if ((v_instrWritesReg mc0) dtb__407) then true else (if (v_isBlockBoundary dtb__407) then true else ((v_regFreeAhead mc0) dtb__408))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Target/Native/Select.vuna"
let rec v_peephole = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__409, dtb__410) -> (match dtb__410 with
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__409, Core.C_List_Nil))
  | _ -> (match dtb__410 with
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (let nd_uscrut7 = dtb__409 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__413, dtb__414) -> (match dtb__413 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__415) -> (match dtb__414 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__416) -> (if (if (Core.v_not (v_immFits32 dtb__416)) then true else (Core.v_not (v_isScratchReg dtb__415))) then (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410))) else (let nd_uscrut12 = dtb__411 in (match nd_uscrut12 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__417, dtb__418) -> (match dtb__418 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__419) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__419) dtb__415) then ((v_regFreeAhead dtb__415) dtb__412) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__417, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__416)))), (v_peephole dtb__412))) else (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410))))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__420, dtb__421) -> (match dtb__421 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__422) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__422) dtb__415) then ((v_regFreeAhead dtb__415) dtb__412) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__420, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__416)))), (v_peephole dtb__412))) else (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410))))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__423, dtb__424, dtb__425) -> (match dtb__425 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__426) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__426) dtb__415) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__424) dtb__415)) else false) then ((v_regFreeAhead dtb__415) dtb__412) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__423, dtb__424, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__416)))), (v_peephole dtb__412))) else (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410))))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__427, dtb__428) -> (match dtb__427 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__414 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__429) -> (match dtb__429 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (let nd_uscrut13 = dtb__411 in (match nd_uscrut13 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__430, dtb__431) -> (match dtb__430 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__432) -> (match dtb__432 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__431 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__433, dtb__434) -> (match dtb__433 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__428 = dtb__434) then (v_peephole (Core.C_List__x58__x58_ (dtb__409, dtb__412))) else (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410))))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__435) -> (match dtb__411 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__436) -> (if (dtb__435 = dtb__436) then (v_peephole dtb__410) else (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410))))
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__409, (v_peephole dtb__410)))
))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__409, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
