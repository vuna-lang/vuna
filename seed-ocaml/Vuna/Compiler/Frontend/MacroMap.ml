open Vuna_runtime
type t_MacroCall = { f_MacroCall_macroCallName : string; f_MacroCall_macroCallArity : int; f_MacroCall_macroCallRef : Frontend_dAst.t_NodeRef }

# 26 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallSpan = (fun (c : t_MacroCall) -> (Frontend_dAst.v_nodeRefSpan (c).f_MacroCall_macroCallRef))

# 30 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallSynthId = (fun (c : t_MacroCall) -> (Frontend_dAst.v_nodeRefId (Frontend_dAst.v_synthRefAt (v_macroCallSpan c))))

# 38 "Vuna/Compiler/Frontend/MacroMap.vuna"
let rec v_callsGo = (fun (mc0 : Frontend_dCst.t_CstNode) (mc1 : t_MacroCall B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dCst.C_CstNode_CstBranch (dtb__0, dtb__1, dtb__2, dtb__3, dtb__4, dtb__5) -> (let acc1 = (let nd_uscrut8 = dtb__4 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (match dtb__6 with
  | Frontend_dCst.C_CstSem_SemMacro (dtb__7, dtb__8) -> (B_dData_dList.C_List__x58__x58_ ({ f_MacroCall_macroCallName = dtb__7; f_MacroCall_macroCallArity = dtb__8; f_MacroCall_macroCallRef = { Frontend_dAst.f_NodeRef_nodeRefId = dtb__1; Frontend_dAst.f_NodeRef_nodeRefSpan = dtb__2 } }, mc1))
  | _ -> mc1
)
  | _ -> mc1
)) in ((v_callsGoList (dtb__3).Frontend_dCst.f_CstSurface_cstHoleTrees) ((v_callsGoList dtb__5) acc1)))
  | Frontend_dCst.C_CstNode_CstLeaf (dtb__9) -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 48 "Vuna/Compiler/Frontend/MacroMap.vuna"
and v_callsGoList = (fun (mc0 : Frontend_dCst.t_CstNode B_dData_dList.t_List) (mc1 : t_MacroCall B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> ((v_callsGoList dtb__11) ((v_callsGo dtb__10) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Frontend/MacroMap.vuna"
let[@tail_mod_cons] rec v_insertCall = (fun (mc0 : t_MacroCall) (mc1 : t_MacroCall B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((Base_dSource.v_spanStartOffset (v_macroCallSpan mc0)) <= (Base_dSource.v_spanStartOffset (v_macroCallSpan dtb__12))) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13)))) else (B_dData_dList.C_List__x58__x58_ (dtb__12, ((v_insertCall mc0) dtb__13))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/MacroMap.vuna"
let rec v_sortCalls = (fun (mc0 : t_MacroCall B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> ((v_insertCall dtb__14) (v_sortCalls dtb__15))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallsOf = (fun (tree : Frontend_dCst.t_CstNode) -> (v_sortCalls ((v_callsGo tree) B_dData_dList.C_List_Nil)))

# 70 "Vuna/Compiler/Frontend/MacroMap.vuna"
let rec v_foldDecls = (fun (mc0 : (string B_dData_dList.t_List) -> (Frontend_dAst.t_Decl) -> string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (((v_foldDecls mc0) ((mc0 mc1) dtb__16)) dtb__17)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_ignorePat = (fun (acc : string B_dData_dList.t_List) (_u : Frontend_dAst.t_Pat) -> acc)

# 85 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_addMacroName = (fun (name : string) (acc : string B_dData_dList.t_List) -> (match (Frontend_dReserved.v_macroNameOf name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (if ((B_dData_dList.v_memName dtb__18) acc) then acc else (B_dData_dList.C_List__x58__x58_ (dtb__18, acc)))
  | B_dData_dMaybe.C_Maybe_Nothing -> acc
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_addExpr = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EApp (dtb__19, dtb__20, dtb__21) -> (match dtb__19 with
  | Frontend_dAst.C_Expr_EVar (dtb__22, dtb__23) -> ((v_addMacroName dtb__22) mc0)
  | _ -> mc0
)
  | Frontend_dAst.C_Expr_EVar (dtb__24, dtb__25) -> ((v_addMacroName dtb__24) mc0)
  | _ -> mc0
))

# 74 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_addCall = (fun (acc : string B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> ((((Frontend_dAstWalk.v_foldDecl v_addExpr) v_ignorePat) acc) d))

# 67 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallNamesOfDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((v_foldDecls v_addCall) B_dData_dList.C_List_Nil) decls))

# 96 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_addVarName = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__26, dtb__27) -> (if ((B_dData_dList.v_memName dtb__26) mc0) then mc0 else (B_dData_dList.C_List__x58__x58_ (dtb__26, mc0)))
  | _ -> mc0
))

# 92 "Vuna/Compiler/Frontend/MacroMap.vuna"
let rec v_macroBodyNamesOf = (fun (mc0 : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> ((B_dData_dList.v_append (((Frontend_dAstWalk.v_foldExpr v_addVarName) B_dData_dList.C_List_Nil) (dtb__28).Frontend_dAst.f_MacroDecl_macroBody)) (v_macroBodyNamesOf dtb__29))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallName = (fun (p : t_MacroCall) -> (match p with
  | { f_MacroCall_macroCallName = dtb__30; f_MacroCall_macroCallArity = dtb__31; f_MacroCall_macroCallRef = dtb__32 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallArity = (fun (p : t_MacroCall) -> (match p with
  | { f_MacroCall_macroCallName = dtb__33; f_MacroCall_macroCallArity = dtb__34; f_MacroCall_macroCallRef = dtb__35 } -> dtb__34
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vuna/Compiler/Frontend/MacroMap.vuna"
let v_macroCallRef = (fun (p : t_MacroCall) -> (match p with
  | { f_MacroCall_macroCallName = dtb__36; f_MacroCall_macroCallArity = dtb__37; f_MacroCall_macroCallRef = dtb__38 } -> dtb__38
  | _ -> failwith "DT: impossible branch"
))
