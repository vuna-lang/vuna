open Vuna_runtime
type t_CgError = C_CgError_DependencyCycle | C_CgError_InterpCannotExecuteEffects | C_CgError_NoMain | C_CgError_TypeUsedAtRuntime | C_CgError_AxiomAtRuntime of (string) | C_CgError_ListBridgeRequired of (string) | C_CgError_MainNotValue of (string) | C_CgError_RecursiveValueDefinition of (string) | C_CgError_TypeLevelBindingRuntime of (string) | C_CgError_TypeLevelNameRuntime of (string) | C_CgError_UnsolvedMetavarRuntime of (string) | C_CgError_RuntimeSymbolUnsupported of (string) * (string)
and t_CgCode = C_CgCode_CG_uDependencyCycle | C_CgCode_CG_uInterpCannotExecuteEffects | C_CgCode_CG_uNoMain | C_CgCode_CG_uTypeUsedAtRuntime | C_CgCode_CG_uAxiomAtRuntime | C_CgCode_CG_uListBridgeRequired | C_CgCode_CG_uMainNotValue | C_CgCode_CG_uRecursiveValueDefinition | C_CgCode_CG_uTypeLevelBindingRuntime | C_CgCode_CG_uTypeLevelNameRuntime | C_CgCode_CG_uUnsolvedMetavarRuntime | C_CgCode_CG_uRuntimeSymbolUnsupported
and t_CgEntry = { f_CgEntry_cgEntryCode : string; f_CgEntry_cgEntryTemplate : string; f_CgEntry_cgEntryDesc : string }

# 39 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Codegen_x36_46_x36_CgCode = (Vuna_dCore.C_Show_Show ((fun sx -> (match sx with
  | C_CgCode_CG_uDependencyCycle -> "CG_DependencyCycle"
  | C_CgCode_CG_uInterpCannotExecuteEffects -> "CG_InterpCannotExecuteEffects"
  | C_CgCode_CG_uNoMain -> "CG_NoMain"
  | C_CgCode_CG_uTypeUsedAtRuntime -> "CG_TypeUsedAtRuntime"
  | C_CgCode_CG_uAxiomAtRuntime -> "CG_AxiomAtRuntime"
  | C_CgCode_CG_uListBridgeRequired -> "CG_ListBridgeRequired"
  | C_CgCode_CG_uMainNotValue -> "CG_MainNotValue"
  | C_CgCode_CG_uRecursiveValueDefinition -> "CG_RecursiveValueDefinition"
  | C_CgCode_CG_uTypeLevelBindingRuntime -> "CG_TypeLevelBindingRuntime"
  | C_CgCode_CG_uTypeLevelNameRuntime -> "CG_TypeLevelNameRuntime"
  | C_CgCode_CG_uUnsolvedMetavarRuntime -> "CG_UnsolvedMetavarRuntime"
  | C_CgCode_CG_uRuntimeSymbolUnsupported -> "CG_RuntimeSymbolUnsupported"
  | _ -> failwith "DT: impossible branch"
))))

# 39 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Codegen_x36_46_x36_CgCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uDependencyCycle, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uInterpCannotExecuteEffects, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uNoMain, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uTypeUsedAtRuntime, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uAxiomAtRuntime, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uListBridgeRequired, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uMainNotValue, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uRecursiveValueDefinition, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uTypeLevelBindingRuntime, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uTypeLevelNameRuntime, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uUnsolvedMetavarRuntime, (Vuna_dCore.C_List__x58__x58_ (C_CgCode_CG_uRuntimeSymbolUnsupported, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))

# 58 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgCodeText = (fun (c : t_CgCode) -> ((Vuna_dCore.v_show v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Codegen_x36_46_x36_CgCode) c))

# 62 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgCodeOf = (fun (mc0 : t_CgError) -> (match mc0 with
  | C_CgError_RuntimeSymbolUnsupported (dtb__0, dtb__1) -> C_CgCode_CG_uRuntimeSymbolUnsupported
  | C_CgError_UnsolvedMetavarRuntime (dtb__2) -> C_CgCode_CG_uUnsolvedMetavarRuntime
  | C_CgError_TypeLevelNameRuntime (dtb__3) -> C_CgCode_CG_uTypeLevelNameRuntime
  | C_CgError_TypeLevelBindingRuntime (dtb__4) -> C_CgCode_CG_uTypeLevelBindingRuntime
  | C_CgError_RecursiveValueDefinition (dtb__5) -> C_CgCode_CG_uRecursiveValueDefinition
  | C_CgError_MainNotValue (dtb__6) -> C_CgCode_CG_uMainNotValue
  | C_CgError_ListBridgeRequired (dtb__7) -> C_CgCode_CG_uListBridgeRequired
  | C_CgError_AxiomAtRuntime (dtb__8) -> C_CgCode_CG_uAxiomAtRuntime
  | C_CgError_TypeUsedAtRuntime -> C_CgCode_CG_uTypeUsedAtRuntime
  | C_CgError_NoMain -> C_CgCode_CG_uNoMain
  | C_CgError_InterpCannotExecuteEffects -> C_CgCode_CG_uInterpCannotExecuteEffects
  | C_CgError_DependencyCycle -> C_CgCode_CG_uDependencyCycle
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgCode = (fun (e : t_CgError) -> (v_cgCodeText (v_cgCodeOf e)))

# 83 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgTemplate = (fun (mc0 : t_CgCode) -> (match mc0 with
  | C_CgCode_CG_uRuntimeSymbolUnsupported -> "runtime symbol <1> is not supported by this target (<0>)"
  | C_CgCode_CG_uUnsolvedMetavarRuntime -> "unsolved metavariable in runtime code<0>"
  | C_CgCode_CG_uTypeLevelNameRuntime -> "type-level name <0> is used at runtime"
  | C_CgCode_CG_uTypeLevelBindingRuntime -> "type-level binding <0> is used at runtime"
  | C_CgCode_CG_uRecursiveValueDefinition -> "top-level value definition <0> cannot be recursive, so make it a function or remove the cycle"
  | C_CgCode_CG_uListBridgeRequired -> "builtin <0> requires the canonical Base.Data.List.List declaration from vuna-base (no base dependency in this package)"
  | C_CgCode_CG_uAxiomAtRuntime -> "axiom <0> cannot be used at runtime (it has no runtime definition)"
  | C_CgCode_CG_uTypeUsedAtRuntime -> "a type is used at runtime"
  | C_CgCode_CG_uNoMain -> "no main definition"
  | C_CgCode_CG_uMainNotValue -> "main does not reduce to a value (stuck at <0>)"
  | C_CgCode_CG_uInterpCannotExecuteEffects -> "interp cannot execute effects (main : Eff [] a), so compile and run the program instead"
  | C_CgCode_CG_uDependencyCycle -> "dependency cycle between runtime definitions"
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgDesc = (fun (mc0 : t_CgCode) -> (match mc0 with
  | C_CgCode_CG_uRuntimeSymbolUnsupported -> "\232\191\144\232\161\140\230\151\182\231\172\166\229\143\183\229\156\168\232\175\165\231\155\174\230\160\135\228\184\138\228\184\141\229\143\175\231\148\168"
  | C_CgCode_CG_uUnsolvedMetavarRuntime -> "\232\191\144\232\161\140\230\151\182\228\187\163\231\160\129\228\184\173\229\173\152\229\156\168\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143"
  | C_CgCode_CG_uTypeLevelNameRuntime -> "\231\177\187\229\158\139\231\186\167\229\144\141\229\173\151\229\135\186\231\142\176\229\156\168\232\191\144\232\161\140\230\151\182"
  | C_CgCode_CG_uTypeLevelBindingRuntime -> "\231\177\187\229\158\139\231\186\167\231\187\145\229\174\154\229\135\186\231\142\176\229\156\168\232\191\144\232\161\140\230\151\182"
  | C_CgCode_CG_uRecursiveValueDefinition -> "\233\128\146\229\189\146\231\187\132\228\184\173\231\154\132\233\155\182\229\143\130\229\128\188\229\174\154\228\185\137\230\151\160\230\179\149\229\174\137\229\133\168\231\148\159\230\136\144"
  | C_CgCode_CG_uMainNotValue -> "main \230\156\170\229\189\146\231\186\166\228\184\186\229\128\188"
  | C_CgCode_CG_uListBridgeRequired -> "\229\134\133\229\187\186\233\156\128\232\166\129 vuna-base \231\154\132 Base.Data.List.List \229\163\176\230\152\142\230\137\141\232\131\189\230\161\165\230\142\165\239\188\140\228\189\134\229\140\133\229\134\133\230\178\161\230\156\137 base \228\190\157\232\181\150"
  | C_CgCode_CG_uAxiomAtRuntime -> "axiom \229\135\186\231\142\176\229\156\168\232\191\144\232\161\140\230\151\182\239\188\136\229\174\131\230\178\161\230\156\137\232\191\144\232\161\140\230\151\182\229\174\154\228\185\137\239\188\137"
  | C_CgCode_CG_uTypeUsedAtRuntime -> "\231\177\187\229\158\139\229\135\186\231\142\176\229\156\168\232\191\144\232\161\140\230\151\182"
  | C_CgCode_CG_uNoMain -> "\229\133\165\229\143\163\231\188\186\229\176\145 main \229\174\154\228\185\137"
  | C_CgCode_CG_uInterpCannotExecuteEffects -> "interp \228\184\141\232\131\189\230\137\167\232\161\140\230\149\136\229\186\148"
  | C_CgCode_CG_uDependencyCycle -> "\232\191\144\232\161\140\230\151\182\229\174\154\228\185\137\233\151\180\228\190\157\232\181\150\230\136\144\231\142\175"
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_allCgCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Codegen_x36_46_x36_CgCode)

# 125 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgAll = ((B_dData_dList.v_map (fun (c : t_CgCode) -> { f_CgEntry_cgEntryCode = (v_cgCodeText c); f_CgEntry_cgEntryTemplate = (v_cgTemplate c); f_CgEntry_cgEntryDesc = (v_cgDesc c) })) v_allCgCodes)

# 131 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgMsg = (fun (e : t_CgError) (args : string Vuna_dCore.t_Vec) -> (let c = (v_cgCodeOf e) in (((((Base_dErrorCatalog_dCatalogSupport.v_mkDiag Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) (v_cgCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_cgTemplate c)) args))))

# 137 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgErr = (fun (e : t_CgError) (args : string Vuna_dCore.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((v_cgMsg e) args))))

# 141 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgErr0 = (fun (e : t_CgError) -> ((v_cgErr e) Vuna_dCore.C_Vec_Nil))

# 145 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgErr1 = (fun (e : t_CgError) (a0 : string) -> ((v_cgErr e) (Vuna_dCore.C_Vec__x58__x58_ (a0, Vuna_dCore.C_Vec_Nil))))

# 149 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgErr2 = (fun (e : t_CgError) (a0 : string) (a1 : string) -> ((v_cgErr e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, Vuna_dCore.C_Vec_Nil))))))

# 153 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgErr0At = (fun (sp : Base_dLoc.t_Span) (e : t_CgError) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((v_cgMsg e) Vuna_dCore.C_Vec_Nil)))))

# 159 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgErrDefAt = (fun (span : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (name : string) (e : t_CgError) (args : string Vuna_dCore.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC ((((Base_dDiagnostic.v_withContext span) name) ((v_cgMsg e) args)))))

# 116 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgEntryCode = (fun (p : t_CgEntry) -> (match p with
  | { f_CgEntry_cgEntryCode = dtb__9; f_CgEntry_cgEntryTemplate = dtb__10; f_CgEntry_cgEntryDesc = dtb__11 } -> dtb__9
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgEntryTemplate = (fun (p : t_CgEntry) -> (match p with
  | { f_CgEntry_cgEntryCode = dtb__12; f_CgEntry_cgEntryTemplate = dtb__13; f_CgEntry_cgEntryDesc = dtb__14 } -> dtb__13
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Base/ErrorCatalog/Codegen.vuna"
let v_cgEntryDesc = (fun (p : t_CgEntry) -> (match p with
  | { f_CgEntry_cgEntryCode = dtb__15; f_CgEntry_cgEntryTemplate = dtb__16; f_CgEntry_cgEntryDesc = dtb__17 } -> dtb__17
  | _ -> failwith "DT: impossible branch"
))
