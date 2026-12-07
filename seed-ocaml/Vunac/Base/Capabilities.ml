open Vuna_runtime
type t_Capability = C_Capability_CapAvailable | C_Capability_CapUnavailable

# 44 "Vunac/Base/Capabilities.vuna"
let v_wasmCapabilityOf = (fun (mc0 : Base_dIntrinsics.t_BuiltinEffectKind) -> (match mc0 with
  | Base_dIntrinsics.C_BuiltinEffectKind_BkTty -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkStdin -> C_Capability_CapUnavailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkProcess -> C_Capability_CapUnavailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkEnv -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkClock -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkFs -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkConsole -> C_Capability_CapAvailable
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vunac/Base/Capabilities.vuna"
let v_nativeCapabilityOf = (fun (mc0 : Base_dIntrinsics.t_BuiltinEffectKind) -> (match mc0 with
  | Base_dIntrinsics.C_BuiltinEffectKind_BkTty -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkStdin -> C_Capability_CapUnavailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkProcess -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkEnv -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkClock -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkFs -> C_Capability_CapAvailable
  | Base_dIntrinsics.C_BuiltinEffectKind_BkConsole -> C_Capability_CapAvailable
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vunac/Base/Capabilities.vuna"
let v_targetCapabilityOf = (fun (mc0 : string) (mc1 : Base_dIntrinsics.t_BuiltinEffectKind) -> (if (mc0 = "wasm") then (v_wasmCapabilityOf mc1) else (if (mc0 = "native") then (v_nativeCapabilityOf mc1) else C_Capability_CapAvailable)))

# 30 "Vunac/Base/Capabilities.vuna"
let v_capabilityOf = (fun (target : string) (tag : string) -> (match (Base_dIntrinsics.v_builtinKindOfTag tag) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> ((v_targetCapabilityOf target) dtb__0)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_Capability_CapAvailable
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vunac/Base/Capabilities.vuna"
let v_isUnavailable = (fun (mc0 : t_Capability) -> (match mc0 with
  | C_Capability_CapAvailable -> false
  | C_Capability_CapUnavailable -> true
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Base/Capabilities.vuna"
let[@tail_mod_cons] rec v_rowCapabilityWarnings = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1, dtb__2) -> (if (v_isUnavailable ((v_capabilityOf mc0) dtb__1)) then (Core.C_List__x58__x58_ (((Base_dErrorCatalog_dUsage.v_targetEffectWarn mc0) dtb__1), ((v_rowCapabilityWarnings mc0) dtb__2))) else ((v_rowCapabilityWarnings mc0) dtb__2))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
