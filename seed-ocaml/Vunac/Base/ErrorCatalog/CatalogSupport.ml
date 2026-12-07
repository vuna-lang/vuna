open Vuna_runtime
# 19 "Vunac/Base/ErrorCatalog/CatalogSupport.vuna"
let v_diagBody = (fun (template : string) (args : string Core.t_Vec) -> ((B_dData_dVec.v_substTemplate template) args))

# 23 "Vunac/Base/ErrorCatalog/CatalogSupport.vuna"
let v_mkDiag = (fun (sev : Base_dDiagnostic.t_Severity) (phase : Base_dDiagnostic.t_Phase) (cat : Base_dDiagnostic.t_Category) (code : string) (msg : string) -> (((((Base_dDiagnostic.v_diagNoLoc sev) phase) cat) code) msg))

# 27 "Vunac/Base/ErrorCatalog/CatalogSupport.vuna"
let v_withDiagSpan = (fun (sp : Base_dLoc.t_Span) (d : Base_dDiagnostic.t_Diagnostic) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) d))

# 31 "Vunac/Base/ErrorCatalog/CatalogSupport.vuna"
let v_withDiagDef = (fun (msp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (name : string) (d : Base_dDiagnostic.t_Diagnostic) -> (((Base_dDiagnostic.v_withContext msp) name) d))

# 36 "Vunac/Base/ErrorCatalog/CatalogSupport.vuna"
let rec v_concatLists = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> ((B_dData_dList.v_append dtb__0) (v_concatLists dtb__1))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
