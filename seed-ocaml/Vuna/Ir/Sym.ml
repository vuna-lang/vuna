open Vuna_runtime
type t_IrRtMachineSym = C_IrRtMachineSym_RtIrCpsPerform | C_IrRtMachineSym_RtIrCpsHandle | C_IrRtMachineSym_RtIrCpsSelf | C_IrRtMachineSym_RtIrMPerform | C_IrRtMachineSym_RtIrMHandle | C_IrRtMachineSym_RtIrMSelf | C_IrRtMachineSym_RtIrMApply | C_IrRtMachineSym_RtIrMRunEff | C_IrRtMachineSym_RtIrMRun | C_IrRtMachineSym_RtIrMDone | C_IrRtMachineSym_RtIrDPerform | C_IrRtMachineSym_RtIrDHandle | C_IrRtMachineSym_RtIrDResume | C_IrRtMachineSym_RtIrDResumeNt | C_IrRtMachineSym_RtIrDHandleA | C_IrRtMachineSym_RtIrDSelf
and t_IrRtSym = C_IrRtSym_RtC of (Base_dRuntimeSym.t_IrRtContractSym) | C_IrRtSym_RtM of (t_IrRtMachineSym)

# 18 "Vuna/Ir/Sym.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Ir_x36_46_x36_Sym_x36_46_x36_IrRtMachineSym = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrCpsPerform, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrCpsHandle, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrCpsSelf, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMPerform, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMHandle, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMSelf, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMApply, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMRunEff, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMRun, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMDone, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDPerform, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDHandle, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDResume, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDResumeNt, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDHandleA, (Vuna_dCore.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDSelf, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))

# 44 "Vuna/Ir/Sym.vuna"
let v_irRtContractSyms = ((B_dData_dList.v_map (fun _heta0 -> (C_IrRtSym_RtC (_heta0)))) Base_dRuntimeSym.v_irRtContractAllSyms)

# 48 "Vuna/Ir/Sym.vuna"
let v_irRtMachineSyms = ((B_dData_dList.v_map (fun _heta0 -> (C_IrRtSym_RtM (_heta0)))) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Ir_x36_46_x36_Sym_x36_46_x36_IrRtMachineSym))

# 52 "Vuna/Ir/Sym.vuna"
let v_irRtAllSyms = ((B_dData_dList.v_append v_irRtContractSyms) v_irRtMachineSyms)

# 61 "Vuna/Ir/Sym.vuna"
let v_irRtMachineSymText = (fun (mc0 : t_IrRtMachineSym) -> (match mc0 with
  | C_IrRtMachineSym_RtIrDSelf -> "@ir@d@self"
  | C_IrRtMachineSym_RtIrDHandleA -> "@ir@d@handleA"
  | C_IrRtMachineSym_RtIrDResumeNt -> "@ir@d@resumeNt"
  | C_IrRtMachineSym_RtIrDResume -> "@ir@d@resume"
  | C_IrRtMachineSym_RtIrDHandle -> "@ir@d@handle"
  | C_IrRtMachineSym_RtIrDPerform -> "@ir@d@perform"
  | C_IrRtMachineSym_RtIrMDone -> "@ir@m@done"
  | C_IrRtMachineSym_RtIrMRun -> "@ir@m@run"
  | C_IrRtMachineSym_RtIrMRunEff -> "@ir@m@runEff"
  | C_IrRtMachineSym_RtIrMApply -> "@ir@m@apply"
  | C_IrRtMachineSym_RtIrMSelf -> "@ir@m@self"
  | C_IrRtMachineSym_RtIrMHandle -> "@ir@m@handle"
  | C_IrRtMachineSym_RtIrMPerform -> "@ir@m@perform"
  | C_IrRtMachineSym_RtIrCpsSelf -> "@ir@cps@self"
  | C_IrRtMachineSym_RtIrCpsHandle -> "@ir@cps@handle"
  | C_IrRtMachineSym_RtIrCpsPerform -> "@ir@cps@perform"
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Ir/Sym.vuna"
let v_irRtSymText = (fun (mc0 : t_IrRtSym) -> (match mc0 with
  | C_IrRtSym_RtM (dtb__0) -> (v_irRtMachineSymText dtb__0)
  | C_IrRtSym_RtC (dtb__1) -> (Base_dRuntimeSym.v_irRtContractSymText dtb__1)
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Ir/Sym.vuna"
let v_symTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (s : t_IrRtSym) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_irRtSymText s); B_dData_dTuple.f_Tuple2_t2_u1 = s })) v_irRtAllSyms)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil))

# 84 "Vuna/Ir/Sym.vuna"
let v_irRtSymOfText = (fun (s : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) s) v_symTbl))

# 88 "Vuna/Ir/Sym.vuna"
let v_irRtIsContractSym = (fun (mc0 : t_IrRtSym) -> (match mc0 with
  | C_IrRtSym_RtM (dtb__2) -> false
  | C_IrRtSym_RtC (dtb__3) -> true
  | _ -> failwith "DT: impossible branch"
))
