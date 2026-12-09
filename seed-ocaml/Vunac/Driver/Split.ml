open Vuna_runtime
type t_SplitFile = { f_SplitFile_splitName : string; f_SplitFile_splitPath : string; f_SplitFile_splitText : string; f_SplitFile_splitDeps : string Core.t_List }
and t_SplitReuse = { f_SplitReuse_srDir : string; f_SplitReuse_srKeys : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List }

# 93 "Vunac/Driver/Split.vuna"
let rec v_ensureSplitDirFuel = (fun (dtb_u_u1 : string) (dtb_u_u4 : int) (dtb_u_u5 : string) -> (if (dtb_u_u4 <= 0) then (let dtb_u_u7 = 0 in (Obj.repr ((fun dtb_u_u8 -> dtb_u_u7)))) else (if (if (if (dtb_u_u5 = "") then true else (dtb_u_u5 = ".")) then true else (dtb_u_u5 = "/")) then (let dtb_u_u10 = 0 in (Obj.repr ((fun dtb_u_u11 -> dtb_u_u10)))) else (Obj.repr ((fun dtb_u_u16 -> (let dtb_u_u19 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1) dtb_u_u5) dtb_u_u16) in (if dtb_u_u19 then (let dtb_u_u21 = 0 in dtb_u_u21) else (let dtb_u_u30 = ((((v_ensureSplitDirFuel_u_udirect dtb_u_u1) (dtb_u_u4 - 1)) (Base_dLoc.v_parentOfPath dtb_u_u5)) dtb_u_u16) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u1) dtb_u_u5) dtb_u_u16))))))))))
# 93 "Vunac/Driver/Split.vuna"
and v_ensureSplitDirFuel_u_udirect = (fun (nFs : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u7 = 0 in dtb_u_u7) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u10 = 0 in dtb_u_u10) else (let dtb_u_u19 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u19 then (let dtb_u_u21 = 0 in dtb_u_u21) else (let dtb_u_u30 = ((((v_ensureSplitDirFuel_u_udirect nFs) (fuel - 1)) (Base_dLoc.v_parentOfPath path)) _u_ueffTok) in (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) path) _u_ueffTok)))))))

# 90 "Vunac/Driver/Split.vuna"
let v_ensureSplitDir = (fun (nFs : string) (path : string) -> (((v_ensureSplitDirFuel nFs) 256) path))

# 90 "Vunac/Driver/Split.vuna"
let v_ensureSplitDir_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> ((((v_ensureSplitDirFuel_u_udirect nFs) 256) path) _u_ueffTok))

# 121 "Vunac/Driver/Split.vuna"
let v_stripMl = (fun (name : string) -> (((B_dData_dString.v_substring 0) (bi_natSub (B_dData_dString.v_byteLength name) 3)) name))

# 143 "Vunac/Driver/Split.vuna"
let rec v_pruneNames = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, string Core.t_List) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (if (mc0 <= 0) then mc4 else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__4) mc3) then (((((v_pruneNames (mc0 - 1)) dtb__5) mc2) mc3) mc4) else (let deps = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__4) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((((v_pruneNames (mc0 - 1)) ((B_dData_dList.v_append dtb__5) deps)) mc2) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__4) true) mc3)) (Core.C_List__x58__x58_ (dtb__4, mc4))))))
  | Core.C_List_Nil -> mc4
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vunac/Driver/Split.vuna"
let v_depthOfUnit = (fun (depths : (string, int) B_dContainer_dHashMap.t_HashMap) (unit : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) unit) depths) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vunac/Driver/Split.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a > b) then a else b))

# 176 "Vunac/Driver/Split.vuna"
let rec v_depthOfDeps = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> ((v_maxInt (((v_depthOfUnit mc0) dtb__8) + 1)) ((v_depthOfDeps mc0) dtb__9))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vunac/Driver/Split.vuna"
let rec v_splitDepths = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> ((v_splitDepths dtb__11) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__12) ((v_depthOfDeps mc1) dtb__13)) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vunac/Driver/Split.vuna"
let rec v_graphMaxDepth = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__16; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__17 } -> (((v_graphMaxDepth dtb__15) mc1) ((v_maxInt mc2) ((v_depthOfUnit mc1) dtb__16)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vunac/Driver/Split.vuna"
let v_splitLayers = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (let depths = ((v_splitDepths mc0) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let maxD = (((v_graphMaxDepth mc0) depths) 0) in ((B_dData_dList.v_map (fun (d : int) -> ((B_dData_dList.v_filter (fun (q : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (((v_depthOfUnit depths) (B_dData_dTuple_dOps.v_firstOf (Obj.magic q))) = d))) mc0))) ((B_dData_dList.v_range 0) (maxD + 1)))))
))

# 431 "Vunac/Driver/Split.vuna"
let v_pathOfUnit = (fun (paths : (string, string) B_dContainer_dHashMap.t_HashMap) (unit : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) unit) paths) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> dtb__18
  | B_dData_dMaybe.C_Maybe_Nothing -> (unit ^ ".ml")
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vunac/Driver/Split.vuna"
let rec v_spaceJoin = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__19, dtb__20) -> (String.concat "" [dtb__19; " "; (v_spaceJoin dtb__20)])
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vunac/Driver/Split.vuna"
let rec v_depsSuffix = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (String.concat "" [" "; dtb__21; (v_depsSuffix dtb__22)])
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vunac/Driver/Split.vuna"
let rec v_tableRows = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (match dtb__23 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__26 } -> (String.concat "" [dtb__25; " "; ((v_pathOfUnit mc0) dtb__25); (v_depsSuffix dtb__26); "\n"; ((v_tableRows mc0) dtb__24)])
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vunac/Driver/Split.vuna"
let rec v_tableRest = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (String.concat "" ["@\n"; ((v_tableRows mc0) dtb__27); ((v_tableRest mc0) dtb__28)])
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vunac/Driver/Split.vuna"
let v_unitTableText = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (((v_tableRows mc0) dtb__29) ^ ((v_tableRest mc0) dtb__30))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vunac/Driver/Split.vuna"
let v_unitTieKey = (fun (name : string) -> (Base_dHash.v_contentKey ("t:" ^ name)))

# 483 "Vunac/Driver/Split.vuna"
let rec v_markNames = (fun (mc0 : string Core.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_markNames dtb__32) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__31) true) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vunac/Driver/Split.vuna"
let rec v_nameSetOf = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 } -> ((v_nameSetOf dtb__34) ((v_markNames dtb__36) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__35) true) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 487 "Vunac/Driver/Split.vuna"
let v_tieTableOf = (fun (graph : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = (v_unitTieKey n) })) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dContainer_dHashMap.v_toList ((v_nameSetOf graph) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))))))

# 492 "Vunac/Driver/Split.vuna"
let v_tieOf = (fun (ties : (string, int) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) ties) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> dtb__37
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vunac/Driver/Split.vuna"
let rec v_maxDepth = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (let dd = ((v_depthOfUnit mc0) dtb__38) in (let mm = ((v_maxDepth mc0) dtb__39) in (if (dd > mm) then dd else mm)))
  | Core.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vunac/Driver/Split.vuna"
let rec v_stepDepths = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__40, dtb__41) -> (let md = ((v_maxDepth mc0) (B_dData_dTuple_dOps.v_secondOf dtb__40)) in (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__40); B_dData_dTuple.f_Tuple2_t2_u1 = (if (md < 0) then 0 else (md + 1)) }, ((v_stepDepths mc0) dtb__41))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 516 "Vunac/Driver/Split.vuna"
let rec v_sameDepthTable = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (((v_depthOfUnit mc0) (B_dData_dTuple_dOps.v_firstOf dtb__42)) = (B_dData_dTuple_dOps.v_secondOf dtb__42)) then ((v_sameDepthTable mc0) dtb__43) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vunac/Driver/Split.vuna"
let rec v_convergedWithin = (fun (fuel : int) (graph : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (memo : (string, int) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then false else (let next = ((v_stepDepths memo) graph) in (if ((v_sameDepthTable memo) next) then true else (((v_convergedWithin (fuel - 1)) graph) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) next))))))

# 521 "Vunac/Driver/Split.vuna"
let rec v_fixDepths = (fun (fuel : int) (graph : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (memo : (string, int) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then memo else (let next = ((v_stepDepths memo) graph) in (if ((v_sameDepthTable memo) next) then memo else (((v_fixDepths (fuel - 1)) graph) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) next))))))

# 531 "Vunac/Driver/Split.vuna"
let v_depthEntryLess = (fun (a : ((int, int) B_dData_dTuple.t_Tuple2, string) B_dData_dTuple.t_Tuple2) (b : ((int, int) B_dData_dTuple.t_Tuple2, string) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf a)) <> (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf b))) then ((B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf a)) < (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf b))) else ((B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf a)) <= (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf b)))))

# 538 "Vunac/Driver/Split.vuna"
let v_sortDepthEntries = (fun (xs : ((int, int) B_dData_dTuple.t_Tuple2, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dSort.v_sortBy v_depthEntryLess) xs))

# 542 "Vunac/Driver/Split.vuna"
let[@tail_mod_cons] rec v_filesOfDepthEntries = (fun (mc0 : (string, t_SplitFile) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__44, dtb__45) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__44 ^ ".ml")) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (Core.C_List__x58__x58_ (dtb__46, ((v_filesOfDepthEntries mc0) dtb__45)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_filesOfDepthEntries mc0) dtb__45)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vunac/Driver/Split.vuna"
let v_sortDepEntries = (fun (xs : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dSort.v_sortBy (fun (a : (string, int) B_dData_dTuple.t_Tuple2) (b : (string, int) B_dData_dTuple.t_Tuple2) -> (((Core.v__x60__x61_ Core.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Int) (B_dData_dTuple_dOps.v_secondOf (Obj.magic a))) (B_dData_dTuple_dOps.v_secondOf (Obj.magic b))))) xs))

# 561 "Vunac/Driver/Split.vuna"
let v_sortDepsByTie = (fun (ties : (string, int) B_dContainer_dHashMap.t_HashMap) (deps : string Core.t_List) -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (v_sortDepEntries ((B_dData_dList.v_map (fun (d : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = d; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_tieOf ties) d) })) deps))))

# 578 "Vunac/Driver/Split.vuna"
let v_encSplitFile = (fun (f : t_SplitFile) (acc : string Core.t_List) -> ((Base_dEncoding.v_encStr (f).f_SplitFile_splitName) ((Base_dEncoding.v_encStr (f).f_SplitFile_splitPath) ((Base_dEncoding.v_encStr (f).f_SplitFile_splitText) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) (f).f_SplitFile_splitDeps) acc)))))

# 583 "Vunac/Driver/Split.vuna"
let v_encSplitFiles = (fun (fs : t_SplitFile Core.t_List) (acc : string Core.t_List) -> (((Base_dEncoding.v_encList v_encSplitFile) fs) acc))

# 27 "Vunac/Driver/Split.vuna"
let v_splitName = (fun (p : t_SplitFile) -> (match p with
  | { f_SplitFile_splitName = dtb__47; f_SplitFile_splitPath = dtb__48; f_SplitFile_splitText = dtb__49; f_SplitFile_splitDeps = dtb__50 } -> dtb__47
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vunac/Driver/Split.vuna"
let v_splitUnitOfFile = (fun (f : t_SplitFile) -> (v_stripMl (v_splitName f)))

# 29 "Vunac/Driver/Split.vuna"
let v_splitPath = (fun (p : t_SplitFile) -> (match p with
  | { f_SplitFile_splitName = dtb__51; f_SplitFile_splitPath = dtb__52; f_SplitFile_splitText = dtb__53; f_SplitFile_splitDeps = dtb__54 } -> dtb__52
  | _ -> failwith "DT: impossible branch"
))

# 30 "Vunac/Driver/Split.vuna"
let v_splitText = (fun (p : t_SplitFile) -> (match p with
  | { f_SplitFile_splitName = dtb__55; f_SplitFile_splitPath = dtb__56; f_SplitFile_splitText = dtb__57; f_SplitFile_splitDeps = dtb__58 } -> dtb__57
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vunac/Driver/Split.vuna"
let rec v_writeSplitFiles = (fun (dtb_u_u168 : string) (dtb_u_u171 : string) (dtb_u_u172 : t_SplitFile Core.t_List) -> (match dtb_u_u172 with
  | Core.C_List__x58__x58_ (dtb_u_u173, dtb_u_u174) -> (Obj.repr ((fun dtb_u_u179 -> (let dtb_u_u182 = ((((v_writeSplitFiles_u_udirect dtb_u_u168) dtb_u_u171) dtb_u_u174) dtb_u_u179) in (match dtb_u_u182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u183) -> (let dtb_u_u185 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u183)) in dtb_u_u185)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u187) -> (let dtb_u_u195 = (((v_ensureSplitDir_u_udirect dtb_u_u168) (String.concat "" [dtb_u_u171; "/"; (Base_dLoc.v_parentOfPath (v_splitPath dtb_u_u173))])) dtb_u_u179) in (let dtb_u_u203 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u168) (String.concat "" [dtb_u_u171; "/"; (v_splitPath dtb_u_u173)])) (v_splitText dtb_u_u173)) dtb_u_u179) in (let dtb_u_u205 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u187 + 1))) in dtb_u_u205)))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (let dtb_u_u208 = (Base_dDiagnostic.C_Check_OkC (0)) in (Obj.repr ((fun dtb_u_u209 -> dtb_u_u208))))
  | _ -> failwith "DT: impossible branch"
))
# 47 "Vunac/Driver/Split.vuna"
and v_writeSplitFiles_u_udirect = (fun (nFs : string) (mc0 : string) (mc1 : t_SplitFile Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u173, dtb_u_u174) -> (let dtb_u_u182 = ((((v_writeSplitFiles_u_udirect nFs) mc0) dtb_u_u174) _u_ueffTok) in (match dtb_u_u182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u183) -> (let dtb_u_u185 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u183)) in dtb_u_u185)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u187) -> (let dtb_u_u195 = (((v_ensureSplitDir_u_udirect nFs) (String.concat "" [mc0; "/"; (Base_dLoc.v_parentOfPath (v_splitPath dtb_u_u173))])) _u_ueffTok) in (let dtb_u_u203 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (String.concat "" [mc0; "/"; (v_splitPath dtb_u_u173)])) (v_splitText dtb_u_u173)) _u_ueffTok) in (let dtb_u_u205 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u187 + 1))) in dtb_u_u205)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (let dtb_u_u208 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u208)
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Driver/Split.vuna"
let rec v_writeSplitFilesIfChanged = (fun (dtb_u_u210 : string) (dtb_u_u213 : string) (dtb_u_u214 : t_SplitFile Core.t_List) -> (match dtb_u_u214 with
  | Core.C_List__x58__x58_ (dtb_u_u215, dtb_u_u216) -> (Obj.repr ((fun dtb_u_u221 -> (let dtb_u_u224 = ((((v_writeSplitFilesIfChanged_u_udirect dtb_u_u210) dtb_u_u213) dtb_u_u216) dtb_u_u221) in (match dtb_u_u224 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u225) -> (let dtb_u_u227 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u225)) in dtb_u_u227)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u229) -> (let dtb_u_u230 = (String.concat "" [dtb_u_u213; "/"; (v_splitPath dtb_u_u215)]) in (let dtb_u_u231 = (v_splitText dtb_u_u215) in (let dtb_u_u239 = (((v_ensureSplitDir_u_udirect dtb_u_u210) (String.concat "" [dtb_u_u213; "/"; (Base_dLoc.v_parentOfPath (v_splitPath dtb_u_u215))])) dtb_u_u221) in (let dtb_u_u247 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u210) dtb_u_u230) dtb_u_u221) in (if dtb_u_u247 then (let dtb_u_u255 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u210) dtb_u_u230) dtb_u_u221) in (if (dtb_u_u255 = dtb_u_u231) then (let dtb_u_u257 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u229 + 1))) in dtb_u_u257) else (let dtb_u_u266 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u210) dtb_u_u230) dtb_u_u231) dtb_u_u221) in (let dtb_u_u268 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u229 + 1))) in dtb_u_u268)))) else (let dtb_u_u277 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u210) dtb_u_u230) dtb_u_u231) dtb_u_u221) in (let dtb_u_u279 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u229 + 1))) in dtb_u_u279)))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (let dtb_u_u282 = (Base_dDiagnostic.C_Check_OkC (0)) in (Obj.repr ((fun dtb_u_u283 -> dtb_u_u282))))
  | _ -> failwith "DT: impossible branch"
))
# 61 "Vunac/Driver/Split.vuna"
and v_writeSplitFilesIfChanged_u_udirect = (fun (nFs : string) (mc0 : string) (mc1 : t_SplitFile Core.t_List) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u215, dtb_u_u216) -> (let dtb_u_u224 = ((((v_writeSplitFilesIfChanged_u_udirect nFs) mc0) dtb_u_u216) _u_ueffTok) in (match dtb_u_u224 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u225) -> (let dtb_u_u227 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u225)) in dtb_u_u227)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u229) -> (let dtb_u_u230 = (String.concat "" [mc0; "/"; (v_splitPath dtb_u_u215)]) in (let dtb_u_u231 = (v_splitText dtb_u_u215) in (let dtb_u_u239 = (((v_ensureSplitDir_u_udirect nFs) (String.concat "" [mc0; "/"; (Base_dLoc.v_parentOfPath (v_splitPath dtb_u_u215))])) _u_ueffTok) in (let dtb_u_u247 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u230) _u_ueffTok) in (if dtb_u_u247 then (let dtb_u_u255 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u230) _u_ueffTok) in (if (dtb_u_u255 = dtb_u_u231) then (let dtb_u_u257 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u229 + 1))) in dtb_u_u257) else (let dtb_u_u266 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u230) dtb_u_u231) _u_ueffTok) in (let dtb_u_u268 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u229 + 1))) in dtb_u_u268)))) else (let dtb_u_u277 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u230) dtb_u_u231) _u_ueffTok) in (let dtb_u_u279 = (Base_dDiagnostic.C_Check_OkC ((dtb_u_u229 + 1))) in dtb_u_u279)))))))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (let dtb_u_u282 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u282)
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vunac/Driver/Split.vuna"
let v_splitDeps = (fun (p : t_SplitFile) -> (match p with
  | { f_SplitFile_splitName = dtb__85; f_SplitFile_splitPath = dtb__86; f_SplitFile_splitText = dtb__87; f_SplitFile_splitDeps = dtb__88 } -> dtb__88
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vunac/Driver/Split.vuna"
let rec v_splitGraph = (fun (mc0 : t_SplitFile Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (let name = (v_splitName dtb__89) in (if ((B_dData_dString.v_endsWith ".ml") name) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_stripMl name); B_dData_dTuple.f_Tuple2_t2_u1 = (v_splitDeps dtb__89) }, (v_splitGraph dtb__90))) else (v_splitGraph dtb__90)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vunac/Driver/Split.vuna"
let v_pruneSplitFiles = (fun (roots : string Core.t_List) (files : t_SplitFile Core.t_List) -> (let graph = (v_splitGraph files) in (let edgeCount = (((B_dData_dList.v_foldl (fun (acc : int) (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (((Core.v__x43_ B_dData_dNat.v_Num_u2439e30f660c6628_uCore_x36_46_x36_Nat) acc) (B_dData_dList.v_length (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))))) 0) graph) in (let budget = (bi_natAdd (bi_natAdd 8 (bi_natMul 4 (B_dData_dList.v_length roots))) edgeCount) in (let graphT = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) graph) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let kept = (((((v_pruneNames budget) roots) graphT) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) in ((B_dData_dList.v_filter (fun (f : t_SplitFile) -> ((B_dData_dList.v_memName (v_splitUnitOfFile f)) kept))) files)))))))

# 204 "Vunac/Driver/Split.vuna"
let v_buildScript = (fun (files : t_SplitFile Core.t_List) -> (let graph = (v_splitGraph files) in (let paths = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (f : t_SplitFile) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_stripMl (v_splitName f)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_splitPath f) })) files)) in (String.concat "" ["#!/bin/sh\n# \231\148\177 vuna \231\148\159\230\136\144\239\188\154\229\136\134\231\166\187\231\188\150\232\175\145\230\158\132\229\187\186\232\132\154\230\156\172\239\188\136\231\155\180\230\142\165\228\190\157\232\181\150\232\161\168 + \229\134\133\229\174\185\229\147\136\229\184\140\229\162\158\233\135\143 + \229\136\134\229\177\130\229\185\182\232\161\140\239\188\137\227\128\130\231\148\168\230\179\149: ./build.sh [OUT]\n# \229\141\149\229\133\131\232\161\168\229\156\168\230\156\172\230\150\135\228\187\182\230\156\171\229\176\190\231\154\132 `VUNA_UNIT_TABLE` \233\135\140\239\188\154`@` \229\136\134\233\154\148\229\185\182\232\161\140\229\177\130\239\188\140\229\133\182\228\189\153\230\175\143\232\161\140 `\229\141\149\229\133\131 \230\186\144\232\183\175\229\190\132 \231\155\180\230\142\165\228\190\157\232\181\150...`\n# \239\188\136\230\139\147\230\137\145\229\186\143\239\188\137\227\128\130\230\186\144\230\150\135\228\187\182\230\140\137\230\168\161\229\157\151\232\183\175\229\190\132\229\173\152\230\148\190\239\188\155\232\132\154\230\156\172\230\138\138\229\174\131\228\187\172\230\152\160\229\176\132\229\136\176 `.vuna-build/<\229\141\149\229\133\131>.ml` \229\144\142\231\188\150\232\175\145\227\128\130\n# \229\185\178\229\135\128\230\158\132\229\187\186\228\184\148 JOBS<=1\239\188\154\228\184\128\230\172\161 ocamlopt \231\188\150\232\175\145\229\133\168\233\131\168 .mli/.ml\239\188\155\229\133\182\228\189\153\230\140\137\229\134\133\229\174\185\229\147\136\229\184\140\233\128\144\229\141\149\229\133\131\231\188\150\232\175\145\227\128\130\n# \229\162\158\233\135\143\231\154\132\229\136\164\230\141\174\230\152\175\227\128\140\230\156\172\229\141\149\229\133\131 .ml/.mli + \231\155\180\230\142\165\228\190\157\232\181\150\231\154\132 .cmx\227\128\141\239\188\154\228\190\157\232\181\150\229\174\158\231\142\176\229\143\152\228\186\134\229\176\177\233\135\141\231\188\150\228\184\139\230\184\184\239\188\140\228\190\157\232\181\150\n# \229\143\170\230\152\175\233\135\141\230\150\176\231\148\159\230\136\144\228\186\134\229\144\140\230\160\183\231\154\132 .cmx \229\136\153\232\183\179\232\191\135\227\128\130\231\168\139\229\186\143\232\135\170\229\183\177\231\154\132\229\174\154\228\185\137\228\189\141\231\189\174\232\161\168\229\156\168\231\139\172\231\171\139\229\141\149\229\133\131\239\188\136`Vuna_deflocs`\239\188\137\239\188\140\n# `Vuna_runtime` \228\184\142 base \229\141\149\229\133\131\232\183\168\231\168\139\229\186\143\228\191\157\230\140\129\229\144\140\228\184\128\228\187\189 .cmx\227\128\130\nset -eu\ncd \"$(dirname \"$0\")\"\nORIG=$PWD\nOUT=${1:-program}\ncase \"$OUT\" in\n  /*) ;;\n  *) OUT=\"$ORIG/$OUT\" ;;\nesac\noutdir=\"${OUT%/*}\"\nif [ -n \"$outdir\" ]; then mkdir -p \"$outdir\"; fi\nBUILD=\"$ORIG/.vuna-build\"\nmkdir -p \"$BUILD\"\ncd \"$BUILD\"\nFLAGS=\"-g -w -a+39 -warn-error +39\"\nJOBS=${VUNA_BUILD_JOBS:-}\nif [ -z \"$JOBS\" ]; then\n  JOBS=$(nproc 2>/dev/null || echo 1)\n  case \"${NIX_BUILD_CORES:-}\" in\n    ''|*[!0-9]*) ;;\n    0) ;;\n    *) JOBS=$NIX_BUILD_CORES ;;\n  esac\nfi\nhash_of() {\n  for f in \"$@\"; do\n    if [ -f \"$f\" ]; then cat \"$f\"; else printf '%s' '-'; fi\n  done | sha256sum | awk '{print $1}'\n}\nstamp_want() {\n  base=$1\n  shift\n  deps=\"\"\n  for d in \"$@\"; do deps=\"$deps $d.cmx\"; done\n  hash_of \"$base.ml\" \"$base.mli\" $deps\n}\ncompile_mod() {\n  base=$1\n  shift\n  want=$(stamp_want \"$base\" \"$@\")\n  if [ -f \"$base.cmx\" ] && [ -f \"$base.stamp\" ] && [ \"$(cat \"$base.stamp\")\" = \"$want\" ]; then return 0; fi\n  echo \"compile $base\"\n  if [ -f \"$base.mli\" ]; then ocamlopt $FLAGS -I +unix -c \"$base.mli\"; fi\n  ocamlopt $FLAGS -I +unix -c \"$base.ml\"\n  printf '%s' \"$want\" > \"$base.stamp\"\n}\npids=\"\"\nflush_layer() {\n  for p in $pids; do wait \"$p\" || exit 1; done\n  pids=\"\"\n}\n# \230\140\137\229\141\149\229\133\131\232\161\168\233\169\177\229\138\168\239\188\140\228\186\148\231\167\141\231\148\168\233\128\148\229\133\177\231\148\168\229\144\140\228\184\128\228\187\189\228\190\157\232\181\150\232\161\168\239\188\154\n#   materialize \230\138\138\230\186\144\232\183\175\229\190\132\230\152\160\229\176\132\229\136\176 `.vuna-build/<\229\141\149\229\133\131>.ml`\239\188\136\230\160\185\229\141\149\229\133\131\232\183\179\232\191\135\239\188\137\n#   clean    \230\142\162\230\181\139\230\152\175\229\144\166\229\183\178\230\156\137 .cmx\239\188\136\229\134\179\229\174\154\232\181\176\229\141\149\230\172\161\232\176\131\231\148\168\232\191\152\230\152\175\233\128\144\229\141\149\229\133\131\232\183\175\229\190\132\239\188\137\n#   source   \230\148\182\233\155\134\229\141\149\230\172\161 ocamlopt \231\154\132\229\133\168\233\131\168\232\190\147\229\133\165\239\188\136SOURCES\239\188\137\228\184\142\233\147\190\230\142\165\229\186\143\239\188\136CMXS\239\188\137\n#   parallel \233\128\144\229\177\130\229\185\182\232\161\140\231\188\150\232\175\145\239\188\154\229\177\130\229\134\133 `&`\239\188\140\229\177\130\230\156\171 flush_layer \233\128\144\228\184\170 wait\n#   stamps   \229\185\178\229\135\128\230\158\132\229\187\186\229\144\142\232\161\165\229\134\153\230\175\143\229\141\149\229\133\131 .stamp\239\188\136\229\162\158\233\135\143\230\158\132\229\187\186\231\154\132\232\190\147\229\133\165\239\188\137\neach_unit() {\n  mode=$1\n  while IFS= read -r line; do\n    case \"$line\" in\n      ''|'#'*) continue ;;\n      '@') flush_layer; continue ;;\n    esac\n    set -- $line\n    base=$1\n    src=$2\n    shift 2\n    case \"$mode\" in\n      materialize)\n        ln -sf \"$ORIG/$src\" \"$base.ml\"\n        mli=\"${src%.ml}.mli\"\n        if [ -f \"$ORIG/$mli\" ]; then ln -sf \"$ORIG/$mli\" \"$base.mli\"; fi\n        ;;\n      clean) if [ -f \"$base.cmx\" ]; then clean=0; fi ;;\n      source)\n        CMXS=\"$CMXS $base.cmx\"\n        if [ -f \"$base.mli\" ]; then SOURCES=\"$SOURCES $base.mli\"; fi\n        SOURCES=\"$SOURCES $base.ml\"\n        ;;\n      parallel)\n        CMXS=\"$CMXS $base.cmx\"\n        compile_mod \"$base\" \"$@\" &\n        pids=\"$pids $!\"\n        ;;\n      stamps) printf '%s' \"$(stamp_want \"$base\" \"$@\")\" > \"$base.stamp\" ;;\n    esac\n  done <<'VUNA_UNIT_TABLE'\n"; ((v_unitTableText paths) (v_splitLayers graph)); "VUNA_UNIT_TABLE\n  flush_layer\n}\neach_unit materialize\n# \229\174\191\228\184\187\232\191\144\232\161\140\230\151\182\239\188\136`dtHostRuntime`\239\188\137\230\152\175\229\148\175\228\184\128\229\188\149\231\148\168 `Unix.` \231\154\132\229\157\151\239\188\155\228\184\141\231\148\168\229\174\191\228\184\187\229\142\159\232\175\173\231\154\132\231\168\139\229\186\143\228\184\141\233\147\190\230\142\165\n# `unix.cmxa`\226\128\148\226\128\148\229\174\131\231\154\132\230\168\161\229\157\151\229\136\157\229\167\139\229\140\150\229\156\168\232\191\155\231\168\139\229\144\175\229\138\168\230\151\182\229\128\188\229\135\160\231\153\190\229\190\174\231\167\146\227\128\130\nUNIX=\"\"\nif grep -q 'Unix\\.' Vuna_runtime.ml 2>/dev/null; then UNIX=\"unix.cmxa\"; fi\n# pty \229\136\134\233\133\141 / \231\170\151\229\143\163\229\176\186\229\175\184\233\156\128\232\166\129 ioctl\239\188\140OCaml \231\154\132 Unix \228\184\141\230\143\144\228\190\155\239\188\154\232\191\144\232\161\140\230\151\182\230\150\135\230\156\172\233\135\140\229\135\186\231\142\176 `vuna_pty_*`\n# \230\151\182\233\154\143\230\158\132\229\187\186\231\148\159\230\136\144\228\184\128\228\184\170 C \230\161\169\227\128\130\229\143\170\230\156\137\231\148\168\229\136\176\229\174\191\228\184\187\232\191\144\232\161\140\230\151\182\231\154\132\228\186\167\231\137\169\230\137\141\228\187\152\229\135\186\232\191\153\230\172\161\231\188\150\232\175\145\227\128\130\nSTUB=\"\"\nif grep -q 'vuna_pty_open' Vuna_runtime.ml 2>/dev/null; then\n  cat > vuna_host_stub.c <<'VUNA_HOST_C_STUB'\n#define _GNU_SOURCE\n#include <caml/mlvalues.h>\n#include <caml/alloc.h>\n#include <caml/memory.h>\n#include <fcntl.h>\n#include <unistd.h>\n#include <sys/ioctl.h>\n#include <spawn.h>\n#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n\nextern char **environ;\n\n/* \232\191\148\229\155\158 (master, slave)\239\188\155\229\164\177\232\180\165 -1\227\128\130slave \229\156\168\231\136\182\232\191\155\231\168\139\233\135\140\229\133\179\230\142\137\239\188\140master \230\152\175\228\188\154\232\175\157 fd\227\128\130 */\nCAMLprim value vuna_pty_open(value vcols, value vrows)\n{\n  CAMLparam2(vcols, vrows);\n  CAMLlocal1(pair);\n  int master = open(\"/dev/ptmx\", O_RDWR | O_NOCTTY | O_CLOEXEC);\n  if (master < 0) CAMLreturn(Val_int(-1));\n  int unlock = 0;\n  if (ioctl(master, TIOCSPTLCK, &unlock) < 0) { close(master); CAMLreturn(Val_int(-1)); }\n  int ptn = -1;\n  if (ioctl(master, TIOCGPTN, &ptn) < 0) { close(master); CAMLreturn(Val_int(-1)); }\n  char path[64];\n  snprintf(path, sizeof(path), \"/dev/pts/%d\", ptn);\n  int slave = open(path, O_RDWR);\n  if (slave < 0) { close(master); CAMLreturn(Val_int(-1)); }\n  struct winsize ws;\n  memset(&ws, 0, sizeof(ws));\n  ws.ws_col = Int_val(vcols);\n  ws.ws_row = Int_val(vrows);\n  (void)ioctl(master, TIOCSWINSZ, &ws);\n  pair = caml_alloc_tuple(2);\n  Store_field(pair, 0, Val_int(master));\n  Store_field(pair, 1, Val_int(slave));\n  CAMLreturn(pair);\n}\n\n/* \231\148\168 posix_spawn \232\181\183\229\173\144\232\191\155\231\168\139\239\188\136\228\184\141\229\156\168 fork \228\185\139\229\144\142\232\191\155 OCaml runtime\239\188\137\239\188\154\230\150\176\228\188\154\232\175\157 + slave \230\142\165\229\136\176\n   0/1/2\239\188\140\230\136\144\229\138\159\232\191\148\229\155\158 pid\239\188\140\229\164\177\232\180\165 -1\227\128\130 */\nCAMLprim value vuna_pty_spawn(value vslave, value vargv)\n{\n  CAMLparam2(vslave, vargv);\n  int slave = Int_val(vslave);\n  mlsize_t argc = Wosize_val(vargv);\n  char **argv = malloc((argc + 1) * sizeof(char *));\n  if (argv == NULL) CAMLreturn(Val_int(-1));\n  for (mlsize_t i = 0; i < argc; i++) argv[i] = strdup(String_val(Field(vargv, i)));\n  argv[argc] = NULL;\n  posix_spawn_file_actions_t fa;\n  posix_spawnattr_t attr;\n  posix_spawn_file_actions_init(&fa);\n  posix_spawnattr_init(&attr);\n  posix_spawn_file_actions_adddup2(&fa, slave, 0);\n  posix_spawn_file_actions_adddup2(&fa, slave, 1);\n  posix_spawn_file_actions_adddup2(&fa, slave, 2);\n  posix_spawn_file_actions_addclose(&fa, slave);\n  posix_spawnattr_setflags(&attr, POSIX_SPAWN_SETSID);\n  pid_t pid = -1;\n  int rc = posix_spawnp(&pid, argv[0], &fa, &attr, environ, argv);\n  posix_spawn_file_actions_destroy(&fa);\n  posix_spawnattr_destroy(&attr);\n  for (mlsize_t i = 0; i < argc; i++) free(argv[i]);\n  free(argv);\n  if (rc != 0) CAMLreturn(Val_int(-1));\n  CAMLreturn(Val_int(pid));\n}\n\nCAMLprim value vuna_pty_resize(value vfd, value vcols, value vrows)\n{\n  struct winsize ws;\n  memset(&ws, 0, sizeof(ws));\n  ws.ws_col = Int_val(vcols);\n  ws.ws_row = Int_val(vrows);\n  if (ioctl(Int_val(vfd), TIOCSWINSZ, &ws) < 0) return Val_int(-1);\n  return Val_int(0);\n}\nVUNA_HOST_C_STUB\n  ocamlopt -c vuna_host_stub.c\n  STUB=\"vuna_host_stub.o\"\nfi\nclean=1\neach_unit clean\nif [ \"$clean\" -eq 1 ] && [ \"$JOBS\" -le 1 ]; then\n  SOURCES=\"\"\n  CMXS=\"\"\n  each_unit source\n  ocamlopt $FLAGS -I +unix -o \"$OUT\" $UNIX $STUB $SOURCES\n  each_unit stamps\n  echo \"built $OUT\"\n  exit 0\nfi\nCMXS=\"\"\neach_unit parallel\nocamlopt $FLAGS -I +unix -o \"$OUT\" $UNIX $STUB $CMXS\necho \"built $OUT\"\n"]))))

# 447 "Vunac/Driver/Split.vuna"
let v_splitGraphAcyclic = (fun (files : t_SplitFile Core.t_List) -> (let graph = (v_splitGraph files) in (let baseMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) graph)) in (((v_convergedWithin ((B_dData_dList.v_length graph) + 2)) graph) baseMemo))))

# 567 "Vunac/Driver/Split.vuna"
let v_normalizeFileDeps = (fun (ties : (string, int) B_dContainer_dHashMap.t_HashMap) (f : t_SplitFile) -> { f_SplitFile_splitName = (v_splitName f); f_SplitFile_splitPath = (v_splitPath f); f_SplitFile_splitText = (v_splitText f); f_SplitFile_splitDeps = ((v_sortDepsByTie ties) (v_splitDeps f)) })

# 549 "Vunac/Driver/Split.vuna"
let v_canonicalTopo = (fun (files : t_SplitFile Core.t_List) -> (let graph = (v_splitGraph files) in (let ties = (v_tieTableOf graph) in (let fileTable = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (f : t_SplitFile) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_splitName f); B_dData_dTuple.f_Tuple2_t2_u1 = f })) files)) in (let baseMemo = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) graph)) in (let depths = (((v_fixDepths ((B_dData_dList.v_length graph) + 2)) graph) baseMemo) in (let keyed = ((B_dData_dList.v_map (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_depthOfUnit depths) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_tieOf ties) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) })) graph) in (let ordered = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (v_sortDepthEntries keyed)) in ((B_dData_dList.v_map (v_normalizeFileDeps ties)) ((v_filesOfDepthEntries fileTable) ordered))))))))))

# 39 "Vunac/Driver/Split.vuna"
let v_srDir = (fun (p : t_SplitReuse) -> (match p with
  | { f_SplitReuse_srDir = dtb__91; f_SplitReuse_srKeys = dtb__92 } -> dtb__91
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vunac/Driver/Split.vuna"
let v_srKeys = (fun (p : t_SplitReuse) -> (match p with
  | { f_SplitReuse_srDir = dtb__93; f_SplitReuse_srKeys = dtb__94 } -> dtb__94
  | _ -> failwith "DT: impossible branch"
))
