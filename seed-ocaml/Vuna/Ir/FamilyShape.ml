open Vuna_runtime
type t_IrListShape = { f_IrListShape_irListShapeFamily : string; f_IrListShape_irListShapeNilTag : int; f_IrListShape_irListShapeConsTag : int; f_IrListShape_irListShapeConsFields : int }

# 17 "Vuna/Ir/FamilyShape.vuna"
let rec v_lenOf = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (1 + (v_lenOf dtb__1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Ir/FamilyShape.vuna"
let v_irDeclName = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__2, dtb__3, dtb__4) -> dtb__2
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__5, dtb__6, dtb__7, dtb__8) -> dtb__5
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__9, dtb__10, dtb__11) -> dtb__9
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Ir/FamilyShape.vuna"
let rec v_irDeclOf = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((v_irDeclName dtb__12) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__12)) else ((v_irDeclOf mc0) dtb__13))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Ir/FamilyShape.vuna"
let v_irDeclCtorsOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__14, dtb__15, dtb__16) -> dtb__16
  | _ -> Core.C_List_Nil
))

# 41 "Vuna/Ir/FamilyShape.vuna"
let rec v_irCtorTagGo = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__17) = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_irCtorTagGo dtb__18) mc1) (mc2 + 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Ir/FamilyShape.vuna"
let v_irCtorTagIn = (fun (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (ctor : string) -> (((v_irCtorTagGo ctors) ctor) 0))

# 46 "Vuna/Ir/FamilyShape.vuna"
let rec v_irCtorArityIn = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__19, dtb__20) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__19) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((v_lenOf (B_dData_dTuple_dOps.v_secondOf dtb__19)))) else ((v_irCtorArityIn dtb__20) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Ir/FamilyShape.vuna"
let rec v_irMaxArityIn = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (let n = (v_lenOf (B_dData_dTuple_dOps.v_secondOf dtb__21)) in (let m = (v_irMaxArityIn dtb__22) in (if (n > m) then n else m)))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Ir/FamilyShape.vuna"
let rec v_irRecordPosGo = (fun (mc0 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if ((B_dData_dTuple_dOps.v_secondOf dtb__23) = mc1) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_irRecordPosGo dtb__24) mc1) (mc2 + 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Ir/FamilyShape.vuna"
let v_irRecordPosOf = (fun (fields : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> (((v_irRecordPosGo fields) name) 0))

# 77 "Vuna/Ir/FamilyShape.vuna"
let v_irListShapeOf = (fun (mc0 : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (let family = (Vuna_dIr_dModel.v_irListFamilyOf dtb__25) in (let nilName = (Vuna_dIr_dModel.v_irListNilOf dtb__25) in (let consName = (Vuna_dIr_dModel.v_irListConsOf dtb__25) in (match ((v_irDeclOf family) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (match ((v_irCtorTagIn (v_irDeclCtorsOf dtb__26)) nilName) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__27) -> (match ((v_irCtorTagIn (v_irDeclCtorsOf dtb__26)) consName) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (match ((v_irCtorArityIn (v_irDeclCtorsOf dtb__26)) consName) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (B_dData_dMaybe.C_Maybe_Just ({ f_IrListShape_irListShapeFamily = family; f_IrListShape_irListShapeNilTag = dtb__27; f_IrListShape_irListShapeConsTag = dtb__28; f_IrListShape_irListShapeConsFields = dtb__29 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Ir/FamilyShape.vuna"
let v_irListShapeFamily = (fun (p : t_IrListShape) -> (match p with
  | { f_IrListShape_irListShapeFamily = dtb__30; f_IrListShape_irListShapeNilTag = dtb__31; f_IrListShape_irListShapeConsTag = dtb__32; f_IrListShape_irListShapeConsFields = dtb__33 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Ir/FamilyShape.vuna"
let v_irListShapeNilTag = (fun (p : t_IrListShape) -> (match p with
  | { f_IrListShape_irListShapeFamily = dtb__34; f_IrListShape_irListShapeNilTag = dtb__35; f_IrListShape_irListShapeConsTag = dtb__36; f_IrListShape_irListShapeConsFields = dtb__37 } -> dtb__35
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Ir/FamilyShape.vuna"
let v_irListShapeConsTag = (fun (p : t_IrListShape) -> (match p with
  | { f_IrListShape_irListShapeFamily = dtb__38; f_IrListShape_irListShapeNilTag = dtb__39; f_IrListShape_irListShapeConsTag = dtb__40; f_IrListShape_irListShapeConsFields = dtb__41 } -> dtb__40
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Ir/FamilyShape.vuna"
let v_irListShapeConsFields = (fun (p : t_IrListShape) -> (match p with
  | { f_IrListShape_irListShapeFamily = dtb__42; f_IrListShape_irListShapeNilTag = dtb__43; f_IrListShape_irListShapeConsTag = dtb__44; f_IrListShape_irListShapeConsFields = dtb__45 } -> dtb__45
  | _ -> failwith "DT: impossible branch"
))
