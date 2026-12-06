open Vuna_runtime
type t_WarnError = C_WarnError_WarnBranchAfterCatchAll | C_WarnError_WarnRedundantCtorBranch of (string) | C_WarnError_WarnRedundantLiteralBranch of (string) | C_WarnError_UnusedBinder of (string) | C_WarnError_UnusedDefinition of (string) | C_WarnError_UnusedImport of (string) | C_WarnError_ShadowedBinder of (string) | C_WarnError_TargetEffectUnavailable of (string) * (string)
and t_WarnCode = C_WarnCode_UN_uBranchAfterCatchAll | C_WarnCode_UN_uRedundantCtorBranch | C_WarnCode_UN_uRedundantLiteralBranch | C_WarnCode_UN_uUnusedBinder | C_WarnCode_UN_uUnusedDefinition | C_WarnCode_UN_uUnusedImport | C_WarnCode_UN_uShadowedBinder | C_WarnCode_UN_uTargetEffectUnavailable
and t_WarnEntry = { f_WarnEntry_warnEntryCode : string; f_WarnEntry_warnEntryTemplate : string; f_WarnEntry_warnEntryDesc : string }

# 36 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode = (B_dClass_dShow.C_Show_Show ((fun sx -> (match sx with
  | C_WarnCode_UN_uBranchAfterCatchAll -> "UN_BranchAfterCatchAll"
  | C_WarnCode_UN_uRedundantCtorBranch -> "UN_RedundantCtorBranch"
  | C_WarnCode_UN_uRedundantLiteralBranch -> "UN_RedundantLiteralBranch"
  | C_WarnCode_UN_uUnusedBinder -> "UN_UnusedBinder"
  | C_WarnCode_UN_uUnusedDefinition -> "UN_UnusedDefinition"
  | C_WarnCode_UN_uUnusedImport -> "UN_UnusedImport"
  | C_WarnCode_UN_uShadowedBinder -> "UN_ShadowedBinder"
  | C_WarnCode_UN_uTargetEffectUnavailable -> "UN_TargetEffectUnavailable"
  | _ -> failwith "DT: impossible branch"
))))

# 36 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uBranchAfterCatchAll, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uRedundantCtorBranch, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uRedundantLiteralBranch, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uUnusedBinder, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uUnusedDefinition, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uUnusedImport, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uShadowedBinder, (B_dData_dList.C_List__x58__x58_ (C_WarnCode_UN_uTargetEffectUnavailable, B_dData_dList.C_List_Nil))))))))))))))))))

# 51 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnCodeText = (fun (c : t_WarnCode) -> ((B_dClass_dShow.v_show v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode) c))

# 55 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnCodeOf = (fun (mc0 : t_WarnError) -> (match mc0 with
  | C_WarnError_TargetEffectUnavailable (dtb__0, dtb__1) -> C_WarnCode_UN_uTargetEffectUnavailable
  | C_WarnError_ShadowedBinder (dtb__2) -> C_WarnCode_UN_uShadowedBinder
  | C_WarnError_UnusedImport (dtb__3) -> C_WarnCode_UN_uUnusedImport
  | C_WarnError_UnusedDefinition (dtb__4) -> C_WarnCode_UN_uUnusedDefinition
  | C_WarnError_UnusedBinder (dtb__5) -> C_WarnCode_UN_uUnusedBinder
  | C_WarnError_WarnRedundantLiteralBranch (dtb__6) -> C_WarnCode_UN_uRedundantLiteralBranch
  | C_WarnError_WarnRedundantCtorBranch (dtb__7) -> C_WarnCode_UN_uRedundantCtorBranch
  | C_WarnError_WarnBranchAfterCatchAll -> C_WarnCode_UN_uBranchAfterCatchAll
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnCode = (fun (e : t_WarnError) -> (v_warnCodeText (v_warnCodeOf e)))

# 72 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnTemplate = (fun (mc0 : t_WarnCode) -> (match mc0 with
  | C_WarnCode_UN_uTargetEffectUnavailable -> "target <0> does not fully implement effect <1>: unsupported operations trap at runtime"
  | C_WarnCode_UN_uShadowedBinder -> "binder <0> shadows an outer binder"
  | C_WarnCode_UN_uUnusedImport -> "module <0> is imported but never used"
  | C_WarnCode_UN_uUnusedDefinition -> "definition <0> is never used"
  | C_WarnCode_UN_uUnusedBinder -> "binder <0> is never used"
  | C_WarnCode_UN_uRedundantLiteralBranch -> "redundant literal branch: <0> is already covered by an earlier branch"
  | C_WarnCode_UN_uRedundantCtorBranch -> "redundant constructor branch: <0> is already covered by an earlier branch"
  | C_WarnCode_UN_uBranchAfterCatchAll -> "unreachable branch: a catch-all precedes it"
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnDesc = (fun (mc0 : t_WarnCode) -> (match mc0 with
  | C_WarnCode_UN_uTargetEffectUnavailable -> "\231\155\174\230\160\135\228\184\141\229\174\158\231\142\176\229\133\165\229\143\163\232\161\140\229\163\176\230\152\142\231\154\132\229\134\133\229\187\186\230\149\136\229\186\148"
  | C_WarnCode_UN_uShadowedBinder -> "\233\129\174\232\148\189\229\164\150\229\177\130\229\144\140\229\144\141 binder"
  | C_WarnCode_UN_uUnusedImport -> "\230\156\170\228\189\191\231\148\168\231\154\132\229\175\188\229\133\165"
  | C_WarnCode_UN_uUnusedDefinition -> "\230\156\170\228\189\191\231\148\168\231\154\132\229\174\154\228\185\137"
  | C_WarnCode_UN_uUnusedBinder -> "\230\156\170\228\189\191\231\148\168\231\154\132 binder"
  | C_WarnCode_UN_uRedundantLiteralBranch -> "\229\134\151\228\189\153\229\173\151\233\157\162\233\135\143\229\136\134\230\148\175"
  | C_WarnCode_UN_uRedundantCtorBranch -> "\229\134\151\228\189\153\230\158\132\233\128\160\229\173\144\229\136\134\230\148\175"
  | C_WarnCode_UN_uBranchAfterCatchAll -> "\229\133\156\229\186\149\229\136\134\230\148\175\228\185\139\229\144\142\231\154\132\229\136\134\230\148\175\228\184\141\229\143\175\232\190\190"
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnMsg = (fun (e : t_WarnError) (args : string B_dData_dVec.t_Vec) -> (let c = (v_warnCodeOf e) in (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevWarning) Base_dDiagnostic.C_Phase_PhUsage) Base_dDiagnostic.C_Category_CatQuantity) (v_warnCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_warnTemplate c)) args))))

# 104 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnDiagAt = (fun (sp : Base_dLoc.t_Span) (e : t_WarnError) (args : string B_dData_dVec.t_Vec) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((v_warnMsg e) args)))

# 108 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnDiagAtMod = (fun (f : (Base_dDiagnostic.t_Diagnostic) -> Base_dDiagnostic.t_Diagnostic) (sp : Base_dLoc.t_Span) (e : t_WarnError) (args : string B_dData_dVec.t_Vec) -> (f (((v_warnDiagAt sp) e) args)))

# 113 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_targetEffectWarn = (fun (target : string) (tag : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevWarning) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) (v_warnCode (C_WarnError_TargetEffectUnavailable (target, tag)))) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_warnTemplate (v_warnCodeOf (C_WarnError_TargetEffectUnavailable (target, tag))))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) tag)) 0) target))))

# 128 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_allWarnCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode)

# 132 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnAll = ((B_dData_dList.v_map (fun (c : t_WarnCode) -> { f_WarnEntry_warnEntryCode = (v_warnCodeText c); f_WarnEntry_warnEntryTemplate = (v_warnTemplate c); f_WarnEntry_warnEntryDesc = (v_warnDesc c) })) v_allWarnCodes)

# 123 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnEntryCode = (fun (p : t_WarnEntry) -> (match p with
  | { f_WarnEntry_warnEntryCode = dtb__8; f_WarnEntry_warnEntryTemplate = dtb__9; f_WarnEntry_warnEntryDesc = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnEntryTemplate = (fun (p : t_WarnEntry) -> (match p with
  | { f_WarnEntry_warnEntryCode = dtb__11; f_WarnEntry_warnEntryTemplate = dtb__12; f_WarnEntry_warnEntryDesc = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Base/ErrorCatalog/Usage.vuna"
let v_warnEntryDesc = (fun (p : t_WarnEntry) -> (match p with
  | { f_WarnEntry_warnEntryCode = dtb__14; f_WarnEntry_warnEntryTemplate = dtb__15; f_WarnEntry_warnEntryDesc = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))
