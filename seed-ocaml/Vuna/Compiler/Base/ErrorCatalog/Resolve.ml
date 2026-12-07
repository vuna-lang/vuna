open Vuna_runtime
type t_RnError = C_RnError_DuplicateImport | C_RnError_AmbiguousConstructorExport of (string) | C_RnError_SelectorNotRecord of (string) | C_RnError_AmbiguousModule of (string) * (string) | C_RnError_DuplicateFixity of (string) | C_RnError_BuiltinFixity of (string) | C_RnError_CannotExportUnknownName of (string) | C_RnError_DuplicateExport of (string) | C_RnError_DuplicateModuleAlias of (string) | C_RnError_InvalidModuleAlias of (string) | C_RnError_InvalidTopLevelName of (string) | C_RnError_InvalidTypeExpression of (string) | C_RnError_InvalidVariableName of (string) | C_RnError_ModuleAliasConflict of (string) | C_RnError_ModuleNameMismatch of (string) | C_RnError_ModuleNotImported of (string) | C_RnError_TypeHasNoConstructor of (string) * (string) | C_RnError_UnknownConstructor of (string) | C_RnError_UnknownClass of (string) | C_RnError_UnknownType of (string) | C_RnError_UnknownFixity of (string) | C_RnError_UnknownVariable of (string) | C_RnError_UnknownMacro of (string) | C_RnError_DuplicateMacroParam of (string) * (string) | C_RnError_MacroParamShadow of (string) * (string) | C_RnError_MacroCycle of (string) | C_RnError_DuplicateMacro of (string) | C_RnError_MacroReservedName of (string) | C_RnError_LogLevelUnknown of (string) | C_RnError_LogLevelNotLiteral | C_RnError_AmbiguousImplicit of (string) | C_RnError_AmbiguousConstructor of (string) * (string) | C_RnError_AmbiguousConstructorInExport of (string) * (string) | C_RnError_TypeNotExported of (string) * (string) | C_RnError_ValueNotExported of (string) * (string) | C_RnError_SelectorConflict of (string) * (string) | C_RnError_SelectorShared of (string) * (string) | C_RnError_SelectorNameTaken of (string) * (string) | C_RnError_MacroArity of (string) * (string) * (string) | C_RnError_AmbiguousName of (string) * (string) * (string) | C_RnError_AmbiguousMacro of (string) * (string) * (string)
and t_RnCode = C_RnCode_RN_uDuplicateImport | C_RnCode_RN_uAmbiguousConstructorExport | C_RnCode_RN_uSelectorNotRecord | C_RnCode_RN_uAmbiguousModule | C_RnCode_RN_uDuplicateFixity | C_RnCode_RN_uBuiltinFixity | C_RnCode_RN_uCannotExportUnknownName | C_RnCode_RN_uDuplicateExport | C_RnCode_RN_uDuplicateModuleAlias | C_RnCode_RN_uInvalidModuleAlias | C_RnCode_RN_uInvalidTopLevelName | C_RnCode_RN_uInvalidTypeExpression | C_RnCode_RN_uInvalidVariableName | C_RnCode_RN_uModuleAliasConflict | C_RnCode_RN_uModuleNameMismatch | C_RnCode_RN_uModuleNotImported | C_RnCode_RN_uTypeHasNoConstructor | C_RnCode_RN_uUnknownConstructor | C_RnCode_RN_uUnknownClass | C_RnCode_RN_uUnknownType | C_RnCode_RN_uUnknownFixity | C_RnCode_RN_uUnknownVariable | C_RnCode_RN_uUnknownMacro | C_RnCode_RN_uDuplicateMacroParam | C_RnCode_RN_uMacroParamShadow | C_RnCode_RN_uMacroCycle | C_RnCode_RN_uDuplicateMacro | C_RnCode_RN_uMacroReservedName | C_RnCode_RN_uLogLevelUnknown | C_RnCode_RN_uLogLevelNotLiteral | C_RnCode_RN_uAmbiguousImplicit | C_RnCode_RN_uAmbiguousConstructor | C_RnCode_RN_uAmbiguousConstructorInExport | C_RnCode_RN_uTypeNotExported | C_RnCode_RN_uValueNotExported | C_RnCode_RN_uSelectorConflict | C_RnCode_RN_uSelectorShared | C_RnCode_RN_uSelectorNameTaken | C_RnCode_RN_uMacroArity | C_RnCode_RN_uAmbiguousName | C_RnCode_RN_uAmbiguousMacro
and t_RnEntry = { f_RnEntry_rnEntryCode : string; f_RnEntry_rnEntryTemplate : string; f_RnEntry_rnEntryDesc : string }

# 86 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Resolve_x36_46_x36_RnCode = (Vuna_dCore.C_Show_Show ((fun sx -> (match sx with
  | C_RnCode_RN_uDuplicateImport -> "RN_DuplicateImport"
  | C_RnCode_RN_uAmbiguousConstructorExport -> "RN_AmbiguousConstructorExport"
  | C_RnCode_RN_uSelectorNotRecord -> "RN_SelectorNotRecord"
  | C_RnCode_RN_uAmbiguousModule -> "RN_AmbiguousModule"
  | C_RnCode_RN_uDuplicateFixity -> "RN_DuplicateFixity"
  | C_RnCode_RN_uBuiltinFixity -> "RN_BuiltinFixity"
  | C_RnCode_RN_uCannotExportUnknownName -> "RN_CannotExportUnknownName"
  | C_RnCode_RN_uDuplicateExport -> "RN_DuplicateExport"
  | C_RnCode_RN_uDuplicateModuleAlias -> "RN_DuplicateModuleAlias"
  | C_RnCode_RN_uInvalidModuleAlias -> "RN_InvalidModuleAlias"
  | C_RnCode_RN_uInvalidTopLevelName -> "RN_InvalidTopLevelName"
  | C_RnCode_RN_uInvalidTypeExpression -> "RN_InvalidTypeExpression"
  | C_RnCode_RN_uInvalidVariableName -> "RN_InvalidVariableName"
  | C_RnCode_RN_uModuleAliasConflict -> "RN_ModuleAliasConflict"
  | C_RnCode_RN_uModuleNameMismatch -> "RN_ModuleNameMismatch"
  | C_RnCode_RN_uModuleNotImported -> "RN_ModuleNotImported"
  | C_RnCode_RN_uTypeHasNoConstructor -> "RN_TypeHasNoConstructor"
  | C_RnCode_RN_uUnknownConstructor -> "RN_UnknownConstructor"
  | C_RnCode_RN_uUnknownClass -> "RN_UnknownClass"
  | C_RnCode_RN_uUnknownType -> "RN_UnknownType"
  | C_RnCode_RN_uUnknownFixity -> "RN_UnknownFixity"
  | C_RnCode_RN_uUnknownVariable -> "RN_UnknownVariable"
  | C_RnCode_RN_uUnknownMacro -> "RN_UnknownMacro"
  | C_RnCode_RN_uDuplicateMacroParam -> "RN_DuplicateMacroParam"
  | C_RnCode_RN_uMacroParamShadow -> "RN_MacroParamShadow"
  | C_RnCode_RN_uMacroCycle -> "RN_MacroCycle"
  | C_RnCode_RN_uDuplicateMacro -> "RN_DuplicateMacro"
  | C_RnCode_RN_uMacroReservedName -> "RN_MacroReservedName"
  | C_RnCode_RN_uLogLevelUnknown -> "RN_LogLevelUnknown"
  | C_RnCode_RN_uLogLevelNotLiteral -> "RN_LogLevelNotLiteral"
  | C_RnCode_RN_uAmbiguousImplicit -> "RN_AmbiguousImplicit"
  | C_RnCode_RN_uAmbiguousConstructor -> "RN_AmbiguousConstructor"
  | C_RnCode_RN_uAmbiguousConstructorInExport -> "RN_AmbiguousConstructorInExport"
  | C_RnCode_RN_uTypeNotExported -> "RN_TypeNotExported"
  | C_RnCode_RN_uValueNotExported -> "RN_ValueNotExported"
  | C_RnCode_RN_uSelectorConflict -> "RN_SelectorConflict"
  | C_RnCode_RN_uSelectorShared -> "RN_SelectorShared"
  | C_RnCode_RN_uSelectorNameTaken -> "RN_SelectorNameTaken"
  | C_RnCode_RN_uMacroArity -> "RN_MacroArity"
  | C_RnCode_RN_uAmbiguousName -> "RN_AmbiguousName"
  | C_RnCode_RN_uAmbiguousMacro -> "RN_AmbiguousMacro"
  | _ -> failwith "DT: impossible branch"
))))

# 86 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Resolve_x36_46_x36_RnCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uDuplicateImport, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousConstructorExport, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uSelectorNotRecord, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousModule, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uDuplicateFixity, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uBuiltinFixity, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uCannotExportUnknownName, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uDuplicateExport, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uDuplicateModuleAlias, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uInvalidModuleAlias, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uInvalidTopLevelName, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uInvalidTypeExpression, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uInvalidVariableName, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uModuleAliasConflict, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uModuleNameMismatch, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uModuleNotImported, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uTypeHasNoConstructor, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uUnknownConstructor, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uUnknownClass, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uUnknownType, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uUnknownFixity, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uUnknownVariable, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uUnknownMacro, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uDuplicateMacroParam, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uMacroParamShadow, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uMacroCycle, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uDuplicateMacro, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uMacroReservedName, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uLogLevelUnknown, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uLogLevelNotLiteral, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousImplicit, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousConstructor, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousConstructorInExport, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uTypeNotExported, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uValueNotExported, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uSelectorConflict, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uSelectorShared, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uSelectorNameTaken, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uMacroArity, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousName, (Vuna_dCore.C_List__x58__x58_ (C_RnCode_RN_uAmbiguousMacro, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 134 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnCodeText = (fun (c : t_RnCode) -> ((Vuna_dCore.v_show v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Resolve_x36_46_x36_RnCode) c))

# 138 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnCodeOf = (fun (mc0 : t_RnError) -> (match mc0 with
  | C_RnError_AmbiguousMacro (dtb__0, dtb__1, dtb__2) -> C_RnCode_RN_uAmbiguousMacro
  | C_RnError_AmbiguousName (dtb__3, dtb__4, dtb__5) -> C_RnCode_RN_uAmbiguousName
  | C_RnError_MacroArity (dtb__6, dtb__7, dtb__8) -> C_RnCode_RN_uMacroArity
  | C_RnError_SelectorNameTaken (dtb__9, dtb__10) -> C_RnCode_RN_uSelectorNameTaken
  | C_RnError_SelectorShared (dtb__11, dtb__12) -> C_RnCode_RN_uSelectorShared
  | C_RnError_SelectorConflict (dtb__13, dtb__14) -> C_RnCode_RN_uSelectorConflict
  | C_RnError_ValueNotExported (dtb__15, dtb__16) -> C_RnCode_RN_uValueNotExported
  | C_RnError_TypeNotExported (dtb__17, dtb__18) -> C_RnCode_RN_uTypeNotExported
  | C_RnError_AmbiguousConstructorInExport (dtb__19, dtb__20) -> C_RnCode_RN_uAmbiguousConstructorInExport
  | C_RnError_AmbiguousConstructor (dtb__21, dtb__22) -> C_RnCode_RN_uAmbiguousConstructor
  | C_RnError_AmbiguousImplicit (dtb__23) -> C_RnCode_RN_uAmbiguousImplicit
  | C_RnError_LogLevelNotLiteral -> C_RnCode_RN_uLogLevelNotLiteral
  | C_RnError_LogLevelUnknown (dtb__24) -> C_RnCode_RN_uLogLevelUnknown
  | C_RnError_MacroReservedName (dtb__25) -> C_RnCode_RN_uMacroReservedName
  | C_RnError_DuplicateMacro (dtb__26) -> C_RnCode_RN_uDuplicateMacro
  | C_RnError_MacroCycle (dtb__27) -> C_RnCode_RN_uMacroCycle
  | C_RnError_MacroParamShadow (dtb__28, dtb__29) -> C_RnCode_RN_uMacroParamShadow
  | C_RnError_DuplicateMacroParam (dtb__30, dtb__31) -> C_RnCode_RN_uDuplicateMacroParam
  | C_RnError_UnknownMacro (dtb__32) -> C_RnCode_RN_uUnknownMacro
  | C_RnError_UnknownVariable (dtb__33) -> C_RnCode_RN_uUnknownVariable
  | C_RnError_UnknownFixity (dtb__34) -> C_RnCode_RN_uUnknownFixity
  | C_RnError_UnknownType (dtb__35) -> C_RnCode_RN_uUnknownType
  | C_RnError_UnknownClass (dtb__36) -> C_RnCode_RN_uUnknownClass
  | C_RnError_UnknownConstructor (dtb__37) -> C_RnCode_RN_uUnknownConstructor
  | C_RnError_TypeHasNoConstructor (dtb__38, dtb__39) -> C_RnCode_RN_uTypeHasNoConstructor
  | C_RnError_ModuleNotImported (dtb__40) -> C_RnCode_RN_uModuleNotImported
  | C_RnError_ModuleNameMismatch (dtb__41) -> C_RnCode_RN_uModuleNameMismatch
  | C_RnError_ModuleAliasConflict (dtb__42) -> C_RnCode_RN_uModuleAliasConflict
  | C_RnError_InvalidVariableName (dtb__43) -> C_RnCode_RN_uInvalidVariableName
  | C_RnError_InvalidTypeExpression (dtb__44) -> C_RnCode_RN_uInvalidTypeExpression
  | C_RnError_InvalidTopLevelName (dtb__45) -> C_RnCode_RN_uInvalidTopLevelName
  | C_RnError_InvalidModuleAlias (dtb__46) -> C_RnCode_RN_uInvalidModuleAlias
  | C_RnError_DuplicateModuleAlias (dtb__47) -> C_RnCode_RN_uDuplicateModuleAlias
  | C_RnError_DuplicateExport (dtb__48) -> C_RnCode_RN_uDuplicateExport
  | C_RnError_CannotExportUnknownName (dtb__49) -> C_RnCode_RN_uCannotExportUnknownName
  | C_RnError_BuiltinFixity (dtb__50) -> C_RnCode_RN_uBuiltinFixity
  | C_RnError_DuplicateFixity (dtb__51) -> C_RnCode_RN_uDuplicateFixity
  | C_RnError_AmbiguousModule (dtb__52, dtb__53) -> C_RnCode_RN_uAmbiguousModule
  | C_RnError_SelectorNotRecord (dtb__54) -> C_RnCode_RN_uSelectorNotRecord
  | C_RnError_AmbiguousConstructorExport (dtb__55) -> C_RnCode_RN_uAmbiguousConstructorExport
  | C_RnError_DuplicateImport -> C_RnCode_RN_uDuplicateImport
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnCode = (fun (e : t_RnError) -> (v_rnCodeText (v_rnCodeOf e)))

# 188 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnTemplate = (fun (mc0 : t_RnCode) -> (match mc0 with
  | C_RnCode_RN_uAmbiguousMacro -> "ambiguous macro <0> imported from <1> and <2> (define it in this module or use one import)"
  | C_RnCode_RN_uAmbiguousName -> "ambiguous <0> <1> (imported from <2>; qualify it at the use site)"
  | C_RnCode_RN_uMacroArity -> "macro <0> expects <1> argument(s), got <2>"
  | C_RnCode_RN_uSelectorNotRecord -> "deriving (Selectors) only applies to record declarations"
  | C_RnCode_RN_uSelectorNameTaken -> "selector <0> for record <1> collides with an existing top-level definition"
  | C_RnCode_RN_uSelectorShared -> "field <0> is shared by <1>; add deriving (Selectors) to the record that owns the selector"
  | C_RnCode_RN_uSelectorConflict -> "field <0> has a selector claimed by more than one record (<1>)"
  | C_RnCode_RN_uValueNotExported -> "<0> is not exported by <1>"
  | C_RnCode_RN_uTypeNotExported -> "type <0> is not exported by <1>"
  | C_RnCode_RN_uAmbiguousConstructorInExport -> "ambiguous constructor <0> in <1> (export T(..) instead)"
  | C_RnCode_RN_uAmbiguousConstructor -> "ambiguous constructor <0> (qualify it as <1>)"
  | C_RnCode_RN_uAmbiguousImplicit -> "ambiguous implicit Prelude (found in: <0>)"
  | C_RnCode_RN_uLogLevelNotLiteral -> "log! level must be a string literal"
  | C_RnCode_RN_uLogLevelUnknown -> "unknown log level <0> (expected error, warn, info, debug, or trace)"
  | C_RnCode_RN_uMacroReservedName -> "macro name <0> is reserved for the built-in macro"
  | C_RnCode_RN_uDuplicateMacro -> "macro <0> is declared more than once in this module"
  | C_RnCode_RN_uMacroCycle -> "macro <0> expands to itself"
  | C_RnCode_RN_uMacroParamShadow -> "macro <1> template binds parameter <0>; rename the binder or the parameter"
  | C_RnCode_RN_uDuplicateMacroParam -> "macro <0> has duplicate parameter <1>"
  | C_RnCode_RN_uUnknownMacro -> "unknown macro <0>"
  | C_RnCode_RN_uUnknownVariable -> "unbound variable <0>"
  | C_RnCode_RN_uBuiltinFixity -> "the fixity of built-in operator <0> is fixed by the compiler (remove the declaration)"
  | C_RnCode_RN_uDuplicateFixity -> "operator <0> has more than one fixity declaration (a symbol must have exactly one precedence/associativity in a program)"
  | C_RnCode_RN_uUnknownFixity -> "unknown fixity for operator <0> (declare it with infixl/infixr/infix)"
  | C_RnCode_RN_uUnknownType -> "unknown type <0>"
  | C_RnCode_RN_uUnknownClass -> "unknown class <0>"
  | C_RnCode_RN_uUnknownConstructor -> "unknown constructor <0>"
  | C_RnCode_RN_uTypeHasNoConstructor -> "type <0> has no constructor <1>"
  | C_RnCode_RN_uModuleNotImported -> "module <0> is not imported"
  | C_RnCode_RN_uModuleNameMismatch -> "module name mismatch: source declares <0>"
  | C_RnCode_RN_uModuleAliasConflict -> "module alias <0> conflicts with an imported module"
  | C_RnCode_RN_uInvalidVariableName -> "invalid variable name <0>"
  | C_RnCode_RN_uInvalidTypeExpression -> "invalid type expression (<0>)"
  | C_RnCode_RN_uInvalidTopLevelName -> "invalid top-level name <0>"
  | C_RnCode_RN_uInvalidModuleAlias -> "invalid module alias <0>"
  | C_RnCode_RN_uDuplicateModuleAlias -> "duplicate module alias <0>"
  | C_RnCode_RN_uDuplicateExport -> "duplicate export <0>"
  | C_RnCode_RN_uCannotExportUnknownName -> "cannot export unknown name <0>"
  | C_RnCode_RN_uAmbiguousModule -> "ambiguous module <0> (found in: <1>)"
  | C_RnCode_RN_uAmbiguousConstructorExport -> "ambiguous constructor export <0> (write T(..) or qualify it)"
  | C_RnCode_RN_uDuplicateImport -> "duplicate import"
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnDesc = (fun (mc0 : t_RnCode) -> (match mc0 with
  | C_RnCode_RN_uAmbiguousMacro -> "\229\175\188\229\133\165\231\154\132\229\174\143\229\144\141\230\173\167\228\185\137"
  | C_RnCode_RN_uAmbiguousName -> "\229\175\188\229\133\165\231\154\132\230\157\161\231\155\174\229\144\141\230\173\167\228\185\137"
  | C_RnCode_RN_uMacroArity -> "\229\174\143\229\174\158\229\143\130\228\184\170\230\149\176\228\184\141\229\140\185\233\133\141"
  | C_RnCode_RN_uSelectorNameTaken -> "\233\128\137\230\139\169\229\153\168\228\184\142\229\183\178\230\156\137\233\161\182\229\177\130\229\163\176\230\152\142\229\144\140\229\144\141"
  | C_RnCode_RN_uSelectorShared -> "\229\144\140\229\144\141\229\173\151\230\174\181\230\151\160\228\186\186\232\174\164\233\162\134\233\128\137\230\139\169\229\153\168"
  | C_RnCode_RN_uSelectorConflict -> "\229\173\151\230\174\181\233\128\137\230\139\169\229\153\168\232\162\171\229\164\154\228\184\170 record \232\174\164\233\162\134"
  | C_RnCode_RN_uValueNotExported -> "\229\128\188\230\156\170\232\162\171\229\175\188\229\135\186"
  | C_RnCode_RN_uTypeNotExported -> "\231\177\187\229\158\139\230\156\170\232\162\171\229\175\188\229\135\186"
  | C_RnCode_RN_uAmbiguousConstructorInExport -> "\229\175\188\229\135\186\228\184\173\230\158\132\233\128\160\229\173\144\230\173\167\228\185\137"
  | C_RnCode_RN_uAmbiguousConstructor -> "\230\158\132\233\128\160\229\173\144\230\173\167\228\185\137"
  | C_RnCode_RN_uAmbiguousImplicit -> "\233\154\144\229\188\143 Prelude \230\173\167\228\185\137"
  | C_RnCode_RN_uLogLevelNotLiteral -> "\230\151\165\229\191\151\231\186\167\229\136\171\229\191\133\233\161\187\230\152\175\229\173\151\231\172\166\228\184\178\229\173\151\233\157\162\233\135\143"
  | C_RnCode_RN_uLogLevelUnknown -> "\230\156\170\231\159\165\230\151\165\229\191\151\231\186\167\229\136\171"
  | C_RnCode_RN_uMacroReservedName -> "\229\174\143\229\144\141\230\152\175\228\191\157\231\149\153\231\154\132\229\134\133\231\189\174\229\174\143\229\144\141"
  | C_RnCode_RN_uDuplicateMacro -> "\229\144\140\228\184\128\230\168\161\229\157\151\229\134\133\229\174\143\233\135\141\229\144\141"
  | C_RnCode_RN_uMacroCycle -> "\229\174\143\229\177\149\229\188\128\229\190\170\231\142\175"
  | C_RnCode_RN_uMacroParamShadow -> "\229\174\143\230\168\161\230\157\191 binder \233\129\174\232\148\189\229\143\130\230\149\176"
  | C_RnCode_RN_uDuplicateMacroParam -> "\229\174\143\229\143\130\230\149\176\233\135\141\229\144\141"
  | C_RnCode_RN_uUnknownMacro -> "\230\156\170\231\159\165\229\174\143"
  | C_RnCode_RN_uUnknownVariable -> "\230\156\170\231\187\145\229\174\154\229\143\152\233\135\143"
  | C_RnCode_RN_uUnknownFixity -> "\230\156\170\231\159\165\232\191\144\231\174\151\231\172\166 fixity"
  | C_RnCode_RN_uUnknownType -> "\230\156\170\231\159\165\231\177\187\229\158\139"
  | C_RnCode_RN_uUnknownClass -> "\230\156\170\231\159\165\231\177\187\229\158\139\231\177\187"
  | C_RnCode_RN_uUnknownConstructor -> "\230\156\170\231\159\165\230\158\132\233\128\160\229\173\144"
  | C_RnCode_RN_uTypeHasNoConstructor -> "\231\177\187\229\158\139\230\178\161\230\156\137\232\175\165\230\158\132\233\128\160\229\173\144"
  | C_RnCode_RN_uModuleNotImported -> "\230\168\161\229\157\151\230\156\170\232\162\171\229\175\188\229\133\165"
  | C_RnCode_RN_uModuleNameMismatch -> "\230\168\161\229\157\151\229\144\141\228\184\141\229\140\185\233\133\141"
  | C_RnCode_RN_uModuleAliasConflict -> "\230\168\161\229\157\151\229\136\171\229\144\141\228\184\142\229\175\188\229\133\165\229\134\178\231\170\129"
  | C_RnCode_RN_uInvalidVariableName -> "\233\157\158\230\179\149\229\143\152\233\135\143\229\144\141"
  | C_RnCode_RN_uInvalidTypeExpression -> "\233\157\158\230\179\149\231\177\187\229\158\139\232\161\168\232\190\190\229\188\143"
  | C_RnCode_RN_uInvalidTopLevelName -> "\233\157\158\230\179\149\233\161\182\229\177\130\229\144\141"
  | C_RnCode_RN_uInvalidModuleAlias -> "\233\157\158\230\179\149\230\168\161\229\157\151\229\136\171\229\144\141"
  | C_RnCode_RN_uDuplicateModuleAlias -> "\233\135\141\229\164\141\230\168\161\229\157\151\229\136\171\229\144\141"
  | C_RnCode_RN_uDuplicateExport -> "\233\135\141\229\164\141\229\175\188\229\135\186"
  | C_RnCode_RN_uCannotExportUnknownName -> "\229\175\188\229\135\186\230\156\170\231\159\165\229\144\141\229\173\151"
  | C_RnCode_RN_uBuiltinFixity -> "\229\134\133\229\187\186\232\191\144\231\174\151\231\172\166 fixity \231\148\177\231\188\150\232\175\145\229\153\168\229\155\186\229\174\154"
  | C_RnCode_RN_uDuplicateFixity -> "\232\191\144\231\174\151\231\172\166 fixity \233\135\141\229\164\141\229\163\176\230\152\142"
  | C_RnCode_RN_uAmbiguousModule -> "\230\168\161\229\157\151\229\144\141\230\173\167\228\185\137"
  | C_RnCode_RN_uSelectorNotRecord -> "deriving (Selectors) \231\148\168\229\156\168\233\157\158 record \228\184\138"
  | C_RnCode_RN_uAmbiguousConstructorExport -> "\229\175\188\229\135\186\231\154\132\230\158\132\233\128\160\229\173\144\229\144\141\230\156\137\230\173\167\228\185\137"
  | C_RnCode_RN_uDuplicateImport -> "\233\135\141\229\164\141\229\175\188\229\133\165"
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnMsg = (fun (e : t_RnError) (args : string Vuna_dCore.t_Vec) -> (let c = (v_rnCodeOf e) in (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhResolve) Base_dDiagnostic.C_Category_CatNames) (v_rnCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_rnTemplate c)) args))))

# 293 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnErr = (fun (sp : Base_dLoc.t_Span) (e : t_RnError) (args : string Vuna_dCore.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (sp)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) ((v_rnMsg e) args)))))

# 297 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnNoLoc = (fun (e : t_RnError) (args : string Vuna_dCore.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((v_rnMsg e) args))))

# 301 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnAt0 = (fun (sp : Base_dLoc.t_Span) (e : t_RnError) -> (((v_rnErr sp) e) Vuna_dCore.C_Vec_Nil))

# 305 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnAt1 = (fun (sp : Base_dLoc.t_Span) (e : t_RnError) (a0 : string) -> (((v_rnErr sp) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, Vuna_dCore.C_Vec_Nil))))

# 309 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnAt2 = (fun (sp : Base_dLoc.t_Span) (e : t_RnError) (a0 : string) (a1 : string) -> (((v_rnErr sp) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, Vuna_dCore.C_Vec_Nil))))))

# 313 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnAt3 = (fun (sp : Base_dLoc.t_Span) (e : t_RnError) (a0 : string) (a1 : string) (a2 : string) -> (((v_rnErr sp) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, (Vuna_dCore.C_Vec__x58__x58_ (a2, Vuna_dCore.C_Vec_Nil))))))))

# 317 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnNoLoc0 = (fun (e : t_RnError) -> ((v_rnNoLoc e) Vuna_dCore.C_Vec_Nil))

# 321 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnNoLoc1 = (fun (e : t_RnError) (a0 : string) -> ((v_rnNoLoc e) (Vuna_dCore.C_Vec__x58__x58_ (a0, Vuna_dCore.C_Vec_Nil))))

# 325 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnNoLoc2 = (fun (e : t_RnError) (a0 : string) (a1 : string) -> ((v_rnNoLoc e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, Vuna_dCore.C_Vec_Nil))))))

# 329 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnNoLoc3 = (fun (e : t_RnError) (a0 : string) (a1 : string) (a2 : string) -> ((v_rnNoLoc e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, (Vuna_dCore.C_Vec__x58__x58_ (a2, Vuna_dCore.C_Vec_Nil))))))))

# 338 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_allRnCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Resolve_x36_46_x36_RnCode)

# 342 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnAll = ((B_dData_dList.v_map (fun (c : t_RnCode) -> { f_RnEntry_rnEntryCode = (v_rnCodeText c); f_RnEntry_rnEntryTemplate = (v_rnTemplate c); f_RnEntry_rnEntryDesc = (v_rnDesc c) })) v_allRnCodes)

# 333 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnEntryCode = (fun (p : t_RnEntry) -> (match p with
  | { f_RnEntry_rnEntryCode = dtb__56; f_RnEntry_rnEntryTemplate = dtb__57; f_RnEntry_rnEntryDesc = dtb__58 } -> dtb__56
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnEntryTemplate = (fun (p : t_RnEntry) -> (match p with
  | { f_RnEntry_rnEntryCode = dtb__59; f_RnEntry_rnEntryTemplate = dtb__60; f_RnEntry_rnEntryDesc = dtb__61 } -> dtb__60
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Compiler/Base/ErrorCatalog/Resolve.vuna"
let v_rnEntryDesc = (fun (p : t_RnEntry) -> (match p with
  | { f_RnEntry_rnEntryCode = dtb__62; f_RnEntry_rnEntryTemplate = dtb__63; f_RnEntry_rnEntryDesc = dtb__64 } -> dtb__64
  | _ -> failwith "DT: impossible branch"
))
