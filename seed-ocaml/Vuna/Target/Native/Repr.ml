open Vuna_runtime
type t_NCls = C_NCls_NClsPtr | C_NCls_NClsStatic | C_NCls_NClsScalar | C_NCls_NClsVar | C_NCls_NClsOpaque | C_NCls_NClsMissing | C_NCls_NClsSymbol
and t_NCounts = { f_NCounts_ncPtr : int; f_NCounts_ncStatic : int; f_NCounts_ncScalar : int; f_NCounts_ncVar : int; f_NCounts_ncOpaque : int; f_NCounts_ncMissing : int; f_NCounts_ncSymbol : int }

# 45 "app/Vuna/Target/Native/Repr.vuna"
let v_nClsText = (fun (mc0 : t_NCls) -> (match mc0 with
  | C_NCls_NClsSymbol -> "unknown:symbol"
  | C_NCls_NClsMissing -> "unknown:missing"
  | C_NCls_NClsOpaque -> "unknown:opaque"
  | C_NCls_NClsVar -> "unknown:var"
  | C_NCls_NClsScalar -> "scalar"
  | C_NCls_NClsStatic -> "static"
  | C_NCls_NClsPtr -> "ptr"
  | _ -> failwith "DT: impossible branch"
))

# 58 "app/Vuna/Target/Native/Repr.vuna"
let v_nClsOfKind = (fun (mc0 : Vuna_dIr_dKinds.t_IrKind) -> (match mc0 with
  | Vuna_dIr_dKinds.C_IrKind_KSymbol -> C_NCls_NClsSymbol
  | Vuna_dIr_dKinds.C_IrKind_KVar -> C_NCls_NClsVar
  | Vuna_dIr_dKinds.C_IrKind_KMissing -> C_NCls_NClsMissing
  | Vuna_dIr_dKinds.C_IrKind_KOpaque -> C_NCls_NClsOpaque
  | Vuna_dIr_dKinds.C_IrKind_KRef -> C_NCls_NClsPtr
  | Vuna_dIr_dKinds.C_IrKind_KStr -> C_NCls_NClsPtr
  | Vuna_dIr_dKinds.C_IrKind_KFloat -> C_NCls_NClsPtr
  | Vuna_dIr_dKinds.C_IrKind_KBool -> C_NCls_NClsScalar
  | Vuna_dIr_dKinds.C_IrKind_KInt -> C_NCls_NClsScalar
  | _ -> failwith "DT: impossible branch"
))

# 70 "app/Vuna/Target/Native/Repr.vuna"
let v_nKindOfTy = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (v_nClsOfKind ((Vuna_dIr_dKinds.v_irKindOfTy decls) mty)))

# 80 "app/Vuna/Target/Native/Repr.vuna"
let v_nRtCls = (fun (sym : string) -> (v_nClsOfKind (Vuna_dIr_dKinds.v_irRtKindToValue (Vuna_dIr_dKinds.v_irRtKind sym))))

# 86 "app/Vuna/Target/Native/Repr.vuna"
let v_nBinderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 89 "app/Vuna/Target/Native/Repr.vuna"
let rec v_nLookupEnv = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((v_nBinderEq mc0) (B_dData_dTuple_dOps.v_firstOf dtb__0)) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__0))) else ((v_nLookupEnv mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 101 "app/Vuna/Target/Native/Repr.vuna"
let v_nValueCls = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__2) -> (B_dData_dMaybe.C_Maybe_Just (C_NCls_NClsStatic))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__3) -> (match (dtb__3).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (B_dData_dMaybe.C_Maybe_Just (((v_nKindOfTy mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__4)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_nLookupEnv dtb__3) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> (B_dData_dMaybe.C_Maybe_Just (dtb__5))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (C_NCls_NClsMissing))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((((Vuna_dIr_dKinds.v_irKindOfValue mc0) mc1) Core.C_List_Nil) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (B_dData_dMaybe.C_Maybe_Just ((v_nClsOfKind dtb__6)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
))

# 127 "app/Vuna/Target/Native/Repr.vuna"
let v_nTotal = (fun (c : t_NCounts) -> (((((((c).f_NCounts_ncPtr + (c).f_NCounts_ncStatic) + (c).f_NCounts_ncScalar) + (c).f_NCounts_ncVar) + (c).f_NCounts_ncOpaque) + (c).f_NCounts_ncMissing) + (c).f_NCounts_ncSymbol))

# 130 "app/Vuna/Target/Native/Repr.vuna"
let v_nUnknown = (fun (c : t_NCounts) -> ((((c).f_NCounts_ncVar + (c).f_NCounts_ncOpaque) + (c).f_NCounts_ncMissing) + (c).f_NCounts_ncSymbol))

# 134 "app/Vuna/Target/Native/Repr.vuna"
let v_nNeedClear = (fun (c : t_NCounts) -> ((c).f_NCounts_ncPtr + (v_nUnknown c)))

# 137 "app/Vuna/Target/Native/Repr.vuna"
let v_nPct = (fun (n : int) (d : int) -> (if (d <= 0) then 0 else (
# 137 "app/Vuna/Target/Native/Repr.vuna"
try (if d = 0 then failwith "division by zero" else (100 * n) / d) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Repr.vuna:137:44" dt_at_exn)))

# 140 "app/Vuna/Target/Native/Repr.vuna"
let v_nCountsText = (fun (c : t_NCounts) -> (String.concat "" ["total="; (string_of_int (v_nTotal c)); " ptr="; (string_of_int (c).f_NCounts_ncPtr); " static="; (string_of_int (c).f_NCounts_ncStatic); " scalar="; (string_of_int (c).f_NCounts_ncScalar); " unknown="; (string_of_int (v_nUnknown c)); " (var="; (string_of_int (c).f_NCounts_ncVar); " opaque="; (string_of_int (c).f_NCounts_ncOpaque); " missing="; (string_of_int (c).f_NCounts_ncMissing); " symbol="; (string_of_int (c).f_NCounts_ncSymbol); ")"; " need-clear="; (string_of_int ((v_nPct (v_nNeedClear c)) (v_nTotal c))); "%"]))

# 163 "app/Vuna/Target/Native/Repr.vuna"
let v_nCountsOfKinds = (fun (c : Vuna_dIr_dRepr.t_KindCounts) -> { f_NCounts_ncPtr = (((c).Vuna_dIr_dRepr.f_KindCounts_kcRef + (c).Vuna_dIr_dRepr.f_KindCounts_kcStr) + (c).Vuna_dIr_dRepr.f_KindCounts_kcFloat); f_NCounts_ncStatic = 0; f_NCounts_ncScalar = ((c).Vuna_dIr_dRepr.f_KindCounts_kcInt + (c).Vuna_dIr_dRepr.f_KindCounts_kcBool); f_NCounts_ncVar = (c).Vuna_dIr_dRepr.f_KindCounts_kcVar; f_NCounts_ncOpaque = (c).Vuna_dIr_dRepr.f_KindCounts_kcOpaque; f_NCounts_ncMissing = (c).Vuna_dIr_dRepr.f_KindCounts_kcMissing; f_NCounts_ncSymbol = (c).Vuna_dIr_dRepr.f_KindCounts_kcSymbol })

# 175 "app/Vuna/Target/Native/Repr.vuna"
let v_nReprReport = (fun (mode : string) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let w = ((Vuna_dIr_dRepr.v_reprOfDefs decls) defs) in (String.concat "" ["repr["; mode; "] defs="; (string_of_int (B_dData_dList.v_length defs)); "\n  binders "; (v_nCountsText (v_nCountsOfKinds (w).Vuna_dIr_dRepr.f_Repr_rpBinders)); "\n  values  "; (v_nCountsText (v_nCountsOfKinds (w).Vuna_dIr_dRepr.f_Repr_rpValues)); "\n  miss    lam="; (string_of_int (w).Vuna_dIr_dRepr.f_Repr_rpMissLam); " let="; (string_of_int (w).Vuna_dIr_dRepr.f_Repr_rpMissLet); " alt="; (string_of_int (w).Vuna_dIr_dRepr.f_Repr_rpMissAlt); " var="; (string_of_int (w).Vuna_dIr_dRepr.f_Repr_rpMissVar); " app="; (string_of_int (w).Vuna_dIr_dRepr.f_Repr_rpMissApp); " other="; (string_of_int (w).Vuna_dIr_dRepr.f_Repr_rpMissOther)])))

# 118 "app/Vuna/Target/Native/Repr.vuna"
let v_ncPtr = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__7; f_NCounts_ncStatic = dtb__8; f_NCounts_ncScalar = dtb__9; f_NCounts_ncVar = dtb__10; f_NCounts_ncOpaque = dtb__11; f_NCounts_ncMissing = dtb__12; f_NCounts_ncSymbol = dtb__13 } -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 119 "app/Vuna/Target/Native/Repr.vuna"
let v_ncStatic = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__14; f_NCounts_ncStatic = dtb__15; f_NCounts_ncScalar = dtb__16; f_NCounts_ncVar = dtb__17; f_NCounts_ncOpaque = dtb__18; f_NCounts_ncMissing = dtb__19; f_NCounts_ncSymbol = dtb__20 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 120 "app/Vuna/Target/Native/Repr.vuna"
let v_ncScalar = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__21; f_NCounts_ncStatic = dtb__22; f_NCounts_ncScalar = dtb__23; f_NCounts_ncVar = dtb__24; f_NCounts_ncOpaque = dtb__25; f_NCounts_ncMissing = dtb__26; f_NCounts_ncSymbol = dtb__27 } -> dtb__23
  | _ -> failwith "DT: impossible branch"
))

# 121 "app/Vuna/Target/Native/Repr.vuna"
let v_ncVar = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__28; f_NCounts_ncStatic = dtb__29; f_NCounts_ncScalar = dtb__30; f_NCounts_ncVar = dtb__31; f_NCounts_ncOpaque = dtb__32; f_NCounts_ncMissing = dtb__33; f_NCounts_ncSymbol = dtb__34 } -> dtb__31
  | _ -> failwith "DT: impossible branch"
))

# 122 "app/Vuna/Target/Native/Repr.vuna"
let v_ncOpaque = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__35; f_NCounts_ncStatic = dtb__36; f_NCounts_ncScalar = dtb__37; f_NCounts_ncVar = dtb__38; f_NCounts_ncOpaque = dtb__39; f_NCounts_ncMissing = dtb__40; f_NCounts_ncSymbol = dtb__41 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
))

# 123 "app/Vuna/Target/Native/Repr.vuna"
let v_ncMissing = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__42; f_NCounts_ncStatic = dtb__43; f_NCounts_ncScalar = dtb__44; f_NCounts_ncVar = dtb__45; f_NCounts_ncOpaque = dtb__46; f_NCounts_ncMissing = dtb__47; f_NCounts_ncSymbol = dtb__48 } -> dtb__47
  | _ -> failwith "DT: impossible branch"
))

# 124 "app/Vuna/Target/Native/Repr.vuna"
let v_ncSymbol = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__49; f_NCounts_ncStatic = dtb__50; f_NCounts_ncScalar = dtb__51; f_NCounts_ncVar = dtb__52; f_NCounts_ncOpaque = dtb__53; f_NCounts_ncMissing = dtb__54; f_NCounts_ncSymbol = dtb__55 } -> dtb__55
  | _ -> failwith "DT: impossible branch"
))
