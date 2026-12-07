open Vuna_runtime
# 24 "app/Vuna/Target/Native/Audit.vuna"
let v_auditErased = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 28 "app/Vuna/Target/Native/Audit.vuna"
let v_auditRuntimeBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (v_auditErased b)))) bs)))

# 44 "app/Vuna/Target/Native/Audit.vuna"
let v_nativeRtTargetOfName = (fun (name : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget dtb__0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 32 "app/Vuna/Target/Native/Audit.vuna"
let v_auditSymSupported = (fun (sym : string) -> (if (if (sym = "&&") then true else (sym = "||")) then true else (if (sym = (Vuna_dIr_dSym.v_irRtSymText Vuna_dIr_dRuntimeContract.v_irRtNatSucc)) then true else (match (v_nativeRtTargetOfName sym) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 51 "app/Vuna/Target/Native/Audit.vuna"
let v_auditRtAppKeys = (fun (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (if (sym = "&&") then true else (sym = "||")) then Core.C_List_Nil else (if (Core.v_not (v_auditSymSupported sym)) then (Core.C_List__x58__x58_ (("symbol " ^ sym), Core.C_List_Nil)) else (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity sym)) then (Core.C_List__x58__x58_ (("rt-app-arity " ^ sym), Core.C_List_Nil)) else Core.C_List_Nil))))

# 62 "app/Vuna/Target/Native/Audit.vuna"
let rec v_auditKeys = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__2, dtb__3, dtb__4, dtb__5, dtb__6) -> ((v_auditKeys mc0) dtb__6)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__7) -> (if (v_auditSymSupported (Vuna_dIr_dSym.v_irRtSymText dtb__7)) then Core.C_List_Nil else (Core.C_List__x58__x58_ (("symbol " ^ (Vuna_dIr_dSym.v_irRtSymText dtb__7)), Core.C_List_Nil)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__8, dtb__9) -> ((B_dData_dList.v_append ((v_auditRtAppKeys (Vuna_dIr_dSym.v_irRtSymText dtb__8)) dtb__9)) ((B_dData_dList.v_concatMap (v_auditKeys mc0)) dtb__9))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__10) -> ((v_auditKeys mc0) dtb__10)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__11, dtb__12, dtb__13) -> ((B_dData_dList.v_append ((v_auditKeys mc0) dtb__12)) ((v_auditKeys mc0) dtb__13))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__14, dtb__15, dtb__16) -> ((v_auditKeys mc0) dtb__16)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__17) -> ((B_dData_dList.v_concatMap (v_auditKeys mc0)) dtb__17)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__18, dtb__19, dtb__20, dtb__21, dtb__22) -> ((B_dData_dList.v_append ((v_auditKeys mc0) dtb__18)) ((B_dData_dList.v_append ((v_auditAltMaybeKeys mc0) dtb__20)) ((B_dData_dList.v_append ((v_auditAltMaybeKeys mc0) dtb__21)) ((v_auditAltMaybeKeys mc0) dtb__22))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__23, dtb__24, dtb__25, dtb__26) -> ((B_dData_dList.v_append ((v_auditKeys mc0) dtb__25)) ((B_dData_dList.v_concatMap (v_auditAltKeys mc0)) dtb__26))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__27, dtb__28, dtb__29, dtb__30) -> ((B_dData_dList.v_append ((v_auditKeys mc0) dtb__27)) ((B_dData_dList.v_concatMap (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> ((v_auditKeys mc0) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) dtb__29))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__31, dtb__32, dtb__33, dtb__34) -> ((v_auditKeys mc0) dtb__31)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__35, dtb__36, dtb__37, dtb__38) -> ((B_dData_dList.v_concatMap (v_auditKeys mc0)) dtb__38)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__39, dtb__40, dtb__41) -> ((B_dData_dList.v_append ((v_auditKeys mc0) dtb__39)) ((B_dData_dList.v_append ((v_auditKeys mc0) dtb__40)) ((v_auditKeys mc0) dtb__41)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__42, dtb__43, dtb__44) -> ((B_dData_dList.v_append ((B_dData_dList.v_append (if ((v_auditRuntimeBinders dtb__42) > 1) then (Core.C_List__x58__x58_ ("multi-binder-let", Core.C_List_Nil)) else Core.C_List_Nil)) ((v_auditKeys mc0) dtb__43))) ((v_auditKeys mc0) dtb__44))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__45, dtb__46, dtb__47) -> ((v_auditKeys mc0) dtb__47)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__48) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__49) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__50) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__51) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__52) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__53) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 96 "app/Vuna/Target/Native/Audit.vuna"
and v_auditAltKeys = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) -> ((v_auditKeys defs) (Vuna_dIr_dModel.v_irAltBodyOf alt)))
# 99 "app/Vuna/Target/Native/Audit.vuna"
and v_auditAltMaybeKeys = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> ((v_auditAltKeys mc0) dtb__54)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 103 "app/Vuna/Target/Native/Audit.vuna"
let v_auditDefKeys = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> ((v_auditKeys defs) dtb__55)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 116 "app/Vuna/Target/Native/Audit.vuna"
let rec v_memKey = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__56, dtb__57) -> (if (mc0 = dtb__56) then true else ((v_memKey mc0) dtb__57))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 112 "app/Vuna/Target/Native/Audit.vuna"
let[@tail_mod_cons] rec v_auditUniq = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (if ((v_memKey dtb__58) dtb__59) then (v_auditUniq dtb__59) else (Core.C_List__x58__x58_ (dtb__58, (v_auditUniq dtb__59))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 121 "app/Vuna/Target/Native/Audit.vuna"
let v_auditPrefixOf = (fun (key : string) -> (match ((B_dData_dString.v_split " ") key) with
  | Core.C_List__x58__x58_ (dtb__60, dtb__61) -> dtb__60
  | Core.C_List_Nil -> key
  | _ -> failwith "DT: impossible branch"
))

# 128 "app/Vuna/Target/Native/Audit.vuna"
let v_auditRestOf = (fun (key : string) -> (match ((B_dData_dString.v_split " ") key) with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (((B_dData_dList.v_foldl (fun (acc : string) (part : string) -> (if ((String.length acc) = 0) then part else (String.concat "" [acc; " "; part])))) "") dtb__63)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 136 "app/Vuna/Target/Native/Audit.vuna"
let v_auditCategories = (Core.C_List__x58__x58_ ("symbol", (Core.C_List__x58__x58_ ("rt-app-arity", (Core.C_List__x58__x58_ ("multi-binder-let", (Core.C_List__x58__x58_ ("effect-bind", Core.C_List_Nil))))))))

# 139 "app/Vuna/Target/Native/Audit.vuna"
let v_auditInCategory = (fun (cat : string) (key : string) -> ((v_auditPrefixOf key) = cat))

# 142 "app/Vuna/Target/Native/Audit.vuna"
let v_auditCategoryExamples = (fun (cat : string) (keys : string Core.t_List) -> ((B_dData_dList.v_take 3) (v_auditUniq ((B_dData_dList.v_map v_auditRestOf) ((B_dData_dList.v_filter (v_auditInCategory cat)) keys)))))

# 146 "app/Vuna/Target/Native/Audit.vuna"
let v_auditExamplesText = (fun (cat : string) (keys : string Core.t_List) -> (match ((v_auditCategoryExamples cat) keys) with
  | Core.C_List_Nil -> ""
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (String.concat "" [" ("; (((B_dData_dList.v_foldl (fun (acc : string) (e : string) -> (String.concat "" [acc; ", "; e]))) dtb__64) dtb__65); ")"])
  | _ -> failwith "DT: impossible branch"
))

# 152 "app/Vuna/Target/Native/Audit.vuna"
let v_auditCategoryLine = (fun (cat : string) (keys : string Core.t_List) -> (let hits = ((B_dData_dList.v_filter (v_auditInCategory cat)) keys) in (if ((B_dData_dList.v_length hits) = 0) then "" else (String.concat "" ["    "; cat; " x"; (string_of_int (B_dData_dList.v_length hits)); ((v_auditExamplesText cat) keys)]))))

# 163 "app/Vuna/Target/Native/Audit.vuna"
let v_nativeAuditLines = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let keys = ((B_dData_dList.v_concatMap (v_auditDefKeys defs)) defs) in (let uniqs = (v_auditUniq keys) in (let catLines = ((B_dData_dList.v_filter (fun (l : string) -> ((String.length l) > 0))) ((B_dData_dList.v_map (fun (c : string) -> ((v_auditCategoryLine c) keys))) v_auditCategories)) in (if ((B_dData_dList.v_length keys) = 0) then Core.C_List_Nil else ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((String.concat "" ["  native audit: "; (string_of_int (B_dData_dList.v_length keys)); " unsupported reference(s), "; (string_of_int (B_dData_dList.v_length uniqs)); " kind(s)"]), Core.C_List_Nil))) catLines))))))

# 177 "app/Vuna/Target/Native/Audit.vuna"
let v_nativeAuditEnrich = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeErr) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_NativeErr_NativeInternal (dtb__66) -> mc0
  | Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__67) -> (let lines = (v_nativeAuditLines mc1) in (if ((B_dData_dList.v_length lines) = 0) then mc0 else (Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ((String.concat "" [dtb__67; "\n"; (((B_dData_dList.v_foldl (fun (acc : string) (l : string) -> (String.concat "" [acc; "\n"; l]))) "") lines)])))))
  | _ -> failwith "DT: impossible branch"
))
