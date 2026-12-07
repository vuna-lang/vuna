open Vuna_runtime
type t_NKind = C_NKind_NKindPtr | C_NKind_NKindStatic | C_NKind_NKindScalar | C_NKind_NKindUnknown
and t_NCls = C_NCls_NClsPtr | C_NCls_NClsStatic | C_NCls_NClsScalar | C_NCls_NClsVar | C_NCls_NClsOpaque | C_NCls_NClsMissing | C_NCls_NClsSymbol
and t_NCounts = { f_NCounts_ncPtr : int; f_NCounts_ncStatic : int; f_NCounts_ncScalar : int; f_NCounts_ncVar : int; f_NCounts_ncOpaque : int; f_NCounts_ncMissing : int; f_NCounts_ncSymbol : int }
and t_NBind = { f_NBind_nbEnv : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List; f_NBind_nbCounts : t_NCounts; f_NBind_nbMissing : int }
and t_NWalk = { f_NWalk_nwBinders : t_NCounts; f_NWalk_nwValues : t_NCounts; f_NWalk_nwMissLam : int; f_NWalk_nwMissLet : int; f_NWalk_nwMissAlt : int; f_NWalk_nwMissVar : int; f_NWalk_nwMissApp : int; f_NWalk_nwMissOther : int }

# 59 "app/Vuna/Target/Native/Repr.vuna"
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

# 80 "app/Vuna/Target/Native/Repr.vuna"
let v_nZeroCounts = { f_NCounts_ncPtr = 0; f_NCounts_ncStatic = 0; f_NCounts_ncScalar = 0; f_NCounts_ncVar = 0; f_NCounts_ncOpaque = 0; f_NCounts_ncMissing = 0; f_NCounts_ncSymbol = 0 }

# 83 "app/Vuna/Target/Native/Repr.vuna"
let v_nAddCounts = (fun (a : t_NCounts) (b : t_NCounts) -> { f_NCounts_ncPtr = ((a).f_NCounts_ncPtr + (b).f_NCounts_ncPtr); f_NCounts_ncStatic = ((a).f_NCounts_ncStatic + (b).f_NCounts_ncStatic); f_NCounts_ncScalar = ((a).f_NCounts_ncScalar + (b).f_NCounts_ncScalar); f_NCounts_ncVar = ((a).f_NCounts_ncVar + (b).f_NCounts_ncVar); f_NCounts_ncOpaque = ((a).f_NCounts_ncOpaque + (b).f_NCounts_ncOpaque); f_NCounts_ncMissing = ((a).f_NCounts_ncMissing + (b).f_NCounts_ncMissing); f_NCounts_ncSymbol = ((a).f_NCounts_ncSymbol + (b).f_NCounts_ncSymbol) })

# 94 "app/Vuna/Target/Native/Repr.vuna"
let v_nBump = (fun (mc0 : t_NCls) (mc1 : t_NCounts) -> (match mc0 with
  | C_NCls_NClsSymbol -> { mc1 with f_NCounts_ncSymbol = ((mc1).f_NCounts_ncSymbol + 1) }
  | C_NCls_NClsMissing -> { mc1 with f_NCounts_ncMissing = ((mc1).f_NCounts_ncMissing + 1) }
  | C_NCls_NClsOpaque -> { mc1 with f_NCounts_ncOpaque = ((mc1).f_NCounts_ncOpaque + 1) }
  | C_NCls_NClsVar -> { mc1 with f_NCounts_ncVar = ((mc1).f_NCounts_ncVar + 1) }
  | C_NCls_NClsScalar -> { mc1 with f_NCounts_ncScalar = ((mc1).f_NCounts_ncScalar + 1) }
  | C_NCls_NClsStatic -> { mc1 with f_NCounts_ncStatic = ((mc1).f_NCounts_ncStatic + 1) }
  | C_NCls_NClsPtr -> { mc1 with f_NCounts_ncPtr = ((mc1).f_NCounts_ncPtr + 1) }
  | _ -> failwith "DT: impossible branch"
))

# 103 "app/Vuna/Target/Native/Repr.vuna"
let v_nTotal = (fun (c : t_NCounts) -> (((((((c).f_NCounts_ncPtr + (c).f_NCounts_ncStatic) + (c).f_NCounts_ncScalar) + (c).f_NCounts_ncVar) + (c).f_NCounts_ncOpaque) + (c).f_NCounts_ncMissing) + (c).f_NCounts_ncSymbol))

# 106 "app/Vuna/Target/Native/Repr.vuna"
let v_nUnknown = (fun (c : t_NCounts) -> ((((c).f_NCounts_ncVar + (c).f_NCounts_ncOpaque) + (c).f_NCounts_ncMissing) + (c).f_NCounts_ncSymbol))

# 110 "app/Vuna/Target/Native/Repr.vuna"
let v_nNeedClear = (fun (c : t_NCounts) -> ((c).f_NCounts_ncPtr + (v_nUnknown c)))

# 113 "app/Vuna/Target/Native/Repr.vuna"
let v_nPct = (fun (n : int) (d : int) -> (if (d <= 0) then 0 else (
# 113 "app/Vuna/Target/Native/Repr.vuna"
try (if d = 0 then failwith "division by zero" else (100 * n) / d) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Repr.vuna:113:44" dt_at_exn)))

# 116 "app/Vuna/Target/Native/Repr.vuna"
let v_nCountsText = (fun (c : t_NCounts) -> (String.concat "" ["total="; (string_of_int (v_nTotal c)); " ptr="; (string_of_int (c).f_NCounts_ncPtr); " static="; (string_of_int (c).f_NCounts_ncStatic); " scalar="; (string_of_int (c).f_NCounts_ncScalar); " unknown="; (string_of_int (v_nUnknown c)); " (var="; (string_of_int (c).f_NCounts_ncVar); " opaque="; (string_of_int (c).f_NCounts_ncOpaque); " missing="; (string_of_int (c).f_NCounts_ncMissing); " symbol="; (string_of_int (c).f_NCounts_ncSymbol); ")"; " need-clear="; (string_of_int ((v_nPct (v_nNeedClear c)) (v_nTotal c))); "%"]))

# 145 "app/Vuna/Target/Native/Repr.vuna"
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

# 157 "app/Vuna/Target/Native/Repr.vuna"
let v_nKindOfTy = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (v_nClsOfKind ((Vuna_dIr_dKinds.v_irKindOfTy decls) mty)))

# 167 "app/Vuna/Target/Native/Repr.vuna"
let v_nRtCls = (fun (sym : string) -> (v_nClsOfKind (Vuna_dIr_dKinds.v_irRtKindToValue (Vuna_dIr_dKinds.v_irRtKind sym))))

# 173 "app/Vuna/Target/Native/Repr.vuna"
let v_nBinderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 176 "app/Vuna/Target/Native/Repr.vuna"
let rec v_nLookupEnv = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((v_nBinderEq mc0) (B_dData_dTuple_dOps.v_firstOf dtb__0)) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__0))) else ((v_nLookupEnv mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 181 "app/Vuna/Target/Native/Repr.vuna"
let v_nBinderCls = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (fallback : t_NCls B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (match (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> ((v_nKindOfTy decls) (B_dData_dMaybe.C_Maybe_Just (dtb__2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match fallback with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | B_dData_dMaybe.C_Maybe_Nothing -> C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 190 "app/Vuna/Target/Native/Repr.vuna"
let v_nIsMissing = (fun (mc0 : t_NCls) -> (match mc0 with
  | C_NCls_NClsMissing -> true
  | _ -> false
))

# 216 "app/Vuna/Target/Native/Repr.vuna"
let rec v_nBindAllGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : t_NCls B_dData_dMaybe.t_Maybe) (mc3 : t_NBind) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (if (dtb__4).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((((v_nBindAllGo mc0) dtb__5) mc2) mc3) else (let cls = (((v_nBinderCls mc0) mc2) dtb__4) in (let miss = (if (v_nIsMissing cls) then ((mc3).f_NBind_nbMissing + 1) else (mc3).f_NBind_nbMissing) in ((((v_nBindAllGo mc0) dtb__5) mc2) { f_NBind_nbEnv = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = cls }, (mc3).f_NBind_nbEnv)); f_NBind_nbCounts = ((v_nBump cls) (mc3).f_NBind_nbCounts); f_NBind_nbMissing = miss }))))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 213 "app/Vuna/Target/Native/Repr.vuna"
let v_nBindAll = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (fallback : t_NCls B_dData_dMaybe.t_Maybe) (env : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((v_nBindAllGo decls) bs) fallback) { f_NBind_nbEnv = env; f_NBind_nbCounts = v_nZeroCounts; f_NBind_nbMissing = 0 }))

# 238 "app/Vuna/Target/Native/Repr.vuna"
let v_nValueCls = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__6) -> (B_dData_dMaybe.C_Maybe_Just (C_NCls_NClsStatic))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__7) -> (match (dtb__7).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (B_dData_dMaybe.C_Maybe_Just (((v_nKindOfTy mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__8)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_nLookupEnv dtb__7) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (B_dData_dMaybe.C_Maybe_Just (dtb__9))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (C_NCls_NClsMissing))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((((Vuna_dIr_dKinds.v_irKindOfValue mc0) mc1) Core.C_List_Nil) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (B_dData_dMaybe.C_Maybe_Just ((v_nClsOfKind dtb__10)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
))

# 257 "app/Vuna/Target/Native/Repr.vuna"
let v_nAltBinderFallback = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mctor : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (idx : int) -> (match ((((Vuna_dIr_dKinds.v_irAltBinderKindFallback decls) caseTy) mctor) idx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (B_dData_dMaybe.C_Maybe_Just ((v_nClsOfKind dtb__11)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 195 "app/Vuna/Target/Native/Repr.vuna"
let rec v_nAltEnvGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc4 : int) (mc5 : t_NBind) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (dtb__12).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((((((v_nAltEnvGo mc0) mc1) mc2) dtb__13) mc4) mc5) else (let cls = (((v_nBinderCls mc0) ((((v_nAltBinderFallback mc0) mc1) mc2) mc4)) dtb__12) in (let miss = (if (v_nIsMissing cls) then ((mc5).f_NBind_nbMissing + 1) else (mc5).f_NBind_nbMissing) in ((((((v_nAltEnvGo mc0) mc1) mc2) dtb__13) (mc4 + 1)) { f_NBind_nbEnv = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = cls }, (mc5).f_NBind_nbEnv)); f_NBind_nbCounts = ((v_nBump cls) (mc5).f_NBind_nbCounts); f_NBind_nbMissing = miss }))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 278 "app/Vuna/Target/Native/Repr.vuna"
let v_nEmptyWalk = { f_NWalk_nwBinders = v_nZeroCounts; f_NWalk_nwValues = v_nZeroCounts; f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 }

# 281 "app/Vuna/Target/Native/Repr.vuna"
let v_nAddWalk = (fun (a : t_NWalk) (b : t_NWalk) -> { f_NWalk_nwBinders = ((v_nAddCounts (a).f_NWalk_nwBinders) (b).f_NWalk_nwBinders); f_NWalk_nwValues = ((v_nAddCounts (a).f_NWalk_nwValues) (b).f_NWalk_nwValues); f_NWalk_nwMissLam = ((a).f_NWalk_nwMissLam + (b).f_NWalk_nwMissLam); f_NWalk_nwMissLet = ((a).f_NWalk_nwMissLet + (b).f_NWalk_nwMissLet); f_NWalk_nwMissAlt = ((a).f_NWalk_nwMissAlt + (b).f_NWalk_nwMissAlt); f_NWalk_nwMissVar = ((a).f_NWalk_nwMissVar + (b).f_NWalk_nwMissVar); f_NWalk_nwMissApp = ((a).f_NWalk_nwMissApp + (b).f_NWalk_nwMissApp); f_NWalk_nwMissOther = ((a).f_NWalk_nwMissOther + (b).f_NWalk_nwMissOther) })

# 335 "app/Vuna/Target/Native/Repr.vuna"
let v_nMissingValueWalk = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__14, dtb__15, dtb__16) -> { f_NWalk_nwBinders = v_nZeroCounts; f_NWalk_nwValues = ((v_nBump C_NCls_NClsMissing) v_nZeroCounts); f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 1; f_NWalk_nwMissOther = 0 }
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__17) -> { f_NWalk_nwBinders = v_nZeroCounts; f_NWalk_nwValues = ((v_nBump C_NCls_NClsMissing) v_nZeroCounts); f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 1; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 }
  | _ -> { f_NWalk_nwBinders = v_nZeroCounts; f_NWalk_nwValues = ((v_nBump C_NCls_NClsMissing) v_nZeroCounts); f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 1 }
))

# 293 "app/Vuna/Target/Native/Repr.vuna"
let rec v_nWalkList = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((((v_nWalkListGo decls) defs) env) xs) v_nEmptyWalk))
# 296 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkListGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc4 : t_NWalk) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (((((v_nWalkListGo mc0) mc1) mc2) dtb__19) ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__18)) mc4))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 301 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkFields = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((((v_nWalkFieldsGo decls) defs) env) fields) v_nEmptyWalk))
# 304 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkFieldsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : t_NWalk) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (((((v_nWalkFieldsGo mc0) mc1) mc2) dtb__21) ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) (B_dData_dTuple_dOps.v_secondOf dtb__20))) mc4))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 309 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc4 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (let bound = ((((((v_nAltEnvGo mc0) mc3) (dtb__22).Vuna_dIr_dModel.f_IrAlt_irAltCtor) (dtb__22).Vuna_dIr_dModel.f_IrAlt_irAltBinders) 0) { f_NBind_nbEnv = mc2; f_NBind_nbCounts = v_nZeroCounts; f_NBind_nbMissing = 0 }) in (let bodyWalk = ((((v_nWalk mc0) mc1) (bound).f_NBind_nbEnv) (dtb__22).Vuna_dIr_dModel.f_IrAlt_irAltBody) in ((v_nAddWalk { f_NWalk_nwBinders = (bound).f_NBind_nbCounts; f_NWalk_nwValues = v_nZeroCounts; f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = (bound).f_NBind_nbMissing; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 }) bodyWalk)))
  | B_dData_dMaybe.C_Maybe_Nothing -> v_nEmptyWalk
  | _ -> failwith "DT: impossible branch"
))
# 317 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkAlts = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> ((((((v_nWalkAltsGo decls) defs) env) caseTy) alts) v_nEmptyWalk))
# 320 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkAltsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc4 : Vuna_dIr_dModel.t_IrAlt Core.t_List) (mc5 : t_NWalk) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> ((((((v_nWalkAltsGo mc0) mc1) mc2) mc3) dtb__24) ((v_nAddWalk (((((v_nWalkAlt mc0) mc1) mc2) mc3) (B_dData_dMaybe.C_Maybe_Just (dtb__23)))) mc5))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 326 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalkNatAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (let bound = ((((v_nBindAll mc0) (dtb__25).Vuna_dIr_dModel.f_IrAlt_irAltBinders) (B_dData_dMaybe.C_Maybe_Just (C_NCls_NClsScalar))) mc2) in (let bodyWalk = ((((v_nWalk mc0) mc1) (bound).f_NBind_nbEnv) (dtb__25).Vuna_dIr_dModel.f_IrAlt_irAltBody) in ((v_nAddWalk { f_NWalk_nwBinders = (bound).f_NBind_nbCounts; f_NWalk_nwValues = v_nZeroCounts; f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = (bound).f_NBind_nbMissing; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 }) bodyWalk)))
  | B_dData_dMaybe.C_Maybe_Nothing -> v_nEmptyWalk
  | _ -> failwith "DT: impossible branch"
))
# 340 "app/Vuna/Target/Native/Repr.vuna"
and v_nWalk = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (let kids = ((((v_nKids decls) defs) env) ir) in (let ownB = (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__27, dtb__28, dtb__29) -> (let bound = ((((v_nBindAll decls) dtb__27) B_dData_dMaybe.C_Maybe_Nothing) env) in { f_NWalk_nwBinders = (bound).f_NBind_nbCounts; f_NWalk_nwValues = v_nZeroCounts; f_NWalk_nwMissLam = (bound).f_NBind_nbMissing; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 })
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__30, dtb__31, dtb__32) -> (let bound = ((((v_nBindAll decls) dtb__30) ((((v_nValueCls decls) defs) env) dtb__31)) env) in { f_NWalk_nwBinders = (bound).f_NBind_nbCounts; f_NWalk_nwValues = v_nZeroCounts; f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = (bound).f_NBind_nbMissing; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 })
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__33) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__34) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__35, dtb__36, dtb__37, dtb__38) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__39, dtb__40, dtb__41, dtb__42) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__43, dtb__44, dtb__45, dtb__46) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__47) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__48, dtb__49) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__50, dtb__51, dtb__52) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__53) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__54) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__55) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__56) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__57, dtb__58, dtb__59) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__60) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__61, dtb__62, dtb__63) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__64, dtb__65, dtb__66, dtb__67) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__68, dtb__69, dtb__70, dtb__71, dtb__72) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__73) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> v_nEmptyWalk
  | _ -> failwith "DT: impossible branch"
) in (let ownV = (match ((((v_nValueCls decls) defs) env) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (if (v_nIsMissing dtb__26) then (v_nMissingValueWalk ir) else { f_NWalk_nwBinders = v_nZeroCounts; f_NWalk_nwValues = ((v_nBump dtb__26) v_nZeroCounts); f_NWalk_nwMissLam = 0; f_NWalk_nwMissLet = 0; f_NWalk_nwMissAlt = 0; f_NWalk_nwMissVar = 0; f_NWalk_nwMissApp = 0; f_NWalk_nwMissOther = 0 })
  | B_dData_dMaybe.C_Maybe_Nothing -> v_nEmptyWalk
  | _ -> failwith "DT: impossible branch"
) in ((v_nAddWalk ((v_nAddWalk ownB) ownV)) kids)))))
# 383 "app/Vuna/Target/Native/Repr.vuna"
and v_nKids = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> ((((v_nWalk mc0) mc1) mc2) dtb__83)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__84) -> ((((v_nWalkList mc0) mc1) mc2) dtb__84)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__85, dtb__86, dtb__87, dtb__88, dtb__89) -> ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__85)) ((v_nAddWalk ((((v_nWalkNatAlt mc0) mc1) mc2) dtb__87)) ((v_nAddWalk ((((v_nWalkNatAlt mc0) mc1) mc2) dtb__88)) ((((v_nWalkNatAlt mc0) mc1) mc2) dtb__89))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__90, dtb__91, dtb__92, dtb__93) -> ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__92)) (((((v_nWalkAlts mc0) mc1) mc2) dtb__90) dtb__93))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__94, dtb__95, dtb__96) -> ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__94)) ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__95)) ((((v_nWalk mc0) mc1) mc2) dtb__96)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__97) -> ((((v_nWalk mc0) mc1) mc2) dtb__97)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__98, dtb__99, dtb__100) -> ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__99)) ((((v_nWalk mc0) mc1) mc2) dtb__100))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__101, dtb__102, dtb__103) -> (let bound = ((((v_nBindAll mc0) dtb__101) B_dData_dMaybe.C_Maybe_Nothing) mc2) in ((((v_nWalk mc0) mc1) (bound).f_NBind_nbEnv) dtb__103))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__104, dtb__105, dtb__106) -> (let bound = ((((v_nBindAll mc0) dtb__104) ((((v_nValueCls mc0) mc1) mc2) dtb__105)) mc2) in ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__105)) ((((v_nWalk mc0) mc1) (bound).f_NBind_nbEnv) dtb__106)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__107) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__108) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__109) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__110) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__111, dtb__112, dtb__113) -> ((((v_nWalk mc0) mc1) mc2) dtb__113)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__114, dtb__115) -> ((((v_nWalkList mc0) mc1) mc2) dtb__115)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__116) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__117, dtb__118, dtb__119, dtb__120) -> ((v_nAddWalk ((((v_nWalk mc0) mc1) mc2) dtb__117)) ((((v_nWalkFields mc0) mc1) mc2) dtb__119))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__121, dtb__122, dtb__123, dtb__124) -> ((((v_nWalk mc0) mc1) mc2) dtb__121)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__125, dtb__126, dtb__127, dtb__128) -> ((((v_nWalkList mc0) mc1) mc2) dtb__128)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__129) -> v_nEmptyWalk
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__130) -> v_nEmptyWalk
  | _ -> failwith "DT: impossible branch"
))

# 418 "app/Vuna/Target/Native/Repr.vuna"
let rec v_nWalkDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> ((v_nAddWalk ((((v_nWalk mc0) mc1) Core.C_List_Nil) dtb__137)) (((v_nWalkDefs mc0) mc1) dtb__132))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> v_nEmptyWalk
  | _ -> failwith "DT: impossible branch"
))

# 424 "app/Vuna/Target/Native/Repr.vuna"
let v_nReprCounts = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_nWalkDefs decls) defs) defs))

# 428 "app/Vuna/Target/Native/Repr.vuna"
let v_nReprReport = (fun (mode : string) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let w = ((v_nReprCounts decls) defs) in (String.concat "" ["repr["; mode; "] defs="; (string_of_int (B_dData_dList.v_length defs)); "\n  binders "; (v_nCountsText (w).f_NWalk_nwBinders); "\n  values  "; (v_nCountsText (w).f_NWalk_nwValues); "\n  miss    lam="; (string_of_int (w).f_NWalk_nwMissLam); " let="; (string_of_int (w).f_NWalk_nwMissLet); " alt="; (string_of_int (w).f_NWalk_nwMissAlt); " var="; (string_of_int (w).f_NWalk_nwMissVar); " app="; (string_of_int (w).f_NWalk_nwMissApp); " other="; (string_of_int (w).f_NWalk_nwMissOther)])))

# 71 "app/Vuna/Target/Native/Repr.vuna"
let v_ncPtr = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__141; f_NCounts_ncStatic = dtb__142; f_NCounts_ncScalar = dtb__143; f_NCounts_ncVar = dtb__144; f_NCounts_ncOpaque = dtb__145; f_NCounts_ncMissing = dtb__146; f_NCounts_ncSymbol = dtb__147 } -> dtb__141
  | _ -> failwith "DT: impossible branch"
))

# 72 "app/Vuna/Target/Native/Repr.vuna"
let v_ncStatic = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__148; f_NCounts_ncStatic = dtb__149; f_NCounts_ncScalar = dtb__150; f_NCounts_ncVar = dtb__151; f_NCounts_ncOpaque = dtb__152; f_NCounts_ncMissing = dtb__153; f_NCounts_ncSymbol = dtb__154 } -> dtb__149
  | _ -> failwith "DT: impossible branch"
))

# 73 "app/Vuna/Target/Native/Repr.vuna"
let v_ncScalar = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__155; f_NCounts_ncStatic = dtb__156; f_NCounts_ncScalar = dtb__157; f_NCounts_ncVar = dtb__158; f_NCounts_ncOpaque = dtb__159; f_NCounts_ncMissing = dtb__160; f_NCounts_ncSymbol = dtb__161 } -> dtb__157
  | _ -> failwith "DT: impossible branch"
))

# 74 "app/Vuna/Target/Native/Repr.vuna"
let v_ncVar = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__162; f_NCounts_ncStatic = dtb__163; f_NCounts_ncScalar = dtb__164; f_NCounts_ncVar = dtb__165; f_NCounts_ncOpaque = dtb__166; f_NCounts_ncMissing = dtb__167; f_NCounts_ncSymbol = dtb__168 } -> dtb__165
  | _ -> failwith "DT: impossible branch"
))

# 75 "app/Vuna/Target/Native/Repr.vuna"
let v_ncOpaque = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__169; f_NCounts_ncStatic = dtb__170; f_NCounts_ncScalar = dtb__171; f_NCounts_ncVar = dtb__172; f_NCounts_ncOpaque = dtb__173; f_NCounts_ncMissing = dtb__174; f_NCounts_ncSymbol = dtb__175 } -> dtb__173
  | _ -> failwith "DT: impossible branch"
))

# 76 "app/Vuna/Target/Native/Repr.vuna"
let v_ncMissing = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__176; f_NCounts_ncStatic = dtb__177; f_NCounts_ncScalar = dtb__178; f_NCounts_ncVar = dtb__179; f_NCounts_ncOpaque = dtb__180; f_NCounts_ncMissing = dtb__181; f_NCounts_ncSymbol = dtb__182 } -> dtb__181
  | _ -> failwith "DT: impossible branch"
))

# 77 "app/Vuna/Target/Native/Repr.vuna"
let v_ncSymbol = (fun (p : t_NCounts) -> (match p with
  | { f_NCounts_ncPtr = dtb__183; f_NCounts_ncStatic = dtb__184; f_NCounts_ncScalar = dtb__185; f_NCounts_ncVar = dtb__186; f_NCounts_ncOpaque = dtb__187; f_NCounts_ncMissing = dtb__188; f_NCounts_ncSymbol = dtb__189 } -> dtb__189
  | _ -> failwith "DT: impossible branch"
))

# 208 "app/Vuna/Target/Native/Repr.vuna"
let v_nbEnv = (fun (p : t_NBind) -> (match p with
  | { f_NBind_nbEnv = dtb__190; f_NBind_nbCounts = dtb__191; f_NBind_nbMissing = dtb__192 } -> dtb__190
  | _ -> failwith "DT: impossible branch"
))

# 209 "app/Vuna/Target/Native/Repr.vuna"
let v_nbCounts = (fun (p : t_NBind) -> (match p with
  | { f_NBind_nbEnv = dtb__193; f_NBind_nbCounts = dtb__194; f_NBind_nbMissing = dtb__195 } -> dtb__194
  | _ -> failwith "DT: impossible branch"
))

# 210 "app/Vuna/Target/Native/Repr.vuna"
let v_nbMissing = (fun (p : t_NBind) -> (match p with
  | { f_NBind_nbEnv = dtb__196; f_NBind_nbCounts = dtb__197; f_NBind_nbMissing = dtb__198 } -> dtb__198
  | _ -> failwith "DT: impossible branch"
))

# 266 "app/Vuna/Target/Native/Repr.vuna"
let v_nwBinders = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__199; f_NWalk_nwValues = dtb__200; f_NWalk_nwMissLam = dtb__201; f_NWalk_nwMissLet = dtb__202; f_NWalk_nwMissAlt = dtb__203; f_NWalk_nwMissVar = dtb__204; f_NWalk_nwMissApp = dtb__205; f_NWalk_nwMissOther = dtb__206 } -> dtb__199
  | _ -> failwith "DT: impossible branch"
))

# 267 "app/Vuna/Target/Native/Repr.vuna"
let v_nwValues = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__207; f_NWalk_nwValues = dtb__208; f_NWalk_nwMissLam = dtb__209; f_NWalk_nwMissLet = dtb__210; f_NWalk_nwMissAlt = dtb__211; f_NWalk_nwMissVar = dtb__212; f_NWalk_nwMissApp = dtb__213; f_NWalk_nwMissOther = dtb__214 } -> dtb__208
  | _ -> failwith "DT: impossible branch"
))

# 269 "app/Vuna/Target/Native/Repr.vuna"
let v_nwMissLam = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__215; f_NWalk_nwValues = dtb__216; f_NWalk_nwMissLam = dtb__217; f_NWalk_nwMissLet = dtb__218; f_NWalk_nwMissAlt = dtb__219; f_NWalk_nwMissVar = dtb__220; f_NWalk_nwMissApp = dtb__221; f_NWalk_nwMissOther = dtb__222 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 270 "app/Vuna/Target/Native/Repr.vuna"
let v_nwMissLet = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__223; f_NWalk_nwValues = dtb__224; f_NWalk_nwMissLam = dtb__225; f_NWalk_nwMissLet = dtb__226; f_NWalk_nwMissAlt = dtb__227; f_NWalk_nwMissVar = dtb__228; f_NWalk_nwMissApp = dtb__229; f_NWalk_nwMissOther = dtb__230 } -> dtb__226
  | _ -> failwith "DT: impossible branch"
))

# 271 "app/Vuna/Target/Native/Repr.vuna"
let v_nwMissAlt = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__231; f_NWalk_nwValues = dtb__232; f_NWalk_nwMissLam = dtb__233; f_NWalk_nwMissLet = dtb__234; f_NWalk_nwMissAlt = dtb__235; f_NWalk_nwMissVar = dtb__236; f_NWalk_nwMissApp = dtb__237; f_NWalk_nwMissOther = dtb__238 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 273 "app/Vuna/Target/Native/Repr.vuna"
let v_nwMissVar = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__239; f_NWalk_nwValues = dtb__240; f_NWalk_nwMissLam = dtb__241; f_NWalk_nwMissLet = dtb__242; f_NWalk_nwMissAlt = dtb__243; f_NWalk_nwMissVar = dtb__244; f_NWalk_nwMissApp = dtb__245; f_NWalk_nwMissOther = dtb__246 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 274 "app/Vuna/Target/Native/Repr.vuna"
let v_nwMissApp = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__247; f_NWalk_nwValues = dtb__248; f_NWalk_nwMissLam = dtb__249; f_NWalk_nwMissLet = dtb__250; f_NWalk_nwMissAlt = dtb__251; f_NWalk_nwMissVar = dtb__252; f_NWalk_nwMissApp = dtb__253; f_NWalk_nwMissOther = dtb__254 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))

# 275 "app/Vuna/Target/Native/Repr.vuna"
let v_nwMissOther = (fun (p : t_NWalk) -> (match p with
  | { f_NWalk_nwBinders = dtb__255; f_NWalk_nwValues = dtb__256; f_NWalk_nwMissLam = dtb__257; f_NWalk_nwMissLet = dtb__258; f_NWalk_nwMissAlt = dtb__259; f_NWalk_nwMissVar = dtb__260; f_NWalk_nwMissApp = dtb__261; f_NWalk_nwMissOther = dtb__262 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))
