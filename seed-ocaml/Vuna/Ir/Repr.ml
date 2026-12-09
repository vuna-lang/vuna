open Vuna_runtime
type t_KindCounts = { f_KindCounts_kcInt : int; f_KindCounts_kcFloat : int; f_KindCounts_kcBool : int; f_KindCounts_kcStr : int; f_KindCounts_kcRef : int; f_KindCounts_kcOpaque : int; f_KindCounts_kcMissing : int; f_KindCounts_kcVar : int; f_KindCounts_kcSymbol : int }
and t_Repr = { f_Repr_rpBinders : t_KindCounts; f_Repr_rpValues : t_KindCounts; f_Repr_rpMissLam : int; f_Repr_rpMissLet : int; f_Repr_rpMissAlt : int; f_Repr_rpMissVar : int; f_Repr_rpMissApp : int; f_Repr_rpMissOther : int }
and t_Bind = { f_Bind_nbEnv : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List; f_Bind_nbCounts : t_KindCounts; f_Bind_nbMissing : int }

# 35 "Vuna/Ir/Repr.vuna"
let v_kcZero = { f_KindCounts_kcInt = 0; f_KindCounts_kcFloat = 0; f_KindCounts_kcBool = 0; f_KindCounts_kcStr = 0; f_KindCounts_kcRef = 0; f_KindCounts_kcOpaque = 0; f_KindCounts_kcMissing = 0; f_KindCounts_kcVar = 0; f_KindCounts_kcSymbol = 0 }

# 39 "Vuna/Ir/Repr.vuna"
let v_kcAdd = (fun (a : t_KindCounts) (b : t_KindCounts) -> { f_KindCounts_kcInt = ((a).f_KindCounts_kcInt + (b).f_KindCounts_kcInt); f_KindCounts_kcFloat = ((a).f_KindCounts_kcFloat + (b).f_KindCounts_kcFloat); f_KindCounts_kcBool = ((a).f_KindCounts_kcBool + (b).f_KindCounts_kcBool); f_KindCounts_kcStr = ((a).f_KindCounts_kcStr + (b).f_KindCounts_kcStr); f_KindCounts_kcRef = ((a).f_KindCounts_kcRef + (b).f_KindCounts_kcRef); f_KindCounts_kcOpaque = ((a).f_KindCounts_kcOpaque + (b).f_KindCounts_kcOpaque); f_KindCounts_kcMissing = ((a).f_KindCounts_kcMissing + (b).f_KindCounts_kcMissing); f_KindCounts_kcVar = ((a).f_KindCounts_kcVar + (b).f_KindCounts_kcVar); f_KindCounts_kcSymbol = ((a).f_KindCounts_kcSymbol + (b).f_KindCounts_kcSymbol) })

# 53 "Vuna/Ir/Repr.vuna"
let v_kcBump = (fun (mc0 : Vuna_dIr_dKinds.t_IrKind) (mc1 : t_KindCounts) -> (match mc0 with
  | Vuna_dIr_dKinds.C_IrKind_KSymbol -> { mc1 with f_KindCounts_kcSymbol = ((mc1).f_KindCounts_kcSymbol + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KVar -> { mc1 with f_KindCounts_kcVar = ((mc1).f_KindCounts_kcVar + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KMissing -> { mc1 with f_KindCounts_kcMissing = ((mc1).f_KindCounts_kcMissing + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KOpaque -> { mc1 with f_KindCounts_kcOpaque = ((mc1).f_KindCounts_kcOpaque + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KRef -> { mc1 with f_KindCounts_kcRef = ((mc1).f_KindCounts_kcRef + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KStr -> { mc1 with f_KindCounts_kcStr = ((mc1).f_KindCounts_kcStr + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KBool -> { mc1 with f_KindCounts_kcBool = ((mc1).f_KindCounts_kcBool + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KFloat -> { mc1 with f_KindCounts_kcFloat = ((mc1).f_KindCounts_kcFloat + 1) }
  | Vuna_dIr_dKinds.C_IrKind_KInt -> { mc1 with f_KindCounts_kcInt = ((mc1).f_KindCounts_kcInt + 1) }
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Ir/Repr.vuna"
let v_kcTotal = (fun (c : t_KindCounts) -> (((((((((c).f_KindCounts_kcInt + (c).f_KindCounts_kcFloat) + (c).f_KindCounts_kcBool) + (c).f_KindCounts_kcStr) + (c).f_KindCounts_kcRef) + (c).f_KindCounts_kcOpaque) + (c).f_KindCounts_kcMissing) + (c).f_KindCounts_kcVar) + (c).f_KindCounts_kcSymbol))

# 71 "Vuna/Ir/Repr.vuna"
let v_kcUnknown = (fun (c : t_KindCounts) -> ((((c).f_KindCounts_kcOpaque + (c).f_KindCounts_kcMissing) + (c).f_KindCounts_kcVar) + (c).f_KindCounts_kcSymbol))

# 75 "Vuna/Ir/Repr.vuna"
let v_kcPct = (fun (n : int) (d : int) -> (if (d <= 0) then 0 else (
# 75 "Vuna/Ir/Repr.vuna"
try (if d = 0 then failwith "division by zero" else (100 * n) / d) with dt_at_exn -> dt_at_reraise "Vuna/Ir/Repr.vuna:75:45" dt_at_exn)))

# 79 "Vuna/Ir/Repr.vuna"
let v_kcText = (fun (c : t_KindCounts) -> (String.concat "" ["total="; (string_of_int (v_kcTotal c)); " int="; (string_of_int (c).f_KindCounts_kcInt); " float="; (string_of_int (c).f_KindCounts_kcFloat); " bool="; (string_of_int (c).f_KindCounts_kcBool); " str="; (string_of_int (c).f_KindCounts_kcStr); " ref="; (string_of_int (c).f_KindCounts_kcRef); " unknown="; (string_of_int (v_kcUnknown c)); " (opaque="; (string_of_int (c).f_KindCounts_kcOpaque); " missing="; (string_of_int (c).f_KindCounts_kcMissing); " var="; (string_of_int (c).f_KindCounts_kcVar); " symbol="; (string_of_int (c).f_KindCounts_kcSymbol); ")"]))

# 118 "Vuna/Ir/Repr.vuna"
let v_rpEmpty = { f_Repr_rpBinders = v_kcZero; f_Repr_rpValues = v_kcZero; f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 }

# 122 "Vuna/Ir/Repr.vuna"
let v_rpAdd = (fun (a : t_Repr) (b : t_Repr) -> { f_Repr_rpBinders = ((v_kcAdd (a).f_Repr_rpBinders) (b).f_Repr_rpBinders); f_Repr_rpValues = ((v_kcAdd (a).f_Repr_rpValues) (b).f_Repr_rpValues); f_Repr_rpMissLam = ((a).f_Repr_rpMissLam + (b).f_Repr_rpMissLam); f_Repr_rpMissLet = ((a).f_Repr_rpMissLet + (b).f_Repr_rpMissLet); f_Repr_rpMissAlt = ((a).f_Repr_rpMissAlt + (b).f_Repr_rpMissAlt); f_Repr_rpMissVar = ((a).f_Repr_rpMissVar + (b).f_Repr_rpMissVar); f_Repr_rpMissApp = ((a).f_Repr_rpMissApp + (b).f_Repr_rpMissApp); f_Repr_rpMissOther = ((a).f_Repr_rpMissOther + (b).f_Repr_rpMissOther) })

# 144 "Vuna/Ir/Repr.vuna"
let v_binderKind = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (fallback : Vuna_dIr_dKinds.t_IrKind B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((Vuna_dIr_dKinds.v_irKindOfTy decls) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | Vuna_dIr_dKinds.C_IrKind_KMissing -> (match fallback with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dKinds.C_IrKind_KMissing
  | _ -> failwith "DT: impossible branch"
)
  | dtb__1 -> dtb__1
))

# 154 "Vuna/Ir/Repr.vuna"
let rec v_altEnvGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc4 : int) (mc5 : t_Bind) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (dtb__2).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((((((v_altEnvGo mc0) mc1) mc2) dtb__3) mc4) mc5) else (let fallback = (match ((((Vuna_dIr_dKinds.v_irAltBinderKindFallback mc0) mc1) mc2) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (B_dData_dMaybe.C_Maybe_Just (dtb__4))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in (let k = (((v_binderKind mc0) fallback) dtb__2) in (let miss = (if (Vuna_dIr_dKinds.v_irKindIsMissing k) then ((mc5).f_Bind_nbMissing + 1) else (mc5).f_Bind_nbMissing) in ((((((v_altEnvGo mc0) mc1) mc2) dtb__3) (mc4 + 1)) { f_Bind_nbEnv = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__2).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = k }, (mc5).f_Bind_nbEnv)); f_Bind_nbCounts = ((v_kcBump k) (mc5).f_Bind_nbCounts); f_Bind_nbMissing = miss })))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Ir/Repr.vuna"
let rec v_bindAllGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dKinds.t_IrKind B_dData_dMaybe.t_Maybe) (mc3 : t_Bind) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (if (dtb__5).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((((v_bindAllGo mc0) dtb__6) mc2) mc3) else (let k = (((v_binderKind mc0) mc2) dtb__5) in (let miss = (if (Vuna_dIr_dKinds.v_irKindIsMissing k) then ((mc3).f_Bind_nbMissing + 1) else (mc3).f_Bind_nbMissing) in ((((v_bindAllGo mc0) dtb__6) mc2) { f_Bind_nbEnv = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__5).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = k }, (mc3).f_Bind_nbEnv)); f_Bind_nbCounts = ((v_kcBump k) (mc3).f_Bind_nbCounts); f_Bind_nbMissing = miss }))))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Ir/Repr.vuna"
let v_bindAll = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (fallback : Vuna_dIr_dKinds.t_IrKind B_dData_dMaybe.t_Maybe) (env : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((v_bindAllGo decls) bs) fallback) { f_Bind_nbEnv = env; f_Bind_nbCounts = v_kcZero; f_Bind_nbMissing = 0 }))

# 237 "Vuna/Ir/Repr.vuna"
let v_missingValueWalk = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__7, dtb__8, dtb__9) -> { f_Repr_rpBinders = v_kcZero; f_Repr_rpValues = ((v_kcBump Vuna_dIr_dKinds.C_IrKind_KMissing) v_kcZero); f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 1; f_Repr_rpMissOther = 0 }
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__10) -> { f_Repr_rpBinders = v_kcZero; f_Repr_rpValues = ((v_kcBump Vuna_dIr_dKinds.C_IrKind_KMissing) v_kcZero); f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 1; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 }
  | _ -> { f_Repr_rpBinders = v_kcZero; f_Repr_rpValues = ((v_kcBump Vuna_dIr_dKinds.C_IrKind_KMissing) v_kcZero); f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 1 }
))

# 189 "Vuna/Ir/Repr.vuna"
let rec v_walkList = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((((v_walkListGo decls) defs) env) xs) v_rpEmpty))
# 193 "Vuna/Ir/Repr.vuna"
and v_walkListGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc4 : t_Repr) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (((((v_walkListGo mc0) mc1) mc2) dtb__12) ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__11)) mc4))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 199 "Vuna/Ir/Repr.vuna"
and v_walkFields = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((((v_walkFieldsGo decls) defs) env) fields) v_rpEmpty))
# 203 "Vuna/Ir/Repr.vuna"
and v_walkFieldsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : t_Repr) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (((((v_walkFieldsGo mc0) mc1) mc2) dtb__14) ((v_rpAdd ((((v_walk mc0) mc1) mc2) (B_dData_dTuple_dOps.v_secondOf dtb__13))) mc4))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))
# 209 "Vuna/Ir/Repr.vuna"
and v_walkAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc4 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (let bound = ((((((v_altEnvGo mc0) mc3) (dtb__15).Vuna_dIr_dModel.f_IrAlt_irAltCtor) (dtb__15).Vuna_dIr_dModel.f_IrAlt_irAltBinders) 0) { f_Bind_nbEnv = mc2; f_Bind_nbCounts = v_kcZero; f_Bind_nbMissing = 0 }) in (let bodyWalk = ((((v_walk mc0) mc1) (bound).f_Bind_nbEnv) (dtb__15).Vuna_dIr_dModel.f_IrAlt_irAltBody) in ((v_rpAdd { f_Repr_rpBinders = (bound).f_Bind_nbCounts; f_Repr_rpValues = v_kcZero; f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = (bound).f_Bind_nbMissing; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 }) bodyWalk)))
  | B_dData_dMaybe.C_Maybe_Nothing -> v_rpEmpty
  | _ -> failwith "DT: impossible branch"
))
# 218 "Vuna/Ir/Repr.vuna"
and v_walkAlts = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> ((((((v_walkAltsGo decls) defs) env) caseTy) alts) v_rpEmpty))
# 222 "Vuna/Ir/Repr.vuna"
and v_walkAltsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc4 : Vuna_dIr_dModel.t_IrAlt Core.t_List) (mc5 : t_Repr) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> ((((((v_walkAltsGo mc0) mc1) mc2) mc3) dtb__17) ((v_rpAdd (((((v_walkAlt mc0) mc1) mc2) mc3) (B_dData_dMaybe.C_Maybe_Just (dtb__16)))) mc5))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 228 "Vuna/Ir/Repr.vuna"
and v_walkNatAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (let bound = ((((v_bindAll mc0) (dtb__18).Vuna_dIr_dModel.f_IrAlt_irAltBinders) (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dKinds.C_IrKind_KInt))) mc2) in (let bodyWalk = ((((v_walk mc0) mc1) (bound).f_Bind_nbEnv) (dtb__18).Vuna_dIr_dModel.f_IrAlt_irAltBody) in ((v_rpAdd { f_Repr_rpBinders = (bound).f_Bind_nbCounts; f_Repr_rpValues = v_kcZero; f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = (bound).f_Bind_nbMissing; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 }) bodyWalk)))
  | B_dData_dMaybe.C_Maybe_Nothing -> v_rpEmpty
  | _ -> failwith "DT: impossible branch"
))
# 243 "Vuna/Ir/Repr.vuna"
and v_walk = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (let kids = ((((v_kidsOf decls) defs) env) ir) in (let ownB = (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__20, dtb__21, dtb__22) -> (let bound = ((((v_bindAll decls) dtb__20) B_dData_dMaybe.C_Maybe_Nothing) env) in { f_Repr_rpBinders = (bound).f_Bind_nbCounts; f_Repr_rpValues = v_kcZero; f_Repr_rpMissLam = (bound).f_Bind_nbMissing; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 })
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__23, dtb__24, dtb__25) -> (let bound = ((((v_bindAll decls) dtb__23) ((((Vuna_dIr_dKinds.v_irKindOfValue decls) defs) env) dtb__24)) env) in { f_Repr_rpBinders = (bound).f_Bind_nbCounts; f_Repr_rpValues = v_kcZero; f_Repr_rpMissLam = 0; f_Repr_rpMissLet = (bound).f_Bind_nbMissing; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 })
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__26) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__27) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__28, dtb__29, dtb__30, dtb__31) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__32, dtb__33, dtb__34, dtb__35) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__36, dtb__37, dtb__38, dtb__39) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__40) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__41, dtb__42) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__43, dtb__44, dtb__45) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__46) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__47) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__48) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__49) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__50, dtb__51, dtb__52) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__53) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__54, dtb__55, dtb__56) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__57, dtb__58, dtb__59, dtb__60) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__61, dtb__62, dtb__63, dtb__64, dtb__65) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__66) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__67, dtb__68, dtb__69, dtb__70, dtb__71) -> v_rpEmpty
  | _ -> failwith "DT: impossible branch"
) in (let ownV = (match ((((Vuna_dIr_dKinds.v_irKindOfValue decls) defs) env) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (if (Vuna_dIr_dKinds.v_irKindIsMissing dtb__19) then (v_missingValueWalk ir) else { f_Repr_rpBinders = v_kcZero; f_Repr_rpValues = ((v_kcBump dtb__19) v_kcZero); f_Repr_rpMissLam = 0; f_Repr_rpMissLet = 0; f_Repr_rpMissAlt = 0; f_Repr_rpMissVar = 0; f_Repr_rpMissApp = 0; f_Repr_rpMissOther = 0 })
  | B_dData_dMaybe.C_Maybe_Nothing -> v_rpEmpty
  | _ -> failwith "DT: impossible branch"
) in ((v_rpAdd ((v_rpAdd ownB) ownV)) kids)))))
# 287 "Vuna/Ir/Repr.vuna"
and v_kidsOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (int, Vuna_dIr_dKinds.t_IrKind) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__72, dtb__73, dtb__74, dtb__75, dtb__76) -> ((((v_walk mc0) mc1) mc2) dtb__76)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__77) -> ((((v_walkList mc0) mc1) mc2) dtb__77)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__78)) ((v_rpAdd ((((v_walkNatAlt mc0) mc1) mc2) dtb__80)) ((v_rpAdd ((((v_walkNatAlt mc0) mc1) mc2) dtb__81)) ((((v_walkNatAlt mc0) mc1) mc2) dtb__82))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__83, dtb__84, dtb__85, dtb__86) -> ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__85)) (((((v_walkAlts mc0) mc1) mc2) dtb__83) dtb__86))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__87, dtb__88, dtb__89) -> ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__87)) ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__88)) ((((v_walk mc0) mc1) mc2) dtb__89)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__90) -> ((((v_walk mc0) mc1) mc2) dtb__90)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__91, dtb__92, dtb__93) -> ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__92)) ((((v_walk mc0) mc1) mc2) dtb__93))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__94, dtb__95, dtb__96) -> (let bound = ((((v_bindAll mc0) dtb__94) B_dData_dMaybe.C_Maybe_Nothing) mc2) in ((((v_walk mc0) mc1) (bound).f_Bind_nbEnv) dtb__96))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__97, dtb__98, dtb__99) -> (let bound = ((((v_bindAll mc0) dtb__97) ((((Vuna_dIr_dKinds.v_irKindOfValue mc0) mc1) mc2) dtb__98)) mc2) in ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__98)) ((((v_walk mc0) mc1) (bound).f_Bind_nbEnv) dtb__99)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__100) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__101) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__102) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__103) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__104, dtb__105, dtb__106) -> ((((v_walk mc0) mc1) mc2) dtb__106)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__107, dtb__108) -> ((((v_walkList mc0) mc1) mc2) dtb__108)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__109) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__110, dtb__111, dtb__112, dtb__113) -> ((v_rpAdd ((((v_walk mc0) mc1) mc2) dtb__110)) ((((v_walkFields mc0) mc1) mc2) dtb__112))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__114, dtb__115, dtb__116, dtb__117) -> ((((v_walk mc0) mc1) mc2) dtb__114)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__118, dtb__119, dtb__120, dtb__121) -> ((((v_walkList mc0) mc1) mc2) dtb__121)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__122) -> v_rpEmpty
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__123) -> v_rpEmpty
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vuna/Ir/Repr.vuna"
let rec v_walkDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__124, dtb__125) -> (match dtb__124 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__126, dtb__127, dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133) -> ((v_rpAdd ((((v_walk mc0) mc1) Core.C_List_Nil) dtb__130)) (((v_walkDefs mc0) mc1) dtb__125))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> v_rpEmpty
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Ir/Repr.vuna"
let v_reprOfDefs = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_walkDefs decls) defs) defs))

# 23 "Vuna/Ir/Repr.vuna"
let v_kcInt = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__134; f_KindCounts_kcFloat = dtb__135; f_KindCounts_kcBool = dtb__136; f_KindCounts_kcStr = dtb__137; f_KindCounts_kcRef = dtb__138; f_KindCounts_kcOpaque = dtb__139; f_KindCounts_kcMissing = dtb__140; f_KindCounts_kcVar = dtb__141; f_KindCounts_kcSymbol = dtb__142 } -> dtb__134
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Ir/Repr.vuna"
let v_kcFloat = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__143; f_KindCounts_kcFloat = dtb__144; f_KindCounts_kcBool = dtb__145; f_KindCounts_kcStr = dtb__146; f_KindCounts_kcRef = dtb__147; f_KindCounts_kcOpaque = dtb__148; f_KindCounts_kcMissing = dtb__149; f_KindCounts_kcVar = dtb__150; f_KindCounts_kcSymbol = dtb__151 } -> dtb__144
  | _ -> failwith "DT: impossible branch"
))

# 25 "Vuna/Ir/Repr.vuna"
let v_kcBool = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__152; f_KindCounts_kcFloat = dtb__153; f_KindCounts_kcBool = dtb__154; f_KindCounts_kcStr = dtb__155; f_KindCounts_kcRef = dtb__156; f_KindCounts_kcOpaque = dtb__157; f_KindCounts_kcMissing = dtb__158; f_KindCounts_kcVar = dtb__159; f_KindCounts_kcSymbol = dtb__160 } -> dtb__154
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Ir/Repr.vuna"
let v_kcStr = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__161; f_KindCounts_kcFloat = dtb__162; f_KindCounts_kcBool = dtb__163; f_KindCounts_kcStr = dtb__164; f_KindCounts_kcRef = dtb__165; f_KindCounts_kcOpaque = dtb__166; f_KindCounts_kcMissing = dtb__167; f_KindCounts_kcVar = dtb__168; f_KindCounts_kcSymbol = dtb__169 } -> dtb__164
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Ir/Repr.vuna"
let v_kcRef = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__170; f_KindCounts_kcFloat = dtb__171; f_KindCounts_kcBool = dtb__172; f_KindCounts_kcStr = dtb__173; f_KindCounts_kcRef = dtb__174; f_KindCounts_kcOpaque = dtb__175; f_KindCounts_kcMissing = dtb__176; f_KindCounts_kcVar = dtb__177; f_KindCounts_kcSymbol = dtb__178 } -> dtb__174
  | _ -> failwith "DT: impossible branch"
))

# 28 "Vuna/Ir/Repr.vuna"
let v_kcOpaque = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__179; f_KindCounts_kcFloat = dtb__180; f_KindCounts_kcBool = dtb__181; f_KindCounts_kcStr = dtb__182; f_KindCounts_kcRef = dtb__183; f_KindCounts_kcOpaque = dtb__184; f_KindCounts_kcMissing = dtb__185; f_KindCounts_kcVar = dtb__186; f_KindCounts_kcSymbol = dtb__187 } -> dtb__184
  | _ -> failwith "DT: impossible branch"
))

# 29 "Vuna/Ir/Repr.vuna"
let v_kcMissing = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__188; f_KindCounts_kcFloat = dtb__189; f_KindCounts_kcBool = dtb__190; f_KindCounts_kcStr = dtb__191; f_KindCounts_kcRef = dtb__192; f_KindCounts_kcOpaque = dtb__193; f_KindCounts_kcMissing = dtb__194; f_KindCounts_kcVar = dtb__195; f_KindCounts_kcSymbol = dtb__196 } -> dtb__194
  | _ -> failwith "DT: impossible branch"
))

# 30 "Vuna/Ir/Repr.vuna"
let v_kcVar = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__197; f_KindCounts_kcFloat = dtb__198; f_KindCounts_kcBool = dtb__199; f_KindCounts_kcStr = dtb__200; f_KindCounts_kcRef = dtb__201; f_KindCounts_kcOpaque = dtb__202; f_KindCounts_kcMissing = dtb__203; f_KindCounts_kcVar = dtb__204; f_KindCounts_kcSymbol = dtb__205 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Ir/Repr.vuna"
let v_kcSymbol = (fun (p : t_KindCounts) -> (match p with
  | { f_KindCounts_kcInt = dtb__206; f_KindCounts_kcFloat = dtb__207; f_KindCounts_kcBool = dtb__208; f_KindCounts_kcStr = dtb__209; f_KindCounts_kcRef = dtb__210; f_KindCounts_kcOpaque = dtb__211; f_KindCounts_kcMissing = dtb__212; f_KindCounts_kcVar = dtb__213; f_KindCounts_kcSymbol = dtb__214 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Ir/Repr.vuna"
let v_rpBinders = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__215; f_Repr_rpValues = dtb__216; f_Repr_rpMissLam = dtb__217; f_Repr_rpMissLet = dtb__218; f_Repr_rpMissAlt = dtb__219; f_Repr_rpMissVar = dtb__220; f_Repr_rpMissApp = dtb__221; f_Repr_rpMissOther = dtb__222 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Ir/Repr.vuna"
let v_rpValues = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__223; f_Repr_rpValues = dtb__224; f_Repr_rpMissLam = dtb__225; f_Repr_rpMissLet = dtb__226; f_Repr_rpMissAlt = dtb__227; f_Repr_rpMissVar = dtb__228; f_Repr_rpMissApp = dtb__229; f_Repr_rpMissOther = dtb__230 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Ir/Repr.vuna"
let v_rpMissLam = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__231; f_Repr_rpValues = dtb__232; f_Repr_rpMissLam = dtb__233; f_Repr_rpMissLet = dtb__234; f_Repr_rpMissAlt = dtb__235; f_Repr_rpMissVar = dtb__236; f_Repr_rpMissApp = dtb__237; f_Repr_rpMissOther = dtb__238 } -> dtb__233
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Ir/Repr.vuna"
let v_rpMissLet = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__239; f_Repr_rpValues = dtb__240; f_Repr_rpMissLam = dtb__241; f_Repr_rpMissLet = dtb__242; f_Repr_rpMissAlt = dtb__243; f_Repr_rpMissVar = dtb__244; f_Repr_rpMissApp = dtb__245; f_Repr_rpMissOther = dtb__246 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Ir/Repr.vuna"
let v_rpMissAlt = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__247; f_Repr_rpValues = dtb__248; f_Repr_rpMissLam = dtb__249; f_Repr_rpMissLet = dtb__250; f_Repr_rpMissAlt = dtb__251; f_Repr_rpMissVar = dtb__252; f_Repr_rpMissApp = dtb__253; f_Repr_rpMissOther = dtb__254 } -> dtb__251
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Ir/Repr.vuna"
let v_rpMissVar = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__255; f_Repr_rpValues = dtb__256; f_Repr_rpMissLam = dtb__257; f_Repr_rpMissLet = dtb__258; f_Repr_rpMissAlt = dtb__259; f_Repr_rpMissVar = dtb__260; f_Repr_rpMissApp = dtb__261; f_Repr_rpMissOther = dtb__262 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Ir/Repr.vuna"
let v_rpMissApp = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__263; f_Repr_rpValues = dtb__264; f_Repr_rpMissLam = dtb__265; f_Repr_rpMissLet = dtb__266; f_Repr_rpMissAlt = dtb__267; f_Repr_rpMissVar = dtb__268; f_Repr_rpMissApp = dtb__269; f_Repr_rpMissOther = dtb__270 } -> dtb__269
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Ir/Repr.vuna"
let v_rpMissOther = (fun (p : t_Repr) -> (match p with
  | { f_Repr_rpBinders = dtb__271; f_Repr_rpValues = dtb__272; f_Repr_rpMissLam = dtb__273; f_Repr_rpMissLet = dtb__274; f_Repr_rpMissAlt = dtb__275; f_Repr_rpMissVar = dtb__276; f_Repr_rpMissApp = dtb__277; f_Repr_rpMissOther = dtb__278 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Ir/Repr.vuna"
let v_nbEnv = (fun (p : t_Bind) -> (match p with
  | { f_Bind_nbEnv = dtb__279; f_Bind_nbCounts = dtb__280; f_Bind_nbMissing = dtb__281 } -> dtb__279
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Ir/Repr.vuna"
let v_nbCounts = (fun (p : t_Bind) -> (match p with
  | { f_Bind_nbEnv = dtb__282; f_Bind_nbCounts = dtb__283; f_Bind_nbMissing = dtb__284 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Ir/Repr.vuna"
let v_nbMissing = (fun (p : t_Bind) -> (match p with
  | { f_Bind_nbEnv = dtb__285; f_Bind_nbCounts = dtb__286; f_Bind_nbMissing = dtb__287 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))
