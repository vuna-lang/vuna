open Vuna_runtime
type t_SourceInfo = { f_SourceInfo_siPath : string; f_SourceInfo_siHash : string; f_SourceInfo_siMtime : int; f_SourceInfo_siSize : int }
and t_ModuleState = { f_ModuleState_msName : string; f_ModuleState_msPackage : string; f_ModuleState_msSource : t_SourceInfo; f_ModuleState_msIfaceHash : string; f_ModuleState_msDepHashes : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_ModuleState_msImports : Frontend_dAst.t_Import Vuna_dCore.t_List; f_ModuleState_msImplicitImports : Frontend_dAst.t_Import Vuna_dCore.t_List; f_ModuleState_msExports : Loader_dModules.t_ExportEntry Vuna_dCore.t_List; f_ModuleState_msFixities : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List; f_ModuleState_msMacros : Frontend_dAst.t_MacroDecl Vuna_dCore.t_List; f_ModuleState_msRecords : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List; f_ModuleState_msPrepared : Frontend_dAst.t_Decl Vuna_dCore.t_List; f_ModuleState_msCached : Driver_dCache.t_CachedProgram; f_ModuleState_msDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List }
and t_OwnerIndex = { f_OwnerIndex_oiDef : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiData : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiCtor : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiKnown : string Vuna_dCore.t_List }
and t_ProgParts = { f_ProgParts_ppSols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppDatas : (string, Elab_dTypes.t_DtData Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppDefs : (string, Elab_dTypes.t_DtDef Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppGlobals : (string, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppInsts : (string, Elab_dTypes.t_DtInst Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppClasses : (string, Elab_dTypes.t_DtClass Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap }

# 95 "Vuna/Compiler/Driver/Iface.vuna"
let v_siPathOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siPath)

# 98 "Vuna/Compiler/Driver/Iface.vuna"
let v_siHashOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siHash)

# 101 "Vuna/Compiler/Driver/Iface.vuna"
let v_siMtimeOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siMtime)

# 104 "Vuna/Compiler/Driver/Iface.vuna"
let v_siSizeOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siSize)

# 107 "Vuna/Compiler/Driver/Iface.vuna"
let v_msNameOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msName)

# 110 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPackageOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msPackage)

# 113 "Vuna/Compiler/Driver/Iface.vuna"
let v_msCachedOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msCached)

# 116 "Vuna/Compiler/Driver/Iface.vuna"
let v_msIfaceHashOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msIfaceHash)

# 119 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDepHashesOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDepHashes)

# 122 "Vuna/Compiler/Driver/Iface.vuna"
let v_msSourceOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msSource)

# 125 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msImports)

# 128 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImplicitImportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msImplicitImports)

# 131 "Vuna/Compiler/Driver/Iface.vuna"
let v_msExportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msExports)

# 134 "Vuna/Compiler/Driver/Iface.vuna"
let v_msFixitiesOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msFixities)

# 138 "Vuna/Compiler/Driver/Iface.vuna"
let v_msMacrosOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msMacros)

# 142 "Vuna/Compiler/Driver/Iface.vuna"
let v_msRecordsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msRecords)

# 145 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPreparedOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msPrepared)

# 150 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDefLocsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDefLocs)

# 202 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_lookupDefLoc = (fun (mc0 : string) (mc1 : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__3; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__4 } -> (if (mc0 = dtb__2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__3; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__4 })) else ((v_lookupDefLoc mc0) dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpansDef = (fun (locs : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> d
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = ((v_lookupDefLoc (Elab_dTypes.v_dtDefName d)) locs) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__7; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__8 } -> (let sp = (B_dData_dMaybe.C_Maybe_Just ({ Base_dLoc.f_Span_spanFile = dtb__7; Base_dLoc.f_Span_spanStartLine = dtb__8; Base_dLoc.f_Span_spanStartCol = 1; Base_dLoc.f_Span_spanEndLine = dtb__8; Base_dLoc.f_Span_spanEndCol = 1; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })) in (match d with
  | Elab_dTypes.C_DtDef_DtDef (dtb__9, dtb__10, dtb__11, dtb__12) -> (Elab_dTypes.C_DtDef_DtDef (dtb__9, dtb__10, dtb__11, sp))
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__13, dtb__14, dtb__15) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__13, dtb__14, sp))
  | Elab_dTypes.C_DtDef_DtExtern (dtb__16, dtb__17, dtb__18, dtb__19) -> (Elab_dTypes.C_DtDef_DtExtern (dtb__16, dtb__17, dtb__18, sp))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpansState = (fun (mi : t_ModuleState) -> (let cp = (mi).f_ModuleState_msCached in (let cp2 = { Driver_dCache.f_CachedProgram_cachedDatas = (Driver_dCache.v_cachedDatas cp); Driver_dCache.f_CachedProgram_cachedDefs = ((B_dData_dList.v_map (v_restoreDefLocsSpansDef (mi).f_ModuleState_msDefLocs)) (Driver_dCache.v_cachedDefs cp)); Driver_dCache.f_CachedProgram_cachedGlobals = (Driver_dCache.v_cachedGlobals cp); Driver_dCache.f_CachedProgram_cachedInsts = (Driver_dCache.v_cachedInsts cp); Driver_dCache.f_CachedProgram_cachedClasses = (Driver_dCache.v_cachedClasses cp); Driver_dCache.f_CachedProgram_cachedOpaque = (Driver_dCache.v_cachedOpaque cp) } in { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = cp2; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs })))

# 156 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpans = (fun (ifaces : t_ModuleState Vuna_dCore.t_List) -> ((B_dData_dList.v_map v_restoreDefLocsSpansState) ifaces))

# 207 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocOf = (fun (norm : (string) -> string) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple3_t3_u1 = (norm (dtb__20).Base_dLoc.f_Span_spanFile); B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__20).Base_dLoc.f_Span_spanStartLine }))
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocLE = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) (mc1 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__21; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__22; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__23 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__24; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__25; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__26 } -> (dtb__21 <= dtb__24)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocsOfDefs = (fun (norm : (string) -> string) (ds : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> ((B_dData_dSort.v_sortBy v_defLocLE) ((B_dData_dList.v_mapMaybe (v_defLocOf norm)) ds)))

# 225 "Vuna/Compiler/Driver/Iface.vuna"
let v_defViewName = (fun mc0 -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__27; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__28; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__29 } -> dtb__27
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Driver/Iface.vuna"
let v_preparedForModule = (fun (m : Loader_dModules.t_Module) -> (Driver_dOwner.v_moduleTerminationContext (Loader_dModules.v_moduleDeclsOf m)))

# 240 "Vuna/Compiler/Driver/Iface.vuna"
let v_setPrepared = (fun (prepared : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = prepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs })

# 259 "Vuna/Compiler/Driver/Iface.vuna"
let v_setDefLocs = (fun (locs : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = locs })

# 277 "Vuna/Compiler/Driver/Iface.vuna"
let v_hasLocName = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__30; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__31; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__32 } -> ((B_dData_dList.v_memName dtb__30) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vuna/Compiler/Driver/Iface.vuna"
let v_mergeDefLocsFrom = (fun (mc0 : t_ModuleState B_dData_dMaybe.t_Maybe) (mc1 : t_ModuleState) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (if ((B_dData_dList.v_length (mc1).f_ModuleState_msDefLocs) > 0) then mc1 else (let names = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs (mc1).f_ModuleState_msCached)) in (let kept = ((B_dData_dList.v_filter (v_hasLocName names)) (dtb__33).f_ModuleState_msDefLocs) in (if ((B_dData_dList.v_length kept) = 0) then mc1 else ((v_setDefLocs kept) mc1)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceHashVersion = "vuna-iface-hash 17 (user macros)"

# 307 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashTextStrong = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 311 "Vuna/Compiler/Driver/Iface.vuna"
let v_shaText = (fun (s : string) -> (Base_dHash.v_digestHex (Base_dHash.v_digestOfString s)))

# 316 "Vuna/Compiler/Driver/Iface.vuna"
let v_payloadDigest = (fun (s : string) -> (Base_dHash.v_contentAddress s))

# 320 "Vuna/Compiler/Driver/Iface.vuna"
let v_partOf = (fun (s : string) -> (Vuna_dCore.C_List__x58__x58_ ((string_of_int (String.length s)), (Vuna_dCore.C_List__x58__x58_ (":", (Vuna_dCore.C_List__x58__x58_ (s, Vuna_dCore.C_List_Nil)))))))

# 327 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_flatParts = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__34, dtb__35) -> ((B_dData_dList.v_append (v_partOf dtb__34)) (v_flatParts dtb__35))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Driver/Iface.vuna"
let v_digestParts = (fun (ps : string Vuna_dCore.t_List) -> (v_shaText (Vuna_dCore.dtp_concatMany (v_flatParts ps))))

# 332 "Vuna/Compiler/Driver/Iface.vuna"
let v_depMissingHash = "missing"

# 339 "Vuna/Compiler/Driver/Iface.vuna"
let v_sortTextPairs = (fun ps -> ((B_dData_dSort.v_sortBy (fun a b -> (((Vuna_dCore.v__x60__x61_ B_dData_dString.v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic a))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic b))))) ps))

# 342 "Vuna/Compiler/Driver/Iface.vuna"
let v_sortByText = (fun key xs -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (v_sortTextPairs ((B_dData_dList.v_map (fun x -> { B_dData_dTuple.f_Tuple2_t2_u0 = (key x); B_dData_dTuple.f_Tuple2_t2_u1 = x })) xs))))

# 354 "Vuna/Compiler/Driver/Iface.vuna"
let v_encDefView = (fun (mc0 : (string, Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__36; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__37; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__38 } -> ((Base_dEncoding.v_encStr dtb__36) ((Core_dCanonical.v_encTerm dtb__37) (((Base_dEncoding.v_encMaybe Core_dCanonical.v_encTerm) dtb__38) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDefView = (fun (names : string Vuna_dCore.t_List) (d : Elab_dTypes.t_DtDef) -> (let name = (Elab_dTypes.v_dtDefName d) in (let body = (if ((B_dData_dList.v_memName name) names) then B_dData_dMaybe.C_Maybe_Nothing else (Elab_dTypes.v_dtDefBody d)) in { B_dData_dTuple.f_Tuple3_t3_u0 = name; B_dData_dTuple.f_Tuple3_t3_u1 = (Elab_dTypes.v_dtDefType d); B_dData_dTuple.f_Tuple3_t3_u2 = body })))

# 364 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDefs = (fun (names : string Vuna_dCore.t_List) (ds : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList v_encDefView)) ((v_sortByText v_defViewName) ((B_dData_dList.v_map (v_hashDefView names)) ds)))))

# 368 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOpaque = (fun (names : string Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Base_dEncoding.v_encStr)) ((v_sortByText (fun (n : string) -> n)) names))))

# 372 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDatas = (fun (ds : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encDtData)) ((v_sortByText (fun (d : Elab_dTypes.t_DtData) -> (Elab_dTypes.v_dtDataName d))) ds))))

# 375 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashInsts = (fun (is : Elab_dTypes.t_DtInst Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encDtInstSem)) ((v_sortByText Elab_dTypes.v_dtInstKey) is))))

# 378 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashClasses = (fun (cs : Elab_dTypes.t_DtClass Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encDtClassSem)) ((v_sortByText (fun (c : Elab_dTypes.t_DtClass) -> (Elab_dTypes.v_dtClassName c))) cs))))

# 383 "Vuna/Compiler/Driver/Iface.vuna"
let v_encGlobal = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> ((Base_dEncoding.v_encStr dtb__39) ((Core_dCanonical.v_encTerm dtb__40) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList v_encGlobal)) ((v_sortByText (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) gs))))

# 390 "Vuna/Compiler/Driver/Iface.vuna"
let v_exportKeyOf = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 393 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashExports = (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encExportEntry)) ((v_sortByText v_exportKeyOf) es))))

# 397 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashFixities = (fun (fs : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encFixity)) fs)))

# 401 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashMacros = (fun (ms : Frontend_dAst.t_MacroDecl Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encMacroDecl)) ((v_sortByText Frontend_dAst.v_macroName) ms))))

# 405 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashRecords = (fun (recs : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encRecordMeta)) recs)))

# 409 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashImports = (fun (is : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encImport)) is)))

# 413 "Vuna/Compiler/Driver/Iface.vuna"
let v_moduleHashes = (fun (name : string) (pkg : string) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (implicitImports : Frontend_dAst.t_Import Vuna_dCore.t_List) (fixities : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) (macros : Frontend_dAst.t_MacroDecl Vuna_dCore.t_List) (records : Elab_dRecords.t_RecordMeta Vuna_dCore.t_List) (exports : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (cp : Driver_dCache.t_CachedProgram) -> (let opaqueNames = ((B_dData_dList.v_map Loader_dLoad.v_opaqueBaseName) (Driver_dCache.v_cachedOpaqueOf cp)) in (let im = (v_hashImports imports) in (let imi = (v_hashImports implicitImports) in (let fx = (v_hashFixities fixities) in (let mc = (v_hashMacros macros) in (let re = (v_hashRecords records) in (let ex = (v_hashExports exports) in (let da = (v_hashDatas (Driver_dCache.v_cachedDatas cp)) in (let gl = (v_hashGlobals (Driver_dCache.v_cachedGlobals cp)) in (let inst = (v_hashInsts (Driver_dCache.v_cachedInsts cp)) in (let cl = (v_hashClasses (Driver_dCache.v_cachedClasses cp)) in (let op = (v_hashOpaque (Driver_dCache.v_cachedOpaqueOf cp)) in (let defsIface = ((v_hashDefs opaqueNames) (Driver_dCache.v_cachedDefs cp)) in (v_digestParts (Vuna_dCore.C_List__x58__x58_ (v_ifaceHashVersion, (Vuna_dCore.C_List__x58__x58_ (name, (Vuna_dCore.C_List__x58__x58_ (pkg, (Vuna_dCore.C_List__x58__x58_ (im, (Vuna_dCore.C_List__x58__x58_ (imi, (Vuna_dCore.C_List__x58__x58_ (fx, (Vuna_dCore.C_List__x58__x58_ (mc, (Vuna_dCore.C_List__x58__x58_ (re, (Vuna_dCore.C_List__x58__x58_ (da, (Vuna_dCore.C_List__x58__x58_ (defsIface, (Vuna_dCore.C_List__x58__x58_ (gl, (Vuna_dCore.C_List__x58__x58_ (inst, (Vuna_dCore.C_List__x58__x58_ (cl, (Vuna_dCore.C_List__x58__x58_ (ex, (Vuna_dCore.C_List__x58__x58_ (op, Vuna_dCore.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))

# 432 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOfIface = (fun (m : t_ModuleState) -> (((((((((v_moduleHashes (v_msNameOf m)) (v_msPackageOf m)) (v_msImportsOf m)) (v_msImplicitImportsOf m)) (v_msFixitiesOf m)) (v_msMacrosOf m)) (v_msRecordsOf m)) (v_msExportsOf m)) (v_msCachedOf m)))

# 456 "Vuna/Compiler/Driver/Iface.vuna"
let v_tblOwner = (fun (t : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) t))

# 459 "Vuna/Compiler/Driver/Iface.vuna"
let v_prefixOwner = (fun (knownModules : string Vuna_dCore.t_List) (name : string) -> (let prefix = (Driver_dOwner.v_modulePrefixOfName name) in (if ((B_dData_dList.v_memName prefix) knownModules) then (B_dData_dMaybe.C_Maybe_Just (prefix)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 465 "Vuna/Compiler/Driver/Iface.vuna"
let v_defOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiDef) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (dtb__41))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 471 "Vuna/Compiler/Driver/Iface.vuna"
let v_dataOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiData) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (B_dData_dMaybe.C_Maybe_Just (dtb__42))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_ctorFamilyPairs = (fun (mc0 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__43, dtb__44) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDataName dtb__43) })) (Elab_dTypes.v_dtDataCtors dtb__43))) (v_ctorFamilyPairs dtb__44))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vuna/Compiler/Driver/Iface.vuna"
let v_ctorOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiCtor) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> ((v_dataOwnerOf oi) dtb__45)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Driver/Iface.vuna"
let v_statePreludeNames = ((B_dData_dList.v_append Elab_dPrelude.v_preludeNames) Base_dIntrinsics.v_internalIntrinsicNames)

# 496 "Vuna/Compiler/Driver/Iface.vuna"
let v_globalOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (if ((B_dData_dList.v_memName name) v_statePreludeNames) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__46) -> (B_dData_dMaybe.C_Maybe_Just (dtb__46))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (B_dData_dMaybe.C_Maybe_Just (dtb__47))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 508 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownerIndexOf = (fun (meta : Driver_dOwner.t_SplitMeta) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> { f_OwnerIndex_oiDef = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (meta).Driver_dOwner.f_SplitMeta_smDefOwners); f_OwnerIndex_oiData = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (meta).Driver_dOwner.f_SplitMeta_smDataOwners); f_OwnerIndex_oiCtor = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (v_ctorFamilyPairs datas)); f_OwnerIndex_oiKnown = (meta).Driver_dOwner.f_SplitMeta_smKnownModules })

# 539 "Vuna/Compiler/Driver/Iface.vuna"
let v_bucketOf = (fun (name : string) tbl -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> dtb__48
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_partitionByOwnerGo = (fun mc0 mc1 mc2 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__49, dtb__50) -> (match (mc0 dtb__49) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_partitionByOwnerGo mc0) dtb__50) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (((v_partitionByOwnerGo mc0) dtb__50) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__51) (Vuna_dCore.C_List__x58__x58_ (dtb__49, ((v_bucketOf dtb__51) mc2)))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Driver/Iface.vuna"
let v_reverseBucket = (fun mc0 -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse dtb__53) }
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Compiler/Driver/Iface.vuna"
let v_reverseBuckets = (fun tbl -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map v_reverseBucket) (B_dContainer_dHashMap.v_toList tbl))))

# 529 "Vuna/Compiler/Driver/Iface.vuna"
let v_partitionByOwner = (fun ownerOf xs -> (v_reverseBuckets (((v_partitionByOwnerGo ownerOf) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil))))

# 551 "Vuna/Compiler/Driver/Iface.vuna"
let v_progPartsOf = (fun (oi : t_OwnerIndex) (prog : Elab_dTypes.t_DtProgram) -> { f_ProgParts_ppSols = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) (Elab_dTypes.v_dtProgSols prog)); f_ProgParts_ppDatas = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtData) -> ((v_dataOwnerOf oi) (Elab_dTypes.v_dtDataName d)))) (Elab_dTypes.v_dtProgDatas prog)); f_ProgParts_ppDefs = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtDef) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtDefName d)))) (Elab_dTypes.v_dtProgDefs prog)); f_ProgParts_ppGlobals = ((v_partitionByOwner (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> ((v_globalOwnerOf oi) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) (Elab_dTypes.v_dtProgGlobals prog)); f_ProgParts_ppInsts = ((v_partitionByOwner (fun (i : Elab_dTypes.t_DtInst) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtInstSym i)))) (Elab_dTypes.v_dtProgInsts prog)); f_ProgParts_ppClasses = ((v_partitionByOwner (fun (c : Elab_dTypes.t_DtClass) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtClassName c)))) (Elab_dTypes.v_dtProgClasses prog)) })

# 565 "Vuna/Compiler/Driver/Iface.vuna"
let v_cpOfModule = (fun (rigs : Core_dTerm.t_ArgRigs) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (mod_ : string) (opaqueNames : string Vuna_dCore.t_List) -> (let datas = ((v_bucketOf mod_) (parts).f_ProgParts_ppDatas) in (let defs = ((v_bucketOf mod_) (parts).f_ProgParts_ppDefs) in (let globals = ((v_bucketOf mod_) (parts).f_ProgParts_ppGlobals) in (let insts = ((v_bucketOf mod_) (parts).f_ProgParts_ppInsts) in (let classes = ((v_bucketOf mod_) (parts).f_ProgParts_ppClasses) in (let slice = { Elab_dTypes.f_DtProgram_dtProgDatas = datas; Elab_dTypes.f_DtProgram_dtProgDefs = defs; Elab_dTypes.f_DtProgram_dtProgGoals = Vuna_dCore.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = globals; Elab_dTypes.f_DtProgram_dtProgInsts = insts; Elab_dTypes.f_DtProgram_dtProgClasses = classes; Elab_dTypes.f_DtProgram_dtProgNext = 0; Elab_dTypes.f_DtProgram_dtProgDepths = Vuna_dCore.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgWarnings = Vuna_dCore.C_List_Nil } in ((Driver_dCache.v_withCachedOpaque opaqueNames) ((Driver_dCache.v_freezeCachedProgram mod_) (((Driver_dCache.v_cachedOfProgramWithRigs rigs) (parts).f_ProgParts_ppSols) slice))))))))))

# 578 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_sourceOf = (fun (mc0 : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if (dtb__56 = mc1) then dtb__57 else ((v_sourceOf dtb__55) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> { f_SourceInfo_siPath = ""; f_SourceInfo_siHash = ""; f_SourceInfo_siMtime = 0; f_SourceInfo_siSize = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Driver/Iface.vuna"
let v_importNameOf = (fun (imp : Frontend_dAst.t_Import) -> (imp).Frontend_dAst.f_Import_importName)

# 585 "Vuna/Compiler/Driver/Iface.vuna"
let v_importNamesOfModule = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_importNameOf) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 590 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_hasMissingDep = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (if (dtb__61 = v_depMissingHash) then true else (v_hasMissingDep dtb__59))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOfImportName = (fun (tbl : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (name : string) -> (match ((B_dData_dList.v_lookupPair name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> dtb__62
  | B_dData_dMaybe.C_Maybe_Nothing -> v_depMissingHash
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Driver/Iface.vuna"
let v_depHashesOf = (fun (tbl : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_hashOfImportName tbl) n) })) (v_importNamesOfModule m)))

# 611 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_cleanStateOf = (fun (mc0 : t_ModuleState Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__63, dtb__64) -> (if ((v_msNameOf dtb__63) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__63)) else ((v_cleanStateOf dtb__64) mc1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 605 "Vuna/Compiler/Driver/Iface.vuna"
let v_unitOwnersOfModuleWith = (fun (ifaces : t_ModuleState Vuna_dCore.t_List) (m : Loader_dModules.t_Module) -> (match ((v_cleanStateOf ifaces) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (v_msCachedOf dtb__65))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Driver/Iface.vuna"
let v_mkStateBase = (fun (rigs : Core_dTerm.t_ArgRigs) (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (clean : t_ModuleState Vuna_dCore.t_List) (norm : (string) -> string) (m : Loader_dModules.t_Module) -> (match ((v_cleanStateOf clean) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> dtb__66
  | B_dData_dMaybe.C_Maybe_Nothing -> (let name = (Loader_dModules.v_moduleNameOf m) in (let cp = (((((v_cpOfModule rigs) parts) prog) name) (Loader_dModules.v_moduleOpaqueOf m)) in (let records = (Elab_dRecords.v_recordsOfDecls (m).Loader_dModules.f_Module_moduleDeclsOf) in (let macros = (m).Loader_dModules.f_Module_moduleMacrosOf in (let h = (((((((((v_moduleHashes name) pkg) (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf) (m).Loader_dModules.f_Module_moduleFixitiesOf) macros) records) (m).Loader_dModules.f_Module_moduleExportsOf) cp) in { f_ModuleState_msName = name; f_ModuleState_msPackage = pkg; f_ModuleState_msSource = ((v_sourceOf sources) name); f_ModuleState_msIfaceHash = h; f_ModuleState_msDepHashes = Vuna_dCore.C_List_Nil; f_ModuleState_msImports = (m).Loader_dModules.f_Module_moduleImportsOf; f_ModuleState_msImplicitImports = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; f_ModuleState_msExports = (m).Loader_dModules.f_Module_moduleExportsOf; f_ModuleState_msFixities = (m).Loader_dModules.f_Module_moduleFixitiesOf; f_ModuleState_msMacros = macros; f_ModuleState_msRecords = records; f_ModuleState_msPrepared = Vuna_dCore.C_List_Nil; f_ModuleState_msCached = cp; f_ModuleState_msDefLocs = ((v_defLocsOfDefs norm) (Driver_dCache.v_cachedDefs cp)) })))))
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vuna/Compiler/Driver/Iface.vuna"
let v_finishState = (fun (tbl : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (clean : t_ModuleState Vuna_dCore.t_List) (m : Loader_dModules.t_Module) (mi : t_ModuleState) -> (match ((v_cleanStateOf clean) (v_msNameOf mi)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> dtb__67
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_ModuleState_msName = (v_msNameOf mi); f_ModuleState_msPackage = (v_msPackageOf mi); f_ModuleState_msSource = (v_msSourceOf mi); f_ModuleState_msIfaceHash = (v_msIfaceHashOf mi); f_ModuleState_msDepHashes = ((v_depHashesOf tbl) m); f_ModuleState_msImports = (v_msImportsOf mi); f_ModuleState_msImplicitImports = (v_msImplicitImportsOf mi); f_ModuleState_msExports = (v_msExportsOf mi); f_ModuleState_msFixities = (v_msFixitiesOf mi); f_ModuleState_msMacros = (v_msMacrosOf mi); f_ModuleState_msRecords = (v_msRecordsOf mi); f_ModuleState_msPrepared = (v_msPreparedOf mi); f_ModuleState_msCached = (v_msCachedOf mi); f_ModuleState_msDefLocs = (v_msDefLocsOf mi) }
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_preparedStates = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : t_ModuleState Vuna_dCore.t_List) (mc2 : (Loader_dModules.t_Module, t_ModuleState) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__68, dtb__69) -> (match dtb__68 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 } -> ((Base_dCheck.v_bind (v_preparedForModule dtb__70)) (fun (prep : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((v_preparedStates mc0) mc1) dtb__69)) (fun (tail : t_ModuleState Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (((v_setPrepared prep) ((((v_finishState mc0) mc1) dtb__70) dtb__71)), tail))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 678 "Vuna/Compiler/Driver/Iface.vuna"
let v_statesGo = (fun (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (knownDeps : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (clean : t_ModuleState Vuna_dCore.t_List) (norm : (string) -> string) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let rigs = (Driver_dCache.v_argRigsOfProgram prog) in (let built = ((B_dData_dList.v_map (fun (m : Loader_dModules.t_Module) -> { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((((v_mkStateBase rigs) pkg) parts) prog) sources) clean) norm) m) })) modules) in (let hashes = ((B_dData_dList.v_map (fun (p : (Loader_dModules.t_Module, t_ModuleState) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_msNameOf (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (v_msIfaceHashOf (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) built) in (let fullTbl = ((B_dData_dList.v_append knownDeps) hashes) in ((Base_dCheck.v_bind (((v_preparedStates fullTbl) clean) built)) (fun (ifaces : t_ModuleState Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ifaces; B_dData_dTuple.f_Tuple2_t2_u1 = fullTbl })))))))))

# 694 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownerOfAny = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (B_dData_dMaybe.C_Maybe_Just (dtb__72))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (B_dData_dMaybe.C_Maybe_Just (dtb__73))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 703 "Vuna/Compiler/Driver/Iface.vuna"
let v_coverageIssueOf = (fun (oi : t_OwnerIndex) (ourNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (inherited : (string, bool) B_dContainer_dHashMap.t_HashMap) (merged : (string, bool) B_dContainer_dHashMap.t_HashMap) (prelude : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) prelude) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) inherited) then "" else (match ((v_ownerOfAny oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (if (if (dtb__74 = Driver_dOwner.v_entryOwner) then (Vuna_dCore.v_not ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Driver_dOwner.v_entryOwner) ourNames)) else false) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__74) ourNames) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) merged) then "" else (String.concat "" ["missing-from-iface "; name; " -> "; dtb__74])) else ""))
  | B_dData_dMaybe.C_Maybe_Nothing -> ("unowned " ^ name)
  | _ -> failwith "DT: impossible branch"
))))

# 716 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_coverageIssueGo = (fun (mc0 : t_OwnerIndex) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : string Vuna_dCore.t_List) -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__75, dtb__76) -> (let issue = ((((((v_coverageIssueOf mc0) mc1) mc2) mc3) mc4) dtb__75) in (if (issue = "") then ((((((v_coverageIssueGo mc0) mc1) mc2) mc3) mc4) dtb__76) else issue))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vuna/Compiler/Driver/Iface.vuna"
let v_isSealName = (fun (n : string) -> ((B_dData_dString.v_startsWith "vuna_seal_") n))

# 726 "Vuna/Compiler/Driver/Iface.vuna"
let v_artifactNamesOf = (fun (prog : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_filter (fun (n : string) -> (Vuna_dCore.v_not (v_isSealName n)))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Elab_dTypes.v_dtProgDatas prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Elab_dTypes.v_dtProgDefs prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Elab_dTypes.v_dtProgClasses prog))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Elab_dTypes.v_dtProgGlobals prog))))))))

# 733 "Vuna/Compiler/Driver/Iface.vuna"
let v_dataNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp)))

# 736 "Vuna/Compiler/Driver/Iface.vuna"
let v_ctorNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp)))

# 739 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateNamesOf = (fun (m : t_ModuleState) -> (let cp = (v_msCachedOf m) in ((B_dData_dList.v_append (v_dataNamesOf cp)) ((B_dData_dList.v_append (v_ctorNamesOf cp)) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp)))))))))

# 747 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateArtifactNames = (fun (ifaces : t_ModuleState Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap v_stateNamesOf) ifaces))

# 750 "Vuna/Compiler/Driver/Iface.vuna"
let v_firstCoverageIssue = (fun (oi : t_OwnerIndex) (ourNames : string Vuna_dCore.t_List) (inherited : string Vuna_dCore.t_List) (ifaces : t_ModuleState Vuna_dCore.t_List) (prog : Elab_dTypes.t_DtProgram) -> (let merged = (v_stateArtifactNames ifaces) in (let mergedTbl = (B_dContainer_dHashMap.v_ofNames merged) in (let ourTbl = (B_dContainer_dHashMap.v_ofNames ourNames) in (let inhTbl = (B_dContainer_dHashMap.v_ofNames inherited) in (let preludeTbl = (B_dContainer_dHashMap.v_ofNames v_statePreludeNames) in (let issue = ((((((v_coverageIssueGo oi) ourTbl) inhTbl) mergedTbl) preludeTbl) (v_artifactNamesOf prog)) in (if (issue = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (issue))))))))))

# 767 "Vuna/Compiler/Driver/Iface.vuna"
let v_coverageResult = (fun (oi : t_OwnerIndex) (ourNames : string Vuna_dCore.t_List) (inherited : string Vuna_dCore.t_List) (ifaces : t_ModuleState Vuna_dCore.t_List) (prog : Elab_dTypes.t_DtProgram) -> (match (((((v_firstCoverageIssue oi) ourNames) inherited) ifaces) prog) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (Base_dDiagnostic.v_icInternal ("iface: " ^ dtb__77))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ifaces))
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateOfPackage = (fun (pkg : string) (sources : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (knownDeps : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (inherited : string Vuna_dCore.t_List) (clean : t_ModuleState Vuna_dCore.t_List) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map (v_unitOwnersOfModuleWith clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) entryDecls) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in ((Base_dCheck.v_bind ((((((((v_statesGo pkg) parts) prog) sources) knownDeps) clean) norm) ourModules)) (fun (res : (t_ModuleState Vuna_dCore.t_List, (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (((((v_coverageResult oi) ourNames) inherited) (B_dData_dTuple_dOps.v_firstOf res)) prog))))))))))

# 795 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_findNamedModule = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((Loader_dModules.v_moduleNameOf dtb__78) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__78)) else ((v_findNamedModule dtb__79) mc1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 802 "Vuna/Compiler/Driver/Iface.vuna"
let v_sameOwner = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (dtb__80 = mc0)
  | _ -> failwith "DT: impossible branch"
))

# 806 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownedByModule = (fun (oi : t_OwnerIndex) (name : string) (artifact : string) -> ((v_sameOwner name) ((v_globalOwnerOf oi) artifact)))

# 815 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_allOwnedPresent = (fun (mc0 : t_OwnerIndex) (mc1 : string Vuna_dCore.t_List) (mc2 : string) (mc3 : string Vuna_dCore.t_List) (mc4 : string Vuna_dCore.t_List) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__81, dtb__82) -> (let skip = (if ((B_dData_dList.v_memName dtb__81) mc1) then true else (Vuna_dCore.v_not (((v_ownedByModule mc0) mc2) dtb__81))) in (if skip then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__82) mc4) else (if ((B_dData_dList.v_memName dtb__81) mc4) then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__82) mc4) else false)))
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 809 "Vuna/Compiler/Driver/Iface.vuna"
let v_moduleCoverageOk = (fun (oi : t_OwnerIndex) (inherited : string Vuna_dCore.t_List) (name : string) (prog : Elab_dTypes.t_DtProgram) (mi : t_ModuleState) -> (let present = (v_stateNamesOf mi) in (((((v_allOwnedPresent oi) inherited) name) (v_artifactNamesOf prog)) present)))

# 825 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateOfModule = (fun (pkg : string) (si : t_SourceInfo) (knownDeps : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (inherited : string Vuna_dCore.t_List) (clean : t_ModuleState Vuna_dCore.t_List) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) (name : string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map (v_unitOwnersOfModuleWith clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) Vuna_dCore.C_List_Nil) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let _uourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in (match ((v_findNamedModule ourModules) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["iface: module "; name; " is not part of the checked package"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (let mi0 = ((((((((v_mkStateBase (Driver_dCache.v_argRigsOfProgram prog)) pkg) parts) prog) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = si }, Vuna_dCore.C_List_Nil))) Vuna_dCore.C_List_Nil) norm) dtb__83) in (let tbl = ((B_dData_dList.v_append knownDeps) ((B_dData_dList.v_map (fun (x : t_ModuleState) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_msNameOf x); B_dData_dTuple.f_Tuple2_t2_u1 = (v_msIfaceHashOf x) })) ((B_dData_dList.v_append clean) (Vuna_dCore.C_List__x58__x58_ (mi0, Vuna_dCore.C_List_Nil))))) in (let mi = ((((v_finishState tbl) Vuna_dCore.C_List_Nil) dtb__83) mi0) in ((Base_dCheck.v_bind (v_preparedForModule dtb__83)) (fun (prep : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let miP = ((v_setPrepared prep) mi) in (if (((((v_moduleCoverageOk oi) inherited) name) prog) miP) then (Base_dDiagnostic.C_Check_OkC (miP)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["iface: module "; name; " has uncovered artifacts"])))))))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 849 "Vuna/Compiler/Driver/Iface.vuna"
let[@tail_mod_cons] rec v_moduleNamesOf = (fun (mc0 : t_ModuleState Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__84, dtb__85) -> (Vuna_dCore.C_List__x58__x58_ ((v_msNameOf dtb__84), (v_moduleNamesOf dtb__85)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 854 "Vuna/Compiler/Driver/Iface.vuna"
let v_encSourceInfo = (fun (s : t_SourceInfo) (acc : string Vuna_dCore.t_List) -> ((Base_dEncoding.v_encStr (s).f_SourceInfo_siPath) ((Base_dEncoding.v_encStr (s).f_SourceInfo_siHash) ((Base_dEncoding.v_encInt (s).f_SourceInfo_siMtime) ((Base_dEncoding.v_encInt (s).f_SourceInfo_siSize) acc)))))

# 857 "Vuna/Compiler/Driver/Iface.vuna"
let v_decSourceInfo = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (path : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (hash : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (mtime : int) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b3)) (fun (size : int) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_SourceInfo_siPath = path; f_SourceInfo_siHash = hash; f_SourceInfo_siMtime = mtime; f_SourceInfo_siSize = size }; B_dData_dTuple.f_Tuple2_t2_u1 = b4 })))))))))))

# 863 "Vuna/Compiler/Driver/Iface.vuna"
let v_encDepPair = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__86; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__87 } -> ((Base_dEncoding.v_encStr dtb__86) ((Base_dEncoding.v_encStr dtb__87) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 866 "Vuna/Compiler/Driver/Iface.vuna"
let v_decDepPair = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (n : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (h : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = h }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 873 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleStatePayload = (fun (m : t_ModuleState) (acc : string Vuna_dCore.t_List) -> ((Base_dEncoding.v_encStr (m).f_ModuleState_msName) ((Base_dEncoding.v_encStr (m).f_ModuleState_msPackage) ((v_encSourceInfo (m).f_ModuleState_msSource) ((Base_dEncoding.v_encStr (m).f_ModuleState_msIfaceHash) (((Base_dEncoding.v_encList v_encDepPair) (m).f_ModuleState_msDepHashes) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleState_msImports) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleState_msImplicitImports) (((Base_dEncoding.v_encList Elab_dCanonical.v_encExportEntry) (m).f_ModuleState_msExports) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encFixity) (m).f_ModuleState_msFixities) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encMacroDecl) (m).f_ModuleState_msMacros) (((Base_dEncoding.v_encList Elab_dCanonical.v_encRecordMeta) (m).f_ModuleState_msRecords) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encDecl) (m).f_ModuleState_msPrepared) ((Driver_dCache.v_encCachedProgram (m).f_ModuleState_msCached) (((Base_dEncoding.v_encList Driver_dCache.v_encDefLoc) (m).f_ModuleState_msDefLocs) acc)))))))))))))))

# 880 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleStateAt = v_encModuleStatePayload

# 883 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleState = (fun (m : t_ModuleState) -> ((Base_dEncoding.v_encTop v_encModuleStatePayload) m))

# 889 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleStatePayload = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun p1 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dEncoding.v_decStr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p1))) (fun p2 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((v_decSourceInfo (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p2))) (fun p3 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dEncoding.v_decStr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p3))) (fun p4 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList v_decDepPair) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p4))) (fun p5 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p5))) (fun p6 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p6))) (fun p7 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Elab_dCanonical.v_decExportEntry) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p7))) (fun p8 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decFixity) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p8))) (fun p9 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decMacroDecl) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p9))) (fun p9b -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Elab_dCanonical.v_decRecordMeta) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p9b))) (fun p10 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decDecl) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p10))) (fun p11 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Driver_dCache.v_decCachedProgram (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p11))) (fun p12 -> (((Vuna_dCore.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u18bce8eb51c93fdf_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Driver_dCache.v_decDefLoc) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p12))) (fun p13 -> ((Vuna_dCore.v_pure B_dData_dMaybe.v_Applicative_u2b2b444bd70c3f37_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) { B_dData_dTuple.f_Tuple2_t2_u0 = { f_ModuleState_msName = (B_dData_dTuple_dOps.v_firstOf p1); f_ModuleState_msPackage = (B_dData_dTuple_dOps.v_firstOf p2); f_ModuleState_msSource = (B_dData_dTuple_dOps.v_firstOf p3); f_ModuleState_msIfaceHash = (B_dData_dTuple_dOps.v_firstOf p4); f_ModuleState_msDepHashes = (B_dData_dTuple_dOps.v_firstOf p5); f_ModuleState_msImports = (B_dData_dTuple_dOps.v_firstOf p6); f_ModuleState_msImplicitImports = (B_dData_dTuple_dOps.v_firstOf p7); f_ModuleState_msExports = (B_dData_dTuple_dOps.v_firstOf p8); f_ModuleState_msFixities = (B_dData_dTuple_dOps.v_firstOf p9); f_ModuleState_msMacros = (B_dData_dTuple_dOps.v_firstOf p9b); f_ModuleState_msRecords = (B_dData_dTuple_dOps.v_firstOf p10); f_ModuleState_msPrepared = (B_dData_dTuple_dOps.v_firstOf p11); f_ModuleState_msCached = (B_dData_dTuple_dOps.v_firstOf p12); f_ModuleState_msDefLocs = (B_dData_dTuple_dOps.v_firstOf p13) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p13) }))))))))))))))))))))))))))))))

# 886 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleStateAt = v_decModuleStatePayload

# 909 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleStateComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decModuleStatePayload (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (match dtb__88 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (if (Base_dEncoding.v_curAtEnd dtb__90) then (B_dData_dMaybe.C_Maybe_Just (dtb__89)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 58 "Vuna/Compiler/Driver/Iface.vuna"
let v_siPath = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__91; f_SourceInfo_siHash = dtb__92; f_SourceInfo_siMtime = dtb__93; f_SourceInfo_siSize = dtb__94 } -> dtb__91
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Driver/Iface.vuna"
let v_siHash = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__95; f_SourceInfo_siHash = dtb__96; f_SourceInfo_siMtime = dtb__97; f_SourceInfo_siSize = dtb__98 } -> dtb__96
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Driver/Iface.vuna"
let v_siMtime = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__99; f_SourceInfo_siHash = dtb__100; f_SourceInfo_siMtime = dtb__101; f_SourceInfo_siSize = dtb__102 } -> dtb__101
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Driver/Iface.vuna"
let v_siSize = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__103; f_SourceInfo_siHash = dtb__104; f_SourceInfo_siMtime = dtb__105; f_SourceInfo_siSize = dtb__106 } -> dtb__106
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Iface.vuna"
let v_msName = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__107; f_ModuleState_msPackage = dtb__108; f_ModuleState_msSource = dtb__109; f_ModuleState_msIfaceHash = dtb__110; f_ModuleState_msDepHashes = dtb__111; f_ModuleState_msImports = dtb__112; f_ModuleState_msImplicitImports = dtb__113; f_ModuleState_msExports = dtb__114; f_ModuleState_msFixities = dtb__115; f_ModuleState_msMacros = dtb__116; f_ModuleState_msRecords = dtb__117; f_ModuleState_msPrepared = dtb__118; f_ModuleState_msCached = dtb__119; f_ModuleState_msDefLocs = dtb__120 } -> dtb__107
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPackage = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__121; f_ModuleState_msPackage = dtb__122; f_ModuleState_msSource = dtb__123; f_ModuleState_msIfaceHash = dtb__124; f_ModuleState_msDepHashes = dtb__125; f_ModuleState_msImports = dtb__126; f_ModuleState_msImplicitImports = dtb__127; f_ModuleState_msExports = dtb__128; f_ModuleState_msFixities = dtb__129; f_ModuleState_msMacros = dtb__130; f_ModuleState_msRecords = dtb__131; f_ModuleState_msPrepared = dtb__132; f_ModuleState_msCached = dtb__133; f_ModuleState_msDefLocs = dtb__134 } -> dtb__122
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Driver/Iface.vuna"
let v_msSource = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__135; f_ModuleState_msPackage = dtb__136; f_ModuleState_msSource = dtb__137; f_ModuleState_msIfaceHash = dtb__138; f_ModuleState_msDepHashes = dtb__139; f_ModuleState_msImports = dtb__140; f_ModuleState_msImplicitImports = dtb__141; f_ModuleState_msExports = dtb__142; f_ModuleState_msFixities = dtb__143; f_ModuleState_msMacros = dtb__144; f_ModuleState_msRecords = dtb__145; f_ModuleState_msPrepared = dtb__146; f_ModuleState_msCached = dtb__147; f_ModuleState_msDefLocs = dtb__148 } -> dtb__137
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Driver/Iface.vuna"
let v_msIfaceHash = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__149; f_ModuleState_msPackage = dtb__150; f_ModuleState_msSource = dtb__151; f_ModuleState_msIfaceHash = dtb__152; f_ModuleState_msDepHashes = dtb__153; f_ModuleState_msImports = dtb__154; f_ModuleState_msImplicitImports = dtb__155; f_ModuleState_msExports = dtb__156; f_ModuleState_msFixities = dtb__157; f_ModuleState_msMacros = dtb__158; f_ModuleState_msRecords = dtb__159; f_ModuleState_msPrepared = dtb__160; f_ModuleState_msCached = dtb__161; f_ModuleState_msDefLocs = dtb__162 } -> dtb__152
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDepHashes = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__163; f_ModuleState_msPackage = dtb__164; f_ModuleState_msSource = dtb__165; f_ModuleState_msIfaceHash = dtb__166; f_ModuleState_msDepHashes = dtb__167; f_ModuleState_msImports = dtb__168; f_ModuleState_msImplicitImports = dtb__169; f_ModuleState_msExports = dtb__170; f_ModuleState_msFixities = dtb__171; f_ModuleState_msMacros = dtb__172; f_ModuleState_msRecords = dtb__173; f_ModuleState_msPrepared = dtb__174; f_ModuleState_msCached = dtb__175; f_ModuleState_msDefLocs = dtb__176 } -> dtb__167
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__177; f_ModuleState_msPackage = dtb__178; f_ModuleState_msSource = dtb__179; f_ModuleState_msIfaceHash = dtb__180; f_ModuleState_msDepHashes = dtb__181; f_ModuleState_msImports = dtb__182; f_ModuleState_msImplicitImports = dtb__183; f_ModuleState_msExports = dtb__184; f_ModuleState_msFixities = dtb__185; f_ModuleState_msMacros = dtb__186; f_ModuleState_msRecords = dtb__187; f_ModuleState_msPrepared = dtb__188; f_ModuleState_msCached = dtb__189; f_ModuleState_msDefLocs = dtb__190 } -> dtb__182
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImplicitImports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__191; f_ModuleState_msPackage = dtb__192; f_ModuleState_msSource = dtb__193; f_ModuleState_msIfaceHash = dtb__194; f_ModuleState_msDepHashes = dtb__195; f_ModuleState_msImports = dtb__196; f_ModuleState_msImplicitImports = dtb__197; f_ModuleState_msExports = dtb__198; f_ModuleState_msFixities = dtb__199; f_ModuleState_msMacros = dtb__200; f_ModuleState_msRecords = dtb__201; f_ModuleState_msPrepared = dtb__202; f_ModuleState_msCached = dtb__203; f_ModuleState_msDefLocs = dtb__204 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Iface.vuna"
let v_msExports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__205; f_ModuleState_msPackage = dtb__206; f_ModuleState_msSource = dtb__207; f_ModuleState_msIfaceHash = dtb__208; f_ModuleState_msDepHashes = dtb__209; f_ModuleState_msImports = dtb__210; f_ModuleState_msImplicitImports = dtb__211; f_ModuleState_msExports = dtb__212; f_ModuleState_msFixities = dtb__213; f_ModuleState_msMacros = dtb__214; f_ModuleState_msRecords = dtb__215; f_ModuleState_msPrepared = dtb__216; f_ModuleState_msCached = dtb__217; f_ModuleState_msDefLocs = dtb__218 } -> dtb__212
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/Iface.vuna"
let v_msFixities = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__219; f_ModuleState_msPackage = dtb__220; f_ModuleState_msSource = dtb__221; f_ModuleState_msIfaceHash = dtb__222; f_ModuleState_msDepHashes = dtb__223; f_ModuleState_msImports = dtb__224; f_ModuleState_msImplicitImports = dtb__225; f_ModuleState_msExports = dtb__226; f_ModuleState_msFixities = dtb__227; f_ModuleState_msMacros = dtb__228; f_ModuleState_msRecords = dtb__229; f_ModuleState_msPrepared = dtb__230; f_ModuleState_msCached = dtb__231; f_ModuleState_msDefLocs = dtb__232 } -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Iface.vuna"
let v_msMacros = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__233; f_ModuleState_msPackage = dtb__234; f_ModuleState_msSource = dtb__235; f_ModuleState_msIfaceHash = dtb__236; f_ModuleState_msDepHashes = dtb__237; f_ModuleState_msImports = dtb__238; f_ModuleState_msImplicitImports = dtb__239; f_ModuleState_msExports = dtb__240; f_ModuleState_msFixities = dtb__241; f_ModuleState_msMacros = dtb__242; f_ModuleState_msRecords = dtb__243; f_ModuleState_msPrepared = dtb__244; f_ModuleState_msCached = dtb__245; f_ModuleState_msDefLocs = dtb__246 } -> dtb__242
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Iface.vuna"
let v_msRecords = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__247; f_ModuleState_msPackage = dtb__248; f_ModuleState_msSource = dtb__249; f_ModuleState_msIfaceHash = dtb__250; f_ModuleState_msDepHashes = dtb__251; f_ModuleState_msImports = dtb__252; f_ModuleState_msImplicitImports = dtb__253; f_ModuleState_msExports = dtb__254; f_ModuleState_msFixities = dtb__255; f_ModuleState_msMacros = dtb__256; f_ModuleState_msRecords = dtb__257; f_ModuleState_msPrepared = dtb__258; f_ModuleState_msCached = dtb__259; f_ModuleState_msDefLocs = dtb__260 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPrepared = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__261; f_ModuleState_msPackage = dtb__262; f_ModuleState_msSource = dtb__263; f_ModuleState_msIfaceHash = dtb__264; f_ModuleState_msDepHashes = dtb__265; f_ModuleState_msImports = dtb__266; f_ModuleState_msImplicitImports = dtb__267; f_ModuleState_msExports = dtb__268; f_ModuleState_msFixities = dtb__269; f_ModuleState_msMacros = dtb__270; f_ModuleState_msRecords = dtb__271; f_ModuleState_msPrepared = dtb__272; f_ModuleState_msCached = dtb__273; f_ModuleState_msDefLocs = dtb__274 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/Iface.vuna"
let v_msCached = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__275; f_ModuleState_msPackage = dtb__276; f_ModuleState_msSource = dtb__277; f_ModuleState_msIfaceHash = dtb__278; f_ModuleState_msDepHashes = dtb__279; f_ModuleState_msImports = dtb__280; f_ModuleState_msImplicitImports = dtb__281; f_ModuleState_msExports = dtb__282; f_ModuleState_msFixities = dtb__283; f_ModuleState_msMacros = dtb__284; f_ModuleState_msRecords = dtb__285; f_ModuleState_msPrepared = dtb__286; f_ModuleState_msCached = dtb__287; f_ModuleState_msDefLocs = dtb__288 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDefLocs = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__289; f_ModuleState_msPackage = dtb__290; f_ModuleState_msSource = dtb__291; f_ModuleState_msIfaceHash = dtb__292; f_ModuleState_msDepHashes = dtb__293; f_ModuleState_msImports = dtb__294; f_ModuleState_msImplicitImports = dtb__295; f_ModuleState_msExports = dtb__296; f_ModuleState_msFixities = dtb__297; f_ModuleState_msMacros = dtb__298; f_ModuleState_msRecords = dtb__299; f_ModuleState_msPrepared = dtb__300; f_ModuleState_msCached = dtb__301; f_ModuleState_msDefLocs = dtb__302 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiDef = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__303; f_OwnerIndex_oiData = dtb__304; f_OwnerIndex_oiCtor = dtb__305; f_OwnerIndex_oiKnown = dtb__306 } -> dtb__303
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiData = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__307; f_OwnerIndex_oiData = dtb__308; f_OwnerIndex_oiCtor = dtb__309; f_OwnerIndex_oiKnown = dtb__310 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiCtor = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__311; f_OwnerIndex_oiData = dtb__312; f_OwnerIndex_oiCtor = dtb__313; f_OwnerIndex_oiKnown = dtb__314 } -> dtb__313
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiKnown = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__315; f_OwnerIndex_oiData = dtb__316; f_OwnerIndex_oiCtor = dtb__317; f_OwnerIndex_oiKnown = dtb__318 } -> dtb__318
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppSols = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__319; f_ProgParts_ppDatas = dtb__320; f_ProgParts_ppDefs = dtb__321; f_ProgParts_ppGlobals = dtb__322; f_ProgParts_ppInsts = dtb__323; f_ProgParts_ppClasses = dtb__324 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))

# 522 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppDatas = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__325; f_ProgParts_ppDatas = dtb__326; f_ProgParts_ppDefs = dtb__327; f_ProgParts_ppGlobals = dtb__328; f_ProgParts_ppInsts = dtb__329; f_ProgParts_ppClasses = dtb__330 } -> dtb__326
  | _ -> failwith "DT: impossible branch"
))

# 523 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppDefs = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__331; f_ProgParts_ppDatas = dtb__332; f_ProgParts_ppDefs = dtb__333; f_ProgParts_ppGlobals = dtb__334; f_ProgParts_ppInsts = dtb__335; f_ProgParts_ppClasses = dtb__336 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 524 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppGlobals = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__337; f_ProgParts_ppDatas = dtb__338; f_ProgParts_ppDefs = dtb__339; f_ProgParts_ppGlobals = dtb__340; f_ProgParts_ppInsts = dtb__341; f_ProgParts_ppClasses = dtb__342 } -> dtb__340
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppInsts = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__343; f_ProgParts_ppDatas = dtb__344; f_ProgParts_ppDefs = dtb__345; f_ProgParts_ppGlobals = dtb__346; f_ProgParts_ppInsts = dtb__347; f_ProgParts_ppClasses = dtb__348 } -> dtb__347
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppClasses = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__349; f_ProgParts_ppDatas = dtb__350; f_ProgParts_ppDefs = dtb__351; f_ProgParts_ppGlobals = dtb__352; f_ProgParts_ppInsts = dtb__353; f_ProgParts_ppClasses = dtb__354 } -> dtb__354
  | _ -> failwith "DT: impossible branch"
))
