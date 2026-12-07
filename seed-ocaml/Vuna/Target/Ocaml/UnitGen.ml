open Vuna_runtime
type t_UnitParts = { f_UnitParts_unitPartsFragments : string Core.t_List; f_UnitParts_unitPartsBodies : string Core.t_List; f_UnitParts_unitPartsState : Vuna_dTarget_dOcaml_dTerm.t_GenSt; f_UnitParts_unitPartsDeps : string Core.t_List }

# 25 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_runtimeUnit = "Vuna_runtime"

# 30 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_deflocsUnit = "Vuna_deflocs"

# 69 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_genTypePart = (fun (vecFlat : bool) (qc : Vuna_dTarget_dOcaml_dDecl.t_QualCtx) (unitIr : Vuna_dIr_dModel.t_IrUnit) -> (Base_dDiagnostic.C_Check_OkC ((((Vuna_dTarget_dOcaml_dDecl.v_irTypeDeclsText vecFlat) qc) (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls))))

# 73 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_addDep = (fun (acc : string Core.t_List) (dep : string) -> (if (if (dep = "") then true else ((B_dData_dList.v_memName dep) acc)) then acc else ((B_dData_dList.v_append acc) (Core.C_List__x58__x58_ (dep, Core.C_List_Nil)))))

# 76 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_uniqueDeps = (fun (deps : string Core.t_List) -> (((B_dData_dList.v_foldl v_addDep) Core.C_List_Nil) deps))

# 81 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_genUnitText = (fun (mc0 : t_UnitParts) -> (match mc0 with
  | { f_UnitParts_unitPartsFragments = dtb__0; f_UnitParts_unitPartsBodies = dtb__1; f_UnitParts_unitPartsState = dtb__2; f_UnitParts_unitPartsDeps = dtb__3 } -> (Core.dtp_concatMany ((B_dData_dList.v_append dtb__0) (Core.C_List__x58__x58_ (((Vuna_dTarget_dOcaml_dRender.v_joinWith "\n\n") dtb__1), Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_openHeader = (fun (qc : Vuna_dTarget_dOcaml_dDecl.t_QualCtx) -> (if ((qc).Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = "") then "" else (String.concat "" ["open "; v_runtimeUnit; "\n"])))

# 92 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_listBridgeFor = (fun (shared : Vuna_dIr_dModel.t_IrShared) (unitIr : Vuna_dIr_dModel.t_IrUnit) -> (if (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily then (Vuna_dTarget_dOcaml_dTerm.v_dtListBridge (shared).Vuna_dIr_dModel.f_IrShared_irSharedListFam) else ""))

# 98 "Vuna/Target/Ocaml/UnitGen.vuna"
let rec v_typeRefDeps = (fun (mc0 : Vuna_dTarget_dOcaml_dDecl.t_QualCtx) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (let owner = ((Vuna_dTarget_dOcaml_dDecl.v_unitOfTbl (mc0).Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas) dtb__4) in (if (if (owner = "") then true else (owner = (mc0).Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit)) then ((v_typeRefDeps mc0) dtb__5) else (if ((B_dData_dList.v_memName owner) ((v_typeRefDeps mc0) dtb__5)) then ((v_typeRefDeps mc0) dtb__5) else (Core.C_List__x58__x58_ (owner, ((v_typeRefDeps mc0) dtb__5))))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_genUnitPartsWith = (fun (norm : (string) -> string) (qc : Vuna_dTarget_dOcaml_dDecl.t_QualCtx) (shared : Vuna_dIr_dModel.t_IrShared) (unitIr : Vuna_dIr_dModel.t_IrUnit) -> (let _u = (if ((dtp_log_on 2) "Vuna.Target.Ocaml.UnitGen") then (((dtp_log_emit 2) "Vuna.Target.Ocaml.UnitGen") "cg-unit-ir-ready") else 0) in ((Base_dCheck.v_bind (((v_genTypePart (shared).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat) qc) unitIr)) (fun (typeText : string) -> (let _u = (if ((dtp_log_on 2) "Vuna.Target.Ocaml.UnitGen") then (((dtp_log_emit 2) "Vuna.Target.Ocaml.UnitGen") "cg-typedecls-done") else 0) in (let nd_uscrut5 = ((Vuna_dTarget_dOcaml_dTerm.v_genGroups (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith norm) qc) shared)) (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (match nd_uscrut5 with
  | Base_dDiagnostic.C_Check_OkC (dtb__6) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__7; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__8 } -> (let _u = (if ((dtp_log_on 2) "Vuna.Target.Ocaml.UnitGen") then (((dtp_log_emit 2) "Vuna.Target.Ocaml.UnitGen") "cg-genGroups-done") else 0) in (let deps = (v_uniqueDeps ((B_dData_dList.v_append ((B_dData_dList.v_append (Core.C_List__x58__x58_ (v_runtimeUnit, Core.C_List_Nil))) ((v_typeRefDeps qc) (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs))) (dtb__8).Vuna_dTarget_dOcaml_dTerm.f_GenSt_gsDeps)) in (Base_dDiagnostic.C_Check_OkC ({ f_UnitParts_unitPartsFragments = (Core.C_List__x58__x58_ ((v_openHeader qc), (Core.C_List__x58__x58_ (typeText, (Core.C_List__x58__x58_ (((v_listBridgeFor shared) unitIr), Core.C_List_Nil)))))); f_UnitParts_unitPartsBodies = dtb__7; f_UnitParts_unitPartsState = dtb__8; f_UnitParts_unitPartsDeps = deps }))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__9) -> (Base_dDiagnostic.C_Check_ErrC (dtb__9))
  | _ -> failwith "DT: impossible branch"
)))))))

# 49 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_genUnitParts = (fun (qc : Vuna_dTarget_dOcaml_dDecl.t_QualCtx) (shared : Vuna_dIr_dModel.t_IrShared) (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((((v_genUnitPartsWith (fun (p : string) -> p)) qc) shared) unitIr))

# 36 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_unitPartsFragments = (fun (p : t_UnitParts) -> (match p with
  | { f_UnitParts_unitPartsFragments = dtb__10; f_UnitParts_unitPartsBodies = dtb__11; f_UnitParts_unitPartsState = dtb__12; f_UnitParts_unitPartsDeps = dtb__13 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_unitPartsBodies = (fun (p : t_UnitParts) -> (match p with
  | { f_UnitParts_unitPartsFragments = dtb__14; f_UnitParts_unitPartsBodies = dtb__15; f_UnitParts_unitPartsState = dtb__16; f_UnitParts_unitPartsDeps = dtb__17 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_unitPartsState = (fun (p : t_UnitParts) -> (match p with
  | { f_UnitParts_unitPartsFragments = dtb__18; f_UnitParts_unitPartsBodies = dtb__19; f_UnitParts_unitPartsState = dtb__20; f_UnitParts_unitPartsDeps = dtb__21 } -> dtb__20
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Target/Ocaml/UnitGen.vuna"
let v_unitPartsDeps = (fun (p : t_UnitParts) -> (match p with
  | { f_UnitParts_unitPartsFragments = dtb__22; f_UnitParts_unitPartsBodies = dtb__23; f_UnitParts_unitPartsState = dtb__24; f_UnitParts_unitPartsDeps = dtb__25 } -> dtb__25
  | _ -> failwith "DT: impossible branch"
))
