open Vuna_runtime
type t_NodeKind = C_NodeKind_NodeSource | C_NodeKind_NodeIface | C_NodeKind_NodePass of (string)
and t_GraphNode = { f_GraphNode_gnKey : string; f_GraphNode_gnKind : t_NodeKind; f_GraphNode_gnDeps : string B_dData_dList.t_List; f_GraphNode_gnCost : int }
and t_NodeAction = C_NodeAction_NodeHit | C_NodeAction_NodeRecompute
and t_PlannedNode = { f_PlannedNode_pnNode : t_GraphNode; f_PlannedNode_pnAction : t_NodeAction }
and t_GraphStats = { f_GraphStats_gsNodes : int; f_GraphStats_gsEdges : int; f_GraphStats_gsExternal : int }

# 47 "Vuna/Compiler/Driver/Graph.vuna"
let v_sourceKeyOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> (Loader_dContentAddress.v_addrOf (B_dData_dList.C_List__x58__x58_ ("source", (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmPkgKey, (B_dData_dList.C_List__x58__x58_ ((m).Loader_dClosureGraph.f_ClosureMod_cmName, (B_dData_dList.C_List__x58__x58_ ((string_of_int (m).Loader_dClosureGraph.f_ClosureMod_cmKey), B_dData_dList.C_List_Nil))))))))))

# 44 "Vuna/Compiler/Driver/Graph.vuna"
let v_sourceNodeOf = (fun (m : Loader_dClosureGraph.t_ClosureMod) -> { f_GraphNode_gnKey = (v_sourceKeyOf m); f_GraphNode_gnKind = C_NodeKind_NodeSource; f_GraphNode_gnDeps = B_dData_dList.C_List_Nil; f_GraphNode_gnCost = 1 })

# 41 "Vuna/Compiler/Driver/Graph.vuna"
let v_sourceNodesOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_map v_sourceNodeOf) mods))

# 60 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_findMod = (fun (mc0 : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).Loader_dClosureGraph.f_ClosureMod_cmName = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findMod dtb__1) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Driver/Graph.vuna"
let v_ifaceDepKey = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (name : string) -> (match ((v_findMod mods) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (dtb__2).Loader_dClosureGraph.f_ClosureMod_cmAddr
  | B_dData_dMaybe.C_Maybe_Nothing -> ("ext:" ^ name)
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Driver/Graph.vuna"
let v_ifaceNodeOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) (m : Loader_dClosureGraph.t_ClosureMod) -> { f_GraphNode_gnKey = (m).Loader_dClosureGraph.f_ClosureMod_cmAddr; f_GraphNode_gnKind = C_NodeKind_NodeIface; f_GraphNode_gnDeps = (B_dData_dList.C_List__x58__x58_ ((v_sourceKeyOf m), ((B_dData_dList.v_map (v_ifaceDepKey mods)) (m).Loader_dClosureGraph.f_ClosureMod_cmImports))); f_GraphNode_gnCost = (1 + (B_dData_dList.v_length (m).Loader_dClosureGraph.f_ClosureMod_cmImports)) })

# 29 "Vuna/Compiler/Driver/Graph.vuna"
let v_ifaceNodesOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_ifaceNodeOf mods)) mods))

# 51 "Vuna/Compiler/Driver/Graph.vuna"
let v_ifaceGraphOf = (fun (mods : Loader_dClosureGraph.t_ClosureMod B_dData_dList.t_List) -> ((B_dData_dList.v_append (v_sourceNodesOf mods)) (v_ifaceNodesOf mods)))

# 75 "Vuna/Compiler/Driver/Graph.vuna"
let v_prevDeps = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> (B_dData_dList.C_List__x58__x58_ (dtb__3, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_passNodesGo = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dPassTable.t_PassSpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (let key = ("pass:" ^ (dtb__4).Vuna_dIr_dPassTable.f_PassSpec_psName) in (B_dData_dList.C_List__x58__x58_ ({ f_GraphNode_gnKey = key; f_GraphNode_gnKind = (C_NodeKind_NodePass ((dtb__4).Vuna_dIr_dPassTable.f_PassSpec_psName)); f_GraphNode_gnDeps = (v_prevDeps mc0); f_GraphNode_gnCost = 1 }, ((v_passNodesGo (B_dData_dMaybe.C_Maybe_Just (key))) dtb__5))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Graph.vuna"
let v_passNodesOf = (fun (specs : Vuna_dIr_dPassTable.t_PassSpec B_dData_dList.t_List) -> ((v_passNodesGo B_dData_dMaybe.C_Maybe_Nothing) specs))

# 101 "Vuna/Compiler/Driver/Graph.vuna"
let v_planNode = (fun (isHit : (string) -> bool) (n : t_GraphNode) -> { f_PlannedNode_pnNode = n; f_PlannedNode_pnAction = (if (isHit (n).f_GraphNode_gnKey) then C_NodeAction_NodeHit else C_NodeAction_NodeRecompute) })

# 117 "Vuna/Compiler/Driver/Graph.vuna"
let v_countHit = (fun (mc0 : t_PlannedNode) -> (match mc0 with
  | { f_PlannedNode_pnNode = dtb__6; f_PlannedNode_pnAction = dtb__7 } -> (match dtb__7 with
  | C_NodeAction_NodeRecompute -> 0
  | C_NodeAction_NodeHit -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_countHits = (fun (mc0 : t_PlannedNode B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> ((v_countHit dtb__8) + (v_countHits dtb__9))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Driver/Graph.vuna"
let v_countMiss = (fun (mc0 : t_PlannedNode) -> (match mc0 with
  | { f_PlannedNode_pnNode = dtb__10; f_PlannedNode_pnAction = dtb__11 } -> (match dtb__11 with
  | C_NodeAction_NodeHit -> 0
  | C_NodeAction_NodeRecompute -> 1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_countMisses = (fun (mc0 : t_PlannedNode B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> ((v_countMiss dtb__12) + (v_countMisses dtb__13))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_planSummaryGo = (fun (mc0 : t_PlannedNode B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (((v_planSummaryGo dtb__15) (mc1 + (v_countHits dtb__14))) (mc2 + (v_countMisses dtb__14)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Driver/Graph.vuna"
let v_planSummary = (fun (layers : t_PlannedNode B_dData_dList.t_List B_dData_dList.t_List) -> (((v_planSummaryGo layers) 0) 0))

# 138 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_sumDeps = (fun (mc0 : t_GraphNode B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> ((B_dData_dList.v_length (dtb__16).f_GraphNode_gnDeps) + (v_sumDeps dtb__17))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Driver/Graph.vuna"
let v_isExternalKey = (fun (d : string) -> ((B_dData_dString.v_startsWith "ext:") d))

# 147 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_countExternalDeps = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> ((if (if (v_isExternalKey dtb__18) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb__18) mc1)) else false) then 1 else 0) + ((v_countExternalDeps dtb__19) (B_dData_dList.C_List__x58__x58_ (dtb__18, mc1))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Driver/Graph.vuna"
let v_extKey = (fun (d : string) -> d)

# 142 "Vuna/Compiler/Driver/Graph.vuna"
let rec v_countExternal = (fun (mc0 : t_GraphNode B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (((v_countExternalDeps (dtb__20).f_GraphNode_gnDeps) mc1) + ((v_countExternal dtb__21) ((B_dData_dList.v_append ((B_dData_dList.v_map v_extKey) (dtb__20).f_GraphNode_gnDeps)) mc1)))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Driver/Graph.vuna"
let v_graphStats = (fun (nodes : t_GraphNode B_dData_dList.t_List) -> { f_GraphStats_gsNodes = (B_dData_dList.v_length nodes); f_GraphStats_gsEdges = (v_sumDeps nodes); f_GraphStats_gsExternal = ((v_countExternal nodes) B_dData_dList.C_List_Nil) })

# 21 "Vuna/Compiler/Driver/Graph.vuna"
let v_gnKey = (fun (p : t_GraphNode) -> (match p with
  | { f_GraphNode_gnKey = dtb__22; f_GraphNode_gnKind = dtb__23; f_GraphNode_gnDeps = dtb__24; f_GraphNode_gnCost = dtb__25 } -> dtb__22
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Compiler/Driver/Graph.vuna"
let v_gnKind = (fun (p : t_GraphNode) -> (match p with
  | { f_GraphNode_gnKey = dtb__26; f_GraphNode_gnKind = dtb__27; f_GraphNode_gnDeps = dtb__28; f_GraphNode_gnCost = dtb__29 } -> dtb__27
  | _ -> failwith "DT: impossible branch"
))

# 23 "Vuna/Compiler/Driver/Graph.vuna"
let v_gnDeps = (fun (p : t_GraphNode) -> (match p with
  | { f_GraphNode_gnKey = dtb__30; f_GraphNode_gnKind = dtb__31; f_GraphNode_gnDeps = dtb__32; f_GraphNode_gnCost = dtb__33 } -> dtb__32
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Graph.vuna"
let v_graphLayers = (fun (nodes : t_GraphNode B_dData_dList.t_List) -> (((Loader_dClosureGraph.v_topoLayers v_gnKey) v_gnDeps) nodes))

# 95 "Vuna/Compiler/Driver/Graph.vuna"
let v_planLayers = (fun (isHit : (string) -> bool) (nodes : t_GraphNode B_dData_dList.t_List) -> (match (((Loader_dClosureGraph.v_topoLayers v_gnKey) v_gnDeps) nodes) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__34) -> (Base_dDiagnostic.C_Check_ErrC (dtb__34))
  | Base_dDiagnostic.C_Check_OkC (dtb__35) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_map (B_dData_dList.v_map (v_planNode isHit))) dtb__35)))
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Compiler/Driver/Graph.vuna"
let v_gnCost = (fun (p : t_GraphNode) -> (match p with
  | { f_GraphNode_gnKey = dtb__36; f_GraphNode_gnKind = dtb__37; f_GraphNode_gnDeps = dtb__38; f_GraphNode_gnCost = dtb__39 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/Graph.vuna"
let v_pnNode = (fun (p : t_PlannedNode) -> (match p with
  | { f_PlannedNode_pnNode = dtb__40; f_PlannedNode_pnAction = dtb__41 } -> dtb__40
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/Graph.vuna"
let v_pnAction = (fun (p : t_PlannedNode) -> (match p with
  | { f_PlannedNode_pnNode = dtb__42; f_PlannedNode_pnAction = dtb__43 } -> dtb__43
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Driver/Graph.vuna"
let v_gsNodes = (fun (p : t_GraphStats) -> (match p with
  | { f_GraphStats_gsNodes = dtb__44; f_GraphStats_gsEdges = dtb__45; f_GraphStats_gsExternal = dtb__46 } -> dtb__44
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Driver/Graph.vuna"
let v_gsEdges = (fun (p : t_GraphStats) -> (match p with
  | { f_GraphStats_gsNodes = dtb__47; f_GraphStats_gsEdges = dtb__48; f_GraphStats_gsExternal = dtb__49 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Driver/Graph.vuna"
let v_gsExternal = (fun (p : t_GraphStats) -> (match p with
  | { f_GraphStats_gsNodes = dtb__50; f_GraphStats_gsEdges = dtb__51; f_GraphStats_gsExternal = dtb__52 } -> dtb__52
  | _ -> failwith "DT: impossible branch"
))
