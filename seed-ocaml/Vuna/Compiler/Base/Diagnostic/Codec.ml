open Vuna_runtime
# 21 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_sevTag = (fun (mc0 : Base_dDiagnostic.t_Severity) -> (match mc0 with
  | Base_dDiagnostic.C_Severity_SevHelp -> 3
  | Base_dDiagnostic.C_Severity_SevNote -> 2
  | Base_dDiagnostic.C_Severity_SevWarning -> 1
  | Base_dDiagnostic.C_Severity_SevError -> 0
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_sevOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Severity_SevError)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Severity_SevWarning)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Severity_SevNote)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Severity_SevHelp)) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 34 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_phaseTag = (fun (mc0 : Base_dDiagnostic.t_Phase) -> (match mc0 with
  | Base_dDiagnostic.C_Phase_PhInternal -> 13
  | Base_dDiagnostic.C_Phase_PhTool -> 12
  | Base_dDiagnostic.C_Phase_PhDriver -> 11
  | Base_dDiagnostic.C_Phase_PhPackage -> 10
  | Base_dDiagnostic.C_Phase_PhCodegen -> 9
  | Base_dDiagnostic.C_Phase_PhUsage -> 8
  | Base_dDiagnostic.C_Phase_PhTermination -> 7
  | Base_dDiagnostic.C_Phase_PhCoverage -> 6
  | Base_dDiagnostic.C_Phase_PhUnify -> 5
  | Base_dDiagnostic.C_Phase_PhElab -> 4
  | Base_dDiagnostic.C_Phase_PhLoad -> 3
  | Base_dDiagnostic.C_Phase_PhResolve -> 2
  | Base_dDiagnostic.C_Phase_PhParse -> 1
  | Base_dDiagnostic.C_Phase_PhLex -> 0
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_phaseOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhLex)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhParse)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhResolve)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhLoad)) else (if (mc0 = 4) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhElab)) else (if (mc0 = 5) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhUnify)) else (if (mc0 = 6) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhCoverage)) else (if (mc0 = 7) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhTermination)) else (if (mc0 = 8) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhUsage)) else (if (mc0 = 9) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhCodegen)) else (if (mc0 = 10) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhPackage)) else (if (mc0 = 11) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhDriver)) else (if (mc0 = 12) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhTool)) else (if (mc0 = 13) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Phase_PhInternal)) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))

# 67 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_catTag = (fun (mc0 : Base_dDiagnostic.t_Category) -> (match mc0 with
  | Base_dDiagnostic.C_Category_CatInternal -> 13
  | Base_dDiagnostic.C_Category_CatTool -> 12
  | Base_dDiagnostic.C_Category_CatPackage -> 11
  | Base_dDiagnostic.C_Category_CatCodegen -> 10
  | Base_dDiagnostic.C_Category_CatClasses -> 9
  | Base_dDiagnostic.C_Category_CatRecords -> 8
  | Base_dDiagnostic.C_Category_CatEffects -> 7
  | Base_dDiagnostic.C_Category_CatQuantity -> 6
  | Base_dDiagnostic.C_Category_CatTermination -> 5
  | Base_dDiagnostic.C_Category_CatCoverage -> 4
  | Base_dDiagnostic.C_Category_CatUniverses -> 3
  | Base_dDiagnostic.C_Category_CatTypes -> 2
  | Base_dDiagnostic.C_Category_CatNames -> 1
  | Base_dDiagnostic.C_Category_CatSyntax -> 0
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_catOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatSyntax)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatNames)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatTypes)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatUniverses)) else (if (mc0 = 4) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatCoverage)) else (if (mc0 = 5) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatTermination)) else (if (mc0 = 6) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatQuantity)) else (if (mc0 = 7) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatEffects)) else (if (mc0 = 8) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatRecords)) else (if (mc0 = 9) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatClasses)) else (if (mc0 = 10) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatCodegen)) else (if (mc0 = 11) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatPackage)) else (if (mc0 = 12) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatTool)) else (if (mc0 = 13) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Category_CatInternal)) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))

# 100 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_styleTag = (fun (mc0 : Base_dDiagnostic.t_LabelStyle) -> (match mc0 with
  | Base_dDiagnostic.C_LabelStyle_LabelContext -> 2
  | Base_dDiagnostic.C_LabelStyle_LabelSecondary -> 1
  | Base_dDiagnostic.C_LabelStyle_LabelPrimary -> 0
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_styleOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_LabelStyle_LabelPrimary)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_LabelStyle_LabelSecondary)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_LabelStyle_LabelContext)) else B_dData_dMaybe.C_Maybe_Nothing))))

# 111 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_applicabilityTag = (fun (mc0 : Base_dDiagnostic.t_Applicability) -> (match mc0 with
  | Base_dDiagnostic.C_Applicability_HasPlaceholder -> 2
  | Base_dDiagnostic.C_Applicability_MaybeIncorrect -> 1
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> 0
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_applicabilityOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Applicability_MachineApplicable)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Applicability_MaybeIncorrect)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Applicability_HasPlaceholder)) else B_dData_dMaybe.C_Maybe_Nothing))))

# 122 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_absentTag = (fun (mc0 : Base_dDiagnostic.t_NoSourceReason) -> (match mc0 with
  | Base_dDiagnostic.C_NoSourceReason_NsInternal -> 3
  | Base_dDiagnostic.C_NoSourceReason_NsPackageGraph -> 2
  | Base_dDiagnostic.C_NoSourceReason_NsToolUsage -> 1
  | Base_dDiagnostic.C_NoSourceReason_NsSynthetic -> 0
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_absentOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_NoSourceReason_NsSynthetic)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_NoSourceReason_NsToolUsage)) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_NoSourceReason_NsPackageGraph)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_NoSourceReason_NsInternal)) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 135 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_stabilityTag = (fun (mc0 : Base_dDiagnostic.t_Stability) -> (match mc0 with
  | Base_dDiagnostic.C_Stability_Volatile -> 1
  | Base_dDiagnostic.C_Stability_Stable -> 0
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_stabilityOfTag = (fun (mc0 : int) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Stability_Stable)) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just (Base_dDiagnostic.C_Stability_Volatile)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 147 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encSpan = (fun (sp : Base_dLoc.t_Span) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (sp).Base_dLoc.f_Span_spanFile) ((Base_dEncoding.v_encInt (sp).Base_dLoc.f_Span_spanStartLine) ((Base_dEncoding.v_encInt (sp).Base_dLoc.f_Span_spanStartCol) ((Base_dEncoding.v_encInt (sp).Base_dLoc.f_Span_spanEndLine) ((Base_dEncoding.v_encInt (sp).Base_dLoc.f_Span_spanEndCol) ((Base_dEncoding.v_encInt (sp).Base_dLoc.f_Span_spanStartOffset) ((Base_dEncoding.v_encInt (sp).Base_dLoc.f_Span_spanEndOffset) acc))))))))

# 165 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let rec v_readCountGo = (fun (fuel : int) (acc : int) (s : string) (i : int) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (i >= (String.length s)) then B_dData_dMaybe.C_Maybe_Nothing else (let d = (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (d = 58) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dEncoding.f_Cur_curS = s; Base_dEncoding.f_Cur_curI = (i + 1) } })) else (if (if (d >= 48) then (d <= 57) else false) then ((((v_readCountGo (fuel - 1)) ((acc * 10) + (d - 48))) s) (i + 1)) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 161 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_readCount = (fun (fuel : int) (acc : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((((v_readCountGo fuel) acc) (c).Base_dEncoding.f_Cur_curS) (c).Base_dEncoding.f_Cur_curI)))

# 176 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decCount = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if ((Base_dEncoding.v_curChar c) = 91) then (((v_readCount (fuel - 1)) 0) (Base_dEncoding.v_curSkip c)) else B_dData_dMaybe.C_Maybe_Nothing))

# 182 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_thenPair = (fun mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__2 } -> ((mc1 dtb__1) dtb__2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decSpan = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (file : string) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b1)) (fun (sl : int) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (sc : int) (b3 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b3)) (fun (el : int) (b4 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b4)) (fun (ec : int) (b5 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b5)) (fun (so : int) (b6 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b6)) (fun (eo : int) (b7 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dLoc.f_Span_spanFile = file; Base_dLoc.f_Span_spanStartLine = sl; Base_dLoc.f_Span_spanStartCol = sc; Base_dLoc.f_Span_spanEndLine = el; Base_dLoc.f_Span_spanEndCol = ec; Base_dLoc.f_Span_spanStartOffset = so; Base_dLoc.f_Span_spanEndOffset = eo }; B_dData_dTuple.f_Tuple2_t2_u1 = b7 })))))))))))))))))

# 186 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encLabel = (fun (l : Base_dDiagnostic.t_Label) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encMaybe v_encSpan) (l).Base_dDiagnostic.f_Label_labelSpan) ((Base_dEncoding.v_encStr (l).Base_dDiagnostic.f_Label_labelText) ((Base_dEncoding.v_encTag (v_styleTag (l).Base_dDiagnostic.f_Label_labelStyle)) (((Base_dEncoding.v_encMaybe v_encSpan) (l).Base_dDiagnostic.f_Label_labelProvenance) acc)))))

# 193 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decLabel = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe v_decSpan) (fuel - 1)) c)) (fun (msp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (text : string) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) b2)) (fun (stag : int) (b3 : Base_dEncoding.t_Cur) -> (match (v_styleOfTag stag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> ((v_thenPair (((Base_dEncoding.v_decMaybe v_decSpan) (fuel - 1)) b3)) (fun (prov : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_Label_labelSpan = msp; Base_dDiagnostic.f_Label_labelText = text; Base_dDiagnostic.f_Label_labelStyle = dtb__3; Base_dDiagnostic.f_Label_labelProvenance = prov }; B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 208 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encEdit = (fun (e : Base_dDiagnostic.t_DiagEdit) (acc : string B_dData_dList.t_List) -> ((v_encSpan (e).Base_dDiagnostic.f_DiagEdit_editSpan) ((Base_dEncoding.v_encStr (e).Base_dDiagnostic.f_DiagEdit_editNewText) acc)))

# 211 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decEdit = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((v_decSpan (fuel - 1)) c)) (fun (sp : Base_dLoc.t_Span) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (t : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_DiagEdit_editSpan = sp; Base_dDiagnostic.f_DiagEdit_editNewText = t }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 217 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encSuggestion = (fun (s : Base_dDiagnostic.t_Suggestion) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (s).Base_dDiagnostic.f_Suggestion_suggestionTitle) ((Base_dEncoding.v_encTag (v_applicabilityTag (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability)) (((Base_dEncoding.v_encList v_encEdit) (s).Base_dDiagnostic.f_Suggestion_suggestionEdits) acc))))

# 223 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decSuggestion = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (title : string) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) b1)) (fun (atag : int) (b2 : Base_dEncoding.t_Cur) -> (match (v_applicabilityOfTag atag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> ((v_thenPair (((Base_dEncoding.v_decList v_decEdit) (fuel - 1)) b2)) (fun (es : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_Suggestion_suggestionTitle = title; Base_dDiagnostic.f_Suggestion_suggestionApplicability = dtb__4; Base_dDiagnostic.f_Suggestion_suggestionEdits = es }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))
  | _ -> failwith "DT: impossible branch"
))))))

# 235 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encCandidate = (fun (cand : Base_dDiagnostic.t_Candidate) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (cand).Base_dDiagnostic.f_Candidate_candidateText) (((Base_dEncoding.v_encMaybe v_encSpan) (cand).Base_dDiagnostic.f_Candidate_candidateSpan) (((Base_dEncoding.v_encMaybe Base_dEncoding.v_encStr) (cand).Base_dDiagnostic.f_Candidate_candidateReason) acc))))

# 241 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decCandidate = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (text : string) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe v_decSpan) (fuel - 1)) b1)) (fun (msp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe Base_dEncoding.v_decStr) (fuel - 1)) b2)) (fun (reason : string B_dData_dMaybe.t_Maybe) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_Candidate_candidateText = text; Base_dDiagnostic.f_Candidate_candidateSpan = msp; Base_dDiagnostic.f_Candidate_candidateReason = reason }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 247 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encCall = (fun (ci : Base_dDiagnostic.t_CallInfo) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (ci).Base_dDiagnostic.f_CallInfo_callCallee) ((Base_dEncoding.v_encStr (ci).Base_dDiagnostic.f_CallInfo_callArg) ((Base_dEncoding.v_encStr (ci).Base_dDiagnostic.f_CallInfo_callRelation) (((Base_dEncoding.v_encMaybe v_encSpan) (ci).Base_dDiagnostic.f_CallInfo_callSpan) acc)))))

# 253 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decCall = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (callee : string) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (arg : string) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b2)) (fun (rel : string) (b3 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe v_decSpan) (fuel - 1)) b3)) (fun (msp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_CallInfo_callCallee = callee; Base_dDiagnostic.f_CallInfo_callArg = arg; Base_dDiagnostic.f_CallInfo_callRelation = rel; Base_dDiagnostic.f_CallInfo_callSpan = msp }; B_dData_dTuple.f_Tuple2_t2_u1 = b4 })))))))))))

# 260 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encField = (fun (mc0 : Base_dDiagnostic.t_DiagField) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Base_dDiagnostic.C_DiagField_FieldNote (dtb__5) -> ((Base_dEncoding.v_encTag 9) ((Base_dEncoding.v_encStr dtb__5) mc1))
  | Base_dDiagnostic.C_DiagField_FieldSpan (dtb__6, dtb__7) -> ((Base_dEncoding.v_encTag 8) ((Base_dEncoding.v_encStr dtb__6) ((v_encSpan dtb__7) mc1)))
  | Base_dDiagnostic.C_DiagField_FieldModule (dtb__8) -> ((Base_dEncoding.v_encTag 7) ((Base_dEncoding.v_encStr dtb__8) mc1))
  | Base_dDiagnostic.C_DiagField_FieldEffect (dtb__9) -> ((Base_dEncoding.v_encTag 6) ((Base_dEncoding.v_encStr dtb__9) mc1))
  | Base_dDiagnostic.C_DiagField_FieldQuantity (dtb__10, dtb__11, dtb__12) -> ((Base_dEncoding.v_encTag 5) ((Base_dEncoding.v_encStr dtb__10) ((Base_dEncoding.v_encInt dtb__11) ((Base_dEncoding.v_encInt dtb__12) mc1))))
  | Base_dDiagnostic.C_DiagField_FieldCall (dtb__13) -> ((Base_dEncoding.v_encTag 4) ((v_encCall dtb__13) mc1))
  | Base_dDiagnostic.C_DiagField_FieldCandidates (dtb__14) -> ((Base_dEncoding.v_encTag 3) (((Base_dEncoding.v_encList v_encCandidate) dtb__14) mc1))
  | Base_dDiagnostic.C_DiagField_FieldName (dtb__15) -> ((Base_dEncoding.v_encTag 2) ((Base_dEncoding.v_encStr dtb__15) mc1))
  | Base_dDiagnostic.C_DiagField_FieldFound (dtb__16) -> ((Base_dEncoding.v_encTag 1) ((Base_dEncoding.v_encStr dtb__16) mc1))
  | Base_dDiagnostic.C_DiagField_FieldExpected (dtb__17) -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__17) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decField = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) c)) (fun (tg : int) (b1 : Base_dEncoding.t_Cur) -> (if (tg = 0) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (s : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldExpected (s)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 1) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (s : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldFound (s)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 2) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (s : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldName (s)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 3) then ((v_thenPair (((Base_dEncoding.v_decList v_decCandidate) (fuel - 1)) b1)) (fun (cs : Base_dDiagnostic.t_Candidate B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldCandidates (cs)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 4) then ((v_thenPair ((v_decCall (fuel - 1)) b1)) (fun (ci : Base_dDiagnostic.t_CallInfo) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldCall (ci)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 5) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (name : string) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (d : int) (b3 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b3)) (fun (o : int) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldQuantity (name, d, o)); B_dData_dTuple.f_Tuple2_t2_u1 = b4 })))))))) else (if (tg = 6) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (s : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldEffect (s)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 7) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (s : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldModule (s)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tg = 8) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (name : string) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair ((v_decSpan (fuel - 1)) b2)) (fun (sp : Base_dLoc.t_Span) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldSpan (name, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))) else (if (tg = 9) then ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (s : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_DiagField_FieldNote (s)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))

# 291 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encOrigin = (fun (mc0 : Base_dDiagnostic.t_Origin) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__18) -> ((Base_dEncoding.v_encTag 1) (((Base_dEncoding.v_encMaybe Base_dEncoding.v_encInt) dtb__18) mc1))
  | Base_dDiagnostic.C_Origin_OriginDirect -> ((Base_dEncoding.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decOrigin = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) c)) (fun (tg : int) (b1 : Base_dEncoding.t_Cur) -> (if (tg = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dDiagnostic.C_Origin_OriginDirect; B_dData_dTuple.f_Tuple2_t2_u1 = b1 })) else (if (tg = 1) then ((v_thenPair (((Base_dEncoding.v_decMaybe Base_dEncoding.v_decInt) (fuel - 1)) b1)) (fun (p : int B_dData_dMaybe.t_Maybe) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dDiagnostic.C_Origin_OriginCascade (p)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 305 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encIce = (fun (mc0 : Base_dDiagnostic.t_IceInfo) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Base_dDiagnostic.f_IceInfo_icePhase = dtb__19; Base_dDiagnostic.f_IceInfo_iceFunction = dtb__20; Base_dDiagnostic.f_IceInfo_iceInvariant = dtb__21; Base_dDiagnostic.f_IceInfo_iceFingerprint = dtb__22; Base_dDiagnostic.f_IceInfo_iceHint = dtb__23 } -> ((Base_dEncoding.v_encTag (v_phaseTag dtb__19)) ((Base_dEncoding.v_encStr dtb__20) ((Base_dEncoding.v_encStr dtb__21) ((Base_dEncoding.v_encStr dtb__22) ((Base_dEncoding.v_encStr dtb__23) mc1)))))
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decIce = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) c)) (fun (pt : int) (b1 : Base_dEncoding.t_Cur) -> (match (v_phaseOfTag pt) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (fn : string) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b2)) (fun (inv : string) (b3 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b3)) (fun (fp : string) (b4 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b4)) (fun (hint : string) (b5 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_IceInfo_icePhase = dtb__24; Base_dDiagnostic.f_IceInfo_iceFunction = fn; Base_dDiagnostic.f_IceInfo_iceInvariant = inv; Base_dDiagnostic.f_IceInfo_iceFingerprint = fp; Base_dDiagnostic.f_IceInfo_iceHint = hint }; B_dData_dTuple.f_Tuple2_t2_u1 = b5 }))))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 318 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decTrace = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) c)) (fun (pt : int) (b1 : Base_dEncoding.t_Cur) -> (match (v_phaseOfTag pt) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (text : string) (b2 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe v_decSpan) (fuel - 1)) b2)) (fun (msp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (b3 : Base_dEncoding.t_Cur) -> ((v_thenPair ((v_decCount (fuel - 1)) b3)) (fun (n : int) (b4 : Base_dEncoding.t_Cur) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_TraceFrame_tracePhase = dtb__25; Base_dDiagnostic.f_TraceFrame_traceText = text; Base_dDiagnostic.f_TraceFrame_traceSpan = msp; Base_dDiagnostic.f_TraceFrame_traceChildren = B_dData_dList.C_List_Nil }; B_dData_dTuple.f_Tuple2_t2_u1 = b4 })) else B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 335 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encTrace = (fun (mc0 : Base_dDiagnostic.t_TraceFrame) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Base_dDiagnostic.f_TraceFrame_tracePhase = dtb__26; Base_dDiagnostic.f_TraceFrame_traceText = dtb__27; Base_dDiagnostic.f_TraceFrame_traceSpan = dtb__28; Base_dDiagnostic.f_TraceFrame_traceChildren = dtb__29 } -> ((Base_dEncoding.v_encTag (v_phaseTag dtb__26)) ((Base_dEncoding.v_encStr dtb__27) (((Base_dEncoding.v_encMaybe v_encSpan) dtb__28) (B_dData_dList.C_List__x58__x58_ ("[0:", mc1)))))
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_mtAbsent = (fun (mc0 : int B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (match (v_absentOfTag dtb__30) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dMaybe.C_Maybe_Just (dtb__31))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let rec v_decDiag = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) c)) (fun (id : int) (b1 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) b1)) (fun (st : int) (b2 : Base_dEncoding.t_Cur) -> (match (v_sevOfTag st) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) b2)) (fun (pt : int) (b3 : Base_dEncoding.t_Cur) -> (match (v_phaseOfTag pt) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) b3)) (fun (ct : int) (b4 : Base_dEncoding.t_Cur) -> (match (v_catOfTag ct) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b4)) (fun (code : string) (b5 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b5)) (fun (msg : string) (b6 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decList v_decLabel) (fuel - 1)) b6)) (fun (labels : Base_dDiagnostic.t_Label B_dData_dList.t_List) (b7 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decList v_decField) (fuel - 1)) b7)) (fun (fields : Base_dDiagnostic.t_DiagField B_dData_dList.t_List) (b8 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decList v_decTrace) (fuel - 1)) b8)) (fun (trace : Base_dDiagnostic.t_TraceFrame B_dData_dList.t_List) (b9 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b9)) (fun (notes : string B_dData_dList.t_List) (b10 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decList v_decSuggestion) (fuel - 1)) b10)) (fun (sugs : Base_dDiagnostic.t_Suggestion B_dData_dList.t_List) (b11 : Base_dEncoding.t_Cur) -> ((v_thenPair ((v_decOrigin (fuel - 1)) b11)) (fun (origin : Base_dDiagnostic.t_Origin) (b12 : Base_dEncoding.t_Cur) -> ((v_thenPair ((v_decDiagList (fuel - 1)) b12)) (fun (kids : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (b13 : Base_dEncoding.t_Cur) -> ((v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b13)) (fun (internal : bool) (b14 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe v_decIce) (fuel - 1)) b14)) (fun (ice : Base_dDiagnostic.t_IceInfo B_dData_dMaybe.t_Maybe) (b15 : Base_dEncoding.t_Cur) -> ((v_thenPair (((Base_dEncoding.v_decMaybe Base_dEncoding.v_decTag) (fuel - 1)) b15)) (fun (mtag : int B_dData_dMaybe.t_Maybe) (b16 : Base_dEncoding.t_Cur) -> (match (v_mtAbsent mtag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> ((v_thenPair ((Base_dEncoding.v_decTag (fuel - 1)) b16)) (fun (stab : int) (b17 : Base_dEncoding.t_Cur) -> (match (v_stabilityOfTag stab) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dDiagnostic.f_Diagnostic_diagId = id; Base_dDiagnostic.f_Diagnostic_diagSeverity = dtb__32; Base_dDiagnostic.f_Diagnostic_diagPhase = dtb__33; Base_dDiagnostic.f_Diagnostic_diagCategory = dtb__34; Base_dDiagnostic.f_Diagnostic_diagCode = code; Base_dDiagnostic.f_Diagnostic_diagMessage = msg; Base_dDiagnostic.f_Diagnostic_diagLabels = labels; Base_dDiagnostic.f_Diagnostic_diagFields = fields; Base_dDiagnostic.f_Diagnostic_diagTrace = trace; Base_dDiagnostic.f_Diagnostic_diagNotes = notes; Base_dDiagnostic.f_Diagnostic_diagSuggestions = sugs; Base_dDiagnostic.f_Diagnostic_diagOrigin = origin; Base_dDiagnostic.f_Diagnostic_diagChildren = kids; Base_dDiagnostic.f_Diagnostic_diagInternal = internal; Base_dDiagnostic.f_Diagnostic_diagIce = ice; Base_dDiagnostic.f_Diagnostic_diagAbsent = dtb__35; Base_dDiagnostic.f_Diagnostic_diagStability = dtb__36 }; B_dData_dTuple.f_Tuple2_t2_u1 = b17 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
# 418 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
and v_decDiagList = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decCount (fuel - 1)) c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 } -> ((((v_decDiagItems (fuel - 1)) dtb__38) dtb__39) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 427 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
and v_decDiagItems = (fun (fuel : int) (n : int) (c : Base_dEncoding.t_Cur) (acc : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = c })) else (let nd_uscrut4 = ((v_decDiag (fuel - 1)) c) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> ((((v_decDiagItems (fuel - 1)) (n - 1)) dtb__42) (B_dData_dList.C_List__x58__x58_ (dtb__41, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 446 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_absentEnc = (fun (r : Base_dDiagnostic.t_NoSourceReason) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encTag (v_absentTag r)) acc))

# 327 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let rec v_encDiagList = (fun (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf ds)); ":"]), ((v_encDiagListGo ds) acc))))
# 330 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
and v_encDiagListGo = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> ((v_encDiag dtb__43) ((v_encDiagListGo dtb__44) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 339 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
and v_encDiag = (fun (mc0 : Base_dDiagnostic.t_Diagnostic) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Base_dDiagnostic.f_Diagnostic_diagId = dtb__45; Base_dDiagnostic.f_Diagnostic_diagSeverity = dtb__46; Base_dDiagnostic.f_Diagnostic_diagPhase = dtb__47; Base_dDiagnostic.f_Diagnostic_diagCategory = dtb__48; Base_dDiagnostic.f_Diagnostic_diagCode = dtb__49; Base_dDiagnostic.f_Diagnostic_diagMessage = dtb__50; Base_dDiagnostic.f_Diagnostic_diagLabels = dtb__51; Base_dDiagnostic.f_Diagnostic_diagFields = dtb__52; Base_dDiagnostic.f_Diagnostic_diagTrace = dtb__53; Base_dDiagnostic.f_Diagnostic_diagNotes = dtb__54; Base_dDiagnostic.f_Diagnostic_diagSuggestions = dtb__55; Base_dDiagnostic.f_Diagnostic_diagOrigin = dtb__56; Base_dDiagnostic.f_Diagnostic_diagChildren = dtb__57; Base_dDiagnostic.f_Diagnostic_diagInternal = dtb__58; Base_dDiagnostic.f_Diagnostic_diagIce = dtb__59; Base_dDiagnostic.f_Diagnostic_diagAbsent = dtb__60; Base_dDiagnostic.f_Diagnostic_diagStability = dtb__61 } -> ((Base_dEncoding.v_encInt dtb__45) ((Base_dEncoding.v_encTag (v_sevTag dtb__46)) ((Base_dEncoding.v_encTag (v_phaseTag dtb__47)) ((Base_dEncoding.v_encTag (v_catTag dtb__48)) ((Base_dEncoding.v_encStr dtb__49) ((Base_dEncoding.v_encStr dtb__50) (((Base_dEncoding.v_encList v_encLabel) dtb__51) (((Base_dEncoding.v_encList v_encField) dtb__52) (((Base_dEncoding.v_encList v_encTrace) dtb__53) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) dtb__54) (((Base_dEncoding.v_encList v_encSuggestion) dtb__55) ((v_encOrigin dtb__56) ((v_encDiagList dtb__57) ((Base_dEncoding.v_encBool dtb__58) (((Base_dEncoding.v_encMaybe v_encIce) dtb__59) (((Base_dEncoding.v_encMaybe v_absentEnc) dtb__60) ((Base_dEncoding.v_encTag (v_stabilityTag dtb__61)) mc1)))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_encDiagnostics = (fun (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (Base_dEncoding.v_encConcat ((v_encDiagList ds) B_dData_dList.C_List_Nil)))

# 456 "Vuna/Compiler/Base/Diagnostic/Codec.vuna"
let v_decDiagnostics = (fun (payload : string) -> (let fuel = ((String.length payload) + 1) in (let nd_uscrut2 = ((v_decDiagList fuel) (Base_dEncoding.v_curOf payload)) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (match dtb__62 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> (if (Base_dEncoding.v_curAtEnd dtb__64) then (B_dData_dMaybe.C_Maybe_Just (dtb__63)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
