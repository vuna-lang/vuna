open Vuna_runtime
type t_Site = { f_Site_siteCaller : string; f_Site_siteCallee : string; f_Site_siteArgs : Frontend_dAst.t_Expr B_dData_dList.t_List; f_Site_siteSizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Site_siteRegion : string B_dData_dList.t_List; f_Site_siteBlind : bool; f_Site_siteSpan : Base_dSource.t_Span }
and t_WalkMode = C_WalkMode_WalkStr | C_WalkMode_WalkSite | C_WalkMode_WalkPos
and t_WalkCfg = { f_WalkCfg_wcMode : t_WalkMode; f_WalkCfg_wcComp : string B_dData_dList.t_List; f_WalkCfg_wcCtors : string B_dData_dList.t_List; f_WalkCfg_wcProjs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List; f_WalkCfg_wcP : int; f_WalkCfg_wcCaller : string; f_WalkCfg_wcFacts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_WalkCfg_wcNames : (string, bool) B_dContainer_dHashMap.t_HashMap }
and t_WalkAcc = { f_WalkAcc_waValid : bool; f_WalkAcc_waEdges : (((string, string) B_dData_dPair.t_Pair, int) B_dData_dPair.t_Pair, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List; f_WalkAcc_waSites : t_Site B_dData_dList.t_List; f_WalkAcc_waPos : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List; f_WalkAcc_waNeg : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List }

# 32 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_blindSitesOf = (fun (comp : string B_dData_dList.t_List) (caller : string) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (g : string) -> { f_Site_siteCaller = caller; f_Site_siteCallee = g; f_Site_siteArgs = B_dData_dList.C_List_Nil; f_Site_siteSizes = sizes; f_Site_siteRegion = region; f_Site_siteBlind = true; f_Site_siteSpan = Base_dSource.v_spanEmpty })) comp))

# 60 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_emptyWalkAcc = { f_WalkAcc_waValid = true; f_WalkAcc_waEdges = B_dData_dList.C_List_Nil; f_WalkAcc_waSites = B_dData_dList.C_List_Nil; f_WalkAcc_waPos = B_dData_dList.C_List_Nil; f_WalkAcc_waNeg = B_dData_dList.C_List_Nil }

# 63 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_walkAccOfPos = (fun (st : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> { f_WalkAcc_waValid = true; f_WalkAcc_waEdges = B_dData_dList.C_List_Nil; f_WalkAcc_waSites = B_dData_dList.C_List_Nil; f_WalkAcc_waPos = (B_dData_dPair.v_firstOf st); f_WalkAcc_waNeg = (B_dData_dPair.v_secondOf st) })

# 66 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_walkAccOfSites = (fun (sites : t_Site B_dData_dList.t_List) -> { f_WalkAcc_waValid = true; f_WalkAcc_waEdges = B_dData_dList.C_List_Nil; f_WalkAcc_waSites = sites; f_WalkAcc_waPos = B_dData_dList.C_List_Nil; f_WalkAcc_waNeg = B_dData_dList.C_List_Nil })

# 69 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_strCfg = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { f_WalkCfg_wcMode = C_WalkMode_WalkStr; f_WalkCfg_wcComp = comp; f_WalkCfg_wcCtors = ctors; f_WalkCfg_wcProjs = projs; f_WalkCfg_wcP = p; f_WalkCfg_wcCaller = caller; f_WalkCfg_wcFacts = facts; f_WalkCfg_wcNames = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) })

# 73 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteCfg = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { f_WalkCfg_wcMode = C_WalkMode_WalkSite; f_WalkCfg_wcComp = comp; f_WalkCfg_wcCtors = ctors; f_WalkCfg_wcProjs = projs; f_WalkCfg_wcP = 0; f_WalkCfg_wcCaller = caller; f_WalkCfg_wcFacts = facts; f_WalkCfg_wcNames = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) })

# 77 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_posCfg = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { f_WalkCfg_wcMode = C_WalkMode_WalkPos; f_WalkCfg_wcComp = B_dData_dList.C_List_Nil; f_WalkCfg_wcCtors = B_dData_dList.C_List_Nil; f_WalkCfg_wcProjs = B_dData_dList.C_List_Nil; f_WalkCfg_wcP = 0; f_WalkCfg_wcCaller = caller; f_WalkCfg_wcFacts = facts; f_WalkCfg_wcNames = namesTbl })

# 81 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_strictSizes = (fun (cfg : t_WalkCfg) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkPos -> false
  | _ -> true
))

# 88 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_exhausted = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> { acc with f_WalkAcc_waValid = false }
  | C_WalkMode_WalkSite -> { acc with f_WalkAcc_waSites = ((B_dData_dList.v_append ((((v_blindSitesOf (cfg).f_WalkCfg_wcComp) (cfg).f_WalkCfg_wcCaller) sizes) region)) (acc).f_WalkAcc_waSites) }
  | C_WalkMode_WalkPos -> acc
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_extendSizesVarOnly = (fun (mc0 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__0, dtb__1) -> ((((Elab_dTermination_dMeasure.v_extendSizesStrict B_dData_dList.C_List_Nil) mc0) mc1) mc2)
  | _ -> mc0
))

# 102 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_sizesAfterCase = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (scrut : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (if (v_strictSizes cfg) then ((((Elab_dTermination_dMeasure.v_extendSizesStrict (cfg).f_WalkCfg_wcProjs) sizes) scrut) pat) else (((v_extendSizesVarOnly sizes) scrut) pat)))

# 109 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_sizesAfterBind = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (if (v_strictSizes cfg) then (((Elab_dTermination_dMeasure.v_extendBindingSizes (cfg).f_WalkCfg_wcProjs) sizes) b) else sizes))

# 113 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_sizesAfterBinds = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (if (v_strictSizes cfg) then (((Elab_dTermination_dMeasure.v_extendByBinds (cfg).f_WalkCfg_wcProjs) binds) sizes) else sizes))

# 117 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_sizesAfterDoBind = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (if (v_strictSizes cfg) then ((((Elab_dTermination_dMeasure.v_extendSizesStrict (cfg).f_WalkCfg_wcProjs) sizes) e) pat) else sizes))

# 121 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_addEdgeAcc = (fun (cfg : t_WalkCfg) (callee : string) (m : int) (sp : Base_dSource.t_Span) (acc : t_WalkAcc) -> { acc with f_WalkAcc_waEdges = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = (cfg).f_WalkCfg_wcCaller; B_dData_dPair.f_Pair_second = callee }; B_dData_dPair.f_Pair_second = m }; B_dData_dPair.f_Pair_second = sp }, (acc).f_WalkAcc_waEdges)) })

# 125 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_pushSiteAcc = (fun (cfg : t_WalkCfg) (callee : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (blind : bool) (sp : Base_dSource.t_Span) (acc : t_WalkAcc) -> { acc with f_WalkAcc_waSites = (B_dData_dList.C_List__x58__x58_ ({ f_Site_siteCaller = (cfg).f_WalkCfg_wcCaller; f_Site_siteCallee = callee; f_Site_siteArgs = args; f_Site_siteSizes = sizes; f_Site_siteRegion = region; f_Site_siteBlind = blind; f_Site_siteSpan = sp }, (acc).f_WalkAcc_waSites)) })

# 129 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_walkVar = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (n : string) (sp : Frontend_dAst.t_NodeRef) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> (if ((B_dData_dList.v_memName n) (cfg).f_WalkCfg_wcComp) then { acc with f_WalkAcc_waValid = false } else acc)
  | C_WalkMode_WalkSite -> (if ((B_dData_dList.v_memName n) (cfg).f_WalkCfg_wcComp) then ((((((((v_pushSiteAcc cfg) n) B_dData_dList.C_List_Nil) sizes) region) true) (Frontend_dAst.v_nodeRefSpan sp)) acc) else acc)
  | C_WalkMode_WalkPos -> acc
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_hintEdgeAcc = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (callee : string) (sp : Base_dSource.t_Span) (acc : t_WalkAcc) -> (match ((((Elab_dTermination_dMeasure.v_argRelHint (cfg).f_WalkCfg_wcP) args) sizes) (cfg).f_WalkCfg_wcCtors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> acc
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (((((v_addEdgeAcc cfg) callee) dtb__2) sp) acc)
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_posMarkCalleeGo = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (g : string) (remaining : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (if (remaining <= 0) then acc else (let i = ((B_dData_dList.v_length args) - remaining) in (let acc1 = (if ((((((Elab_dTermination_dMeasure.v_argPositive args) i) sizes) (cfg).f_WalkCfg_wcCaller) (cfg).f_WalkCfg_wcFacts) region) then { acc with f_WalkAcc_waPos = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = g; B_dData_dPair.f_Pair_second = i }, (acc).f_WalkAcc_waPos)) } else { acc with f_WalkAcc_waNeg = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = g; B_dData_dPair.f_Pair_second = i }, (acc).f_WalkAcc_waNeg)) }) in (((((((v_posMarkCalleeGo cfg) sizes) region) g) (remaining - 1)) args) acc1)))))

# 372 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_posMarkCallee = (fun (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (g : string) (i : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (((((((v_posMarkCalleeGo cfg) sizes) region) g) ((B_dData_dList.v_length args) - i)) args) acc))

# 140 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_walk = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else (match e with
  | Frontend_dAst.C_Expr_EApp (dtb__3, dtb__4, dtb__5) -> ((((((((v_walkCall (fuel - 1)) cfg) sizes) region) dtb__3) dtb__4) (Frontend_dAst.v_nodeRefSpan dtb__5)) acc)
  | Frontend_dAst.C_Expr_ECase (dtb__6, dtb__7, dtb__8) -> (((((((v_walkAlts (fuel - 1)) cfg) sizes) region) dtb__6) dtb__7) ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__6) acc))
  | Frontend_dAst.C_Expr_EIf (dtb__9, dtb__10, dtb__11, dtb__12) -> (let acc1 = ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__9) acc) in (let acc2 = ((((((v_walk (fuel - 1)) cfg) sizes) ((B_dData_dList.v_append (Elab_dTermination_dMeasure.v_guardThenPosVars dtb__9)) region)) dtb__10) acc1) in ((((((v_walk (fuel - 1)) cfg) sizes) ((B_dData_dList.v_append (Elab_dTermination_dMeasure.v_guardElsePosVars dtb__9)) region)) dtb__11) acc2)))
  | Frontend_dAst.C_Expr_ELam (dtb__13, dtb__14, dtb__15) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__14) acc)
  | Frontend_dAst.C_Expr_ELet (dtb__16, dtb__17, dtb__18, dtb__19) -> ((((((v_walk (fuel - 1)) cfg) (((v_sizesAfterBinds cfg) sizes) dtb__16)) region) dtb__17) ((((((v_walkBinds (fuel - 1)) cfg) sizes) region) dtb__16) acc))
  | Frontend_dAst.C_Expr_EPi (dtb__20, dtb__21, dtb__22, dtb__23, dtb__24, dtb__25) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__24) ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__23) acc))
  | Frontend_dAst.C_Expr_EField (dtb__26, dtb__27, dtb__28) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__26) acc)
  | Frontend_dAst.C_Expr_ERecord (dtb__29, dtb__30, dtb__31) -> ((((((v_walkFields (fuel - 1)) cfg) sizes) region) dtb__30) acc)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__32, dtb__33, dtb__34) -> ((((((v_walkFields (fuel - 1)) cfg) sizes) region) dtb__33) ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__32) acc))
  | Frontend_dAst.C_Expr_EDo (dtb__35, dtb__36) -> ((((((v_walkStmts (fuel - 1)) cfg) sizes) region) dtb__35) acc)
  | Frontend_dAst.C_Expr_EVar (dtb__37, dtb__38) -> ((((((v_walkVar cfg) sizes) region) dtb__37) dtb__38) acc)
  | Frontend_dAst.C_Expr_EInt (dtb__39, dtb__40) -> acc
  | Frontend_dAst.C_Expr_EStr (dtb__41, dtb__42) -> acc
  | Frontend_dAst.C_Expr_EFloat (dtb__43, dtb__44) -> acc
  | Frontend_dAst.C_Expr_EInterp (dtb__45, dtb__46) -> acc
  | _ -> failwith "DT: impossible branch"
)))
# 166 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkArgs = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) dtb__48) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__47) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 174 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkFields = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (match dtb__49 with
  | { B_dData_dPair.f_Pair_first = dtb__51; B_dData_dPair.f_Pair_second = dtb__52 } -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else ((((((v_walkFields (mc0 - 1)) mc1) mc2) mc3) dtb__50) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__52) mc5)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 182 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkAlts = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_Alt B_dData_dList.t_List) (mc6 : t_WalkAcc) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc6) else (((((((v_walkAlts (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__54) ((((((v_walk (mc0 - 1)) mc1) ((((v_sizesAfterCase mc1) mc2) mc4) (dtb__53).Frontend_dAst.f_Alt_altPat)) mc3) (dtb__53).Frontend_dAst.f_Alt_altBody) mc6)))
  | B_dData_dList.C_List_Nil -> mc6
  | _ -> failwith "DT: impossible branch"
))
# 197 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkBinds = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else ((((((v_walkBinds (mc0 - 1)) mc1) (((v_sizesAfterBind mc1) mc2) dtb__55)) mc3) dtb__56) ((((((v_walkBinding (mc0 - 1)) mc1) mc2) mc3) dtb__55) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 211 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkBinding = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) (acc : t_WalkAcc) -> (if (fuel <= 0) then acc else (let acc1 = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__58) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__58) acc)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__59) -> ((((((v_walkClauses (fuel - 1)) cfg) sizes) region) dtb__59) acc)
  | _ -> failwith "DT: impossible branch"
) in (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkSite -> acc1
  | _ -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) (dtb__57).Frontend_dAst.f_BindingSig_sigType) acc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> acc1
  | _ -> failwith "DT: impossible branch"
)
))))
# 228 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkClauses = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> (if (mc0 <= 0) then mc5 else ((((((v_walkClauses (mc0 - 1)) mc1) mc2) mc3) dtb__61) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) (dtb__60).Frontend_dAst.f_LocalClause_lcBody) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 236 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkStmts = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else (match dtb__62 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__64, dtb__65, dtb__66) -> ((((((v_walkStmts (mc0 - 1)) mc1) ((((v_sizesAfterDoBind mc1) mc2) dtb__65) dtb__64)) mc3) dtb__63) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__65) mc5))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__67, dtb__68) -> ((((((v_walkStmts (mc0 - 1)) mc1) mc2) mc3) dtb__63) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__67) mc5))
  | Frontend_dAst.C_DoStmt_DLet (dtb__69, dtb__70) -> ((((((v_walkStmts (mc0 - 1)) mc1) (((v_sizesAfterBinds mc1) mc2) dtb__69)) mc3) dtb__63) ((((((v_walkBinds (mc0 - 1)) mc1) mc2) mc3) dtb__69) mc5))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 248 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkCall = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkPos -> (((((((v_walkPosApp fuel) cfg) sizes) region) fn) args) acc)
  | _ -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else ((((((((v_walkGroupOrHof fuel) cfg) sizes) region) fn) args) sp) acc))
))
# 259 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkPosApp = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc6 : t_WalkAcc) -> (match mc4 with
  | Frontend_dAst.C_Expr_EVar (dtb__71, dtb__72) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__71) (mc1).f_WalkCfg_wcNames) then ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) mc5) (((((((v_posMarkCallee mc1) mc2) mc3) dtb__71) 0) mc5) mc6)) else ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) mc5) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) (Frontend_dAst.C_Expr_EVar (dtb__71, dtb__72))) mc6)))
  | _ -> ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) mc5) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) mc4) mc6))
))
# 269 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkGroupOrHof = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (acc : t_WalkAcc) -> (match ((Elab_dTermination_dMeasure.v_groupHead (cfg).f_WalkCfg_wcComp) fn) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (((((((((v_walkGroupCall fuel) cfg) sizes) region) dtb__73) fn) args) sp) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__74, dtb__75) -> (match (Elab_dTermination_dMeasure.v_hofSpecOf dtb__74) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__76) -> (match ((Elab_dTermination_dMeasure.v_hofLambdaCall dtb__76) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (let acc1 = ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) (dtb__77).Elab_dTermination_dMeasure.f_HofCall_hofSideArgs) acc) in (let sizes2 = (((Elab_dTermination_dMeasure.v_extendElemSizes sizes) (dtb__77).Elab_dTermination_dMeasure.f_HofCall_hofListExpr) (dtb__77).Elab_dTermination_dMeasure.f_HofCall_hofElemBinder) in ((((((v_walk (fuel - 1)) cfg) sizes2) region) (dtb__77).Elab_dTermination_dMeasure.f_HofCall_hofBody) acc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((dtb__76).Elab_dTermination_dMeasure.f_HofSpec_hofLambdaArity = 1) then (((((((v_walkEAppMap (fuel - 1)) cfg) sizes) region) fn) args) acc) else (((((((v_walkPlainApp (fuel - 1)) cfg) sizes) region) fn) args) acc))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_walkPlainApp (fuel - 1)) cfg) sizes) region) fn) args) acc)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_walkPlainApp (fuel - 1)) cfg) sizes) region) fn) args) acc)
)
  | _ -> failwith "DT: impossible branch"
))
# 292 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkGroupCall = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (callee : string) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dSource.t_Span) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> (match ((((((((Elab_dTermination_dMeasure.v_argRel (cfg).f_WalkCfg_wcP) args) sizes) (cfg).f_WalkCfg_wcCtors) (cfg).f_WalkCfg_wcProjs) (cfg).f_WalkCfg_wcCaller) (cfg).f_WalkCfg_wcFacts) region) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let acc1 = ((((((v_hintEdgeAcc cfg) sizes) args) callee) sp) acc) in (let acc2 = { acc1 with f_WalkAcc_waValid = false } in ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc2)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) (((((v_addEdgeAcc cfg) callee) dtb__78) sp) acc))
  | _ -> failwith "DT: impossible branch"
)
  | C_WalkMode_WalkSite -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) ((((((((v_pushSiteAcc cfg) callee) args) sizes) region) false) (Frontend_dAst.v_exprSpan fn)) acc))
  | C_WalkMode_WalkPos -> acc
  | _ -> failwith "DT: impossible branch"
))
# 313 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkPlainApp = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) ((((((v_walk (fuel - 1)) cfg) sizes) region) fn) acc))))
# 320 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkEAppMap = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (_ufn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (match dtb__80 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__82 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut15 = dtb__79 in (match nd_uscrut15 with
  | Frontend_dAst.C_Expr_EFloat (dtb__83, dtb__84) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EInterp (dtb__85, dtb__86) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EDo (dtb__87, dtb__88) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__89, dtb__90, dtb__91) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ERecord (dtb__92, dtb__93, dtb__94) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EField (dtb__95, dtb__96, dtb__97) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EIf (dtb__98, dtb__99, dtb__100, dtb__101) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ECase (dtb__102, dtb__103, dtb__104) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ELet (dtb__105, dtb__106, dtb__107, dtb__108) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EPi (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113, dtb__114) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EApp (dtb__115, dtb__116, dtb__117) -> (match dtb__115 with
  | Frontend_dAst.C_Expr_EVar (dtb__118, dtb__119) -> (if ((B_dData_dList.v_memName dtb__118) (cfg).f_WalkCfg_wcComp) then (((((((((v_walkMapPartialInline (fuel - 1)) cfg) sizes) region) dtb__118) dtb__116) dtb__81) (Frontend_dAst.v_nodeRefSpan dtb__117)) acc) else ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc))
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
)
  | Frontend_dAst.C_Expr_ELam (dtb__120, dtb__121, dtb__122) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EStr (dtb__123, dtb__124) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EInt (dtb__125, dtb__126) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EVar (dtb__127, dtb__128) -> (if ((B_dData_dList.v_memName dtb__127) (cfg).f_WalkCfg_wcComp) then (((((((((v_walkMapPartialInline (fuel - 1)) cfg) sizes) region) dtb__127) B_dData_dList.C_List_Nil) dtb__81) (Frontend_dAst.v_nodeRefSpan dtb__128)) acc) else ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
)
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
)
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
))))
# 346 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_walkMapPartialInline = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (region : string B_dData_dList.t_List) (g : string) (pargs : Frontend_dAst.t_Expr B_dData_dList.t_List) (lst : Frontend_dAst.t_Expr) (cbsp : Base_dSource.t_Span) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else (let acc1 = ((((((v_walk (fuel - 1)) cfg) sizes) region) lst) acc) in (let elems = (((Elab_dTermination_dMeasure.v_extendElemSizes sizes) lst) "$elem") in (let fullArgs = ((B_dData_dList.v_append pargs) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("$elem", (Frontend_dAst.v_detachedNodeRef cbsp))), B_dData_dList.C_List_Nil))) in (let acc2 = ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) pargs) acc1) in (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> (match ((((((((Elab_dTermination_dMeasure.v_argRel (cfg).f_WalkCfg_wcP) fullArgs) elems) (cfg).f_WalkCfg_wcCtors) (cfg).f_WalkCfg_wcProjs) (cfg).f_WalkCfg_wcCaller) (cfg).f_WalkCfg_wcFacts) region) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { acc2 with f_WalkAcc_waValid = false }
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (((((v_addEdgeAcc cfg) g) dtb__129) cbsp) acc2)
  | _ -> failwith "DT: impossible branch"
)
  | C_WalkMode_WalkSite -> ((((((((v_pushSiteAcc cfg) g) fullArgs) elems) region) false) cbsp) acc2)
  | C_WalkMode_WalkPos -> acc2
  | _ -> failwith "DT: impossible branch"
)))))))

# 390 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_aliasNameOf = (fun (p : (string, string) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf p))

# 393 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_lookupAlias = (fun (mc0 : string) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dPair.f_Pair_first = dtb__132; B_dData_dPair.f_Pair_second = dtb__133 } -> (if (mc0 = dtb__132) then (B_dData_dMaybe.C_Maybe_Just (dtb__133)) else ((v_lookupAlias mc0) dtb__131))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_dropAliases = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> ((v_dropAliases dtb__135) ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dPair.t_Pair) -> ((v_aliasNameOf p) <> dtb__134))) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_aliasOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (match mc1 with
  | { B_dData_dPair.f_Pair_first = dtb__136; B_dData_dPair.f_Pair_second = dtb__137 } -> (match dtb__136 with
  | Frontend_dAst.C_Pat_PVar (dtb__138, dtb__139) -> (match dtb__137 with
  | Frontend_dAst.C_Expr_EVar (dtb__140, dtb__141) -> (if ((B_dData_dList.v_memName dtb__140) mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__138; B_dData_dPair.f_Pair_second = dtb__140 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let[@tail_mod_cons] rec v_inlArgsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> (B_dData_dList.C_List__x58__x58_ (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__142), ((((v_inlArgsF (mc0 - 1)) mc1) mc2) dtb__143)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 413 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlFieldsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (match dtb__144 with
  | { B_dData_dPair.f_Pair_first = dtb__146; B_dData_dPair.f_Pair_second = dtb__147 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__146; B_dData_dPair.f_Pair_second = ((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__147) }, ((((v_inlFieldsF (mc0 - 1)) mc1) mc2) dtb__145)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 418 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlPartsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (match dtb__148 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__150) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__150)), ((((v_inlPartsF (mc0 - 1)) mc1) mc2) dtb__149)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__151) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__151))), ((((v_inlPartsF (mc0 - 1)) mc1) mc2) dtb__149)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 425 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlBindsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (let b2 = ((((v_inlBindingF (mc0 - 1)) mc1) mc2) dtb__152) in (match (b2).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__154) -> (match ((v_aliasOf mc1) { B_dData_dPair.f_Pair_first = (b2).Frontend_dAst.f_Binding_bindPat; B_dData_dPair.f_Pair_second = dtb__154 }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (let restP = ((((v_inlBindsF (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__155, mc2))) dtb__153) in { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf restP); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf restP) })
  | B_dData_dMaybe.C_Maybe_Nothing -> (let restP = ((((v_inlBindsF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders (b2).Frontend_dAst.f_Binding_bindPat)) mc2)) dtb__153) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (b2, (B_dData_dPair.v_firstOf restP))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf restP) })
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__156) -> (let restP = ((((v_inlBindsF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders (b2).Frontend_dAst.f_Binding_bindPat)) mc2)) dtb__153) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (b2, (B_dData_dPair.v_firstOf restP))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf restP) })
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))
# 446 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlBindingF = (fun (fuel : int) (comp : string B_dData_dList.t_List) (als : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__158) -> (Frontend_dAst.C_BindingValue_BVal (((((v_inlGoF (fuel - 1)) comp) als) dtb__158)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__159) -> (Frontend_dAst.C_BindingValue_BClauses (((((v_inlClausesF (fuel - 1)) comp) als) dtb__159)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__157 with Frontend_dAst.f_BindingSig_sigType = ((((v_inlGoF (fuel - 1)) comp) als) (dtb__157).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 459 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlAltsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__160 with Frontend_dAst.f_Alt_altBody = ((((v_inlGoF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders (dtb__160).Frontend_dAst.f_Alt_altPat)) mc2)) (dtb__160).Frontend_dAst.f_Alt_altBody) }, ((((v_inlAltsF (mc0 - 1)) mc1) mc2) dtb__161)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 465 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlClausesF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__162 with Frontend_dAst.f_LocalClause_lcBody = ((((v_inlGoF (mc0 - 1)) mc1) ((v_dropAliases ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__162).Frontend_dAst.f_LocalClause_lcPats)) mc2)) (dtb__162).Frontend_dAst.f_LocalClause_lcBody) }, ((((v_inlClausesF (mc0 - 1)) mc1) mc2) dtb__163)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 471 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlStmtsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match dtb__164 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__166, dtb__167, dtb__168) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__166, ((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__167), dtb__168)), ((((v_inlStmtsF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders dtb__166)) mc2)) dtb__165)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__169, dtb__170) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__169), dtb__170)), ((((v_inlStmtsF (mc0 - 1)) mc1) mc2) dtb__165)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__171, dtb__172) -> (let p = ((((v_inlBindsF (mc0 - 1)) mc1) mc2) dtb__171) in (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet ((B_dData_dPair.v_firstOf p), dtb__172)), ((((v_inlStmtsF (mc0 - 1)) mc1) (B_dData_dPair.v_secondOf p)) dtb__165))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 484 "Vuna/Compiler/Elab/Termination/Walk.vuna"
and v_inlGoF = (fun (fuel : int) (comp : string B_dData_dList.t_List) (als : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__173, dtb__174) -> (match ((v_lookupAlias dtb__173) als) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (Frontend_dAst.C_Expr_EVar (dtb__175, dtb__174))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__173, dtb__174))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ELam (dtb__176, dtb__177, dtb__178) -> (Frontend_dAst.C_Expr_ELam (dtb__176, ((((v_inlGoF (fuel - 1)) comp) ((v_dropAliases ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__176)) als)) dtb__177), dtb__178))
  | Frontend_dAst.C_Expr_EApp (dtb__179, dtb__180, dtb__181) -> (Frontend_dAst.C_Expr_EApp (((((v_inlGoF (fuel - 1)) comp) als) dtb__179), ((((v_inlArgsF (fuel - 1)) comp) als) dtb__180), dtb__181))
  | Frontend_dAst.C_Expr_EPi (dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187) -> (Frontend_dAst.C_Expr_EPi (dtb__182, dtb__183, dtb__184, ((((v_inlGoF (fuel - 1)) comp) als) dtb__185), ((((v_inlGoF (fuel - 1)) comp) ((v_dropAliases (B_dData_dList.C_List__x58__x58_ (dtb__182, B_dData_dList.C_List_Nil))) als)) dtb__186), dtb__187))
  | Frontend_dAst.C_Expr_ELet (dtb__188, dtb__189, dtb__190, dtb__191) -> (let p = ((((v_inlBindsF (fuel - 1)) comp) als) dtb__188) in (Frontend_dAst.C_Expr_ELet ((B_dData_dPair.v_firstOf p), ((((v_inlGoF (fuel - 1)) comp) (B_dData_dPair.v_secondOf p)) dtb__189), dtb__190, dtb__191)))
  | Frontend_dAst.C_Expr_ECase (dtb__192, dtb__193, dtb__194) -> (Frontend_dAst.C_Expr_ECase (((((v_inlGoF (fuel - 1)) comp) als) dtb__192), ((((v_inlAltsF (fuel - 1)) comp) als) dtb__193), dtb__194))
  | Frontend_dAst.C_Expr_EIf (dtb__195, dtb__196, dtb__197, dtb__198) -> (Frontend_dAst.C_Expr_EIf (((((v_inlGoF (fuel - 1)) comp) als) dtb__195), ((((v_inlGoF (fuel - 1)) comp) als) dtb__196), ((((v_inlGoF (fuel - 1)) comp) als) dtb__197), dtb__198))
  | Frontend_dAst.C_Expr_EField (dtb__199, dtb__200, dtb__201) -> (Frontend_dAst.C_Expr_EField (((((v_inlGoF (fuel - 1)) comp) als) dtb__199), dtb__200, dtb__201))
  | Frontend_dAst.C_Expr_ERecord (dtb__202, dtb__203, dtb__204) -> (Frontend_dAst.C_Expr_ERecord (dtb__202, ((((v_inlFieldsF (fuel - 1)) comp) als) dtb__203), dtb__204))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__205, dtb__206, dtb__207) -> (Frontend_dAst.C_Expr_ERecUpdate (((((v_inlGoF (fuel - 1)) comp) als) dtb__205), ((((v_inlFieldsF (fuel - 1)) comp) als) dtb__206), dtb__207))
  | Frontend_dAst.C_Expr_EDo (dtb__208, dtb__209) -> (Frontend_dAst.C_Expr_EDo (((((v_inlStmtsF (fuel - 1)) comp) als) dtb__208), dtb__209))
  | Frontend_dAst.C_Expr_EInterp (dtb__210, dtb__211) -> (Frontend_dAst.C_Expr_EInterp (((((v_inlPartsF (fuel - 1)) comp) als) dtb__210), dtb__211))
  | Frontend_dAst.C_Expr_EInt (dtb__212, dtb__213) -> e
  | Frontend_dAst.C_Expr_EStr (dtb__214, dtb__215) -> e
  | Frontend_dAst.C_Expr_EFloat (dtb__216, dtb__217) -> e
  | _ -> failwith "DT: impossible branch"
)))

# 513 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_inlineAliases = (fun (comp : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> ((((v_inlGoF ((Frontend_dAstQuery.v_exprBudget 32) e)) comp) B_dData_dList.C_List_Nil) e))

# 519 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_strClause = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (clause : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (let cfg = ((((((v_strCfg comp) ctors) projs) p) caller) facts) in (let body = (B_dData_dPair.v_secondOf clause) in (let acc = ((((((v_walk ((Frontend_dAstQuery.v_exprBudget 32) body)) cfg) (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dPair.v_firstOf clause))) B_dData_dList.C_List_Nil) body) v_emptyWalkAcc) in { B_dData_dPair.f_Pair_first = (acc).f_WalkAcc_waValid; B_dData_dPair.f_Pair_second = (acc).f_WalkAcc_waEdges }))))

# 542 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_siteCollectClauses = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc4 : string) (mc5 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc6 : t_Site B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__218, dtb__219) -> (let body = ((v_inlineAliases mc0) (B_dData_dPair.v_secondOf dtb__218)) in (let cfg = (((((v_siteCfg mc0) mc1) mc2) mc4) mc3) in (let acc2 = ((((((v_walk ((Frontend_dAstQuery.v_exprBudget 32) body)) cfg) (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dPair.v_firstOf dtb__218))) B_dData_dList.C_List_Nil) body) (v_walkAccOfSites mc6)) in (((((((v_siteCollectClauses mc0) mc1) mc2) mc3) mc4) dtb__219) (acc2).f_WalkAcc_waSites))))
  | B_dData_dList.C_List_Nil -> mc6
  | _ -> failwith "DT: impossible branch"
))

# 530 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_siteCollectGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) (mc6 : t_Site B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (((((((v_siteCollectGo mc0) mc1) mc2) mc3) mc4) dtb__221) (((((((v_siteCollectClauses mc0) mc1) mc2) mc4) dtb__220) ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__220) mc3)) mc6))
  | B_dData_dList.C_List_Nil -> mc6
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteCollect = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (((((((v_siteCollectGo comp) ctors) projs) defTbl) facts) comp) B_dData_dList.C_List_Nil))

# 551 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_posWalk = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (caller : string) (sizes : (string, (int, (int, int B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) (st : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (let cfg = (((v_posCfg namesTbl) caller) facts) in (let acc = ((((((v_walk ((Frontend_dAstQuery.v_exprBudget 32) e)) cfg) sizes) region) e) (v_walkAccOfPos st)) in { B_dData_dPair.f_Pair_first = (acc).f_WalkAcc_waPos; B_dData_dPair.f_Pair_second = (acc).f_WalkAcc_waNeg })))

# 558 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_posScanClauses = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (let sizes = (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dPair.v_firstOf dtb__222)) in (let st2 = (((((((v_posWalk mc0) mc3) sizes) mc2) B_dData_dList.C_List_Nil) (B_dData_dPair.v_secondOf dtb__222)) mc5) in ((((((v_posScanClauses mc0) mc1) mc2) mc3) dtb__223) st2)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 566 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_posScanDefs = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (((((v_posScanDefs mc0) mc1) mc2) dtb__225) ((((((v_posScanClauses mc0) mc1) mc2) (B_dData_dPair.v_firstOf dtb__224)) (B_dData_dPair.v_secondOf dtb__224)) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let rec v_posScanNamesGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string B_dData_dList.t_List) (mc4 : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (((((v_posScanNamesGo mc0) mc1) mc2) dtb__227) ((((((v_posScanClauses mc0) B_dData_dList.C_List_Nil) mc2) dtb__226) ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__226) mc1)) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_posScanNames = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (factsTbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (work : string B_dData_dList.t_List) (st : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (let scanned = (((((v_posScanNamesGo namesTbl) defTbl) factsTbl) work) st) in { B_dData_dPair.f_Pair_first = (Elab_dTermination_dMeasure.v_posNormalize (B_dData_dPair.v_firstOf scanned)); B_dData_dPair.f_Pair_second = (Elab_dTermination_dMeasure.v_posNormalize (B_dData_dPair.v_secondOf scanned)) }))

# 19 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteCaller = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__228; f_Site_siteCallee = dtb__229; f_Site_siteArgs = dtb__230; f_Site_siteSizes = dtb__231; f_Site_siteRegion = dtb__232; f_Site_siteBlind = dtb__233; f_Site_siteSpan = dtb__234 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteCallee = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__235; f_Site_siteCallee = dtb__236; f_Site_siteArgs = dtb__237; f_Site_siteSizes = dtb__238; f_Site_siteRegion = dtb__239; f_Site_siteBlind = dtb__240; f_Site_siteSpan = dtb__241 } -> dtb__236
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteArgs = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__242; f_Site_siteCallee = dtb__243; f_Site_siteArgs = dtb__244; f_Site_siteSizes = dtb__245; f_Site_siteRegion = dtb__246; f_Site_siteBlind = dtb__247; f_Site_siteSpan = dtb__248 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteSizes = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__249; f_Site_siteCallee = dtb__250; f_Site_siteArgs = dtb__251; f_Site_siteSizes = dtb__252; f_Site_siteRegion = dtb__253; f_Site_siteBlind = dtb__254; f_Site_siteSpan = dtb__255 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteRegion = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__256; f_Site_siteCallee = dtb__257; f_Site_siteArgs = dtb__258; f_Site_siteSizes = dtb__259; f_Site_siteRegion = dtb__260; f_Site_siteBlind = dtb__261; f_Site_siteSpan = dtb__262 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 25 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteBlind = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__263; f_Site_siteCallee = dtb__264; f_Site_siteArgs = dtb__265; f_Site_siteSizes = dtb__266; f_Site_siteRegion = dtb__267; f_Site_siteBlind = dtb__268; f_Site_siteSpan = dtb__269 } -> dtb__268
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_siteSpan = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__270; f_Site_siteCallee = dtb__271; f_Site_siteArgs = dtb__272; f_Site_siteSizes = dtb__273; f_Site_siteRegion = dtb__274; f_Site_siteBlind = dtb__275; f_Site_siteSpan = dtb__276 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcMode = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__277; f_WalkCfg_wcComp = dtb__278; f_WalkCfg_wcCtors = dtb__279; f_WalkCfg_wcProjs = dtb__280; f_WalkCfg_wcP = dtb__281; f_WalkCfg_wcCaller = dtb__282; f_WalkCfg_wcFacts = dtb__283; f_WalkCfg_wcNames = dtb__284 } -> dtb__277
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcComp = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__285; f_WalkCfg_wcComp = dtb__286; f_WalkCfg_wcCtors = dtb__287; f_WalkCfg_wcProjs = dtb__288; f_WalkCfg_wcP = dtb__289; f_WalkCfg_wcCaller = dtb__290; f_WalkCfg_wcFacts = dtb__291; f_WalkCfg_wcNames = dtb__292 } -> dtb__286
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcCtors = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__293; f_WalkCfg_wcComp = dtb__294; f_WalkCfg_wcCtors = dtb__295; f_WalkCfg_wcProjs = dtb__296; f_WalkCfg_wcP = dtb__297; f_WalkCfg_wcCaller = dtb__298; f_WalkCfg_wcFacts = dtb__299; f_WalkCfg_wcNames = dtb__300 } -> dtb__295
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcProjs = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__301; f_WalkCfg_wcComp = dtb__302; f_WalkCfg_wcCtors = dtb__303; f_WalkCfg_wcProjs = dtb__304; f_WalkCfg_wcP = dtb__305; f_WalkCfg_wcCaller = dtb__306; f_WalkCfg_wcFacts = dtb__307; f_WalkCfg_wcNames = dtb__308 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcP = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__309; f_WalkCfg_wcComp = dtb__310; f_WalkCfg_wcCtors = dtb__311; f_WalkCfg_wcProjs = dtb__312; f_WalkCfg_wcP = dtb__313; f_WalkCfg_wcCaller = dtb__314; f_WalkCfg_wcFacts = dtb__315; f_WalkCfg_wcNames = dtb__316 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcCaller = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__317; f_WalkCfg_wcComp = dtb__318; f_WalkCfg_wcCtors = dtb__319; f_WalkCfg_wcProjs = dtb__320; f_WalkCfg_wcP = dtb__321; f_WalkCfg_wcCaller = dtb__322; f_WalkCfg_wcFacts = dtb__323; f_WalkCfg_wcNames = dtb__324 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcFacts = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__325; f_WalkCfg_wcComp = dtb__326; f_WalkCfg_wcCtors = dtb__327; f_WalkCfg_wcProjs = dtb__328; f_WalkCfg_wcP = dtb__329; f_WalkCfg_wcCaller = dtb__330; f_WalkCfg_wcFacts = dtb__331; f_WalkCfg_wcNames = dtb__332 } -> dtb__331
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_wcNames = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__333; f_WalkCfg_wcComp = dtb__334; f_WalkCfg_wcCtors = dtb__335; f_WalkCfg_wcProjs = dtb__336; f_WalkCfg_wcP = dtb__337; f_WalkCfg_wcCaller = dtb__338; f_WalkCfg_wcFacts = dtb__339; f_WalkCfg_wcNames = dtb__340 } -> dtb__340
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_waValid = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__341; f_WalkAcc_waEdges = dtb__342; f_WalkAcc_waSites = dtb__343; f_WalkAcc_waPos = dtb__344; f_WalkAcc_waNeg = dtb__345 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_waEdges = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__346; f_WalkAcc_waEdges = dtb__347; f_WalkAcc_waSites = dtb__348; f_WalkAcc_waPos = dtb__349; f_WalkAcc_waNeg = dtb__350 } -> dtb__347
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_waSites = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__351; f_WalkAcc_waEdges = dtb__352; f_WalkAcc_waSites = dtb__353; f_WalkAcc_waPos = dtb__354; f_WalkAcc_waNeg = dtb__355 } -> dtb__353
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_waPos = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__356; f_WalkAcc_waEdges = dtb__357; f_WalkAcc_waSites = dtb__358; f_WalkAcc_waPos = dtb__359; f_WalkAcc_waNeg = dtb__360 } -> dtb__359
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Elab/Termination/Walk.vuna"
let v_waNeg = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__361; f_WalkAcc_waEdges = dtb__362; f_WalkAcc_waSites = dtb__363; f_WalkAcc_waPos = dtb__364; f_WalkAcc_waNeg = dtb__365 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
))
