open Vuna_runtime
type t_ClosurePkg = { f_ClosurePkg_peName : string; f_ClosurePkg_peDir : string; f_ClosurePkg_peKey : string; f_ClosurePkg_peEnv : string; f_ClosurePkg_peImplicitPrelude : bool }
and t_ClosureMod = { f_ClosureMod_cmPkg : string; f_ClosureMod_cmPkgKey : string; f_ClosureMod_cmPkgEnv : string; f_ClosureMod_cmName : string; f_ClosureMod_cmPath : string; f_ClosureMod_cmSrc : string; f_ClosureMod_cmKey : int; f_ClosureMod_cmImports : string B_dData_dList.t_List; f_ClosureMod_cmAddr : string }

# 50 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let rec v_closureEdges = (fun mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> ((B_dData_dList.v_length (mc1 dtb__0)) + ((v_closureEdges dtb__1) mc1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_closureFuel = (fun (starts : string B_dData_dList.t_List) nodes depsOf -> ((((B_dData_dList.v_length starts) + (B_dData_dList.v_length nodes)) + ((v_closureEdges nodes) depsOf)) + 1))

# 99 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let rec v_depsReadyGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (if (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb__2) mc0)) then true else ((B_dData_dList.v_memName dtb__2) mc1)) then (((v_depsReadyGo mc0) mc1) dtb__3) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_depsReady = (fun _unameOf depsOf (names : string B_dData_dList.t_List) (done_ : string B_dData_dList.t_List) n -> (((v_depsReadyGo names) done_) (depsOf n)))

# 80 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let rec v_topoLayersGo = (fun (mc0 : int) mc1 mc2 (mc3 : string B_dData_dList.t_List) mc4 mc5 -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc5)))
  | _ -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icInternal "closure: dependency cycle") else (let done_ = ((B_dData_dList.v_concatMap (B_dData_dList.v_map mc1)) mc5) in (let ready = ((B_dData_dList.v_filter (fun n -> (((((v_depsReady mc1) mc2) mc3) done_) n))) mc4) in (if ((B_dData_dList.v_length ready) = 0) then (Base_dDiagnostic.v_icInternal "closure: dependency cycle") else (let rest = ((B_dData_dList.v_filter (fun n -> (B_dData_dBool.v_not (((((v_depsReady mc1) mc2) mc3) done_) n)))) mc4) in ((((((v_topoLayersGo (mc0 - 1)) mc1) mc2) mc3) rest) (B_dData_dList.C_List__x58__x58_ (ready, mc5))))))))
))

# 74 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_topoLayers = (fun nameOf depsOf nodes -> (let names = ((B_dData_dList.v_map nameOf) nodes) in ((((((v_topoLayersGo ((B_dData_dList.v_length nodes) + 1)) nameOf) depsOf) names) nodes) B_dData_dList.C_List_Nil)))

# 139 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let rec v_findByName = (fun mc0 mc1 (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (if ((mc0 dtb__4) = mc2) then (B_dData_dMaybe.C_Maybe_Just (dtb__4)) else (((v_findByName mc0) dtb__5) mc2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let rec v_reachableGo = (fun (fuel : int) nameOf depsOf nodes (work : string B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match work with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (if ((B_dData_dList.v_memName dtb__6) acc) then ((((((v_reachableGo (fuel - 1)) nameOf) depsOf) nodes) dtb__7) acc) else (match (((v_findByName nameOf) nodes) dtb__6) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_reachableGo (fuel - 1)) nameOf) depsOf) nodes) dtb__7) (B_dData_dList.C_List__x58__x58_ (dtb__6, acc)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> ((((((v_reachableGo (fuel - 1)) nameOf) depsOf) nodes) ((B_dData_dList.v_append (depsOf dtb__8)) dtb__7)) (B_dData_dList.C_List__x58__x58_ (dtb__6, acc)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 43 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_reachableFrom = (fun nameOf depsOf (starts : string B_dData_dList.t_List) nodes -> ((((((v_reachableGo (((v_closureFuel starts) nodes) depsOf)) nameOf) depsOf) nodes) starts) B_dData_dList.C_List_Nil))

# 113 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let rec v_topoVisit = (fun (fuel : int) nameOf depsOf nodes (name : string) (visited : string B_dData_dList.t_List) acc -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (if ((B_dData_dList.v_memName name) visited) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match (((v_findByName nameOf) nodes) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (name, visited)); B_dData_dTuple.f_Tuple2_t2_u1 = acc }
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (let step = (((((((v_topoVisitAll (fuel - 1)) nameOf) depsOf) nodes) (depsOf dtb__9)) (B_dData_dList.C_List__x58__x58_ (name, visited))) acc) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf step); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf step)) (B_dData_dList.C_List__x58__x58_ (dtb__9, B_dData_dList.C_List_Nil))) })
  | _ -> failwith "DT: impossible branch"
))))
# 127 "Vuna/Compiler/Loader/ClosureGraph.vuna"
and v_topoVisitAll = (fun (fuel : int) nameOf depsOf nodes (work : string B_dData_dList.t_List) (visited : string B_dData_dList.t_List) acc -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match work with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = visited; B_dData_dTuple.f_Tuple2_t2_u1 = acc }
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (let step = (((((((v_topoVisit fuel) nameOf) depsOf) nodes) dtb__10) visited) acc) in (((((((v_topoVisitAll (fuel - 1)) nameOf) depsOf) nodes) dtb__11) (B_dData_dTuple_dOps.v_firstOf step)) (B_dData_dTuple_dOps.v_secondOf step)))
  | _ -> failwith "DT: impossible branch"
)))

# 109 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_topoOrderBy = (fun nameOf depsOf nodes -> (B_dData_dTuple_dOps.v_secondOf (((((((v_topoVisitAll ((B_dData_dList.v_length nodes) + 1)) nameOf) depsOf) nodes) ((B_dData_dList.v_map nameOf) nodes)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil)))

# 16 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_peName = (fun (p : t_ClosurePkg) -> (match p with
  | { f_ClosurePkg_peName = dtb__12; f_ClosurePkg_peDir = dtb__13; f_ClosurePkg_peKey = dtb__14; f_ClosurePkg_peEnv = dtb__15; f_ClosurePkg_peImplicitPrelude = dtb__16 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 17 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_peDir = (fun (p : t_ClosurePkg) -> (match p with
  | { f_ClosurePkg_peName = dtb__17; f_ClosurePkg_peDir = dtb__18; f_ClosurePkg_peKey = dtb__19; f_ClosurePkg_peEnv = dtb__20; f_ClosurePkg_peImplicitPrelude = dtb__21 } -> dtb__18
  | _ -> failwith "DT: impossible branch"
))

# 18 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_peKey = (fun (p : t_ClosurePkg) -> (match p with
  | { f_ClosurePkg_peName = dtb__22; f_ClosurePkg_peDir = dtb__23; f_ClosurePkg_peKey = dtb__24; f_ClosurePkg_peEnv = dtb__25; f_ClosurePkg_peImplicitPrelude = dtb__26 } -> dtb__24
  | _ -> failwith "DT: impossible branch"
))

# 19 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_peEnv = (fun (p : t_ClosurePkg) -> (match p with
  | { f_ClosurePkg_peName = dtb__27; f_ClosurePkg_peDir = dtb__28; f_ClosurePkg_peKey = dtb__29; f_ClosurePkg_peEnv = dtb__30; f_ClosurePkg_peImplicitPrelude = dtb__31 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_peImplicitPrelude = (fun (p : t_ClosurePkg) -> (match p with
  | { f_ClosurePkg_peName = dtb__32; f_ClosurePkg_peDir = dtb__33; f_ClosurePkg_peKey = dtb__34; f_ClosurePkg_peEnv = dtb__35; f_ClosurePkg_peImplicitPrelude = dtb__36 } -> dtb__36
  | _ -> failwith "DT: impossible branch"
))

# 25 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmPkg = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__37; f_ClosureMod_cmPkgKey = dtb__38; f_ClosureMod_cmPkgEnv = dtb__39; f_ClosureMod_cmName = dtb__40; f_ClosureMod_cmPath = dtb__41; f_ClosureMod_cmSrc = dtb__42; f_ClosureMod_cmKey = dtb__43; f_ClosureMod_cmImports = dtb__44; f_ClosureMod_cmAddr = dtb__45 } -> dtb__37
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmPkgKey = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__46; f_ClosureMod_cmPkgKey = dtb__47; f_ClosureMod_cmPkgEnv = dtb__48; f_ClosureMod_cmName = dtb__49; f_ClosureMod_cmPath = dtb__50; f_ClosureMod_cmSrc = dtb__51; f_ClosureMod_cmKey = dtb__52; f_ClosureMod_cmImports = dtb__53; f_ClosureMod_cmAddr = dtb__54 } -> dtb__47
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmPkgEnv = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__55; f_ClosureMod_cmPkgKey = dtb__56; f_ClosureMod_cmPkgEnv = dtb__57; f_ClosureMod_cmName = dtb__58; f_ClosureMod_cmPath = dtb__59; f_ClosureMod_cmSrc = dtb__60; f_ClosureMod_cmKey = dtb__61; f_ClosureMod_cmImports = dtb__62; f_ClosureMod_cmAddr = dtb__63 } -> dtb__57
  | _ -> failwith "DT: impossible branch"
))

# 28 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmName = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__64; f_ClosureMod_cmPkgKey = dtb__65; f_ClosureMod_cmPkgEnv = dtb__66; f_ClosureMod_cmName = dtb__67; f_ClosureMod_cmPath = dtb__68; f_ClosureMod_cmSrc = dtb__69; f_ClosureMod_cmKey = dtb__70; f_ClosureMod_cmImports = dtb__71; f_ClosureMod_cmAddr = dtb__72 } -> dtb__67
  | _ -> failwith "DT: impossible branch"
))

# 29 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmPath = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__73; f_ClosureMod_cmPkgKey = dtb__74; f_ClosureMod_cmPkgEnv = dtb__75; f_ClosureMod_cmName = dtb__76; f_ClosureMod_cmPath = dtb__77; f_ClosureMod_cmSrc = dtb__78; f_ClosureMod_cmKey = dtb__79; f_ClosureMod_cmImports = dtb__80; f_ClosureMod_cmAddr = dtb__81 } -> dtb__77
  | _ -> failwith "DT: impossible branch"
))

# 30 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmSrc = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__82; f_ClosureMod_cmPkgKey = dtb__83; f_ClosureMod_cmPkgEnv = dtb__84; f_ClosureMod_cmName = dtb__85; f_ClosureMod_cmPath = dtb__86; f_ClosureMod_cmSrc = dtb__87; f_ClosureMod_cmKey = dtb__88; f_ClosureMod_cmImports = dtb__89; f_ClosureMod_cmAddr = dtb__90 } -> dtb__87
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmKey = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__91; f_ClosureMod_cmPkgKey = dtb__92; f_ClosureMod_cmPkgEnv = dtb__93; f_ClosureMod_cmName = dtb__94; f_ClosureMod_cmPath = dtb__95; f_ClosureMod_cmSrc = dtb__96; f_ClosureMod_cmKey = dtb__97; f_ClosureMod_cmImports = dtb__98; f_ClosureMod_cmAddr = dtb__99 } -> dtb__97
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmImports = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__100; f_ClosureMod_cmPkgKey = dtb__101; f_ClosureMod_cmPkgEnv = dtb__102; f_ClosureMod_cmName = dtb__103; f_ClosureMod_cmPath = dtb__104; f_ClosureMod_cmSrc = dtb__105; f_ClosureMod_cmKey = dtb__106; f_ClosureMod_cmImports = dtb__107; f_ClosureMod_cmAddr = dtb__108 } -> dtb__107
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Loader/ClosureGraph.vuna"
let v_cmAddr = (fun (p : t_ClosureMod) -> (match p with
  | { f_ClosureMod_cmPkg = dtb__109; f_ClosureMod_cmPkgKey = dtb__110; f_ClosureMod_cmPkgEnv = dtb__111; f_ClosureMod_cmName = dtb__112; f_ClosureMod_cmPath = dtb__113; f_ClosureMod_cmSrc = dtb__114; f_ClosureMod_cmKey = dtb__115; f_ClosureMod_cmImports = dtb__116; f_ClosureMod_cmAddr = dtb__117 } -> dtb__117
  | _ -> failwith "DT: impossible branch"
))
