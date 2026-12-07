open Vuna_runtime
type t_IrRtAlias = C_IrRtAlias_IrAliasRt of (Vuna_dIr_dSym.t_IrRtSym) | C_IrRtAlias_IrAliasGlobal of (string)

# 24 "Vuna/Ir/Alias.vuna"
let rec v_irFindDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__0) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_irFindDef mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Ir/Alias.vuna"
let v_irDefAliasStep = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if ((Vuna_dIr_dModel.v_irDefArity d) <> 0) then B_dData_dMaybe.C_Maybe_Nothing else (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (match (Vuna_dIr_dTailMark.v_stripTail dtb__2) with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__3) -> (B_dData_dMaybe.C_Maybe_Just ((C_IrRtAlias_IrAliasRt (dtb__3))))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__4) -> (B_dData_dMaybe.C_Maybe_Just ((C_IrRtAlias_IrAliasGlobal (dtb__4))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__5) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__6, dtb__7, dtb__8, dtb__9) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__10, dtb__11, dtb__12, dtb__13) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__14, dtb__15, dtb__16, dtb__17) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__18, dtb__19) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__20, dtb__21, dtb__22) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__23) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__24) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__25) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__26) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__27, dtb__28, dtb__29) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__30, dtb__31, dtb__32) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__33, dtb__34, dtb__35) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__36) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__37, dtb__38, dtb__39) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__40, dtb__41, dtb__42, dtb__43) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__44, dtb__45, dtb__46, dtb__47, dtb__48) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__49) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__50, dtb__51, dtb__52, dtb__53, dtb__54) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 69 "Vuna/Ir/Alias.vuna"
let rec v_irAliasGo = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) (origin : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_irFindDef name) defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (let nd_uscrut6 = (v_irDefAliasStep dtb__55) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match dtb__56 with
  | C_IrRtAlias_IrAliasGlobal (dtb__57) -> (if (dtb__57 = origin) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_irFindDef dtb__57) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__58) <> 0) then (B_dData_dMaybe.C_Maybe_Just ((C_IrRtAlias_IrAliasGlobal (dtb__57)))) else ((((v_irAliasGo (fuel - 1)) defs) dtb__57) origin))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | C_IrRtAlias_IrAliasRt (dtb__59) -> (B_dData_dMaybe.C_Maybe_Just ((C_IrRtAlias_IrAliasRt (dtb__59))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 66 "Vuna/Ir/Alias.vuna"
let v_irAliasTargetOf = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) -> ((((v_irAliasGo fuel) defs) name) name))
