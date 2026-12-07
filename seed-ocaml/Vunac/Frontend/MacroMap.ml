open Vuna_runtime
type t_MacroCall = { f_MacroCall_macroCallName : string; f_MacroCall_macroCallArity : int; f_MacroCall_macroCallRef : Frontend_dAst.t_NodeRef }

# 27 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallSpan = (fun (c : t_MacroCall) -> (Frontend_dAst.v_nodeRefSpan (c).f_MacroCall_macroCallRef))

# 31 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallSynthId = (fun (c : t_MacroCall) -> (Frontend_dAst.v_nodeRefId (Frontend_dAst.v_synthRefAt (v_macroCallSpan c))))

# 39 "Vunac/Frontend/MacroMap.vuna"
let rec v_callsGo = (fun (mc0 : Frontend_dCst.t_CstNode) (mc1 : t_MacroCall Core.t_List) -> (match mc0 with
  | Frontend_dCst.C_CstNode_CstBranch (dtb__0, dtb__1, dtb__2, dtb__3, dtb__4, dtb__5) -> (let acc1 = (let nd_uscrut8 = dtb__4 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (match dtb__6 with
  | Frontend_dCst.C_CstSem_SemMacro (dtb__7, dtb__8) -> (Core.C_List__x58__x58_ ({ f_MacroCall_macroCallName = dtb__7; f_MacroCall_macroCallArity = dtb__8; f_MacroCall_macroCallRef = { Frontend_dAst.f_NodeRef_nodeRefId = dtb__1; Frontend_dAst.f_NodeRef_nodeRefSpan = dtb__2 } }, mc1))
  | _ -> mc1
)
  | _ -> mc1
)) in ((v_callsGoList (dtb__3).Frontend_dCst.f_CstSurface_cstHoleTrees) ((v_callsGoList dtb__5) acc1)))
  | Frontend_dCst.C_CstNode_CstLeaf (dtb__9) -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 49 "Vunac/Frontend/MacroMap.vuna"
and v_callsGoList = (fun (mc0 : Frontend_dCst.t_CstNode Core.t_List) (mc1 : t_MacroCall Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> ((v_callsGoList dtb__11) ((v_callsGo dtb__10) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vunac/Frontend/MacroMap.vuna"
let[@tail_mod_cons] rec v_insertCall = (fun (mc0 : t_MacroCall) (mc1 : t_MacroCall Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((Base_dLoc.v_spanStartOffset (v_macroCallSpan mc0)) <= (Base_dLoc.v_spanStartOffset (v_macroCallSpan dtb__12))) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__12, dtb__13)))) else (Core.C_List__x58__x58_ (dtb__12, ((v_insertCall mc0) dtb__13))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Frontend/MacroMap.vuna"
let rec v_sortCalls = (fun (mc0 : t_MacroCall Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> ((v_insertCall dtb__14) (v_sortCalls dtb__15))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallsOf = (fun (tree : Frontend_dCst.t_CstNode) -> (v_sortCalls ((v_callsGo tree) Core.C_List_Nil)))

# 71 "Vunac/Frontend/MacroMap.vuna"
let rec v_foldDecls = (fun (mc0 : (string Core.t_List) -> (Frontend_dAst.t_Decl) -> string Core.t_List) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_Decl Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (((v_foldDecls mc0) ((mc0 mc1) dtb__16)) dtb__17)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Frontend/MacroMap.vuna"
let v_ignorePat = (fun (acc : string Core.t_List) (_u : Frontend_dAst.t_Pat) -> acc)

# 86 "Vunac/Frontend/MacroMap.vuna"
let v_addMacroName = (fun (name : string) (acc : string Core.t_List) -> (match (Frontend_dReserved.v_macroNameOf name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (if ((B_dData_dList.v_memName dtb__18) acc) then acc else (Core.C_List__x58__x58_ (dtb__18, acc)))
  | B_dData_dMaybe.C_Maybe_Nothing -> acc
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Frontend/MacroMap.vuna"
let v_addExpr = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__19, dtb__20, dtb__21) -> (match dtb__19 with
  | Frontend_dAst.C_Expr_EVar (dtb__22, dtb__23) -> ((v_addMacroName dtb__22) mc0)
  | _ -> mc0
)
  | Frontend_dAst.C_Expr_EVar (dtb__24, dtb__25) -> ((v_addMacroName dtb__24) mc0)
  | _ -> mc0
))

# 75 "Vunac/Frontend/MacroMap.vuna"
let v_addCall = (fun (acc : string Core.t_List) (d : Frontend_dAst.t_Decl) -> ((((Frontend_dAstWalk.v_foldDecl v_addExpr) v_ignorePat) acc) d))

# 68 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallNamesOfDecls = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (((v_foldDecls v_addCall) Core.C_List_Nil) decls))

# 97 "Vunac/Frontend/MacroMap.vuna"
let v_addVarName = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__26, dtb__27) -> (if ((B_dData_dList.v_memName dtb__26) mc0) then mc0 else (Core.C_List__x58__x58_ (dtb__26, mc0)))
  | _ -> mc0
))

# 93 "Vunac/Frontend/MacroMap.vuna"
let rec v_macroBodyNamesOf = (fun (mc0 : Frontend_dAst.t_MacroDecl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> ((B_dData_dList.v_append (((Frontend_dAstWalk.v_foldExpr v_addVarName) Core.C_List_Nil) (dtb__28).Frontend_dAst.f_MacroDecl_macroBody)) (v_macroBodyNamesOf dtb__29))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallName = (fun (p : t_MacroCall) -> (match p with
  | { f_MacroCall_macroCallName = dtb__30; f_MacroCall_macroCallArity = dtb__31; f_MacroCall_macroCallRef = dtb__32 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallArity = (fun (p : t_MacroCall) -> (match p with
  | { f_MacroCall_macroCallName = dtb__33; f_MacroCall_macroCallArity = dtb__34; f_MacroCall_macroCallRef = dtb__35 } -> dtb__34
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vunac/Frontend/MacroMap.vuna"
let v_macroCallRef = (fun (p : t_MacroCall) -> (match p with
  | { f_MacroCall_macroCallName = dtb__36; f_MacroCall_macroCallArity = dtb__37; f_MacroCall_macroCallRef = dtb__38 } -> dtb__38
  | _ -> failwith "DT: impossible branch"
))
