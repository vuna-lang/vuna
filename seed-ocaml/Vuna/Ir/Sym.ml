open Vuna_runtime
type t_IrRtMachineSym = C_IrRtMachineSym_RtIrCpsPerform | C_IrRtMachineSym_RtIrCpsHandle | C_IrRtMachineSym_RtIrCpsSelf | C_IrRtMachineSym_RtIrMPerform | C_IrRtMachineSym_RtIrMHandle | C_IrRtMachineSym_RtIrMSelf | C_IrRtMachineSym_RtIrMApply | C_IrRtMachineSym_RtIrMRunEff | C_IrRtMachineSym_RtIrMRun | C_IrRtMachineSym_RtIrMDone | C_IrRtMachineSym_RtIrDPerform | C_IrRtMachineSym_RtIrDHandle | C_IrRtMachineSym_RtIrDResume | C_IrRtMachineSym_RtIrDResumeNt | C_IrRtMachineSym_RtIrDHandleA | C_IrRtMachineSym_RtIrDHandleInline | C_IrRtMachineSym_RtIrDSelf
and t_IrRtSym = C_IrRtSym_RtC of (Base_dRuntimeSym.t_IrRtContractSym) | C_IrRtSym_RtM of (t_IrRtMachineSym)

# 19 "Vuna/Ir/Sym.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Ir_x36_46_x36_Sym_x36_46_x36_IrRtMachineSym = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrCpsPerform, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrCpsHandle, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrCpsSelf, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMPerform, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMHandle, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMSelf, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMApply, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMRunEff, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMRun, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrMDone, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDPerform, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDHandle, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDResume, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDResumeNt, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDHandleA, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDHandleInline, (Core.C_List__x58__x58_ (C_IrRtMachineSym_RtIrDSelf, Core.C_List_Nil))))))))))))))))))))))))))))))))))))

# 46 "Vuna/Ir/Sym.vuna"
let v_irRtContractSyms = ((B_dData_dList.v_map (fun _heta0 -> (C_IrRtSym_RtC (_heta0)))) Base_dRuntimeSym.v_irRtContractAllSyms)

# 50 "Vuna/Ir/Sym.vuna"
let v_irRtMachineSyms = ((B_dData_dList.v_map (fun _heta0 -> (C_IrRtSym_RtM (_heta0)))) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Ir_x36_46_x36_Sym_x36_46_x36_IrRtMachineSym))

# 54 "Vuna/Ir/Sym.vuna"
let v_irRtAllSyms = ((B_dData_dList.v_append v_irRtContractSyms) v_irRtMachineSyms)

# 63 "Vuna/Ir/Sym.vuna"
let v_irRtMachineSymText = (fun (mc0 : t_IrRtMachineSym) -> (match mc0 with
  | C_IrRtMachineSym_RtIrDSelf -> "@ir@d@self"
  | C_IrRtMachineSym_RtIrDHandleInline -> "@ir@d@handleInline"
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

# 58 "Vuna/Ir/Sym.vuna"
let v_irRtSymText = (fun (mc0 : t_IrRtSym) -> (match mc0 with
  | C_IrRtSym_RtM (dtb__0) -> (v_irRtMachineSymText dtb__0)
  | C_IrRtSym_RtC (dtb__1) -> (Base_dRuntimeSym.v_irRtContractSymText dtb__1)
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Ir/Sym.vuna"
let v_symTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (s : t_IrRtSym) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_irRtSymText s); B_dData_dTuple.f_Tuple2_t2_u1 = s })) v_irRtAllSyms)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))

# 87 "Vuna/Ir/Sym.vuna"
let v_irRtSymOfText = (fun (s : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) s) v_symTbl))

# 91 "Vuna/Ir/Sym.vuna"
let v_irRtIsContractSym = (fun (mc0 : t_IrRtSym) -> (match mc0 with
  | C_IrRtSym_RtM (dtb__2) -> false
  | C_IrRtSym_RtC (dtb__3) -> true
  | _ -> failwith "DT: impossible branch"
))
