open Vuna_runtime
# 31 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtNatSucc = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc))

# 34 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtShowInt = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowInt))

# 37 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtShowNat = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowNat))

# 40 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtShowStr = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowStr))

# 43 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtShowFloat = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowFloat))

# 46 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtShowBool = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowBool))

# 50 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtLocSym = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrAt))

# 54 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtLocArity = 4

# 58 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtSyntheticNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) (B_dData_dList.C_List__x58__x58_ (v_irRtNatSucc, (B_dData_dList.C_List__x58__x58_ (v_irRtLocSym, (B_dData_dList.C_List__x58__x58_ (v_irRtShowInt, (B_dData_dList.C_List__x58__x58_ (v_irRtShowNat, (B_dData_dList.C_List__x58__x58_ (v_irRtShowStr, (B_dData_dList.C_List__x58__x58_ (v_irRtShowFloat, (B_dData_dList.C_List__x58__x58_ (v_irRtShowBool, B_dData_dList.C_List_Nil)))))))))))))))

# 66 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtThreadSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange, B_dData_dList.C_List_Nil)))))))))))))))))))))))))))))))))))))))))

# 72 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtThreadNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) v_irRtThreadSyms)

# 77 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtWasmSeqThreadSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism, B_dData_dList.C_List_Nil)))))))))))))

# 83 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtWasmSeqThreadNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) v_irRtWasmSeqThreadSyms)

# 87 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtBridgedNames = (B_dData_dList.C_List__x58__x58_ ("strUnpack", (B_dData_dList.C_List__x58__x58_ ("strPack", (B_dData_dList.C_List__x58__x58_ ("strConcatMany", (B_dData_dList.C_List__x58__x58_ ("strSubstTemplate", (B_dData_dList.C_List__x58__x58_ ("arrayFromList", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_marrFromList", (B_dData_dList.C_List__x58__x58_ ("arrayToList", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_getArgs", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRunIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_runIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_getArgs_process_host", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@getArgs", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_spawn", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))

# 107 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtAllTargets = (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))))

# 123 "Vuna/Ir/RuntimeContract.vuna"
let v_rtSupportTargets = (fun (mc0 : Base_dRuntimeSym.t_RtTargetSupport) -> (match mc0 with
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlOnly -> (B_dData_dList.C_List__x58__x58_ ("ocaml", B_dData_dList.C_List_Nil))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlWasm -> (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlNative -> (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportAll -> v_irRtAllTargets
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtTargets = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__0) -> (match dtb__0 with
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf -> (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleA -> (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResumeNt -> (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResume -> (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandle -> (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))
  | Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDPerform -> (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))
  | _ -> v_irRtAllTargets
)
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1) -> (v_rtSupportTargets (Base_dRuntimeSym.v_rtTargetSupportOf dtb__1))
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtSupports = (fun (target : string) (sym : Vuna_dIr_dSym.t_IrRtSym) -> ((B_dData_dList.v_memName target) (v_irRtTargets sym)))

# 134 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtPreCpsSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf, B_dData_dList.C_List_Nil)))))))

# 137 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtIsPreCpsSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__2) -> (match dtb__2 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
)
  | _ -> false
))

# 147 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtMayRaise = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__3) -> (match dtb__3 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtTodo -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtAssert -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtFail -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrSet -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrGet -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayMake -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayRemoveAt -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayInsertAt -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtArraySet -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> true
  | _ -> false
)
  | _ -> false
))

# 175 "Vuna/Ir/RuntimeContract.vuna"
let v_nonzeroIntDivisor = (fun (mc0 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__8) -> (match dtb__7 with
  | B_dData_dList.C_List_Nil -> (B_dData_dBool.v_not (dtb__8 = 0))
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 164 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtAppMayRaise = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (B_dData_dBool.v_not (v_irRtMayRaise sym)) then false else (let nd_uscrut2 = sym in (match nd_uscrut2 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__9) -> (match dtb__9 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv -> (B_dData_dBool.v_not (v_nonzeroIntDivisor args))
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (B_dData_dBool.v_not (v_nonzeroIntDivisor args))
  | _ -> true
)
  | _ -> true
))))

# 180 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtBridgesList = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> ((B_dData_dList.v_memName (Vuna_dIr_dSym.v_irRtSymText sym)) v_irRtBridgedNames))

# 184 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtContract = Vuna_dIr_dSym.v_irRtContractSyms

# 188 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) Vuna_dIr_dSym.v_irRtContractSyms)

# 192 "Vuna/Ir/RuntimeContract.vuna"
let v_irRtIsKnown = (fun (name : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (Vuna_dIr_dSym.v_irRtIsContractSym dtb__10)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Ir/RuntimeContract.vuna"
let rec v_irListLength = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (1 + (v_irListLength dtb__12))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Ir/RuntimeContract.vuna"
let rec v_irSymbolsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__13, dtb__14, dtb__15, dtb__16, dtb__17) -> (v_irSymbolsOf dtb__17)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__18) -> ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__18)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__19, dtb__20, dtb__21, dtb__22, dtb__23) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__19)) ((B_dData_dList.v_append (v_irSymbolsOfAltMaybe dtb__21)) ((B_dData_dList.v_append (v_irSymbolsOfAltMaybe dtb__22)) (v_irSymbolsOfAltMaybe dtb__23))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__24, dtb__25, dtb__26, dtb__27) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__26)) ((B_dData_dList.v_concatMap v_irSymbolsOfAlt) dtb__27))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__28, dtb__29, dtb__30) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__28)) ((B_dData_dList.v_append (v_irSymbolsOf dtb__29)) (v_irSymbolsOf dtb__30)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__31) -> (v_irSymbolsOf dtb__31)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__32, dtb__33, dtb__34) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__33)) (v_irSymbolsOf dtb__34))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__35, dtb__36, dtb__37) -> (v_irSymbolsOf dtb__37)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__38, dtb__39, dtb__40) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__39)) (v_irSymbolsOf dtb__40))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__41) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__42) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__43) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__44) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__45, dtb__46, dtb__47) -> (v_irSymbolsOf dtb__47)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__48, dtb__49) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ((v_irListLength dtb__49))) }, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__49))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__50) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__51, dtb__52, dtb__53, dtb__54) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__51)) ((B_dData_dList.v_concatMap v_irSymbolsOfField) dtb__53))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__55, dtb__56, dtb__57, dtb__58) -> (v_irSymbolsOf dtb__55)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__59, dtb__60, dtb__61, dtb__62) -> ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__62)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__63) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__64) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 238 "Vuna/Ir/RuntimeContract.vuna"
and v_irSymbolsOfField = (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (v_irSymbolsOf (B_dData_dTuple_dOps.v_secondOf p)))
# 241 "Vuna/Ir/RuntimeContract.vuna"
and v_irSymbolsOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (v_irSymbolsOf (Vuna_dIr_dModel.v_irAltBodyOf alt)))
# 244 "Vuna/Ir/RuntimeContract.vuna"
and v_irSymbolsOfAltMaybe = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (v_irSymbolsOfAlt dtb__65)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Ir/RuntimeContract.vuna"
let v_irSymbolsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (v_irSymbolsOf dtb__66)
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Ir/RuntimeContract.vuna"
let v_irSymbolsOfEntry = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (v_irSymbolsOf (Vuna_dIr_dModel.v_irEntryShowOf dtb__67))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Ir/RuntimeContract.vuna"
let v_irSymbolsOfUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_irSymbolsOfDef) ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))) (v_irSymbolsOfEntry (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry)))
