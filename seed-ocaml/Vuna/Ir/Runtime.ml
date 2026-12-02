open Vuna_runtime
# 32 "Vuna/Ir/Runtime.vuna"
let v_irRtNatSucc = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc))

# 35 "Vuna/Ir/Runtime.vuna"
let v_irRtShowInt = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowInt))

# 38 "Vuna/Ir/Runtime.vuna"
let v_irRtShowNat = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowNat))

# 41 "Vuna/Ir/Runtime.vuna"
let v_irRtShowStr = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowStr))

# 44 "Vuna/Ir/Runtime.vuna"
let v_irRtShowFloat = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowFloat))

# 47 "Vuna/Ir/Runtime.vuna"
let v_irRtShowBool = (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtIrShowBool))

# 51 "Vuna/Ir/Runtime.vuna"
let v_irRtSyntheticNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) (B_dData_dList.C_List__x58__x58_ (v_irRtNatSucc, (B_dData_dList.C_List__x58__x58_ (v_irRtShowInt, (B_dData_dList.C_List__x58__x58_ (v_irRtShowNat, (B_dData_dList.C_List__x58__x58_ (v_irRtShowStr, (B_dData_dList.C_List__x58__x58_ (v_irRtShowFloat, (B_dData_dList.C_List__x58__x58_ (v_irRtShowBool, B_dData_dList.C_List_Nil)))))))))))))

# 57 "Vuna/Ir/Runtime.vuna"
let v_irRtThreadSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange, B_dData_dList.C_List_Nil)))))))))))))))))))))))))))))))))))))))

# 63 "Vuna/Ir/Runtime.vuna"
let v_irRtThreadNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) v_irRtThreadSyms)

# 68 "Vuna/Ir/Runtime.vuna"
let v_irRtWasmSeqThreadSyms = ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dIr_dSym.C_IrRtSym_RtC (_heta0)))) (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId, (B_dData_dList.C_List__x58__x58_ (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism, B_dData_dList.C_List_Nil)))))))))))

# 74 "Vuna/Ir/Runtime.vuna"
let v_irRtWasmSeqThreadNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) v_irRtWasmSeqThreadSyms)

# 78 "Vuna/Ir/Runtime.vuna"
let v_irRtBridgedNames = (B_dData_dList.C_List__x58__x58_ ("strUnpack", (B_dData_dList.C_List__x58__x58_ ("strPack", (B_dData_dList.C_List__x58__x58_ ("strConcatMany", (B_dData_dList.C_List__x58__x58_ ("strSubstTemplate", (B_dData_dList.C_List__x58__x58_ ("arrayFromList", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_marrFromList", (B_dData_dList.C_List__x58__x58_ ("arrayToList", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_getArgs", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRunIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_runIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_getArgs_process_host", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@getArgs", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_spawn", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))

# 98 "Vuna/Ir/Runtime.vuna"
let v_irRtAllTargets = (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))))

# 108 "Vuna/Ir/Runtime.vuna"
let v_rtSupportTargets = (fun (mc0 : Base_dRuntimeSym.t_RtTargetSupport) -> (match mc0 with
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlOnly -> (B_dData_dList.C_List__x58__x58_ ("ocaml", B_dData_dList.C_List_Nil))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportOcamlNative -> (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", B_dData_dList.C_List_Nil))))
  | Base_dRuntimeSym.C_RtTargetSupport_RtSupportAll -> v_irRtAllTargets
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Ir/Runtime.vuna"
let v_irRtTargets = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtM (dtb__0) -> v_irRtAllTargets
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1) -> (v_rtSupportTargets (Base_dRuntimeSym.v_rtTargetSupportOf dtb__1))
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Ir/Runtime.vuna"
let v_irRtSupports = (fun (target : string) (sym : Vuna_dIr_dSym.t_IrRtSym) -> ((B_dData_dList.v_memName target) (v_irRtTargets sym)))

# 118 "Vuna/Ir/Runtime.vuna"
let v_irRtBridgesList = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> ((B_dData_dList.v_memName (Vuna_dIr_dSym.v_irRtSymText sym)) v_irRtBridgedNames))

# 122 "Vuna/Ir/Runtime.vuna"
let v_irRtContract = Vuna_dIr_dSym.v_irRtContractSyms

# 126 "Vuna/Ir/Runtime.vuna"
let v_irRtNames = ((B_dData_dList.v_map Vuna_dIr_dSym.v_irRtSymText) Vuna_dIr_dSym.v_irRtContractSyms)

# 130 "Vuna/Ir/Runtime.vuna"
let v_irRtIsKnown = (fun (name : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (Vuna_dIr_dSym.v_irRtIsContractSym dtb__2)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Ir/Runtime.vuna"
let rec v_irListLength = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (1 + (v_irListLength dtb__4))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Ir/Runtime.vuna"
let rec v_irSymbolsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__5, dtb__6, dtb__7, dtb__8, dtb__9) -> (v_irSymbolsOf dtb__9)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__10) -> ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__10)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__11, dtb__12, dtb__13, dtb__14, dtb__15) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__11)) ((B_dData_dList.v_append (v_irSymbolsOfAltMaybe dtb__13)) ((B_dData_dList.v_append (v_irSymbolsOfAltMaybe dtb__14)) (v_irSymbolsOfAltMaybe dtb__15))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__16, dtb__17, dtb__18, dtb__19) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__18)) ((B_dData_dList.v_concatMap v_irSymbolsOfAlt) dtb__19))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__20, dtb__21, dtb__22) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__20)) ((B_dData_dList.v_append (v_irSymbolsOf dtb__21)) (v_irSymbolsOf dtb__22)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__23) -> (v_irSymbolsOf dtb__23)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__24, dtb__25, dtb__26) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__25)) (v_irSymbolsOf dtb__26))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__27, dtb__28, dtb__29) -> (v_irSymbolsOf dtb__29)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__30, dtb__31, dtb__32) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__31)) (v_irSymbolsOf dtb__32))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__33) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__34) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__35) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__36) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__37, dtb__38, dtb__39) -> (v_irSymbolsOf dtb__39)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__40, dtb__41) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__40; B_dData_dPair.f_Pair_second = (B_dData_dMaybe.C_Maybe_Just ((v_irListLength dtb__41))) }, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__41))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__42) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__43, dtb__44, dtb__45, dtb__46) -> ((B_dData_dList.v_append (v_irSymbolsOf dtb__43)) ((B_dData_dList.v_concatMap v_irSymbolsOfField) dtb__45))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__47, dtb__48, dtb__49, dtb__50) -> (v_irSymbolsOf dtb__47)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__51, dtb__52, dtb__53, dtb__54) -> ((B_dData_dList.v_concatMap v_irSymbolsOf) dtb__54)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__55) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__56) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 176 "Vuna/Ir/Runtime.vuna"
and v_irSymbolsOfField = (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> (v_irSymbolsOf (B_dData_dPair.v_secondOf p)))
# 179 "Vuna/Ir/Runtime.vuna"
and v_irSymbolsOfAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (v_irSymbolsOf (Vuna_dIr_dModel.v_irAltBodyOf alt)))
# 182 "Vuna/Ir/Runtime.vuna"
and v_irSymbolsOfAltMaybe = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> (v_irSymbolsOfAlt dtb__57)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Ir/Runtime.vuna"
let v_irSymbolsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> (v_irSymbolsOf dtb__58)
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Ir/Runtime.vuna"
let v_irSymbolsOfEntry = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (v_irSymbolsOf (Vuna_dIr_dModel.v_irEntryShowOf dtb__59))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Ir/Runtime.vuna"
let v_irSymbolsOfUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_irSymbolsOfDef) ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))) (v_irSymbolsOfEntry (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry)))
