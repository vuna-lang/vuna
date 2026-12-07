open Vuna_runtime
# 20 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let v_severityTag = (fun (mc0 : Base_dDiagnostic.t_Severity) -> (match mc0 with
  | Base_dDiagnostic.C_Severity_SevHelp -> "H"
  | Base_dDiagnostic.C_Severity_SevNote -> "N"
  | Base_dDiagnostic.C_Severity_SevWarning -> "W"
  | Base_dDiagnostic.C_Severity_SevError -> "E"
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let v_tagPart = (fun (s : string) -> (String.concat "" [(string_of_int (String.length s)); ":"; s]))

# 42 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let v_spanPart = (fun (mc0 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (String.concat "" ["1:"; (v_tagPart (dtb__0).Base_dLoc.f_Span_spanFile); ":"; (string_of_int (dtb__0).Base_dLoc.f_Span_spanStartLine); ":"; (string_of_int (dtb__0).Base_dLoc.f_Span_spanStartCol); ":"; (string_of_int (dtb__0).Base_dLoc.f_Span_spanEndLine); ","])
  | B_dData_dMaybe.C_Maybe_Nothing -> "0,"
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let rec v_spansKey = (fun (mc0 : Base_dDiagnostic.t_Label Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1, dtb__2) -> ((v_spanPart (dtb__1).Base_dDiagnostic.f_Label_labelSpan) ^ (v_spansKey dtb__2))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let v_diagKey = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (String.concat "" [(v_severityTag (d).Base_dDiagnostic.f_Diagnostic_diagSeverity); "|"; (v_tagPart (d).Base_dDiagnostic.f_Diagnostic_diagCode); "|"; (v_tagPart (d).Base_dDiagnostic.f_Diagnostic_diagMessage); "|"; (v_spansKey (d).Base_dDiagnostic.f_Diagnostic_diagLabels)]))

# 52 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let rec v_dedupeGo = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__3, dtb__4) -> (let key = (v_diagKey dtb__3) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> (((v_dedupeGo dtb__4) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeGo dtb__4) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) key) true) mc1)) (Vuna_dCore.C_List__x58__x58_ (dtb__3, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Base/Diagnostic/Dedupe.vuna"
let v_dedupeWarnings = (fun (ds : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) -> (((v_dedupeGo ds) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil))
