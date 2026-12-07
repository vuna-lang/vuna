open Vuna_runtime
# 21 "Vunac/Base/Diagnostic/Dedupe.vuna"
let v_severityTag = (fun (mc0 : Base_dDiagnostic.t_Severity) -> (match mc0 with
  | Base_dDiagnostic.C_Severity_SevHelp -> "H"
  | Base_dDiagnostic.C_Severity_SevNote -> "N"
  | Base_dDiagnostic.C_Severity_SevWarning -> "W"
  | Base_dDiagnostic.C_Severity_SevError -> "E"
  | _ -> failwith "DT: impossible branch"
))

# 28 "Vunac/Base/Diagnostic/Dedupe.vuna"
let v_tagPart = (fun (s : string) -> (String.concat "" [(string_of_int (String.length s)); ":"; s]))

# 43 "Vunac/Base/Diagnostic/Dedupe.vuna"
let v_spanPart = (fun (mc0 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (String.concat "" ["1:"; (v_tagPart (dtb__0).Base_dLoc.f_Span_spanFile); ":"; (string_of_int (dtb__0).Base_dLoc.f_Span_spanStartLine); ":"; (string_of_int (dtb__0).Base_dLoc.f_Span_spanStartCol); ":"; (string_of_int (dtb__0).Base_dLoc.f_Span_spanEndLine); ","])
  | B_dData_dMaybe.C_Maybe_Nothing -> "0,"
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vunac/Base/Diagnostic/Dedupe.vuna"
let rec v_spansKey = (fun (mc0 : Base_dDiagnostic.t_Label Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1, dtb__2) -> ((v_spanPart (dtb__1).Base_dDiagnostic.f_Label_labelSpan) ^ (v_spansKey dtb__2))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vunac/Base/Diagnostic/Dedupe.vuna"
let v_diagKey = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (String.concat "" [(v_severityTag (d).Base_dDiagnostic.f_Diagnostic_diagSeverity); "|"; (v_tagPart (d).Base_dDiagnostic.f_Diagnostic_diagCode); "|"; (v_tagPart (d).Base_dDiagnostic.f_Diagnostic_diagMessage); "|"; (v_spansKey (d).Base_dDiagnostic.f_Diagnostic_diagLabels)]))

# 53 "Vunac/Base/Diagnostic/Dedupe.vuna"
let rec v_dedupeGo = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (let key = (v_diagKey dtb__3) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> (((v_dedupeGo dtb__4) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeGo dtb__4) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) true) mc1)) (Core.C_List__x58__x58_ (dtb__3, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vunac/Base/Diagnostic/Dedupe.vuna"
let v_dedupeWarnings = (fun (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (((v_dedupeGo ds) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil))
