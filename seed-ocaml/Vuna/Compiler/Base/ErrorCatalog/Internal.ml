open Vuna_runtime
type t_IcError = C_IcError_FuelExhausted of (string) | C_IcError_InvariantViolated of (string)
and t_IcCode = C_IcCode_IC_uFuelExhausted | C_IcCode_IC_uInvariantViolated
and t_IcEntry = { f_IcEntry_icEntryCode : string; f_IcEntry_icEntryTemplate : string; f_IcEntry_icEntryDesc : string }

# 21 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Internal_x36_46_x36_IcCode = (B_dClass_dShow.C_Show_Show ((fun sx -> (match sx with
  | C_IcCode_IC_uFuelExhausted -> "IC_FuelExhausted"
  | C_IcCode_IC_uInvariantViolated -> "IC_InvariantViolated"
  | _ -> failwith "DT: impossible branch"
))))

# 21 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Internal_x36_46_x36_IcCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_IcCode_IC_uFuelExhausted, (B_dData_dList.C_List__x58__x58_ (C_IcCode_IC_uInvariantViolated, B_dData_dList.C_List_Nil))))))

# 30 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icCodeText = (fun (c : t_IcCode) -> ((B_dClass_dShow.v_show v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Internal_x36_46_x36_IcCode) c))

# 34 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icCodeOf = (fun (mc0 : t_IcError) -> (match mc0 with
  | C_IcError_InvariantViolated (dtb__0) -> C_IcCode_IC_uInvariantViolated
  | C_IcError_FuelExhausted (dtb__1) -> C_IcCode_IC_uFuelExhausted
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icCode = (fun (e : t_IcError) -> (v_icCodeText (v_icCodeOf e)))

# 45 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icTemplate = (fun (mc0 : t_IcCode) -> (match mc0 with
  | C_IcCode_IC_uInvariantViolated -> "internal invariant violated: <0>"
  | C_IcCode_IC_uFuelExhausted -> "<0> ran out of fuel (compiler invariant: the phase must make progress)"
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icDesc = (fun (mc0 : t_IcCode) -> (match mc0 with
  | C_IcCode_IC_uInvariantViolated -> "\231\188\150\232\175\145\229\153\168\229\134\133\233\131\168\228\184\141\229\143\152\233\135\143\232\162\171\231\160\180\229\157\143"
  | C_IcCode_IC_uFuelExhausted -> "\233\152\182\230\174\181\231\135\131\230\150\153\232\128\151\229\176\189\239\188\136\231\188\150\232\175\145\229\153\168\228\184\141\229\143\152\233\135\143\239\188\154\233\152\182\230\174\181\229\191\133\233\161\187\230\142\168\232\191\155\239\188\137"
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_allIcCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Internal_x36_46_x36_IcCode)

# 64 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icAll = ((B_dData_dList.v_map (fun (c : t_IcCode) -> { f_IcEntry_icEntryCode = (v_icCodeText c); f_IcEntry_icEntryTemplate = (v_icTemplate c); f_IcEntry_icEntryDesc = (v_icDesc c) })) v_allIcCodes)

# 55 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icEntryCode = (fun (p : t_IcEntry) -> (match p with
  | { f_IcEntry_icEntryCode = dtb__2; f_IcEntry_icEntryTemplate = dtb__3; f_IcEntry_icEntryDesc = dtb__4 } -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icEntryTemplate = (fun (p : t_IcEntry) -> (match p with
  | { f_IcEntry_icEntryCode = dtb__5; f_IcEntry_icEntryTemplate = dtb__6; f_IcEntry_icEntryDesc = dtb__7 } -> dtb__6
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Base/ErrorCatalog/Internal.vuna"
let v_icEntryDesc = (fun (p : t_IcEntry) -> (match p with
  | { f_IcEntry_icEntryCode = dtb__8; f_IcEntry_icEntryTemplate = dtb__9; f_IcEntry_icEntryDesc = dtb__10 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))
