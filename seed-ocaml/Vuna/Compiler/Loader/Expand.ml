open Vuna_runtime
type t_ExpandCtx = { f_ExpandCtx_ecEnv : Loader_dMacro.t_MacroEnv; f_ExpandCtx_ecSite : string; f_ExpandCtx_ecTable : Loader_dMacro.t_MacroTable; f_ExpandCtx_ecStack : string B_dData_dList.t_List }

# 35 "Vuna/Compiler/Loader/Expand.vuna"
let v_expandFuelBound = 1073741824

# 152 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_stampPat = (fun (fuel : int) (r : Frontend_dAst.t_NodeRef) (p : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCommon.v_bind ((Frontend_dAstWalk.v_mapPat ((v_stampPat (fuel - 1)) r)) p)) (fun (p2 : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dAst.v_withPatRef r) p2)))))))

# 143 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_stampExpr = (fun (fuel : int) (r : Frontend_dAst.t_NodeRef) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else ((Base_dCommon.v_bind (((Frontend_dAstWalk.v_mapExprPat ((v_stampExpr (fuel - 1)) r)) ((v_stampPat (fuel - 1)) r)) e)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dAst.v_withExprRef r) e2)))))))

# 188 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_foldFieldSegs = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (((v_foldFieldSegs (Frontend_dAst.C_Expr_EField (mc0, dtb__0, mc2))) dtb__1) mc2)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Loader/Expand.vuna"
let v_foldFields = (fun (base : Frontend_dAst.t_Expr) (dots : string) (ref : Frontend_dAst.t_NodeRef) -> (match (Base_dLoc.v_splitOnDot dots) with
  | B_dData_dList.C_List_Nil -> base
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (((v_foldFieldSegs (Frontend_dAst.C_Expr_EField (base, dtb__2, ref))) dtb__3) ref)
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_paramIndexGo = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (if (dtb__4 = mc2) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_paramIndexGo (mc0 + 1)) dtb__5) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Loader/Expand.vuna"
let v_paramIndex = (fun (params : string B_dData_dList.t_List) (name : string) -> (((v_paramIndexGo 0) params) name))

# 199 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_argAt = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : int) (mc2 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (if (mc1 <= 0) then dtb__6 else (((v_argAt dtb__7) (mc1 - 1)) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_substParams = (fun (fuel : int) (params : string B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__8, dtb__9) -> (match ((v_paramIndex params) dtb__8) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_argAt args) dtb__10) e)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut7 = (Base_dLoc.v_splitOnDot dtb__8) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (match ((v_paramIndex params) dtb__11) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (((v_foldFields (((v_argAt args) dtb__15) e)) ((Frontend_dReserved.v_dropNamePrefix (dtb__11 ^ ".")) dtb__8)) dtb__9)
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | _ -> failwith "DT: impossible branch"
)
  | _ -> e
)
  | _ -> e
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match ((Frontend_dAstWalk.v_mapExpr (fun (child : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC (((((v_substParams (fuel - 1)) params) args) child))))) e) with
  | Base_dDiagnostic.C_Check_OkC (dtb__16) -> dtb__16
  | Base_dDiagnostic.C_Check_ErrC (dtb__17) -> e
  | _ -> failwith "DT: impossible branch"
)
)))

# 137 "Vuna/Compiler/Loader/Expand.vuna"
let v_substAndStamp = (fun (params : string B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCommon.v_bind (((v_stampExpr v_expandFuelBound) sp) body)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC (((((v_substParams v_expandFuelBound) params) args) body2))))))

# 225 "Vuna/Compiler/Loader/Expand.vuna"
let v_internalRef = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EVar (("!" ^ name), (Frontend_dAst.v_synthNodeRef sp))))

# 229 "Vuna/Compiler/Loader/Expand.vuna"
let v_logLevelOf = (fun (s : string) -> ((B_dData_dList.v_lookupPair s) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "error"; B_dData_dTuple.f_Tuple2_t2_u1 = 0 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "warn"; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "info"; B_dData_dTuple.f_Tuple2_t2_u1 = 2 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "debug"; B_dData_dTuple.f_Tuple2_t2_u1 = 3 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "trace"; B_dData_dTuple.f_Tuple2_t2_u1 = 4 }, B_dData_dList.C_List_Nil))))))))))))

# 233 "Vuna/Compiler/Loader/Expand.vuna"
let v_logOnRef = (fun (level : int) (scope : string) (sp : Frontend_dAst.t_NodeRef) -> (let sref = (Frontend_dAst.v_synthNodeRef sp) in (Frontend_dAst.C_Expr_EApp (((v_internalRef Base_dIntrinsics.v_logOnIntrinsicName) sref), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EInt (level, sref)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (scope, sref)), B_dData_dList.C_List_Nil)))), sref))))

# 241 "Vuna/Compiler/Loader/Expand.vuna"
let v_logExpand = (fun (scope : string) (level : int) (msg : Frontend_dAst.t_Expr) (sp : Frontend_dAst.t_NodeRef) -> (let sref = (Frontend_dAst.v_synthNodeRef sp) in (Frontend_dAst.C_Expr_EIf ((((v_logOnRef level) scope) sref), (Frontend_dAst.C_Expr_EApp (((v_internalRef Base_dIntrinsics.v_logEmitIntrinsicName) sref), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EInt (level, sref)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (scope, sref)), (B_dData_dList.C_List__x58__x58_ (msg, B_dData_dList.C_List_Nil)))))), sref)), (Frontend_dAst.C_Expr_EInt (0, sref)), sref))))

# 251 "Vuna/Compiler/Loader/Expand.vuna"
let v_macroArityMismatch = (fun (name : string) (expected : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let expectedText = (string_of_int expected) in (let actualText = (string_of_int (B_dData_dList.v_length args)) in (((((Base_dErrorCatalog_dResolve.v_rnAt3 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dResolve.C_RnError_MacroArity (name, expectedText, actualText))) name) expectedText) actualText))))

# 99 "Vuna/Compiler/Loader/Expand.vuna"
let v_expandLog = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__19 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__21 with
  | B_dData_dList.C_List_Nil -> (match dtb__18 with
  | Frontend_dAst.C_Expr_EStr (dtb__22, dtb__23) -> (match (v_logLevelOf dtb__22) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (Base_dDiagnostic.C_Check_OkC (((((v_logExpand mc0) dtb__24) dtb__20) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan mc2)) (Base_dErrorCatalog_dResolve.C_RnError_LogLevelUnknown (dtb__22))) dtb__22)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dErrorCatalog_dResolve.v_rnAt0 (Frontend_dAst.v_nodeRefSpan mc2)) Base_dErrorCatalog_dResolve.C_RnError_LogLevelNotLiteral)
)
  | _ -> ((((v_macroArityMismatch "log") 2) mc1) mc2)
)
  | _ -> ((((v_macroArityMismatch "log") 2) mc1) mc2)
)
  | _ -> ((((v_macroArityMismatch "log") 2) mc1) mc2)
))

# 109 "Vuna/Compiler/Loader/Expand.vuna"
let v_expandMark = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> (match dtb__26 with
  | B_dData_dList.C_List_Nil -> (let sref = (Frontend_dAst.v_synthNodeRef mc1) in (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (((v_internalRef Base_dIntrinsics.v_obsMarkIntrinsicName) sref), (B_dData_dList.C_List__x58__x58_ (dtb__25, B_dData_dList.C_List_Nil)), sref)))))
  | _ -> ((((v_macroArityMismatch "mark") 1) mc0) mc1)
)
  | _ -> ((((v_macroArityMismatch "mark") 1) mc0) mc1)
))

# 64 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_expandExpr = (fun (fuel : int) (ctx : t_ExpandCtx) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__27, dtb__28) -> (match (Frontend_dReserved.v_macroNameOf dtb__27) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (((((v_expandCall (fuel - 1)) ctx) dtb__29) B_dData_dList.C_List_Nil) dtb__28)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (e))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_EApp (dtb__30, dtb__31, dtb__32) -> (match dtb__30 with
  | Frontend_dAst.C_Expr_EVar (dtb__33, dtb__34) -> (match (Frontend_dReserved.v_macroNameOf dtb__33) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> ((Base_dCommon.v_bind ((Frontend_dAstWalk.v_mapExprList ((v_expandExpr (fuel - 1)) ctx)) dtb__31)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (((((v_expandCall (fuel - 1)) ctx) dtb__35) args2) dtb__32)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dAstWalk.v_mapExpr ((v_expandExpr (fuel - 1)) ctx)) e)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Frontend_dAstWalk.v_mapExpr ((v_expandExpr (fuel - 1)) ctx)) e)
)
  | _ -> ((Frontend_dAstWalk.v_mapExpr ((v_expandExpr (fuel - 1)) ctx)) e)
)))
# 86 "Vuna/Compiler/Loader/Expand.vuna"
and v_expandCall = (fun (fuel : int) (ctx : t_ExpandCtx) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else (if (name = "log") then (((v_expandLog (ctx).f_ExpandCtx_ecSite) args) sp) else (if (name = "mark") then ((v_expandMark args) sp) else (match ((Loader_dMacro.v_lookupMacro (ctx).f_ExpandCtx_ecTable) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dResolve.C_RnError_UnknownMacro (name))) name)
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (((((v_expandUserMacro (fuel - 1)) ctx) dtb__36) args) sp)
  | _ -> failwith "DT: impossible branch"
)))))
# 116 "Vuna/Compiler/Loader/Expand.vuna"
and v_expandUserMacro = (fun (fuel : int) (ctx : t_ExpandCtx) (def : Loader_dMacro.t_MacroDef) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let key = (String.concat "" [(def).Loader_dMacro.f_MacroDef_macroDefModule; "|"; (def).Loader_dMacro.f_MacroDef_macroDefName]) in (if ((B_dData_dList.v_memName key) (ctx).f_ExpandCtx_ecStack) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dResolve.C_RnError_MacroCycle ((def).Loader_dMacro.f_MacroDef_macroDefName))) (def).Loader_dMacro.f_MacroDef_macroDefName) else (if ((B_dData_dList.v_length args) <> (B_dData_dList.v_length (def).Loader_dMacro.f_MacroDef_macroDefParams)) then ((((v_macroArityMismatch (def).Loader_dMacro.f_MacroDef_macroDefName) (B_dData_dList.v_length (def).Loader_dMacro.f_MacroDef_macroDefParams)) args) sp) else ((Base_dCommon.v_bind ((((v_substAndStamp (def).Loader_dMacro.f_MacroDef_macroDefParams) args) (def).Loader_dMacro.f_MacroDef_macroDefBody) (Frontend_dAst.v_synthNodeRef sp))) (fun (body : Frontend_dAst.t_Expr) -> (let table = (match ((Loader_dMacro.v_tableForSite (ctx).f_ExpandCtx_ecEnv) (def).Loader_dMacro.f_MacroDef_macroDefModule) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> dtb__37
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in (let ctx2 = { f_ExpandCtx_ecEnv = (ctx).f_ExpandCtx_ecEnv; f_ExpandCtx_ecSite = (def).Loader_dMacro.f_MacroDef_macroDefModule; f_ExpandCtx_ecTable = table; f_ExpandCtx_ecStack = (B_dData_dList.C_List__x58__x58_ (key, (ctx).f_ExpandCtx_ecStack)) } in (((v_expandExpr fuel) ctx2) body)))))))))

# 50 "Vuna/Compiler/Loader/Expand.vuna"
let rec v_expandDecl = (fun (fuel : int) (ctx : t_ExpandCtx) (d : Frontend_dAst.t_Decl) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "macro expansion") else (((((Frontend_dAstWalk.v_mapDeclWith ((v_expandExpr (fuel - 1)) ctx)) (fun (p : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC (p)))) ((v_expandDecl (fuel - 1)) ctx)) (fun (param : Frontend_dAst.t_ClassParam) -> (Base_dDiagnostic.C_Check_OkC (param)))) d)))

# 46 "Vuna/Compiler/Loader/Expand.vuna"
let v_expandDecls = (fun (env : Loader_dMacro.t_MacroEnv) (site : string) (table : Loader_dMacro.t_MacroTable) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Frontend_dAstWalk.v_mapDeclsWith ((v_expandDecl v_expandFuelBound) { f_ExpandCtx_ecEnv = env; f_ExpandCtx_ecSite = site; f_ExpandCtx_ecTable = table; f_ExpandCtx_ecStack = B_dData_dList.C_List_Nil })) decls))

# 204 "Vuna/Compiler/Loader/Expand.vuna"
let v_expandCallExpr = (fun (scope : string) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCommon.v_bind ((Frontend_dAstWalk.v_mapExprList ((v_expandExpr v_expandFuelBound) { f_ExpandCtx_ecEnv = Loader_dMacro.v_emptyMacroEnv; f_ExpandCtx_ecSite = scope; f_ExpandCtx_ecTable = Loader_dMacro.v_emptyMacroTable; f_ExpandCtx_ecStack = B_dData_dList.C_List_Nil })) args)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (((((v_expandCall v_expandFuelBound) { f_ExpandCtx_ecEnv = Loader_dMacro.v_emptyMacroEnv; f_ExpandCtx_ecSite = scope; f_ExpandCtx_ecTable = Loader_dMacro.v_emptyMacroTable; f_ExpandCtx_ecStack = B_dData_dList.C_List_Nil }) name) args2) sp))))

# 211 "Vuna/Compiler/Loader/Expand.vuna"
let v_expandCallExprWith = (fun (env : Loader_dMacro.t_MacroEnv) (scope : string) (table : Loader_dMacro.t_MacroTable) (name : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let ctx = { f_ExpandCtx_ecEnv = env; f_ExpandCtx_ecSite = scope; f_ExpandCtx_ecTable = table; f_ExpandCtx_ecStack = B_dData_dList.C_List_Nil } in ((Base_dCommon.v_bind ((Frontend_dAstWalk.v_mapExprList ((v_expandExpr v_expandFuelBound) ctx)) args)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (((((v_expandCall v_expandFuelBound) ctx) name) args2) sp)))))

# 39 "Vuna/Compiler/Loader/Expand.vuna"
let v_ecEnv = (fun (p : t_ExpandCtx) -> (match p with
  | { f_ExpandCtx_ecEnv = dtb__38; f_ExpandCtx_ecSite = dtb__39; f_ExpandCtx_ecTable = dtb__40; f_ExpandCtx_ecStack = dtb__41 } -> dtb__38
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Loader/Expand.vuna"
let v_ecSite = (fun (p : t_ExpandCtx) -> (match p with
  | { f_ExpandCtx_ecEnv = dtb__42; f_ExpandCtx_ecSite = dtb__43; f_ExpandCtx_ecTable = dtb__44; f_ExpandCtx_ecStack = dtb__45 } -> dtb__43
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Loader/Expand.vuna"
let v_ecTable = (fun (p : t_ExpandCtx) -> (match p with
  | { f_ExpandCtx_ecEnv = dtb__46; f_ExpandCtx_ecSite = dtb__47; f_ExpandCtx_ecTable = dtb__48; f_ExpandCtx_ecStack = dtb__49 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Loader/Expand.vuna"
let v_ecStack = (fun (p : t_ExpandCtx) -> (match p with
  | { f_ExpandCtx_ecEnv = dtb__50; f_ExpandCtx_ecSite = dtb__51; f_ExpandCtx_ecTable = dtb__52; f_ExpandCtx_ecStack = dtb__53 } -> dtb__53
  | _ -> failwith "DT: impossible branch"
))
