open Vuna_runtime
# 31 "Vuna/Ir/Runtime.vuna"
let v_irRtNatSucc = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc))

# 34 "Vuna/Ir/Runtime.vuna"
let v_irRtShowInt = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowInt))

# 37 "Vuna/Ir/Runtime.vuna"
let v_irRtShowNat = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowNat))

# 40 "Vuna/Ir/Runtime.vuna"
let v_irRtShowStr = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowStr))

# 43 "Vuna/Ir/Runtime.vuna"
let v_irRtShowFloat = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowFloat))

# 46 "Vuna/Ir/Runtime.vuna"
let v_irRtShowBool = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowBool))

# 50 "Vuna/Ir/Runtime.vuna"
let v_irRtLocSym = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrAt))

# 54 "Vuna/Ir/Runtime.vuna"
let v_irRtLocArity = 4

# 58 "Vuna/Ir/Runtime.vuna"
let v_irRtSyntheticNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) (B_dData_dList.C_List__x58__x58_ (v_irRtNatSucc, (B_dData_dList.C_List__x58__x58_ (v_irRtLocSym, (B_dData_dList.C_List__x58__x58_ (v_irRtShowInt, (B_dData_dList.C_List__x58__x58_ (v_irRtShowNat, (B_dData_dList.C_List__x58__x58_ (v_irRtShowStr, (B_dData_dList.C_List__x58__x58_ (v_irRtShowFloat, (B_dData_dList.C_List__x58__x58_ (v_irRtShowBool, B_dData_dList.C_List_Nil)))))))))))))))

# 66 "Vuna/Ir/Runtime.vuna"
let v_irRtThreadSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange, B_dData_dList.C_List_Nil)))))))))))))))))))))))))))))))))))))))))

# 72 "Vuna/Ir/Runtime.vuna"
let v_irRtThreadNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) v_irRtThreadSyms)

# 77 "Vuna/Ir/Runtime.vuna"
let v_irRtWasmSeqThreadSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism, B_dData_dList.C_List_Nil)))))))))))))

# 83 "Vuna/Ir/Runtime.vuna"
let v_irRtWasmSeqThreadNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) v_irRtWasmSeqThreadSyms)

# 87 "Vuna/Ir/Runtime.vuna"
let v_irRtBridgedNames = (B_dData_dList.C_List__x58__x58_ ("strUnpack", (B_dData_dList.C_List__x58__x58_ ("strPack", (B_dData_dList.C_List__x58__x58_ ("strConcatMany", (B_dData_dList.C_List__x58__x58_ ("strSubstTemplate", (B_dData_dList.C_List__x58__x58_ ("arrayFromList", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_marrFromList", (B_dData_dList.C_List__x58__x58_ ("arrayToList", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_getArgs", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRunIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_runIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_getArgs_process_host", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@getArgs", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_spawn", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))

# 107 "Vuna/Ir/Runtime.vuna"
let v_irRtAllTargets = (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))))

# 117 "Vuna/Ir/Runtime.vuna"
let v_rtSupportTargets = (fun (mc0 : Base_dRuntimeSym.t_RtTargetSupport) -> (match mc0 with
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlOnly -> (B_dData_dList.C_List__x58__x58_ ("ocaml", B_dData_dList.C_List_Nil))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlWasm -> (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlNative -> (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportAll -> v_irRtAllTargets
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Ir/Runtime.vuna"
let v_irRtTargets = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__0) -> v_irRtAllTargets
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1) -> (v_rtSupportTargets (Base_dRuntimeSym.v_rtTargetSupportOf dtb__1))
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Ir/Runtime.vuna"
let v_irRtSupports = (fun (target : string) (sym : Vuna_dIr_dSym.t_IrRtSym) -> ((B_dData_dList.v_memName target) (v_irRtTargets sym)))

# 128 "Vuna/Ir/Runtime.vuna"
let v_irRtPreCpsSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf, B_dData_dList.C_List_Nil)))))))

# 131 "Vuna/Ir/Runtime.vuna"
let v_irRtIsPreCpsSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__2) -> (match dtb__2 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
)
  | _ -> false
))

# 141 "Vuna/Ir/Runtime.vuna"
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

# 157 "Vuna/Ir/Runtime.vuna"
let v_irRtBridgesList = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> ((B_dData_dList.v_memName (Vuna_dIr_dSym.v_irRtSymText sym)) v_irRtBridgedNames))

# 161 "Vuna/Ir/Runtime.vuna"
let v_irRtContract = Vuna_dIr_dSym.v_irRtContractSyms

# 165 "Vuna/Ir/Runtime.vuna"
let v_irRtNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) Vuna_dIr_dSym.v_irRtContractSyms)

# 169 "Vuna/Ir/Runtime.vuna"
let v_irRtIsKnown = (fun (name : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (Vuna_dIr_dSym.v_irRtIsContractSym dtb__4)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Ir/Runtime.vuna"
let rec v_irListLength = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (1 + (v_irListLength dtb__6))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Ir/Runtime.vuna"
let rec v_irSymbolsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__7, dtb__8, dtb__9, dtb__10, dtb__11) -> (v_irSymbolsOf dtb__11)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__12) -> ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__12)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__13, dtb__14, dtb__15, dtb__16, dtb__17) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__13)) ((B_dData_dList.v_append (v_irSymbolsOfAltMaybe dtb__15)) ((B_dData_dList.v_append (v_irSymbolsOfAltMaybe dtb__16)) (v_irSymbolsOfAltMaybe dtb__17))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__18, dtb__19, dtb__20, dtb__21) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__20)) ((B_dData_dList.v_concatMap v_irSymbolsOfAlt) dtb__21))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__22, dtb__23, dtb__24) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__22)) ((B_dData_dList.v_append (v_irSymbolsOf dtb__23)) (v_irSymbolsOf dtb__24)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__25) -> (v_irSymbolsOf dtb__25)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__26, dtb__27, dtb__28) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__27)) (v_irSymbolsOf dtb__28))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__29, dtb__30, dtb__31) -> (v_irSymbolsOf dtb__31)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__32, dtb__33, dtb__34) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__33)) (v_irSymbolsOf dtb__34))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__35) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__36) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__37) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__38) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__39, dtb__40, dtb__41) -> (v_irSymbolsOf dtb__41)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__42, dtb__43) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ((v_irListLength dtb__43))) }, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__43))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__44) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__44; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__45, dtb__46, dtb__47, dtb__48) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__45)) ((B_dData_dList.v_concatMap v_irSymbolsOfField) dtb__47))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__49, dtb__50, dtb__51, dtb__52) -> (v_irSymbolsOf dtb__49)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__53, dtb__54, dtb__55, dtb__56) -> ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__56)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__57) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__58) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 215 "Vuna/Ir/Runtime.vuna"
and v_irSymbolsOfField = (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (v_irSymbolsOf (B_dData_dTuple_dOps.v_secondOf p)))
# 218 "Vuna/Ir/Runtime.vuna"
and v_irSymbolsOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (v_irSymbolsOf (Vuna_dIr_dModel.v_irAltBodyOf alt)))
# 221 "Vuna/Ir/Runtime.vuna"
and v_irSymbolsOfAltMaybe = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (v_irSymbolsOfAlt dtb__59)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Ir/Runtime.vuna"
let v_irSymbolsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (v_irSymbolsOf dtb__60)
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Ir/Runtime.vuna"
let v_irSymbolsOfEntry = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (v_irSymbolsOf (Vuna_dIr_dModel.v_irEntryShowOf dtb__61))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Ir/Runtime.vuna"
let v_irSymbolsOfUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_irSymbolsOfDef) ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))) (v_irSymbolsOfEntry (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry)))
