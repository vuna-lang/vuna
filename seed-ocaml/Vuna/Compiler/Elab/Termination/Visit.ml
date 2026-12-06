open Vuna_runtime
type t_Site = { f_Site_siteCaller : string; f_Site_siteCallee : string; f_Site_siteArgs : Frontend_dAst.t_Expr B_dData_dList.t_List; f_Site_siteSizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List; f_Site_siteRegion : string B_dData_dList.t_List; f_Site_siteBlind : bool; f_Site_siteSpan : Base_dLoc.t_Span }
and t_WalkMode = C_WalkMode_WalkStr | C_WalkMode_WalkSite | C_WalkMode_WalkPos
and t_WalkCfg = { f_WalkCfg_wcMode : t_WalkMode; f_WalkCfg_wcComp : string B_dData_dList.t_List; f_WalkCfg_wcCtors : string B_dData_dList.t_List; f_WalkCfg_wcProjs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_WalkCfg_wcP : int; f_WalkCfg_wcCaller : string; f_WalkCfg_wcFacts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_WalkCfg_wcNames : (string, bool) B_dContainer_dHashMap.t_HashMap }
and t_WalkAcc = { f_WalkAcc_waValid : bool; f_WalkAcc_waEdges : (((string, string) B_dData_dTuple.t_Tuple2, int) B_dData_dTuple.t_Tuple2, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_WalkAcc_waSites : t_Site B_dData_dList.t_List; f_WalkAcc_waPos : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_WalkAcc_waNeg : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }

# 32 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_blindSitesOf = (fun (comp : string B_dData_dList.t_List) (caller : string) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (g : string) -> { f_Site_siteCaller = caller; f_Site_siteCallee = g; f_Site_siteArgs = B_dData_dList.C_List_Nil; f_Site_siteSizes = sizes; f_Site_siteRegion = region; f_Site_siteBlind = true; f_Site_siteSpan = Base_dLoc.v_spanEmpty })) comp))

# 60 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_emptyWalkAcc = { f_WalkAcc_waValid = true; f_WalkAcc_waEdges = B_dData_dList.C_List_Nil; f_WalkAcc_waSites = B_dData_dList.C_List_Nil; f_WalkAcc_waPos = B_dData_dList.C_List_Nil; f_WalkAcc_waNeg = B_dData_dList.C_List_Nil }

# 63 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_walkAccOfPos = (fun (st : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> { f_WalkAcc_waValid = true; f_WalkAcc_waEdges = B_dData_dList.C_List_Nil; f_WalkAcc_waSites = B_dData_dList.C_List_Nil; f_WalkAcc_waPos = (B_dData_dTuple_dOps.v_firstOf st); f_WalkAcc_waNeg = (B_dData_dTuple_dOps.v_secondOf st) })

# 66 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_walkAccOfSites = (fun (sites : t_Site B_dData_dList.t_List) -> { f_WalkAcc_waValid = true; f_WalkAcc_waEdges = B_dData_dList.C_List_Nil; f_WalkAcc_waSites = sites; f_WalkAcc_waPos = B_dData_dList.C_List_Nil; f_WalkAcc_waNeg = B_dData_dList.C_List_Nil })

# 69 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_strCfg = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { f_WalkCfg_wcMode = C_WalkMode_WalkStr; f_WalkCfg_wcComp = comp; f_WalkCfg_wcCtors = ctors; f_WalkCfg_wcProjs = projs; f_WalkCfg_wcP = p; f_WalkCfg_wcCaller = caller; f_WalkCfg_wcFacts = facts; f_WalkCfg_wcNames = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) })

# 73 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteCfg = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { f_WalkCfg_wcMode = C_WalkMode_WalkSite; f_WalkCfg_wcComp = comp; f_WalkCfg_wcCtors = ctors; f_WalkCfg_wcProjs = projs; f_WalkCfg_wcP = 0; f_WalkCfg_wcCaller = caller; f_WalkCfg_wcFacts = facts; f_WalkCfg_wcNames = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil) })

# 77 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_posCfg = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> { f_WalkCfg_wcMode = C_WalkMode_WalkPos; f_WalkCfg_wcComp = B_dData_dList.C_List_Nil; f_WalkCfg_wcCtors = B_dData_dList.C_List_Nil; f_WalkCfg_wcProjs = B_dData_dList.C_List_Nil; f_WalkCfg_wcP = 0; f_WalkCfg_wcCaller = caller; f_WalkCfg_wcFacts = facts; f_WalkCfg_wcNames = namesTbl })

# 81 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_strictSizes = (fun (cfg : t_WalkCfg) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkPos -> false
  | _ -> true
))

# 88 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_exhausted = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> { acc with f_WalkAcc_waValid = false }
  | C_WalkMode_WalkSite -> { acc with f_WalkAcc_waSites = ((B_dData_dList.v_append ((((v_blindSitesOf (cfg).f_WalkCfg_wcComp) (cfg).f_WalkCfg_wcCaller) sizes) region)) (acc).f_WalkAcc_waSites) }
  | C_WalkMode_WalkPos -> acc
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_extendSizesVarOnly = (fun (mc0 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Expr_EVar (dtb__0, dtb__1) -> ((((Elab_dTermination_dMeasure.v_extendSizesStrict B_dData_dList.C_List_Nil) mc0) mc1) mc2)
  | _ -> mc0
))

# 102 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_sizesAfterCase = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (scrut : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (if (v_strictSizes cfg) then ((((Elab_dTermination_dMeasure.v_extendSizesStrict (cfg).f_WalkCfg_wcProjs) sizes) scrut) pat) else (((v_extendSizesVarOnly sizes) scrut) pat)))

# 109 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_sizesAfterBind = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (if (v_strictSizes cfg) then (((Elab_dTermination_dMeasure.v_extendBindingSizes (cfg).f_WalkCfg_wcProjs) sizes) b) else sizes))

# 113 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_sizesAfterBinds = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (if (v_strictSizes cfg) then (((Elab_dTermination_dMeasure.v_extendByBinds (cfg).f_WalkCfg_wcProjs) binds) sizes) else sizes))

# 117 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_sizesAfterDoBind = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) (pat : Frontend_dAst.t_Pat) -> (if (v_strictSizes cfg) then ((((Elab_dTermination_dMeasure.v_extendSizesStrict (cfg).f_WalkCfg_wcProjs) sizes) e) pat) else sizes))

# 121 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_addEdgeAcc = (fun (cfg : t_WalkCfg) (callee : string) (m : int) (sp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> { acc with f_WalkAcc_waEdges = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = (cfg).f_WalkCfg_wcCaller; B_dData_dTuple.f_Tuple2_t2_u1 = callee }; B_dData_dTuple.f_Tuple2_t2_u1 = m }; B_dData_dTuple.f_Tuple2_t2_u1 = sp }, (acc).f_WalkAcc_waEdges)) })

# 125 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_pushSiteAcc = (fun (cfg : t_WalkCfg) (callee : string) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (blind : bool) (sp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> { acc with f_WalkAcc_waSites = (B_dData_dList.C_List__x58__x58_ ({ f_Site_siteCaller = (cfg).f_WalkCfg_wcCaller; f_Site_siteCallee = callee; f_Site_siteArgs = args; f_Site_siteSizes = sizes; f_Site_siteRegion = region; f_Site_siteBlind = blind; f_Site_siteSpan = sp }, (acc).f_WalkAcc_waSites)) })

# 129 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_walkVar = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (n : string) (sp : Frontend_dAst.t_NodeRef) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> (if ((B_dData_dList.v_memName n) (cfg).f_WalkCfg_wcComp) then { acc with f_WalkAcc_waValid = false } else acc)
  | C_WalkMode_WalkSite -> (if ((B_dData_dList.v_memName n) (cfg).f_WalkCfg_wcComp) then ((((((((v_pushSiteAcc cfg) n) B_dData_dList.C_List_Nil) sizes) region) true) (Frontend_dAst.v_nodeRefSpan sp)) acc) else acc)
  | C_WalkMode_WalkPos -> acc
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_hintEdgeAcc = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (callee : string) (sp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> (match ((((Elab_dTermination_dMeasure.v_argRelHint (cfg).f_WalkCfg_wcP) args) sizes) (cfg).f_WalkCfg_wcCtors) with
  | B_dData_dMaybe.C_Maybe_Nothing -> acc
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (((((v_addEdgeAcc cfg) callee) dtb__2) sp) acc)
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_posMarkCalleeGo = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (g : string) (remaining : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (if (remaining <= 0) then acc else (let i = ((B_dData_dList.v_length args) - remaining) in (let acc1 = (if ((((((Elab_dTermination_dMeasure.v_argPositive args) i) sizes) (cfg).f_WalkCfg_wcCaller) (cfg).f_WalkCfg_wcFacts) region) then { acc with f_WalkAcc_waPos = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = g; B_dData_dTuple.f_Tuple2_t2_u1 = i }, (acc).f_WalkAcc_waPos)) } else { acc with f_WalkAcc_waNeg = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = g; B_dData_dTuple.f_Tuple2_t2_u1 = i }, (acc).f_WalkAcc_waNeg)) }) in (((((((v_posMarkCalleeGo cfg) sizes) region) g) (remaining - 1)) args) acc1)))))

# 381 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_posMarkCallee = (fun (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (g : string) (i : int) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (((((((v_posMarkCalleeGo cfg) sizes) region) g) ((B_dData_dList.v_length args) - i)) args) acc))

# 140 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_walk = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else (match e with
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
# 166 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkArgs = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) dtb__48) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__47) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 174 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkFields = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (match dtb__49 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__51; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__52 } -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else ((((((v_walkFields (mc0 - 1)) mc1) mc2) mc3) dtb__50) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__52) mc5)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 182 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkAlts = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_Alt B_dData_dList.t_List) (mc6 : t_WalkAcc) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc6) else (((((((v_walkAlts (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__54) ((((((v_walk (mc0 - 1)) mc1) ((((v_sizesAfterCase mc1) mc2) mc4) (dtb__53).Frontend_dAst.f_Alt_altPat)) mc3) (dtb__53).Frontend_dAst.f_Alt_altBody) mc6)))
  | B_dData_dList.C_List_Nil -> mc6
  | _ -> failwith "DT: impossible branch"
))
# 197 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkBinds = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else ((((((v_walkBinds (mc0 - 1)) mc1) (((v_sizesAfterBind mc1) mc2) dtb__55)) mc3) dtb__56) ((((((v_walkBinding (mc0 - 1)) mc1) mc2) mc3) dtb__55) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 211 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkBinding = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) (acc : t_WalkAcc) -> (if (fuel <= 0) then acc else (let acc1 = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__58) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) dtb__58) acc)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__59) -> ((((((v_walkClauses (fuel - 1)) cfg) sizes) region) dtb__59) acc)
  | _ -> failwith "DT: impossible branch"
) in (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkSite -> acc1
  | _ -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> ((((((v_walk (fuel - 1)) cfg) sizes) region) (dtb__57).Frontend_dAst.f_BindingSig_sigType) ((((((v_walkExprs (fuel - 1)) cfg) sizes) region) (dtb__57).Frontend_dAst.f_BindingSig_sigCtx) acc1))
  | B_dData_dMaybe.C_Maybe_Nothing -> acc1
  | _ -> failwith "DT: impossible branch"
)
))))
# 229 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkExprs = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> (if (mc0 <= 0) then mc5 else ((((((v_walkExprs (mc0 - 1)) mc1) mc2) mc3) dtb__61) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__60) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 237 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkClauses = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (if (mc0 <= 0) then mc5 else ((((((v_walkClauses (mc0 - 1)) mc1) mc2) mc3) dtb__63) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) (dtb__62).Frontend_dAst.f_LocalClause_lcBody) mc5)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 245 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkStmts = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (mc5 : t_WalkAcc) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (mc0 <= 0) then ((((v_exhausted mc1) mc2) mc3) mc5) else (match dtb__64 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__66, dtb__67, dtb__68) -> ((((((v_walkStmts (mc0 - 1)) mc1) ((((v_sizesAfterDoBind mc1) mc2) dtb__67) dtb__66)) mc3) dtb__65) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__67) mc5))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__69, dtb__70) -> ((((((v_walkStmts (mc0 - 1)) mc1) mc2) mc3) dtb__65) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) dtb__69) mc5))
  | Frontend_dAst.C_DoStmt_DLet (dtb__71, dtb__72) -> ((((((v_walkStmts (mc0 - 1)) mc1) (((v_sizesAfterBinds mc1) mc2) dtb__71)) mc3) dtb__65) ((((((v_walkBinds (mc0 - 1)) mc1) mc2) mc3) dtb__71) mc5))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))
# 257 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkCall = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkPos -> (((((((v_walkPosApp fuel) cfg) sizes) region) fn) args) acc)
  | _ -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else ((((((((v_walkGroupOrHof fuel) cfg) sizes) region) fn) args) sp) acc))
))
# 268 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkPosApp = (fun (mc0 : int) (mc1 : t_WalkCfg) (mc2 : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc6 : t_WalkAcc) -> (match mc4 with
  | Frontend_dAst.C_Expr_EVar (dtb__73, dtb__74) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__73) (mc1).f_WalkCfg_wcNames) then ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) mc5) (((((((v_posMarkCallee mc1) mc2) mc3) dtb__73) 0) mc5) mc6)) else ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) mc5) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) (Frontend_dAst.C_Expr_EVar (dtb__73, dtb__74))) mc6)))
  | _ -> ((((((v_walkArgs (mc0 - 1)) mc1) mc2) mc3) mc5) ((((((v_walk (mc0 - 1)) mc1) mc2) mc3) mc4) mc6))
))
# 278 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkGroupOrHof = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> (match ((Elab_dTermination_dMeasure.v_groupHead (cfg).f_WalkCfg_wcComp) fn) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (((((((((v_walkGroupCall fuel) cfg) sizes) region) dtb__75) fn) args) sp) acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match fn with
  | Frontend_dAst.C_Expr_EVar (dtb__76, dtb__77) -> (match (Elab_dTermination_dMeasure.v_hofSpecOf dtb__76) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> (match ((Elab_dTermination_dMeasure.v_hofLambdaCall dtb__78) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (let acc1 = ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) (dtb__79).Elab_dTermination_dMeasure.f_HofCall_hofSideArgs) acc) in (let sizes2 = (((Elab_dTermination_dMeasure.v_extendElemSizes sizes) (dtb__79).Elab_dTermination_dMeasure.f_HofCall_hofListExpr) (dtb__79).Elab_dTermination_dMeasure.f_HofCall_hofElemBinder) in ((((((v_walk (fuel - 1)) cfg) sizes2) region) (dtb__79).Elab_dTermination_dMeasure.f_HofCall_hofBody) acc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((dtb__78).Elab_dTermination_dMeasure.f_HofSpec_hofLambdaArity = 1) then (((((((v_walkEAppMap (fuel - 1)) cfg) sizes) region) fn) args) acc) else (((((((v_walkPlainApp (fuel - 1)) cfg) sizes) region) fn) args) acc))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_walkPlainApp (fuel - 1)) cfg) sizes) region) fn) args) acc)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((((v_walkPlainApp (fuel - 1)) cfg) sizes) region) fn) args) acc)
)
  | _ -> failwith "DT: impossible branch"
))
# 301 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkGroupCall = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (callee : string) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> (match ((((((((Elab_dTermination_dMeasure.v_argRel (cfg).f_WalkCfg_wcP) args) sizes) (cfg).f_WalkCfg_wcCtors) (cfg).f_WalkCfg_wcProjs) (cfg).f_WalkCfg_wcCaller) (cfg).f_WalkCfg_wcFacts) region) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let acc1 = ((((((v_hintEdgeAcc cfg) sizes) args) callee) sp) acc) in (let acc2 = { acc1 with f_WalkAcc_waValid = false } in ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc2)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) (((((v_addEdgeAcc cfg) callee) dtb__80) sp) acc))
  | _ -> failwith "DT: impossible branch"
)
  | C_WalkMode_WalkSite -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) ((((((((v_pushSiteAcc cfg) callee) args) sizes) region) false) (Frontend_dAst.v_exprSpan fn)) acc))
  | C_WalkMode_WalkPos -> acc
  | _ -> failwith "DT: impossible branch"
))
# 322 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkPlainApp = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) ((((((v_walk (fuel - 1)) cfg) sizes) region) fn) acc))))
# 329 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkEAppMap = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (_ufn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else (let nd_uscrut7 = args in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__82 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__84 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut15 = dtb__81 in (match nd_uscrut15 with
  | Frontend_dAst.C_Expr_EFloat (dtb__85, dtb__86) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EInterp (dtb__87, dtb__88) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EDo (dtb__89, dtb__90) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__91, dtb__92, dtb__93) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ERecord (dtb__94, dtb__95, dtb__96) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EField (dtb__97, dtb__98, dtb__99) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EIf (dtb__100, dtb__101, dtb__102, dtb__103) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ECase (dtb__104, dtb__105, dtb__106) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_ELet (dtb__107, dtb__108, dtb__109, dtb__110) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EPi (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115, dtb__116) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EApp (dtb__117, dtb__118, dtb__119) -> (match dtb__117 with
  | Frontend_dAst.C_Expr_EVar (dtb__120, dtb__121) -> (if ((B_dData_dList.v_memName dtb__120) (cfg).f_WalkCfg_wcComp) then (((((((((v_walkMapPartialInline (fuel - 1)) cfg) sizes) region) dtb__120) dtb__118) dtb__83) (Frontend_dAst.v_nodeRefSpan dtb__119)) acc) else ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc))
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
)
  | Frontend_dAst.C_Expr_ELam (dtb__122, dtb__123, dtb__124) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EStr (dtb__125, dtb__126) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EInt (dtb__127, dtb__128) -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
  | Frontend_dAst.C_Expr_EVar (dtb__129, dtb__130) -> (if ((B_dData_dList.v_memName dtb__129) (cfg).f_WalkCfg_wcComp) then (((((((((v_walkMapPartialInline (fuel - 1)) cfg) sizes) region) dtb__129) B_dData_dList.C_List_Nil) dtb__83) (Frontend_dAst.v_nodeRefSpan dtb__130)) acc) else ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
)
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
)
  | _ -> ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) args) acc)
))))
# 355 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_walkMapPartialInline = (fun (fuel : int) (cfg : t_WalkCfg) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (region : string B_dData_dList.t_List) (g : string) (pargs : Frontend_dAst.t_Expr B_dData_dList.t_List) (lst : Frontend_dAst.t_Expr) (cbsp : Base_dLoc.t_Span) (acc : t_WalkAcc) -> (if (fuel <= 0) then ((((v_exhausted cfg) sizes) region) acc) else (let acc1 = ((((((v_walk (fuel - 1)) cfg) sizes) region) lst) acc) in (let elems = (((Elab_dTermination_dMeasure.v_extendElemSizes sizes) lst) "$elem") in (let fullArgs = ((B_dData_dList.v_append pargs) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("$elem", (Frontend_dAst.v_detachedNodeRef cbsp))), B_dData_dList.C_List_Nil))) in (let acc2 = ((((((v_walkArgs (fuel - 1)) cfg) sizes) region) pargs) acc1) in (match (cfg).f_WalkCfg_wcMode with
  | C_WalkMode_WalkStr -> (match ((((((((Elab_dTermination_dMeasure.v_argRel (cfg).f_WalkCfg_wcP) fullArgs) elems) (cfg).f_WalkCfg_wcCtors) (cfg).f_WalkCfg_wcProjs) (cfg).f_WalkCfg_wcCaller) (cfg).f_WalkCfg_wcFacts) region) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { acc2 with f_WalkAcc_waValid = false }
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (((((v_addEdgeAcc cfg) g) dtb__131) cbsp) acc2)
  | _ -> failwith "DT: impossible branch"
)
  | C_WalkMode_WalkSite -> ((((((((v_pushSiteAcc cfg) g) fullArgs) elems) region) false) cbsp) acc2)
  | C_WalkMode_WalkPos -> acc2
  | _ -> failwith "DT: impossible branch"
)))))))

# 399 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_aliasNameOf = (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf p))

# 402 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_lookupAlias = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__132 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__134; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__135 } -> (if (mc0 = dtb__134) then (B_dData_dMaybe.C_Maybe_Just (dtb__135)) else ((v_lookupAlias mc0) dtb__133))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_dropAliases = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__136, dtb__137) -> ((v_dropAliases dtb__137) ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((v_aliasNameOf p) <> dtb__136))) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_aliasOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__138; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__139 } -> (match dtb__138 with
  | Frontend_dAst.C_Pat_PVar (dtb__140, dtb__141) -> (match dtb__139 with
  | Frontend_dAst.C_Expr_EVar (dtb__142, dtb__143) -> (if ((B_dData_dList.v_memName dtb__142) mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__140; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let[@tail_mod_cons] rec v_inlArgsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (B_dData_dList.C_List__x58__x58_ (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__144), ((((v_inlArgsF (mc0 - 1)) mc1) mc2) dtb__145)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 422 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlFieldsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> (match dtb__146 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__149) }, ((((v_inlFieldsF (mc0 - 1)) mc1) mc2) dtb__147)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 427 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlPartsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__150 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__152) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__152)), ((((v_inlPartsF (mc0 - 1)) mc1) mc2) dtb__151)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__153) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__153))), ((((v_inlPartsF (mc0 - 1)) mc1) mc2) dtb__151)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 434 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlBindsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (let b2 = ((((v_inlBindingF (mc0 - 1)) mc1) mc2) dtb__154) in (match (b2).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__156) -> (match ((v_aliasOf mc1) { B_dData_dTuple.f_Tuple2_t2_u0 = (b2).Frontend_dAst.f_Binding_bindPat; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__156 }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> (let restP = ((((v_inlBindsF (mc0 - 1)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__157, mc2))) dtb__155) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf restP); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf restP) })
  | B_dData_dMaybe.C_Maybe_Nothing -> (let restP = ((((v_inlBindsF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders (b2).Frontend_dAst.f_Binding_bindPat)) mc2)) dtb__155) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (b2, (B_dData_dTuple_dOps.v_firstOf restP))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf restP) })
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_BindingValue_BClauses (dtb__158) -> (let restP = ((((v_inlBindsF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders (b2).Frontend_dAst.f_Binding_bindPat)) mc2)) dtb__155) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (b2, (B_dData_dTuple_dOps.v_firstOf restP))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf restP) })
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))
# 455 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlBindingF = (fun (fuel : int) (comp : string B_dData_dList.t_List) (als : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__160) -> (Frontend_dAst.C_BindingValue_BVal (((((v_inlGoF (fuel - 1)) comp) als) dtb__160)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__161) -> (Frontend_dAst.C_BindingValue_BClauses (((((v_inlClausesF (fuel - 1)) comp) als) dtb__161)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__159 with Frontend_dAst.f_BindingSig_sigCtx = ((((v_inlExprsF (fuel - 1)) comp) als) (dtb__159).Frontend_dAst.f_BindingSig_sigCtx); Frontend_dAst.f_BindingSig_sigType = ((((v_inlGoF (fuel - 1)) comp) als) (dtb__159).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 471 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlExprsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (B_dData_dList.C_List__x58__x58_ (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__162), ((((v_inlExprsF (mc0 - 1)) mc1) mc2) dtb__163)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 476 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlAltsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__164 with Frontend_dAst.f_Alt_altBody = ((((v_inlGoF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders (dtb__164).Frontend_dAst.f_Alt_altPat)) mc2)) (dtb__164).Frontend_dAst.f_Alt_altBody) }, ((((v_inlAltsF (mc0 - 1)) mc1) mc2) dtb__165)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 482 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlClausesF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (B_dData_dList.C_List__x58__x58_ ({ dtb__166 with Frontend_dAst.f_LocalClause_lcBody = ((((v_inlGoF (mc0 - 1)) mc1) ((v_dropAliases ((B_dData_dList.v_concatMap Frontend_dAstWalk.v_patBinders) (dtb__166).Frontend_dAst.f_LocalClause_lcPats)) mc2)) (dtb__166).Frontend_dAst.f_LocalClause_lcBody) }, ((((v_inlClausesF (mc0 - 1)) mc1) mc2) dtb__167)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 488 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlStmtsF = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) (mc2 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (match dtb__168 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__170, dtb__171, dtb__172) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DBind (dtb__170, ((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__171), dtb__172)), ((((v_inlStmtsF (mc0 - 1)) mc1) ((v_dropAliases (Frontend_dAstWalk.v_patBinders dtb__170)) mc2)) dtb__169)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DExpr (((((v_inlGoF (mc0 - 1)) mc1) mc2) dtb__173), dtb__174)), ((((v_inlStmtsF (mc0 - 1)) mc1) mc2) dtb__169)))
  | Frontend_dAst.C_DoStmt_DLet (dtb__175, dtb__176) -> (let p = ((((v_inlBindsF (mc0 - 1)) mc1) mc2) dtb__175) in (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_DoStmt_DLet ((B_dData_dTuple_dOps.v_firstOf p), dtb__176)), ((((v_inlStmtsF (mc0 - 1)) mc1) (B_dData_dTuple_dOps.v_secondOf p)) dtb__169))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 501 "Vuna/Compiler/Elab/Termination/Visit.vuna"
and v_inlGoF = (fun (fuel : int) (comp : string B_dData_dList.t_List) (als : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__177, dtb__178) -> (match ((v_lookupAlias dtb__177) als) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (Frontend_dAst.C_Expr_EVar (dtb__179, dtb__178))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dAst.C_Expr_EVar (dtb__177, dtb__178))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ELam (dtb__180, dtb__181, dtb__182) -> (Frontend_dAst.C_Expr_ELam (dtb__180, ((((v_inlGoF (fuel - 1)) comp) ((v_dropAliases ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__180)) als)) dtb__181), dtb__182))
  | Frontend_dAst.C_Expr_EApp (dtb__183, dtb__184, dtb__185) -> (Frontend_dAst.C_Expr_EApp (((((v_inlGoF (fuel - 1)) comp) als) dtb__183), ((((v_inlArgsF (fuel - 1)) comp) als) dtb__184), dtb__185))
  | Frontend_dAst.C_Expr_EPi (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (Frontend_dAst.C_Expr_EPi (dtb__186, dtb__187, dtb__188, ((((v_inlGoF (fuel - 1)) comp) als) dtb__189), ((((v_inlGoF (fuel - 1)) comp) ((v_dropAliases (B_dData_dList.C_List__x58__x58_ (dtb__186, B_dData_dList.C_List_Nil))) als)) dtb__190), dtb__191))
  | Frontend_dAst.C_Expr_ELet (dtb__192, dtb__193, dtb__194, dtb__195) -> (let p = ((((v_inlBindsF (fuel - 1)) comp) als) dtb__192) in (Frontend_dAst.C_Expr_ELet ((B_dData_dTuple_dOps.v_firstOf p), ((((v_inlGoF (fuel - 1)) comp) (B_dData_dTuple_dOps.v_secondOf p)) dtb__193), dtb__194, dtb__195)))
  | Frontend_dAst.C_Expr_ECase (dtb__196, dtb__197, dtb__198) -> (Frontend_dAst.C_Expr_ECase (((((v_inlGoF (fuel - 1)) comp) als) dtb__196), ((((v_inlAltsF (fuel - 1)) comp) als) dtb__197), dtb__198))
  | Frontend_dAst.C_Expr_EIf (dtb__199, dtb__200, dtb__201, dtb__202) -> (Frontend_dAst.C_Expr_EIf (((((v_inlGoF (fuel - 1)) comp) als) dtb__199), ((((v_inlGoF (fuel - 1)) comp) als) dtb__200), ((((v_inlGoF (fuel - 1)) comp) als) dtb__201), dtb__202))
  | Frontend_dAst.C_Expr_EField (dtb__203, dtb__204, dtb__205) -> (Frontend_dAst.C_Expr_EField (((((v_inlGoF (fuel - 1)) comp) als) dtb__203), dtb__204, dtb__205))
  | Frontend_dAst.C_Expr_ERecord (dtb__206, dtb__207, dtb__208) -> (Frontend_dAst.C_Expr_ERecord (dtb__206, ((((v_inlFieldsF (fuel - 1)) comp) als) dtb__207), dtb__208))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__209, dtb__210, dtb__211) -> (Frontend_dAst.C_Expr_ERecUpdate (((((v_inlGoF (fuel - 1)) comp) als) dtb__209), ((((v_inlFieldsF (fuel - 1)) comp) als) dtb__210), dtb__211))
  | Frontend_dAst.C_Expr_EDo (dtb__212, dtb__213) -> (Frontend_dAst.C_Expr_EDo (((((v_inlStmtsF (fuel - 1)) comp) als) dtb__212), dtb__213))
  | Frontend_dAst.C_Expr_EInterp (dtb__214, dtb__215) -> (Frontend_dAst.C_Expr_EInterp (((((v_inlPartsF (fuel - 1)) comp) als) dtb__214), dtb__215))
  | Frontend_dAst.C_Expr_EInt (dtb__216, dtb__217) -> e
  | Frontend_dAst.C_Expr_EStr (dtb__218, dtb__219) -> e
  | Frontend_dAst.C_Expr_EFloat (dtb__220, dtb__221) -> e
  | _ -> failwith "DT: impossible branch"
)))

# 530 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_inlineAliases = (fun (comp : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> ((((v_inlGoF ((Frontend_dAstWeight.v_exprBudget 32) e)) comp) B_dData_dList.C_List_Nil) e))

# 536 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_strClause = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (p : int) (caller : string) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (clause : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (let cfg = ((((((v_strCfg comp) ctors) projs) p) caller) facts) in (let body = (B_dData_dTuple_dOps.v_secondOf clause) in (let acc = ((((((v_walk ((Frontend_dAstWeight.v_exprBudget 32) body)) cfg) (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dTuple_dOps.v_firstOf clause))) B_dData_dList.C_List_Nil) body) v_emptyWalkAcc) in { B_dData_dTuple.f_Tuple2_t2_u0 = (acc).f_WalkAcc_waValid; B_dData_dTuple.f_Tuple2_t2_u1 = (acc).f_WalkAcc_waEdges }))))

# 559 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_siteCollectClauses = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc4 : string) (mc5 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc6 : t_Site B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (let body = ((v_inlineAliases mc0) (B_dData_dTuple_dOps.v_secondOf dtb__222)) in (let cfg = (((((v_siteCfg mc0) mc1) mc2) mc4) mc3) in (let acc2 = ((((((v_walk ((Frontend_dAstWeight.v_exprBudget 32) body)) cfg) (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dTuple_dOps.v_firstOf dtb__222))) B_dData_dList.C_List_Nil) body) (v_walkAccOfSites mc6)) in (((((((v_siteCollectClauses mc0) mc1) mc2) mc3) mc4) dtb__223) (acc2).f_WalkAcc_waSites))))
  | B_dData_dList.C_List_Nil -> mc6
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_siteCollectGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) (mc6 : t_Site B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (((((((v_siteCollectGo mc0) mc1) mc2) mc3) mc4) dtb__225) (((((((v_siteCollectClauses mc0) mc1) mc2) mc4) dtb__224) ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__224) mc3)) mc6))
  | B_dData_dList.C_List_Nil -> mc6
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteCollect = (fun (comp : string B_dData_dList.t_List) (ctors : string B_dData_dList.t_List) (projs : (string, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (((((((v_siteCollectGo comp) ctors) projs) defTbl) facts) comp) B_dData_dList.C_List_Nil))

# 568 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_posWalk = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (caller : string) (sizes : (string, int, int, int B_dData_dList.t_List) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (facts : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (region : string B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) (st : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let cfg = (((v_posCfg namesTbl) caller) facts) in (let acc = ((((((v_walk ((Frontend_dAstWeight.v_exprBudget 32) e)) cfg) sizes) region) e) (v_walkAccOfPos st)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (acc).f_WalkAcc_waPos; B_dData_dTuple.f_Tuple2_t2_u1 = (acc).f_WalkAcc_waNeg })))

# 575 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_posScanClauses = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (let sizes = (Elab_dTermination_dMeasure.v_strSizeEntries (B_dData_dTuple_dOps.v_firstOf dtb__226)) in (let st2 = (((((((v_posWalk mc0) mc3) sizes) mc2) B_dData_dList.C_List_Nil) (B_dData_dTuple_dOps.v_secondOf dtb__226)) mc5) in ((((((v_posScanClauses mc0) mc1) mc2) mc3) dtb__227) st2)))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_posScanDefs = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> (((((v_posScanDefs mc0) mc1) mc2) dtb__229) ((((((v_posScanClauses mc0) mc1) mc2) (B_dData_dTuple_dOps.v_firstOf dtb__228)) (B_dData_dTuple_dOps.v_secondOf dtb__228)) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let rec v_posScanNamesGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : string B_dData_dList.t_List) (mc4 : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> (((((v_posScanNamesGo mc0) mc1) mc2) dtb__231) ((((((v_posScanClauses mc0) B_dData_dList.C_List_Nil) mc2) dtb__230) ((Elab_dTermination_dMeasure.v_clausesOfDefTbl dtb__230) mc1)) mc4))
  | B_dData_dList.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_posScanNames = (fun (namesTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (defTbl : (string, (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (factsTbl : (string, int B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) (work : string B_dData_dList.t_List) (st : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (let scanned = (((((v_posScanNamesGo namesTbl) defTbl) factsTbl) work) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTermination_dMeasure.v_posNormalize (B_dData_dTuple_dOps.v_firstOf scanned)); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTermination_dMeasure.v_posNormalize (B_dData_dTuple_dOps.v_secondOf scanned)) }))

# 19 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteCaller = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__232; f_Site_siteCallee = dtb__233; f_Site_siteArgs = dtb__234; f_Site_siteSizes = dtb__235; f_Site_siteRegion = dtb__236; f_Site_siteBlind = dtb__237; f_Site_siteSpan = dtb__238 } -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteCallee = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__239; f_Site_siteCallee = dtb__240; f_Site_siteArgs = dtb__241; f_Site_siteSizes = dtb__242; f_Site_siteRegion = dtb__243; f_Site_siteBlind = dtb__244; f_Site_siteSpan = dtb__245 } -> dtb__240
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteArgs = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__246; f_Site_siteCallee = dtb__247; f_Site_siteArgs = dtb__248; f_Site_siteSizes = dtb__249; f_Site_siteRegion = dtb__250; f_Site_siteBlind = dtb__251; f_Site_siteSpan = dtb__252 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteSizes = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__253; f_Site_siteCallee = dtb__254; f_Site_siteArgs = dtb__255; f_Site_siteSizes = dtb__256; f_Site_siteRegion = dtb__257; f_Site_siteBlind = dtb__258; f_Site_siteSpan = dtb__259 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteRegion = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__260; f_Site_siteCallee = dtb__261; f_Site_siteArgs = dtb__262; f_Site_siteSizes = dtb__263; f_Site_siteRegion = dtb__264; f_Site_siteBlind = dtb__265; f_Site_siteSpan = dtb__266 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 25 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteBlind = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__267; f_Site_siteCallee = dtb__268; f_Site_siteArgs = dtb__269; f_Site_siteSizes = dtb__270; f_Site_siteRegion = dtb__271; f_Site_siteBlind = dtb__272; f_Site_siteSpan = dtb__273 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_siteSpan = (fun (p : t_Site) -> (match p with
  | { f_Site_siteCaller = dtb__274; f_Site_siteCallee = dtb__275; f_Site_siteArgs = dtb__276; f_Site_siteSizes = dtb__277; f_Site_siteRegion = dtb__278; f_Site_siteBlind = dtb__279; f_Site_siteSpan = dtb__280 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcMode = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__281; f_WalkCfg_wcComp = dtb__282; f_WalkCfg_wcCtors = dtb__283; f_WalkCfg_wcProjs = dtb__284; f_WalkCfg_wcP = dtb__285; f_WalkCfg_wcCaller = dtb__286; f_WalkCfg_wcFacts = dtb__287; f_WalkCfg_wcNames = dtb__288 } -> dtb__281
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcComp = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__289; f_WalkCfg_wcComp = dtb__290; f_WalkCfg_wcCtors = dtb__291; f_WalkCfg_wcProjs = dtb__292; f_WalkCfg_wcP = dtb__293; f_WalkCfg_wcCaller = dtb__294; f_WalkCfg_wcFacts = dtb__295; f_WalkCfg_wcNames = dtb__296 } -> dtb__290
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcCtors = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__297; f_WalkCfg_wcComp = dtb__298; f_WalkCfg_wcCtors = dtb__299; f_WalkCfg_wcProjs = dtb__300; f_WalkCfg_wcP = dtb__301; f_WalkCfg_wcCaller = dtb__302; f_WalkCfg_wcFacts = dtb__303; f_WalkCfg_wcNames = dtb__304 } -> dtb__299
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcProjs = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__305; f_WalkCfg_wcComp = dtb__306; f_WalkCfg_wcCtors = dtb__307; f_WalkCfg_wcProjs = dtb__308; f_WalkCfg_wcP = dtb__309; f_WalkCfg_wcCaller = dtb__310; f_WalkCfg_wcFacts = dtb__311; f_WalkCfg_wcNames = dtb__312 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcP = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__313; f_WalkCfg_wcComp = dtb__314; f_WalkCfg_wcCtors = dtb__315; f_WalkCfg_wcProjs = dtb__316; f_WalkCfg_wcP = dtb__317; f_WalkCfg_wcCaller = dtb__318; f_WalkCfg_wcFacts = dtb__319; f_WalkCfg_wcNames = dtb__320 } -> dtb__317
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcCaller = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__321; f_WalkCfg_wcComp = dtb__322; f_WalkCfg_wcCtors = dtb__323; f_WalkCfg_wcProjs = dtb__324; f_WalkCfg_wcP = dtb__325; f_WalkCfg_wcCaller = dtb__326; f_WalkCfg_wcFacts = dtb__327; f_WalkCfg_wcNames = dtb__328 } -> dtb__326
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcFacts = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__329; f_WalkCfg_wcComp = dtb__330; f_WalkCfg_wcCtors = dtb__331; f_WalkCfg_wcProjs = dtb__332; f_WalkCfg_wcP = dtb__333; f_WalkCfg_wcCaller = dtb__334; f_WalkCfg_wcFacts = dtb__335; f_WalkCfg_wcNames = dtb__336 } -> dtb__335
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_wcNames = (fun (p : t_WalkCfg) -> (match p with
  | { f_WalkCfg_wcMode = dtb__337; f_WalkCfg_wcComp = dtb__338; f_WalkCfg_wcCtors = dtb__339; f_WalkCfg_wcProjs = dtb__340; f_WalkCfg_wcP = dtb__341; f_WalkCfg_wcCaller = dtb__342; f_WalkCfg_wcFacts = dtb__343; f_WalkCfg_wcNames = dtb__344 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_waValid = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__345; f_WalkAcc_waEdges = dtb__346; f_WalkAcc_waSites = dtb__347; f_WalkAcc_waPos = dtb__348; f_WalkAcc_waNeg = dtb__349 } -> dtb__345
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_waEdges = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__350; f_WalkAcc_waEdges = dtb__351; f_WalkAcc_waSites = dtb__352; f_WalkAcc_waPos = dtb__353; f_WalkAcc_waNeg = dtb__354 } -> dtb__351
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_waSites = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__355; f_WalkAcc_waEdges = dtb__356; f_WalkAcc_waSites = dtb__357; f_WalkAcc_waPos = dtb__358; f_WalkAcc_waNeg = dtb__359 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_waPos = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__360; f_WalkAcc_waEdges = dtb__361; f_WalkAcc_waSites = dtb__362; f_WalkAcc_waPos = dtb__363; f_WalkAcc_waNeg = dtb__364 } -> dtb__363
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Elab/Termination/Visit.vuna"
let v_waNeg = (fun (p : t_WalkAcc) -> (match p with
  | { f_WalkAcc_waValid = dtb__365; f_WalkAcc_waEdges = dtb__366; f_WalkAcc_waSites = dtb__367; f_WalkAcc_waPos = dtb__368; f_WalkAcc_waNeg = dtb__369 } -> dtb__369
  | _ -> failwith "DT: impossible branch"
))
