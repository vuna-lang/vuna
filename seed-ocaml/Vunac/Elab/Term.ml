open Vuna_runtime
# 14 "Vunac/Elab/Term.vuna"
let v_deferDictBinder = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (clo : Core_dTerm.t_Closure) (args : Frontend_dAst.t_Expr Core.t_List) (sp : Base_dLoc.t_Span) -> (((((((((Elab_dTerm_dImpl.v_deferDictBinderFuel 64) globals) ctx) ec) dom) clo) args) sp) B_dData_dMaybe.C_Maybe_Nothing))

# 18 "Vunac/Elab/Term.vuna"
let v_specializeCmpApp = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_specializeCmpAppFuel 256) a1) a2) a3) a4) a5) a6))

# 21 "Vunac/Elab/Term.vuna"
let v_specializeEqApp = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_specializeEqAppFuel 256) a1) a2) a3) a4) a5) a6))

# 24 "Vunac/Elab/Term.vuna"
let v_checkTypeInfer = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) -> (((((Elab_dTerm_dImpl.v_checkTypeInferFuel ((Frontend_dAstWeight.v_exprBudget 256) a4)) a1) a2) a3) a4))

# 27 "Vunac/Elab/Term.vuna"
let v_checkByInfer = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Core_dTerm.t_Value) -> ((((((Elab_dTerm_dImpl.v_checkByInferFuel ((Frontend_dAstWeight.v_exprBudget 256) a4)) a1) a2) a3) a4) a5))

# 30 "Vunac/Elab/Term.vuna"
let v_inferLetIgnored = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a6 : Frontend_dAst.t_Expr) (a7 : bool) (a8 : Base_dLoc.t_Span) (a9 : Base_dLoc.t_Span) -> ((((((((((Elab_dTerm_dImpl.v_inferLetIgnoredFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9))

# 33 "Vunac/Elab/Term.vuna"
let v_inferLetBound = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr) (a6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a7 : Frontend_dAst.t_Expr) (a8 : bool) (a9 : Base_dLoc.t_Span) (a10 : Base_dLoc.t_Span) -> (((((((((((Elab_dTerm_dImpl.v_inferLetBoundFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 36 "Vunac/Elab/Term.vuna"
let v_inferLet = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Binding Core.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : bool) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_inferLetFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 39 "Vunac/Elab/Term.vuna"
let v_inferLetGo = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : bool) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_inferLetGoFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 42 "Vunac/Elab/Term.vuna"
let v_checkAppCtor = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkAppCtorFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 45 "Vunac/Elab/Term.vuna"
let v_checkAppUnderType = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkAppUnderTypeFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 48 "Vunac/Elab/Term.vuna"
let v_checkApp = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkAppFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 51 "Vunac/Elab/Term.vuna"
let v_checkAppGeneral = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkAppGeneralFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 54 "Vunac/Elab/Term.vuna"
let v_specializeOpApp = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_specializeOpAppFuel 256) a1) a2) a3) a4) a5) a6))

# 57 "Vunac/Elab/Term.vuna"
let v_specializeBoolApp = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_specializeBoolAppFuel 256) a1) a2) a3) a4) a5) a6))

# 60 "Vunac/Elab/Term.vuna"
let v_checkLam = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : (string, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkLamFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 63 "Vunac/Elab/Term.vuna"
let v_checkLetOne = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (a5 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a6 : Frontend_dAst.t_Expr) (a7 : bool) (a8 : Core_dTerm.t_Value) (a9 : Base_dLoc.t_Span) -> ((((((((((Elab_dTerm_dImpl.v_checkLetOneFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9))

# 66 "Vunac/Elab/Term.vuna"
let v_checkLet = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Binding Core.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : bool) (a7 : Core_dTerm.t_Value) (a8 : Base_dLoc.t_Span) -> (((((((((Elab_dTerm_dImpl.v_checkLetFuel 256) a1) a2) a3) a4) a5) a6) a7) a8))

# 69 "Vunac/Elab/Term.vuna"
let v_checkLetGo = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a5 : Frontend_dAst.t_Expr) (a6 : bool) (a7 : Core_dTerm.t_Value) (a8 : Base_dLoc.t_Span) -> (((((((((Elab_dTerm_dImpl.v_checkLetGoFuel 256) a1) a2) a3) a4) a5) a6) a7) a8))

# 72 "Vunac/Elab/Term.vuna"
let v_checkLitBoundVar = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : string) (a6 : string) (a7 : Frontend_dAst.t_Expr) (a8 : Core_dTerm.t_Value) (a9 : Base_dLoc.t_Span) (a10 : Base_dLoc.t_Span) -> (((((((((((Elab_dTerm_dImpl.v_checkLitBoundVarFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 76 "Vunac/Elab/Term.vuna"
let v_litAltStep = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : string) (a6 : Core_dTerm.t_Term) (a7 : Frontend_dAst.t_Expr) (a8 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a9 : Core_dTerm.t_Value) (a10 : Base_dLoc.t_Span) -> (((((((((((Elab_dTerm_dImpl.v_litAltStepFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 79 "Vunac/Elab/Term.vuna"
let v_checkLitCase = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : string) (a6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a7 : Core_dTerm.t_Value) (a8 : Base_dLoc.t_Span) -> (((((((((Elab_dTerm_dImpl.v_checkLitCaseFuel 256) a1) a2) a3) a4) a5) a6) a7) a8))

# 82 "Vunac/Elab/Term.vuna"
let v_checkLitAlts = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : string) (a6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a7 : Core_dTerm.t_Value) (a8 : Base_dLoc.t_Span) -> (((((((((Elab_dTerm_dImpl.v_checkLitAltsFuel 256) a1) a2) a3) a4) a5) a6) a7) a8))

# 85 "Vunac/Elab/Term.vuna"
let v_checkBoolCase = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkBoolCaseFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 88 "Vunac/Elab/Term.vuna"
let v_boolAlt = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a5 : string) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_boolAltFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 91 "Vunac/Elab/Term.vuna"
let v_boolAltGo = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a5 : string) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) (a8 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (((((((((Elab_dTerm_dImpl.v_boolAltGoFuel 256) a1) a2) a3) a4) a5) a6) a7) a8))

# 94 "Vunac/Elab/Term.vuna"
let v_elabCatchAll = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Value) (a5 : Elab_dTypes.t_DtData) (a6 : Core_dTerm.t_Value Core.t_List) (a7 : Core_dTerm.t_Value) (a8 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a9 : Core_dTerm.t_CaseAlt Core.t_List) (a10 : Frontend_dAst.t_Expr) (a11 : string) (a12 : Base_dLoc.t_Span) -> (((((((((((((Elab_dTerm_dImpl.v_elabCatchAllFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10) a11) a12))

# 98 "Vunac/Elab/Term.vuna"
let v_checkE = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Core_dTerm.t_Value) -> ((((((Elab_dTerm_dImpl.v_checkEFuel ((Frontend_dAstWeight.v_exprBudget 256) a4)) a1) a2) a3) a4) a5))

# 101 "Vunac/Elab/Term.vuna"
let v_inferPi = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : bool) (a6 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (a7 : Frontend_dAst.t_Expr) (a8 : Frontend_dAst.t_Expr) (a9 : Base_dLoc.t_Span) -> ((((((((((Elab_dTerm_dImpl.v_inferPiFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9))

# 104 "Vunac/Elab/Term.vuna"
let v_inferAnn = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Frontend_dAst.t_Expr) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_inferAnnFuel 256) a1) a2) a3) a4) a5) a6))

# 107 "Vunac/Elab/Term.vuna"
let v_checkType = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) -> (((((Elab_dTerm_dImpl.v_checkTypeFuel ((Frontend_dAstWeight.v_exprBudget 256) a4)) a1) a2) a3) a4))

# 110 "Vunac/Elab/Term.vuna"
let v_inferAppUnderType = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : string) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_inferAppUnderTypeFuel 256) a1) a2) a3) a4) a5) a6))

# 113 "Vunac/Elab/Term.vuna"
let v_inferArgs = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Value) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_inferArgsFuel 256) a1) a2) a3) a4) a5) a6) B_dData_dMaybe.C_Maybe_Nothing))

# 116 "Vunac/Elab/Term.vuna"
let v_constrainDictDom = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ec) (a3 : Elab_dTypes.t_Ctx) (a4 : Core_dTerm.t_Value) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_constrainDictDomFuel 256) a1) a2) a3) a4) a5) a6))

# 119 "Vunac/Elab/Term.vuna"
let v_constrainDictDomGoK = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ec) (a3 : Elab_dTypes.t_Ctx) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) (a6 : Frontend_dAst.t_Expr Core.t_List) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_constrainDictDomGoKFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 122 "Vunac/Elab/Term.vuna"
let v_inferApp = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_inferAppFuel 256) a1) a2) a3) a4) a5) a6) B_dData_dMaybe.C_Maybe_Nothing))

# 125 "Vunac/Elab/Term.vuna"
let v_inferAppGeneral = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_inferAppGeneralFuel 256) a1) a2) a3) a4) a5) a6) B_dData_dMaybe.C_Maybe_Nothing))

# 128 "Vunac/Elab/Term.vuna"
let v_inferAppGeneralGo = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Frontend_dAst.t_Expr Core.t_List) (a6 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_inferAppGeneralGoFuel 256) a1) a2) a3) a4) a5) a6) B_dData_dMaybe.C_Maybe_Nothing))

# 131 "Vunac/Elab/Term.vuna"
let v_checkCondBool = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : Base_dLoc.t_Span) -> ((((((Elab_dTerm_dImpl.v_checkCondBoolFuel 256) a1) a2) a3) a4) a5))

# 134 "Vunac/Elab/Term.vuna"
let v_inferE = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) -> (((((Elab_dTerm_dImpl.v_inferEFuel ((Frontend_dAstWeight.v_exprBudget 256) a4)) a1) a2) a3) a4))

# 137 "Vunac/Elab/Term.vuna"
let v_inferCaseE = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a6 : Base_dLoc.t_Span) -> (((((((Elab_dTerm_dImpl.v_inferCaseEFuel 256) a1) a2) a3) a4) a5) a6))

# 140 "Vunac/Elab/Term.vuna"
let v_checkCase = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Frontend_dAst.t_Expr) (a5 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Base_dLoc.t_Span) -> ((((((((Elab_dTerm_dImpl.v_checkCaseFuel 256) a1) a2) a3) a4) a5) a6) a7))

# 143 "Vunac/Elab/Term.vuna"
let v_checkCaseFam = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : Core_dTerm.t_Value) (a6 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a7 : Core_dTerm.t_Value) (a8 : Base_dLoc.t_Span) -> (((((((((Elab_dTerm_dImpl.v_checkCaseFamFuel 256) a1) a2) a3) a4) a5) a6) a7) a8))

# 146 "Vunac/Elab/Term.vuna"
let v_checkCaseOf = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Term) (a5 : Core_dTerm.t_Value) (a6 : string) (a7 : Core_dTerm.t_Value Core.t_List) (a8 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a9 : Core_dTerm.t_Value) (a10 : Base_dLoc.t_Span) -> (((((((((((Elab_dTerm_dImpl.v_checkCaseOfFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 149 "Vunac/Elab/Term.vuna"
let v_elabCaseAlts = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Core_dTerm.t_Value) (a5 : Elab_dTypes.t_DtData) (a6 : Core_dTerm.t_Value Core.t_List) (a7 : Core_dTerm.t_Value) (a8 : Core_dTerm.t_Value) (a9 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (a10 : Core_dTerm.t_CaseAlt Core.t_List) -> (((((((((((Elab_dTerm_dImpl.v_elabCaseAltsFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10))

# 152 "Vunac/Elab/Term.vuna"
let v_elabConAlt = (fun (a1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (a2 : Elab_dTypes.t_Ctx) (a3 : Elab_dTypes.t_Ec) (a4 : Elab_dTypes.t_DtData) (a5 : Core_dTerm.t_Value Core.t_List) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) (a8 : string) (a9 : Frontend_dAst.t_Pat Core.t_List) (a10 : Base_dLoc.t_Span) (a11 : Frontend_dAst.t_Expr) -> ((((((((((((Elab_dTerm_dImpl.v_elabConAltFuel 256) a1) a2) a3) a4) a5) a6) a7) a8) a9) a10) a11))

# 157 "Vunac/Elab/Term.vuna"
let v_resolveOverFunPats = (fun (a1 : Elab_dTypes.t_Ec) (a2 : Elab_dTypes.t_Ctx) (a3 : Core_dTerm.t_Value) (a4 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((Elab_dTerm_dImpl.v_resolveOverFunPats a1) a2) a3) a4))
