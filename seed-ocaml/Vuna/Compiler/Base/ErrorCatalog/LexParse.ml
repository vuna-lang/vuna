open Vuna_runtime
type t_LexError = C_LexError_UnterminatedBlockComment | C_LexError_UnterminatedString | C_LexError_UnterminatedInterpolation | C_LexError_UnknownEscape | C_LexError_UnexpectedCharacter | C_LexError_IntLiteralOutOfRange
and t_LexCode = C_LexCode_LX_uUnterminatedBlockComment | C_LexCode_LX_uUnterminatedString | C_LexCode_LX_uUnterminatedInterpolation | C_LexCode_LX_uUnknownEscape | C_LexCode_LX_uUnexpectedCharacter | C_LexCode_LX_uIntLiteralOutOfRange
and t_PsError = C_PsError_CaseAltNotIndented | C_PsError_CaseNeedsAlternative | C_PsError_DoBlockMustEndWithExpr | C_PsError_DoBlockNeedsStatement | C_PsError_DoStatementNotIndented | C_PsError_ExpectedCommaOrBracket | C_PsError_ExpectedEndOfInput | C_PsError_ExpectedEndOfExpr | C_PsError_ExpectedExportItem | C_PsError_ExpectedExpression | C_PsError_ExpectedIdentifier | C_PsError_ExpectedInstanceMethod | C_PsError_ExpectedLetBinding | C_PsError_ExpectedPattern | C_PsError_ExpectedRecordFieldPattern | C_PsError_ExpectedTopLevelDecl | C_PsError_RepeatedPatternBinder | C_PsError_TemplateHoleEmpty | C_PsError_TemplateInPattern | C_PsError_ExprNotIndented | C_PsError_LetBindingNotIndented | C_PsError_PiBinderNameNotSimple | C_PsError_UnexpectedEndOfInput | C_PsError_UnexpectedIndentAfterCaseAlt | C_PsError_UnexpectedIndentInData | C_PsError_UnexpectedIndentInDo | C_PsError_UnexpectedIndentInInstance | C_PsError_UnexpectedIndentInRecord | C_PsError_UnexpectedIndentInClass | C_PsError_UnexpectedIndentInBinding | C_PsError_ExpectedFixityLevel | C_PsError_FixityLevelRange | C_PsError_ConstraintUnsupportedHere | C_PsError_HandleClauseNeedsCtor | C_PsError_HandleClauseNotIndented | C_PsError_HandleNeedsOpClause | C_PsError_HandleReturnMisplaced | C_PsError_HandleContinuationNameMismatch of (string) * (string) | C_PsError_WhereSigBeforeClause of (string) | C_PsError_WhereSigDuplicate of (string) | C_PsError_WhereSigMultiClause of (string) | C_PsError_WhereSigNoDef of (string) | C_PsError_ExpectedDeclAtColumn of (string) | C_PsError_ExpectedToken of (string) | C_PsError_ClauseNotAdjacent of (string) | C_PsError_DefinitionDuplicate of (string) | C_PsError_ClauseShadowed of (string) | C_PsError_TupleTooManyElements of (string)
and t_PsCode = C_PsCode_PS_uCaseAltNotIndented | C_PsCode_PS_uCaseNeedsAlternative | C_PsCode_PS_uDoBlockMustEndWithExpr | C_PsCode_PS_uDoBlockNeedsStatement | C_PsCode_PS_uDoStatementNotIndented | C_PsCode_PS_uExpectedCommaOrBracket | C_PsCode_PS_uExpectedEndOfInput | C_PsCode_PS_uExpectedEndOfExpr | C_PsCode_PS_uExpectedExportItem | C_PsCode_PS_uExpectedExpression | C_PsCode_PS_uExpectedIdentifier | C_PsCode_PS_uExpectedInstanceMethod | C_PsCode_PS_uExpectedLetBinding | C_PsCode_PS_uExpectedPattern | C_PsCode_PS_uExpectedRecordFieldPattern | C_PsCode_PS_uExpectedTopLevelDecl | C_PsCode_PS_uRepeatedPatternBinder | C_PsCode_PS_uTemplateHoleEmpty | C_PsCode_PS_uTemplateInPattern | C_PsCode_PS_uExprNotIndented | C_PsCode_PS_uLetBindingNotIndented | C_PsCode_PS_uPiBinderNameNotSimple | C_PsCode_PS_uUnexpectedEndOfInput | C_PsCode_PS_uUnexpectedIndentAfterCaseAlt | C_PsCode_PS_uUnexpectedIndentInData | C_PsCode_PS_uUnexpectedIndentInDo | C_PsCode_PS_uUnexpectedIndentInInstance | C_PsCode_PS_uUnexpectedIndentInRecord | C_PsCode_PS_uUnexpectedIndentInClass | C_PsCode_PS_uUnexpectedIndentInBinding | C_PsCode_PS_uExpectedFixityLevel | C_PsCode_PS_uFixityLevelRange | C_PsCode_PS_uConstraintUnsupportedHere | C_PsCode_PS_uHandleClauseNeedsCtor | C_PsCode_PS_uHandleClauseNotIndented | C_PsCode_PS_uHandleNeedsOpClause | C_PsCode_PS_uHandleReturnMisplaced | C_PsCode_PS_uHandleContinuationNameMismatch | C_PsCode_PS_uWhereSigBeforeClause | C_PsCode_PS_uWhereSigDuplicate | C_PsCode_PS_uWhereSigMultiClause | C_PsCode_PS_uWhereSigNoDef | C_PsCode_PS_uExpectedDeclAtColumn | C_PsCode_PS_uExpectedToken | C_PsCode_PS_uClauseNotAdjacent | C_PsCode_PS_uDefinitionDuplicate | C_PsCode_PS_uClauseShadowed | C_PsCode_PS_uTupleTooManyElements
and t_LexEntry = { f_LexEntry_lexEntryCode : string; f_LexEntry_lexEntryTemplate : string; f_LexEntry_lexEntryDesc : string }
and t_PsEntry = { f_PsEntry_psEntryCode : string; f_PsEntry_psEntryTemplate : string; f_PsEntry_psEntryDesc : string }

# 70 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_LexCode = (B_dClass_dShow.C_Show_Show ((fun sx -> (match sx with
  | C_LexCode_LX_uUnterminatedBlockComment -> "LX_UnterminatedBlockComment"
  | C_LexCode_LX_uUnterminatedString -> "LX_UnterminatedString"
  | C_LexCode_LX_uUnterminatedInterpolation -> "LX_UnterminatedInterpolation"
  | C_LexCode_LX_uUnknownEscape -> "LX_UnknownEscape"
  | C_LexCode_LX_uUnexpectedCharacter -> "LX_UnexpectedCharacter"
  | C_LexCode_LX_uIntLiteralOutOfRange -> "LX_IntLiteralOutOfRange"
  | _ -> failwith "DT: impossible branch"
))))

# 70 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_LexCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_LexCode_LX_uUnterminatedBlockComment, (B_dData_dList.C_List__x58__x58_ (C_LexCode_LX_uUnterminatedString, (B_dData_dList.C_List__x58__x58_ (C_LexCode_LX_uUnterminatedInterpolation, (B_dData_dList.C_List__x58__x58_ (C_LexCode_LX_uUnknownEscape, (B_dData_dList.C_List__x58__x58_ (C_LexCode_LX_uUnexpectedCharacter, (B_dData_dList.C_List__x58__x58_ (C_LexCode_LX_uIntLiteralOutOfRange, B_dData_dList.C_List_Nil))))))))))))))

# 192 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_PsCode = (B_dClass_dShow.C_Show_Show ((fun sx -> (match sx with
  | C_PsCode_PS_uCaseAltNotIndented -> "PS_CaseAltNotIndented"
  | C_PsCode_PS_uCaseNeedsAlternative -> "PS_CaseNeedsAlternative"
  | C_PsCode_PS_uDoBlockMustEndWithExpr -> "PS_DoBlockMustEndWithExpr"
  | C_PsCode_PS_uDoBlockNeedsStatement -> "PS_DoBlockNeedsStatement"
  | C_PsCode_PS_uDoStatementNotIndented -> "PS_DoStatementNotIndented"
  | C_PsCode_PS_uExpectedCommaOrBracket -> "PS_ExpectedCommaOrBracket"
  | C_PsCode_PS_uExpectedEndOfInput -> "PS_ExpectedEndOfInput"
  | C_PsCode_PS_uExpectedEndOfExpr -> "PS_ExpectedEndOfExpr"
  | C_PsCode_PS_uExpectedExportItem -> "PS_ExpectedExportItem"
  | C_PsCode_PS_uExpectedExpression -> "PS_ExpectedExpression"
  | C_PsCode_PS_uExpectedIdentifier -> "PS_ExpectedIdentifier"
  | C_PsCode_PS_uExpectedInstanceMethod -> "PS_ExpectedInstanceMethod"
  | C_PsCode_PS_uExpectedLetBinding -> "PS_ExpectedLetBinding"
  | C_PsCode_PS_uExpectedPattern -> "PS_ExpectedPattern"
  | C_PsCode_PS_uExpectedRecordFieldPattern -> "PS_ExpectedRecordFieldPattern"
  | C_PsCode_PS_uExpectedTopLevelDecl -> "PS_ExpectedTopLevelDecl"
  | C_PsCode_PS_uRepeatedPatternBinder -> "PS_RepeatedPatternBinder"
  | C_PsCode_PS_uTemplateHoleEmpty -> "PS_TemplateHoleEmpty"
  | C_PsCode_PS_uTemplateInPattern -> "PS_TemplateInPattern"
  | C_PsCode_PS_uExprNotIndented -> "PS_ExprNotIndented"
  | C_PsCode_PS_uLetBindingNotIndented -> "PS_LetBindingNotIndented"
  | C_PsCode_PS_uPiBinderNameNotSimple -> "PS_PiBinderNameNotSimple"
  | C_PsCode_PS_uUnexpectedEndOfInput -> "PS_UnexpectedEndOfInput"
  | C_PsCode_PS_uUnexpectedIndentAfterCaseAlt -> "PS_UnexpectedIndentAfterCaseAlt"
  | C_PsCode_PS_uUnexpectedIndentInData -> "PS_UnexpectedIndentInData"
  | C_PsCode_PS_uUnexpectedIndentInDo -> "PS_UnexpectedIndentInDo"
  | C_PsCode_PS_uUnexpectedIndentInInstance -> "PS_UnexpectedIndentInInstance"
  | C_PsCode_PS_uUnexpectedIndentInRecord -> "PS_UnexpectedIndentInRecord"
  | C_PsCode_PS_uUnexpectedIndentInClass -> "PS_UnexpectedIndentInClass"
  | C_PsCode_PS_uUnexpectedIndentInBinding -> "PS_UnexpectedIndentInBinding"
  | C_PsCode_PS_uExpectedFixityLevel -> "PS_ExpectedFixityLevel"
  | C_PsCode_PS_uFixityLevelRange -> "PS_FixityLevelRange"
  | C_PsCode_PS_uConstraintUnsupportedHere -> "PS_ConstraintUnsupportedHere"
  | C_PsCode_PS_uHandleClauseNeedsCtor -> "PS_HandleClauseNeedsCtor"
  | C_PsCode_PS_uHandleClauseNotIndented -> "PS_HandleClauseNotIndented"
  | C_PsCode_PS_uHandleNeedsOpClause -> "PS_HandleNeedsOpClause"
  | C_PsCode_PS_uHandleReturnMisplaced -> "PS_HandleReturnMisplaced"
  | C_PsCode_PS_uHandleContinuationNameMismatch -> "PS_HandleContinuationNameMismatch"
  | C_PsCode_PS_uWhereSigBeforeClause -> "PS_WhereSigBeforeClause"
  | C_PsCode_PS_uWhereSigDuplicate -> "PS_WhereSigDuplicate"
  | C_PsCode_PS_uWhereSigMultiClause -> "PS_WhereSigMultiClause"
  | C_PsCode_PS_uWhereSigNoDef -> "PS_WhereSigNoDef"
  | C_PsCode_PS_uExpectedDeclAtColumn -> "PS_ExpectedDeclAtColumn"
  | C_PsCode_PS_uExpectedToken -> "PS_ExpectedToken"
  | C_PsCode_PS_uClauseNotAdjacent -> "PS_ClauseNotAdjacent"
  | C_PsCode_PS_uDefinitionDuplicate -> "PS_DefinitionDuplicate"
  | C_PsCode_PS_uClauseShadowed -> "PS_ClauseShadowed"
  | C_PsCode_PS_uTupleTooManyElements -> "PS_TupleTooManyElements"
  | _ -> failwith "DT: impossible branch"
))))

# 192 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_PsCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uCaseAltNotIndented, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uCaseNeedsAlternative, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uDoBlockMustEndWithExpr, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uDoBlockNeedsStatement, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uDoStatementNotIndented, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedCommaOrBracket, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedEndOfInput, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedEndOfExpr, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedExportItem, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedExpression, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedIdentifier, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedInstanceMethod, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedLetBinding, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedPattern, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedRecordFieldPattern, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedTopLevelDecl, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uRepeatedPatternBinder, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uTemplateHoleEmpty, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uTemplateInPattern, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExprNotIndented, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uLetBindingNotIndented, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uPiBinderNameNotSimple, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedEndOfInput, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentAfterCaseAlt, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentInData, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentInDo, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentInInstance, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentInRecord, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentInClass, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uUnexpectedIndentInBinding, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedFixityLevel, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uFixityLevelRange, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uConstraintUnsupportedHere, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uHandleClauseNeedsCtor, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uHandleClauseNotIndented, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uHandleNeedsOpClause, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uHandleReturnMisplaced, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uHandleContinuationNameMismatch, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uWhereSigBeforeClause, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uWhereSigDuplicate, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uWhereSigMultiClause, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uWhereSigNoDef, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedDeclAtColumn, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uExpectedToken, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uClauseNotAdjacent, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uDefinitionDuplicate, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uClauseShadowed, (B_dData_dList.C_List__x58__x58_ (C_PsCode_PS_uTupleTooManyElements, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 83 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexCodeText = (fun (c : t_LexCode) -> ((B_dClass_dShow.v_show v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_LexCode) c))

# 87 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexCodeOf = (fun (mc0 : t_LexError) -> (match mc0 with
  | C_LexError_IntLiteralOutOfRange -> C_LexCode_LX_uIntLiteralOutOfRange
  | C_LexError_UnexpectedCharacter -> C_LexCode_LX_uUnexpectedCharacter
  | C_LexError_UnknownEscape -> C_LexCode_LX_uUnknownEscape
  | C_LexError_UnterminatedInterpolation -> C_LexCode_LX_uUnterminatedInterpolation
  | C_LexError_UnterminatedString -> C_LexCode_LX_uUnterminatedString
  | C_LexError_UnterminatedBlockComment -> C_LexCode_LX_uUnterminatedBlockComment
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexCode = (fun (e : t_LexError) -> (v_lexCodeText (v_lexCodeOf e)))

# 102 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexTemplate = (fun (mc0 : t_LexCode) -> (match mc0 with
  | C_LexCode_LX_uIntLiteralOutOfRange -> "integer literal is out of range (max is 4611686018427387903)"
  | C_LexCode_LX_uUnexpectedCharacter -> "unexpected character"
  | C_LexCode_LX_uUnknownEscape -> "unknown escape sequence"
  | C_LexCode_LX_uUnterminatedInterpolation -> "unterminated string interpolation (missing closing brace)"
  | C_LexCode_LX_uUnterminatedString -> "unterminated string literal"
  | C_LexCode_LX_uUnterminatedBlockComment -> "unterminated block comment"
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexDesc = (fun (mc0 : t_LexCode) -> (match mc0 with
  | C_LexCode_LX_uIntLiteralOutOfRange -> "\230\149\180\230\149\176\229\173\151\233\157\162\233\135\143\232\182\133\229\135\186\232\140\131\229\155\180"
  | C_LexCode_LX_uUnexpectedCharacter -> "\230\151\160\230\179\149\232\175\134\229\136\171\231\154\132\229\173\151\231\172\166"
  | C_LexCode_LX_uUnknownEscape -> "\230\156\170\231\159\165\232\189\172\228\185\137\229\186\143\229\136\151"
  | C_LexCode_LX_uUnterminatedInterpolation -> "\229\173\151\231\172\166\228\184\178\230\143\146\229\128\188\230\180\158\230\156\170\233\151\173\229\144\136"
  | C_LexCode_LX_uUnterminatedString -> "\229\173\151\231\172\166\228\184\178\229\173\151\233\157\162\233\135\143\230\156\170\233\151\173\229\144\136"
  | C_LexCode_LX_uUnterminatedBlockComment -> "\229\157\151\230\179\168\233\135\138\230\156\170\233\151\173\229\144\136"
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psCodeText = (fun (c : t_PsCode) -> ((B_dClass_dShow.v_show v_Show_u5d50346ebccee41e_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_PsCode) c))

# 251 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psCodeOf = (fun (mc0 : t_PsError) -> (match mc0 with
  | C_PsError_TupleTooManyElements (dtb__0) -> C_PsCode_PS_uTupleTooManyElements
  | C_PsError_ClauseShadowed (dtb__1) -> C_PsCode_PS_uClauseShadowed
  | C_PsError_DefinitionDuplicate (dtb__2) -> C_PsCode_PS_uDefinitionDuplicate
  | C_PsError_ClauseNotAdjacent (dtb__3) -> C_PsCode_PS_uClauseNotAdjacent
  | C_PsError_ExpectedToken (dtb__4) -> C_PsCode_PS_uExpectedToken
  | C_PsError_ExpectedDeclAtColumn (dtb__5) -> C_PsCode_PS_uExpectedDeclAtColumn
  | C_PsError_WhereSigNoDef (dtb__6) -> C_PsCode_PS_uWhereSigNoDef
  | C_PsError_WhereSigMultiClause (dtb__7) -> C_PsCode_PS_uWhereSigMultiClause
  | C_PsError_WhereSigDuplicate (dtb__8) -> C_PsCode_PS_uWhereSigDuplicate
  | C_PsError_WhereSigBeforeClause (dtb__9) -> C_PsCode_PS_uWhereSigBeforeClause
  | C_PsError_HandleContinuationNameMismatch (dtb__10, dtb__11) -> C_PsCode_PS_uHandleContinuationNameMismatch
  | C_PsError_HandleReturnMisplaced -> C_PsCode_PS_uHandleReturnMisplaced
  | C_PsError_HandleNeedsOpClause -> C_PsCode_PS_uHandleNeedsOpClause
  | C_PsError_HandleClauseNotIndented -> C_PsCode_PS_uHandleClauseNotIndented
  | C_PsError_HandleClauseNeedsCtor -> C_PsCode_PS_uHandleClauseNeedsCtor
  | C_PsError_ConstraintUnsupportedHere -> C_PsCode_PS_uConstraintUnsupportedHere
  | C_PsError_FixityLevelRange -> C_PsCode_PS_uFixityLevelRange
  | C_PsError_ExpectedFixityLevel -> C_PsCode_PS_uExpectedFixityLevel
  | C_PsError_UnexpectedIndentInBinding -> C_PsCode_PS_uUnexpectedIndentInBinding
  | C_PsError_UnexpectedIndentInClass -> C_PsCode_PS_uUnexpectedIndentInClass
  | C_PsError_UnexpectedIndentInRecord -> C_PsCode_PS_uUnexpectedIndentInRecord
  | C_PsError_UnexpectedIndentInInstance -> C_PsCode_PS_uUnexpectedIndentInInstance
  | C_PsError_UnexpectedIndentInDo -> C_PsCode_PS_uUnexpectedIndentInDo
  | C_PsError_UnexpectedIndentInData -> C_PsCode_PS_uUnexpectedIndentInData
  | C_PsError_UnexpectedIndentAfterCaseAlt -> C_PsCode_PS_uUnexpectedIndentAfterCaseAlt
  | C_PsError_UnexpectedEndOfInput -> C_PsCode_PS_uUnexpectedEndOfInput
  | C_PsError_PiBinderNameNotSimple -> C_PsCode_PS_uPiBinderNameNotSimple
  | C_PsError_LetBindingNotIndented -> C_PsCode_PS_uLetBindingNotIndented
  | C_PsError_ExprNotIndented -> C_PsCode_PS_uExprNotIndented
  | C_PsError_TemplateInPattern -> C_PsCode_PS_uTemplateInPattern
  | C_PsError_TemplateHoleEmpty -> C_PsCode_PS_uTemplateHoleEmpty
  | C_PsError_RepeatedPatternBinder -> C_PsCode_PS_uRepeatedPatternBinder
  | C_PsError_ExpectedTopLevelDecl -> C_PsCode_PS_uExpectedTopLevelDecl
  | C_PsError_ExpectedRecordFieldPattern -> C_PsCode_PS_uExpectedRecordFieldPattern
  | C_PsError_ExpectedPattern -> C_PsCode_PS_uExpectedPattern
  | C_PsError_ExpectedLetBinding -> C_PsCode_PS_uExpectedLetBinding
  | C_PsError_ExpectedInstanceMethod -> C_PsCode_PS_uExpectedInstanceMethod
  | C_PsError_ExpectedIdentifier -> C_PsCode_PS_uExpectedIdentifier
  | C_PsError_ExpectedExpression -> C_PsCode_PS_uExpectedExpression
  | C_PsError_ExpectedExportItem -> C_PsCode_PS_uExpectedExportItem
  | C_PsError_ExpectedEndOfExpr -> C_PsCode_PS_uExpectedEndOfExpr
  | C_PsError_ExpectedEndOfInput -> C_PsCode_PS_uExpectedEndOfInput
  | C_PsError_ExpectedCommaOrBracket -> C_PsCode_PS_uExpectedCommaOrBracket
  | C_PsError_DoStatementNotIndented -> C_PsCode_PS_uDoStatementNotIndented
  | C_PsError_DoBlockNeedsStatement -> C_PsCode_PS_uDoBlockNeedsStatement
  | C_PsError_DoBlockMustEndWithExpr -> C_PsCode_PS_uDoBlockMustEndWithExpr
  | C_PsError_CaseNeedsAlternative -> C_PsCode_PS_uCaseNeedsAlternative
  | C_PsError_CaseAltNotIndented -> C_PsCode_PS_uCaseAltNotIndented
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psCode = (fun (e : t_PsError) -> (v_psCodeText (v_psCodeOf e)))

# 308 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psTemplate = (fun (mc0 : t_PsCode) -> (match mc0 with
  | C_PsCode_PS_uTupleTooManyElements -> "tuple has too many elements (max <0>)"
  | C_PsCode_PS_uClauseShadowed -> "clause of <0> is shadowed by an earlier clause and can never match"
  | C_PsCode_PS_uDefinitionDuplicate -> "definition <0> has no parameters, so only one clause is allowed"
  | C_PsCode_PS_uClauseNotAdjacent -> "clauses of <0> must be contiguous (no other declaration, signature or fixity line in between)"
  | C_PsCode_PS_uWhereSigNoDef -> "binding signature for <0> has no definition"
  | C_PsCode_PS_uWhereSigMultiClause -> "binding <0> has more than one clause (a signature can annotate only one)"
  | C_PsCode_PS_uWhereSigDuplicate -> "duplicate binding signature for <0>"
  | C_PsCode_PS_uWhereSigBeforeClause -> "binding signature for <0> must come before its clause"
  | C_PsCode_PS_uExpectedToken -> "expected <0>"
  | C_PsCode_PS_uExpectedDeclAtColumn -> "expected a declaration at column <0>"
  | C_PsCode_PS_uHandleContinuationNameMismatch -> "all handle operation clauses must use the same continuation binder name (expected <0>, got <1>)"
  | C_PsCode_PS_uHandleReturnMisplaced -> "handle return clause must be first and appear at most once"
  | C_PsCode_PS_uHandleNeedsOpClause -> "handle block must contain at least one operation clause"
  | C_PsCode_PS_uHandleClauseNotIndented -> "handle clause is not indented enough"
  | C_PsCode_PS_uHandleClauseNeedsCtor -> "handle operation clause must be a constructor pattern followed by the continuation binder"
  | C_PsCode_PS_uConstraintUnsupportedHere -> "class constraints are not supported here (only on top-level / where / let signatures, class methods and class heads)"
  | C_PsCode_PS_uFixityLevelRange -> "fixity level must be between 0 and 9"
  | C_PsCode_PS_uExpectedFixityLevel -> "expected a fixity level (0-9)"
  | C_PsCode_PS_uUnexpectedIndentInBinding -> "unexpected indentation in a let/where binding block"
  | C_PsCode_PS_uUnexpectedIndentInClass -> "unexpected indentation in class block"
  | C_PsCode_PS_uUnexpectedIndentInRecord -> "unexpected indentation in record block"
  | C_PsCode_PS_uUnexpectedIndentInInstance -> "unexpected indentation in instance block"
  | C_PsCode_PS_uUnexpectedIndentInDo -> "unexpected indentation in do block"
  | C_PsCode_PS_uUnexpectedIndentInData -> "unexpected indentation in data block"
  | C_PsCode_PS_uUnexpectedIndentAfterCaseAlt -> "unexpected indentation after case alternative"
  | C_PsCode_PS_uUnexpectedEndOfInput -> "unexpected end of input"
  | C_PsCode_PS_uPiBinderNameNotSimple -> "pi binder name must be a simple identifier"
  | C_PsCode_PS_uLetBindingNotIndented -> "let binding is not indented enough"
  | C_PsCode_PS_uExprNotIndented -> "expression is not indented enough"
  | C_PsCode_PS_uTemplateInPattern -> "string interpolation is not supported in patterns"
  | C_PsCode_PS_uTemplateHoleEmpty -> "string interpolation ${...} must contain an expression"
  | C_PsCode_PS_uRepeatedPatternBinder -> "pattern binds the same name more than once (non-linear patterns are not supported)"
  | C_PsCode_PS_uExpectedTopLevelDecl -> "expected a top-level declaration"
  | C_PsCode_PS_uExpectedRecordFieldPattern -> "expected a record field pattern"
  | C_PsCode_PS_uExpectedPattern -> "expected a pattern"
  | C_PsCode_PS_uExpectedLetBinding -> "expected a let binding"
  | C_PsCode_PS_uExpectedInstanceMethod -> "expected an instance method"
  | C_PsCode_PS_uExpectedIdentifier -> "expected an identifier"
  | C_PsCode_PS_uExpectedExpression -> "expected an expression"
  | C_PsCode_PS_uExpectedExportItem -> "expected an export item"
  | C_PsCode_PS_uExpectedEndOfExpr -> "expected end of expression"
  | C_PsCode_PS_uExpectedEndOfInput -> "expected end of input"
  | C_PsCode_PS_uExpectedCommaOrBracket -> "expected a comma or closing bracket"
  | C_PsCode_PS_uDoStatementNotIndented -> "do block statement is not indented enough"
  | C_PsCode_PS_uDoBlockNeedsStatement -> "do block must contain at least one statement"
  | C_PsCode_PS_uDoBlockMustEndWithExpr -> "do block must end with an expression"
  | C_PsCode_PS_uCaseNeedsAlternative -> "case expression must have an alternative"
  | C_PsCode_PS_uCaseAltNotIndented -> "case alternative is not indented enough"
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psDesc = (fun (mc0 : t_PsCode) -> (match mc0 with
  | C_PsCode_PS_uTupleTooManyElements -> "\229\133\131\231\187\132\229\133\131\231\180\160\232\182\133\232\191\135\228\184\138\233\153\144"
  | C_PsCode_PS_uClauseShadowed -> "\229\173\144\229\143\165\232\162\171\229\137\141\233\157\162\231\154\132\229\173\144\229\143\165\229\174\140\229\133\168\232\166\134\231\155\150"
  | C_PsCode_PS_uDefinitionDuplicate -> "\233\155\182\229\143\130\229\174\154\228\185\137\229\143\170\232\131\189\230\156\137\228\184\128\230\157\161\229\173\144\229\143\165"
  | C_PsCode_PS_uClauseNotAdjacent -> "\233\161\182\229\177\130\229\144\140\229\144\141\229\173\144\229\143\165\229\191\133\233\161\187\232\191\158\231\187\173\239\188\136\228\184\173\233\151\180\228\184\141\232\131\189\230\156\137\229\136\171\231\154\132\229\163\176\230\152\142 / \231\173\190\229\144\141 / fixity\239\188\137"
  | C_PsCode_PS_uExpectedToken -> "\230\156\159\230\156\155\230\140\135\229\174\154\231\172\166\229\143\183\230\136\150\229\133\179\233\148\174\229\173\151"
  | C_PsCode_PS_uExpectedDeclAtColumn -> "\230\156\159\230\156\155\229\156\168\232\175\165\229\136\151\229\135\186\231\142\176\228\184\128\228\184\170\229\163\176\230\152\142"
  | C_PsCode_PS_uWhereSigNoDef -> "\231\187\145\229\174\154\231\173\190\229\144\141\230\151\160\229\175\185\229\186\148\229\174\154\228\185\137"
  | C_PsCode_PS_uWhereSigMultiClause -> "\231\187\145\229\174\154\230\156\137\229\164\154\228\184\170\229\173\144\229\143\165\239\188\140\231\173\190\229\144\141\229\143\170\232\131\189\230\160\135\230\179\168\228\184\128\228\184\170"
  | C_PsCode_PS_uWhereSigDuplicate -> "\233\135\141\229\164\141\231\154\132\231\187\145\229\174\154\231\173\190\229\144\141"
  | C_PsCode_PS_uWhereSigBeforeClause -> "\231\187\145\229\174\154\231\173\190\229\144\141\229\191\133\233\161\187\229\134\153\229\156\168\229\175\185\229\186\148\229\173\144\229\143\165\228\185\139\229\137\141"
  | C_PsCode_PS_uHandleContinuationNameMismatch -> "handle \229\144\132\230\147\141\228\189\156\229\173\144\229\143\165\231\154\132\231\187\173\229\187\182\231\187\145\229\174\154\229\144\141\229\191\133\233\161\187\228\184\128\232\135\180"
  | C_PsCode_PS_uHandleReturnMisplaced -> "handle return \229\173\144\229\143\165\229\191\133\233\161\187\229\156\168\230\156\128\229\137\141\228\184\148\229\143\170\229\135\186\231\142\176\228\184\128\230\172\161"
  | C_PsCode_PS_uHandleNeedsOpClause -> "handle \229\157\151\232\135\179\229\176\145\233\156\128\232\166\129\228\184\128\228\184\170\230\147\141\228\189\156\229\173\144\229\143\165"
  | C_PsCode_PS_uHandleClauseNotIndented -> "handle \229\173\144\229\143\165\231\188\169\232\191\155\228\184\141\232\182\179"
  | C_PsCode_PS_uHandleClauseNeedsCtor -> "handle \230\147\141\228\189\156\229\173\144\229\143\165\229\191\133\233\161\187\230\152\175\230\158\132\233\128\160\229\173\144\230\168\161\229\188\143\229\144\142\230\142\165\231\187\173\229\187\182\231\187\145\229\174\154"
  | C_PsCode_PS_uConstraintUnsupportedHere -> "class \231\186\166\230\157\159\229\143\170\230\148\175\230\140\129\229\156\168\233\161\182\229\177\130 / where / let \231\173\190\229\144\141\227\128\129class \230\150\185\230\179\149\228\184\142 class \229\164\180\228\184\138"
  | C_PsCode_PS_uFixityLevelRange -> "fixity \228\188\152\229\133\136\231\186\167\229\191\133\233\161\187\229\156\168 0 \229\136\176 9 \228\185\139\233\151\180"
  | C_PsCode_PS_uExpectedFixityLevel -> "fixity \229\163\176\230\152\142\231\188\186\229\176\145\228\188\152\229\133\136\231\186\167"
  | C_PsCode_PS_uUnexpectedIndentInBinding -> "let/where \231\187\145\229\174\154\229\157\151\229\134\133\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedIndentInClass -> "class \229\157\151\229\134\133\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedIndentInRecord -> "record \229\157\151\229\134\133\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedIndentInInstance -> "instance \229\157\151\229\134\133\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedIndentInDo -> "do \229\157\151\229\134\133\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedIndentInData -> "data \229\157\151\229\134\133\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedIndentAfterCaseAlt -> "case \229\136\134\230\148\175\229\144\142\229\135\186\231\142\176\230\132\143\229\164\150\231\188\169\232\191\155"
  | C_PsCode_PS_uUnexpectedEndOfInput -> "\232\190\147\229\133\165\230\132\143\229\164\150\231\187\147\230\157\159"
  | C_PsCode_PS_uPiBinderNameNotSimple -> "pi \231\187\145\229\174\154\229\144\141\229\191\133\233\161\187\230\152\175\231\174\128\229\141\149\230\160\135\232\175\134\231\172\166"
  | C_PsCode_PS_uLetBindingNotIndented -> "let \231\187\145\229\174\154\231\188\169\232\191\155\228\184\141\232\182\179"
  | C_PsCode_PS_uExprNotIndented -> "\232\161\168\232\190\190\229\188\143\231\188\169\232\191\155\228\184\141\232\182\179"
  | C_PsCode_PS_uTemplateInPattern -> "\230\168\161\229\188\143\233\135\140\228\184\141\230\148\175\230\140\129\229\173\151\231\172\166\228\184\178\230\143\146\229\128\188"
  | C_PsCode_PS_uTemplateHoleEmpty -> "\230\143\146\229\128\188\230\180\158\231\188\186\229\176\145\232\161\168\232\190\190\229\188\143"
  | C_PsCode_PS_uRepeatedPatternBinder -> "\230\168\161\229\188\143\229\134\133\233\135\141\229\164\141\231\187\145\229\174\154\229\144\140\229\144\141\239\188\136\228\184\141\230\148\175\230\140\129\233\157\158\231\186\191\230\128\167\230\160\188\239\188\137"
  | C_PsCode_PS_uExpectedTopLevelDecl -> "\230\156\159\230\156\155\233\161\182\229\177\130\229\163\176\230\152\142"
  | C_PsCode_PS_uExpectedRecordFieldPattern -> "\230\156\159\230\156\155 record \229\173\151\230\174\181\230\168\161\229\188\143"
  | C_PsCode_PS_uExpectedPattern -> "\230\156\159\230\156\155\230\168\161\229\188\143"
  | C_PsCode_PS_uExpectedLetBinding -> "\230\156\159\230\156\155 let \231\187\145\229\174\154"
  | C_PsCode_PS_uExpectedInstanceMethod -> "\230\156\159\230\156\155 instance \230\150\185\230\179\149"
  | C_PsCode_PS_uExpectedIdentifier -> "\230\156\159\230\156\155\230\160\135\232\175\134\231\172\166"
  | C_PsCode_PS_uExpectedExpression -> "\230\156\159\230\156\155\232\161\168\232\190\190\229\188\143"
  | C_PsCode_PS_uExpectedExportItem -> "\230\156\159\230\156\155\229\175\188\229\135\186\233\161\185"
  | C_PsCode_PS_uExpectedEndOfExpr -> "\232\161\168\232\190\190\229\188\143\229\144\142\230\156\137\229\164\154\228\189\153\229\134\133\229\174\185"
  | C_PsCode_PS_uExpectedEndOfInput -> "\232\190\147\229\133\165\229\144\142\230\156\137\229\164\154\228\189\153\229\134\133\229\174\185"
  | C_PsCode_PS_uExpectedCommaOrBracket -> "\230\156\159\230\156\155\233\128\151\229\143\183\230\136\150\229\143\179\230\150\185\230\139\172\229\143\183"
  | C_PsCode_PS_uDoStatementNotIndented -> "do \232\175\173\229\143\165\231\188\169\232\191\155\228\184\141\232\182\179"
  | C_PsCode_PS_uDoBlockNeedsStatement -> "do \229\157\151\232\135\179\229\176\145\233\156\128\232\166\129\228\184\128\230\157\161\232\175\173\229\143\165"
  | C_PsCode_PS_uDoBlockMustEndWithExpr -> "do \229\157\151\229\191\133\233\161\187\228\187\165\232\161\168\232\190\190\229\188\143\231\187\147\229\176\190"
  | C_PsCode_PS_uCaseNeedsAlternative -> "case \231\188\186\229\176\145\229\136\134\230\148\175"
  | C_PsCode_PS_uCaseAltNotIndented -> "case \229\136\134\230\148\175\231\188\169\232\191\155\228\184\141\232\182\179"
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_allLexDiagCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_LexCode)

# 430 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexAll = ((B_dData_dList.v_map (fun (c : t_LexCode) -> { f_LexEntry_lexEntryCode = (v_lexCodeText c); f_LexEntry_lexEntryTemplate = (v_lexTemplate c); f_LexEntry_lexEntryDesc = (v_lexDesc c) })) v_allLexDiagCodes)

# 438 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_allPsDiagCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_LexParse_x36_46_x36_PsCode)

# 442 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psAll = ((B_dData_dList.v_map (fun (c : t_PsCode) -> { f_PsEntry_psEntryCode = (v_psCodeText c); f_PsEntry_psEntryTemplate = (v_psTemplate c); f_PsEntry_psEntryDesc = (v_psDesc c) })) v_allPsDiagCodes)

# 450 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexMsg = (fun (e : t_LexError) (args : string B_dData_dVec.t_Vec) -> (let c = (v_lexCodeOf e) in (((((Base_dErrorCatalog_dCatalogSupport.v_mkDiag Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhLex) Base_dDiagnostic.C_Category_CatSyntax) (v_lexCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_lexTemplate c)) args))))

# 456 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psMsg = (fun (e : t_PsError) (args : string B_dData_dVec.t_Vec) -> (let c = (v_psCodeOf e) in (((((Base_dErrorCatalog_dCatalogSupport.v_mkDiag Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhParse) Base_dDiagnostic.C_Category_CatSyntax) (v_psCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_psTemplate c)) args))))

# 463 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexErrAt = (fun (sp : Base_dLoc.t_Span) (e : t_LexError) (args : string B_dData_dVec.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((v_lexMsg e) args)))))

# 467 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psErrAt = (fun (sp : Base_dLoc.t_Span) (e : t_PsError) (args : string B_dData_dVec.t_Vec) -> (match e with
  | C_PsError_ExpectedToken (dtb__12) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((Base_dDiagnostic.v_withField (Base_dDiagnostic.C_DiagField_FieldExpected (dtb__12))) ((v_psMsg e) args)))))
  | _ -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((v_psMsg e) args))))
))

# 476 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexErr0At = (fun (sp : Base_dLoc.t_Span) (e : t_LexError) -> (((v_lexErrAt sp) e) [||]))

# 480 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psErr0At = (fun (sp : Base_dLoc.t_Span) (e : t_PsError) -> (((v_psErrAt sp) e) [||]))

# 484 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psErr1At = (fun (sp : Base_dLoc.t_Span) (e : t_PsError) (a0 : string) -> (((v_psErrAt sp) e) (((dtp_arrayInsertAt [||]) 0) a0)))

# 421 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexEntryCode = (fun (p : t_LexEntry) -> (match p with
  | { f_LexEntry_lexEntryCode = dtb__13; f_LexEntry_lexEntryTemplate = dtb__14; f_LexEntry_lexEntryDesc = dtb__15 } -> dtb__13
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexEntryTemplate = (fun (p : t_LexEntry) -> (match p with
  | { f_LexEntry_lexEntryCode = dtb__16; f_LexEntry_lexEntryTemplate = dtb__17; f_LexEntry_lexEntryDesc = dtb__18 } -> dtb__17
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_lexEntryDesc = (fun (p : t_LexEntry) -> (match p with
  | { f_LexEntry_lexEntryCode = dtb__19; f_LexEntry_lexEntryTemplate = dtb__20; f_LexEntry_lexEntryDesc = dtb__21 } -> dtb__21
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psEntryCode = (fun (p : t_PsEntry) -> (match p with
  | { f_PsEntry_psEntryCode = dtb__22; f_PsEntry_psEntryTemplate = dtb__23; f_PsEntry_psEntryDesc = dtb__24 } -> dtb__22
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psEntryTemplate = (fun (p : t_PsEntry) -> (match p with
  | { f_PsEntry_psEntryCode = dtb__25; f_PsEntry_psEntryTemplate = dtb__26; f_PsEntry_psEntryDesc = dtb__27 } -> dtb__26
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Compiler/Base/ErrorCatalog/LexParse.vuna"
let v_psEntryDesc = (fun (p : t_PsEntry) -> (match p with
  | { f_PsEntry_psEntryCode = dtb__28; f_PsEntry_psEntryTemplate = dtb__29; f_PsEntry_psEntryDesc = dtb__30 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))
