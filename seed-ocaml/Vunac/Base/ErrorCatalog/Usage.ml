open Vuna_runtime
type t_WarnError = C_WarnError_WarnBranchAfterCatchAll | C_WarnError_WarnRedundantCtorBranch of (string) | C_WarnError_WarnRedundantLiteralBranch of (string) | C_WarnError_UnusedBinder of (string) | C_WarnError_UnusedDefinition of (string) | C_WarnError_UnusedImport of (string) | C_WarnError_ShadowedBinder of (string) | C_WarnError_TargetEffectUnavailable of (string) * (string) | C_WarnError_CatchAllHidesCtor of (string) * (string)
and t_WarnCode = C_WarnCode_UN_uBranchAfterCatchAll | C_WarnCode_UN_uRedundantCtorBranch | C_WarnCode_UN_uRedundantLiteralBranch | C_WarnCode_UN_uUnusedBinder | C_WarnCode_UN_uUnusedDefinition | C_WarnCode_UN_uUnusedImport | C_WarnCode_UN_uShadowedBinder | C_WarnCode_UN_uTargetEffectUnavailable | C_WarnCode_UN_uCatchAllHidesCtor
and t_WarnEntry = { f_WarnEntry_warnEntryCode : string; f_WarnEntry_warnEntryTemplate : string; f_WarnEntry_warnEntryDesc : string }

# 39 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_Show_u3e145ddacaf73fcb_uVunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode = (Core.C_Show_Show ((fun sx -> (match sx with
  | C_WarnCode_UN_uBranchAfterCatchAll -> "UN_BranchAfterCatchAll"
  | C_WarnCode_UN_uRedundantCtorBranch -> "UN_RedundantCtorBranch"
  | C_WarnCode_UN_uRedundantLiteralBranch -> "UN_RedundantLiteralBranch"
  | C_WarnCode_UN_uUnusedBinder -> "UN_UnusedBinder"
  | C_WarnCode_UN_uUnusedDefinition -> "UN_UnusedDefinition"
  | C_WarnCode_UN_uUnusedImport -> "UN_UnusedImport"
  | C_WarnCode_UN_uShadowedBinder -> "UN_ShadowedBinder"
  | C_WarnCode_UN_uTargetEffectUnavailable -> "UN_TargetEffectUnavailable"
  | C_WarnCode_UN_uCatchAllHidesCtor -> "UN_CatchAllHidesCtor"
  | _ -> failwith "DT: impossible branch"
))))

# 39 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Core.C_List__x58__x58_ (C_WarnCode_UN_uBranchAfterCatchAll, (Core.C_List__x58__x58_ (C_WarnCode_UN_uRedundantCtorBranch, (Core.C_List__x58__x58_ (C_WarnCode_UN_uRedundantLiteralBranch, (Core.C_List__x58__x58_ (C_WarnCode_UN_uUnusedBinder, (Core.C_List__x58__x58_ (C_WarnCode_UN_uUnusedDefinition, (Core.C_List__x58__x58_ (C_WarnCode_UN_uUnusedImport, (Core.C_List__x58__x58_ (C_WarnCode_UN_uShadowedBinder, (Core.C_List__x58__x58_ (C_WarnCode_UN_uTargetEffectUnavailable, (Core.C_List__x58__x58_ (C_WarnCode_UN_uCatchAllHidesCtor, Core.C_List_Nil))))))))))))))))))))

# 56 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnCodeText = (fun (c : t_WarnCode) -> ((Core.v_show v_Show_u3e145ddacaf73fcb_uVunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode) c))

# 60 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnCodeOf = (fun (mc0 : t_WarnError) -> (match mc0 with
  | C_WarnError_CatchAllHidesCtor (dtb__0, dtb__1) -> C_WarnCode_UN_uCatchAllHidesCtor
  | C_WarnError_TargetEffectUnavailable (dtb__2, dtb__3) -> C_WarnCode_UN_uTargetEffectUnavailable
  | C_WarnError_ShadowedBinder (dtb__4) -> C_WarnCode_UN_uShadowedBinder
  | C_WarnError_UnusedImport (dtb__5) -> C_WarnCode_UN_uUnusedImport
  | C_WarnError_UnusedDefinition (dtb__6) -> C_WarnCode_UN_uUnusedDefinition
  | C_WarnError_UnusedBinder (dtb__7) -> C_WarnCode_UN_uUnusedBinder
  | C_WarnError_WarnRedundantLiteralBranch (dtb__8) -> C_WarnCode_UN_uRedundantLiteralBranch
  | C_WarnError_WarnRedundantCtorBranch (dtb__9) -> C_WarnCode_UN_uRedundantCtorBranch
  | C_WarnError_WarnBranchAfterCatchAll -> C_WarnCode_UN_uBranchAfterCatchAll
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnCode = (fun (e : t_WarnError) -> (v_warnCodeText (v_warnCodeOf e)))

# 78 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnTemplate = (fun (mc0 : t_WarnCode) -> (match mc0 with
  | C_WarnCode_UN_uCatchAllHidesCtor -> "catch-all hides missing constructor(s) of <0>: <1>"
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

# 93 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnDesc = (fun (mc0 : t_WarnCode) -> (match mc0 with
  | C_WarnCode_UN_uCatchAllHidesCtor -> "\229\133\156\229\186\149\229\136\134\230\148\175\230\142\169\231\155\150\228\186\134\230\151\143\233\135\140\230\156\170\229\134\153\231\154\132\230\158\132\233\128\160\229\173\144"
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

# 105 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnMsg = (fun (e : t_WarnError) (args : string Core.t_Vec) -> (let c = (v_warnCodeOf e) in (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevWarning) Base_dDiagnostic.C_Phase_PhUsage) Base_dDiagnostic.C_Category_CatQuantity) (v_warnCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_warnTemplate c)) args))))

# 112 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnDiagAt = (fun (sp : Base_dLoc.t_Span) (e : t_WarnError) (args : string Core.t_Vec) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((v_warnMsg e) args)))

# 116 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnDiagAtMod = (fun (f : (Base_dDiagnostic.t_Diagnostic) -> Base_dDiagnostic.t_Diagnostic) (sp : Base_dLoc.t_Span) (e : t_WarnError) (args : string Core.t_Vec) -> (f (((v_warnDiagAt sp) e) args)))

# 121 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_targetEffectWarn = (fun (target : string) (tag : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevWarning) Base_dDiagnostic.C_Phase_PhCodegen) Base_dDiagnostic.C_Category_CatCodegen) (v_warnCode (C_WarnError_TargetEffectUnavailable (target, tag)))) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_warnTemplate (v_warnCodeOf (C_WarnError_TargetEffectUnavailable (target, tag))))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) tag)) 0) target))))

# 136 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_allWarnCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode)

# 140 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnAll = ((B_dData_dList.v_map (fun (c : t_WarnCode) -> { f_WarnEntry_warnEntryCode = (v_warnCodeText c); f_WarnEntry_warnEntryTemplate = (v_warnTemplate c); f_WarnEntry_warnEntryDesc = (v_warnDesc c) })) v_allWarnCodes)

# 131 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnEntryCode = (fun (p : t_WarnEntry) -> (match p with
  | { f_WarnEntry_warnEntryCode = dtb__10; f_WarnEntry_warnEntryTemplate = dtb__11; f_WarnEntry_warnEntryDesc = dtb__12 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnEntryTemplate = (fun (p : t_WarnEntry) -> (match p with
  | { f_WarnEntry_warnEntryCode = dtb__13; f_WarnEntry_warnEntryTemplate = dtb__14; f_WarnEntry_warnEntryDesc = dtb__15 } -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vunac/Base/ErrorCatalog/Usage.vuna"
let v_warnEntryDesc = (fun (p : t_WarnEntry) -> (match p with
  | { f_WarnEntry_warnEntryCode = dtb__16; f_WarnEntry_warnEntryTemplate = dtb__17; f_WarnEntry_warnEntryDesc = dtb__18 } -> dtb__18
  | _ -> failwith "DT: impossible branch"
))
