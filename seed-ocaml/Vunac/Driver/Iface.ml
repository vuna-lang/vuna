open Vuna_runtime
type t_SourceInfo = { f_SourceInfo_siPath : string; f_SourceInfo_siHash : string; f_SourceInfo_siMtime : int; f_SourceInfo_siSize : int }
and t_ModuleState = { f_ModuleState_msName : string; f_ModuleState_msPackage : string; f_ModuleState_msSource : t_SourceInfo; f_ModuleState_msIfaceHash : string; f_ModuleState_msDepHashes : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_ModuleState_msImports : Frontend_dAst.t_Import Core.t_List; f_ModuleState_msImplicitImports : Frontend_dAst.t_Import Core.t_List; f_ModuleState_msExports : Loader_dModules.t_ExportEntry Core.t_List; f_ModuleState_msFixities : Frontend_dAst.t_FixityDecl Core.t_List; f_ModuleState_msMacros : Frontend_dAst.t_MacroDecl Core.t_List; f_ModuleState_msRecords : Elab_dRecords.t_RecordMeta Core.t_List; f_ModuleState_msPrepared : Frontend_dAst.t_Decl Core.t_List; f_ModuleState_msCached : Driver_dCache.t_CachedProgram; f_ModuleState_msDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List; f_ModuleState_msDocs : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_OwnerIndex = { f_OwnerIndex_oiDef : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiData : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiCtor : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiKnown : string Core.t_List }
and t_ProgParts = { f_ProgParts_ppSols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppDatas : (string, Elab_dTypes.t_DtData Core.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppDefs : (string, Elab_dTypes.t_DtDef Core.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppGlobals : (string, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppInsts : (string, Elab_dTypes.t_DtInst Core.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppClasses : (string, Elab_dTypes.t_DtClass Core.t_List) B_dContainer_dHashMap.t_HashMap }

# 100 "Vunac/Driver/Iface.vuna"
let v_siPathOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siPath)

# 103 "Vunac/Driver/Iface.vuna"
let v_siHashOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siHash)

# 106 "Vunac/Driver/Iface.vuna"
let v_siMtimeOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siMtime)

# 109 "Vunac/Driver/Iface.vuna"
let v_siSizeOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siSize)

# 112 "Vunac/Driver/Iface.vuna"
let v_msNameOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msName)

# 115 "Vunac/Driver/Iface.vuna"
let v_msPackageOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msPackage)

# 118 "Vunac/Driver/Iface.vuna"
let v_msCachedOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msCached)

# 121 "Vunac/Driver/Iface.vuna"
let v_msIfaceHashOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msIfaceHash)

# 124 "Vunac/Driver/Iface.vuna"
let v_msDepHashesOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDepHashes)

# 127 "Vunac/Driver/Iface.vuna"
let v_msSourceOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msSource)

# 130 "Vunac/Driver/Iface.vuna"
let v_msImportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msImports)

# 133 "Vunac/Driver/Iface.vuna"
let v_msImplicitImportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msImplicitImports)

# 136 "Vunac/Driver/Iface.vuna"
let v_msExportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msExports)

# 139 "Vunac/Driver/Iface.vuna"
let v_msFixitiesOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msFixities)

# 143 "Vunac/Driver/Iface.vuna"
let v_msMacrosOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msMacros)

# 147 "Vunac/Driver/Iface.vuna"
let v_msRecordsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msRecords)

# 150 "Vunac/Driver/Iface.vuna"
let v_msPreparedOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msPrepared)

# 155 "Vunac/Driver/Iface.vuna"
let v_msDefLocsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDefLocs)

# 159 "Vunac/Driver/Iface.vuna"
let v_msDocsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDocs)

# 163 "Vunac/Driver/Iface.vuna"
let v_setSourceInfo = (fun (si : t_SourceInfo) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = si; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs; f_ModuleState_msDocs = (mi).f_ModuleState_msDocs })

# 183 "Vunac/Driver/Iface.vuna"
let v_setDocs = (fun (docs : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs; f_ModuleState_msDocs = docs })

# 251 "Vunac/Driver/Iface.vuna"
let rec v_lookupDefLoc = (fun (mc0 : string) (mc1 : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__2; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__3; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__4 } -> (if (mc0 = dtb__2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__3; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__4 })) else ((v_lookupDefLoc mc0) dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vunac/Driver/Iface.vuna"
let v_restoreDefLocsSpansDef = (fun (locs : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> d
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = ((v_lookupDefLoc (Elab_dTypes.v_dtDefName d)) locs) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__7; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__8 } -> (let sp = (B_dData_dMaybe.C_Maybe_Just ({ Base_dLoc.f_Span_spanFile = dtb__7; Base_dLoc.f_Span_spanStartLine = dtb__8; Base_dLoc.f_Span_spanStartCol = 1; Base_dLoc.f_Span_spanEndLine = dtb__8; Base_dLoc.f_Span_spanEndCol = 1; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })) in (match d with
  | Elab_dTypes.C_DtDef_DtDef (dtb__9, dtb__10, dtb__11, dtb__12) -> (Elab_dTypes.C_DtDef_DtDef (dtb__9, dtb__10, dtb__11, sp))
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__13, dtb__14, dtb__15) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__13, dtb__14, sp))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vunac/Driver/Iface.vuna"
let v_restoreDefLocsSpansState = (fun (mi : t_ModuleState) -> (let cp = (mi).f_ModuleState_msCached in (let cp2 = { Driver_dCache.f_CachedProgram_cachedDatas = (Driver_dCache.v_cachedDatas cp); Driver_dCache.f_CachedProgram_cachedDefs = ((B_dData_dList.v_map (v_restoreDefLocsSpansDef (mi).f_ModuleState_msDefLocs)) (Driver_dCache.v_cachedDefs cp)); Driver_dCache.f_CachedProgram_cachedGlobals = (Driver_dCache.v_cachedGlobals cp); Driver_dCache.f_CachedProgram_cachedInsts = (Driver_dCache.v_cachedInsts cp); Driver_dCache.f_CachedProgram_cachedClasses = (Driver_dCache.v_cachedClasses cp); Driver_dCache.f_CachedProgram_cachedOpaque = (Driver_dCache.v_cachedOpaque cp) } in { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = cp2; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs; f_ModuleState_msDocs = (mi).f_ModuleState_msDocs })))

# 205 "Vunac/Driver/Iface.vuna"
let v_restoreDefLocsSpans = (fun (ifaces : t_ModuleState Core.t_List) -> ((B_dData_dList.v_map v_restoreDefLocsSpansState) ifaces))

# 256 "Vunac/Driver/Iface.vuna"
let v_defLocOf = (fun (norm : (string) -> string) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple3_t3_u1 = (norm (dtb__16).Base_dLoc.f_Span_spanFile); B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__16).Base_dLoc.f_Span_spanStartLine }))
  | _ -> failwith "DT: impossible branch"
))

# 270 "Vunac/Driver/Iface.vuna"
let v_defLocLE = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) (mc1 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__17; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__18; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__19 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__20; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__21; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__22 } -> (dtb__17 <= dtb__20)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vunac/Driver/Iface.vuna"
let v_defLocsOfDefs = (fun (norm : (string) -> string) (ds : Elab_dTypes.t_DtDef Core.t_List) -> ((B_dData_dSort.v_sortBy v_defLocLE) ((B_dData_dList.v_mapMaybe (v_defLocOf norm)) ds)))

# 274 "Vunac/Driver/Iface.vuna"
let v_defViewName = (fun mc0 -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__23; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__24; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__25 } -> dtb__23
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vunac/Driver/Iface.vuna"
let v_preparedForModule = (fun (m : Loader_dModules.t_Module) -> (Driver_dOwner.v_moduleTerminationContext (Loader_dModules.v_moduleDeclsOf m)))

# 289 "Vunac/Driver/Iface.vuna"
let v_setPrepared = (fun (prepared : Frontend_dAst.t_Decl Core.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = prepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs; f_ModuleState_msDocs = (mi).f_ModuleState_msDocs })

# 309 "Vunac/Driver/Iface.vuna"
let v_setDefLocs = (fun (locs : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msMacros = (mi).f_ModuleState_msMacros; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = locs; f_ModuleState_msDocs = (mi).f_ModuleState_msDocs })

# 328 "Vunac/Driver/Iface.vuna"
let v_hasLocName = (fun (mc0 : string Core.t_List) (mc1 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__26; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__27; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__28 } -> ((B_dData_dList.v_memName dtb__26) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vunac/Driver/Iface.vuna"
let v_mergeDefLocsFrom = (fun (mc0 : t_ModuleState B_dData_dMaybe.t_Maybe) (mc1 : t_ModuleState) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (if ((B_dData_dList.v_length (mc1).f_ModuleState_msDefLocs) > 0) then mc1 else (let names = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs (mc1).f_ModuleState_msCached)) in (let kept = ((B_dData_dList.v_filter (v_hasLocName names)) (dtb__29).f_ModuleState_msDefLocs) in (if ((B_dData_dList.v_length kept) = 0) then mc1 else ((v_setDefLocs kept) mc1)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vunac/Driver/Iface.vuna"
let v_ifaceHashVersion = "vuna-iface-hash 17 (user macros)"

# 358 "Vunac/Driver/Iface.vuna"
let v_hashTextStrong = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 362 "Vunac/Driver/Iface.vuna"
let v_shaText = (fun (s : string) -> (Base_dHash.v_digestHex (Base_dHash.v_digestOfString s)))

# 367 "Vunac/Driver/Iface.vuna"
let v_payloadDigest = (fun (s : string) -> (Base_dHash.v_contentAddress s))

# 371 "Vunac/Driver/Iface.vuna"
let v_partOf = (fun (s : string) -> (Core.C_List__x58__x58_ ((string_of_int (String.length s)), (Core.C_List__x58__x58_ (":", (Core.C_List__x58__x58_ (s, Core.C_List_Nil)))))))

# 378 "Vunac/Driver/Iface.vuna"
let rec v_flatParts = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> ((B_dData_dList.v_append (v_partOf dtb__30)) (v_flatParts dtb__31))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vunac/Driver/Iface.vuna"
let v_digestParts = (fun (ps : string Core.t_List) -> (v_shaText (Core.dtp_concatMany (v_flatParts ps))))

# 383 "Vunac/Driver/Iface.vuna"
let v_depMissingHash = "missing"

# 390 "Vunac/Driver/Iface.vuna"
let v_sortTextPairs = (fun ps -> ((B_dData_dSort.v_sortBy (fun a b -> (((Core.v__x60__x61_ B_dData_dString.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf (Obj.magic a))) (B_dData_dTuple_dOps.v_firstOf (Obj.magic b))))) ps))

# 393 "Vunac/Driver/Iface.vuna"
let v_sortByText = (fun key xs -> ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (v_sortTextPairs ((B_dData_dList.v_map (fun x -> { B_dData_dTuple.f_Tuple2_t2_u0 = (key x); B_dData_dTuple.f_Tuple2_t2_u1 = x })) xs))))

# 405 "Vunac/Driver/Iface.vuna"
let v_encDefView = (fun (mc0 : (string, Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3) (mc1 : string Core.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__32; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__33; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__34 } -> ((Base_dEncoding.v_encStr dtb__32) ((Core_dCanonical.v_encTerm dtb__33) (((Base_dEncoding.v_encMaybe Core_dCanonical.v_encTerm) dtb__34) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vunac/Driver/Iface.vuna"
let v_hashDefView = (fun (names : string Core.t_List) (d : Elab_dTypes.t_DtDef) -> (let name = (Elab_dTypes.v_dtDefName d) in (let body = (if ((B_dData_dList.v_memName name) names) then B_dData_dMaybe.C_Maybe_Nothing else (Elab_dTypes.v_dtDefBody d)) in { B_dData_dTuple.f_Tuple3_t3_u0 = name; B_dData_dTuple.f_Tuple3_t3_u1 = (Elab_dTypes.v_dtDefType d); B_dData_dTuple.f_Tuple3_t3_u2 = body })))

# 415 "Vunac/Driver/Iface.vuna"
let v_hashDefs = (fun (names : string Core.t_List) (ds : Elab_dTypes.t_DtDef Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList v_encDefView)) ((v_sortByText v_defViewName) ((B_dData_dList.v_map (v_hashDefView names)) ds)))))

# 419 "Vunac/Driver/Iface.vuna"
let v_hashOpaque = (fun (names : string Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Base_dEncoding.v_encStr)) ((v_sortByText (fun (n : string) -> n)) names))))

# 423 "Vunac/Driver/Iface.vuna"
let v_hashDatas = (fun (ds : Elab_dTypes.t_DtData Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encDtData)) ((v_sortByText (fun (d : Elab_dTypes.t_DtData) -> (Elab_dTypes.v_dtDataName d))) ds))))

# 426 "Vunac/Driver/Iface.vuna"
let v_hashInsts = (fun (is : Elab_dTypes.t_DtInst Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encDtInstSem)) ((v_sortByText Elab_dTypes.v_dtInstKey) is))))

# 429 "Vunac/Driver/Iface.vuna"
let v_hashClasses = (fun (cs : Elab_dTypes.t_DtClass Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encDtClassSem)) ((v_sortByText (fun (c : Elab_dTypes.t_DtClass) -> (Elab_dTypes.v_dtClassName c))) cs))))

# 434 "Vunac/Driver/Iface.vuna"
let v_encGlobal = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) (mc1 : string Core.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 } -> ((Base_dEncoding.v_encStr dtb__35) ((Core_dCanonical.v_encTerm dtb__36) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vunac/Driver/Iface.vuna"
let v_hashGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList v_encGlobal)) ((v_sortByText (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) gs))))

# 441 "Vunac/Driver/Iface.vuna"
let v_exportKeyOf = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 444 "Vunac/Driver/Iface.vuna"
let v_hashExports = (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encExportEntry)) ((v_sortByText v_exportKeyOf) es))))

# 448 "Vunac/Driver/Iface.vuna"
let v_hashFixities = (fun (fs : Frontend_dAst.t_FixityDecl Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encFixity)) fs)))

# 452 "Vunac/Driver/Iface.vuna"
let v_hashMacros = (fun (ms : Frontend_dAst.t_MacroDecl Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encMacroDecl)) ((v_sortByText Frontend_dAst.v_macroName) ms))))

# 456 "Vunac/Driver/Iface.vuna"
let v_hashRecords = (fun (recs : Elab_dRecords.t_RecordMeta Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Elab_dCanonical.v_encRecordMeta)) recs)))

# 460 "Vunac/Driver/Iface.vuna"
let v_hashImports = (fun (is : Frontend_dAst.t_Import Core.t_List) -> (v_payloadDigest ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encImport)) is)))

# 464 "Vunac/Driver/Iface.vuna"
let v_moduleHashes = (fun (name : string) (pkg : string) (imports : Frontend_dAst.t_Import Core.t_List) (implicitImports : Frontend_dAst.t_Import Core.t_List) (fixities : Frontend_dAst.t_FixityDecl Core.t_List) (macros : Frontend_dAst.t_MacroDecl Core.t_List) (records : Elab_dRecords.t_RecordMeta Core.t_List) (exports : Loader_dModules.t_ExportEntry Core.t_List) (cp : Driver_dCache.t_CachedProgram) -> (let opaqueNames = ((B_dData_dList.v_map Loader_dLoad.v_opaqueBaseName) (Driver_dCache.v_cachedOpaqueOf cp)) in (let im = (v_hashImports imports) in (let imi = (v_hashImports implicitImports) in (let fx = (v_hashFixities fixities) in (let mc = (v_hashMacros macros) in (let re = (v_hashRecords records) in (let ex = (v_hashExports exports) in (let da = (v_hashDatas (Driver_dCache.v_cachedDatas cp)) in (let gl = (v_hashGlobals (Driver_dCache.v_cachedGlobals cp)) in (let inst = (v_hashInsts (Driver_dCache.v_cachedInsts cp)) in (let cl = (v_hashClasses (Driver_dCache.v_cachedClasses cp)) in (let op = (v_hashOpaque (Driver_dCache.v_cachedOpaqueOf cp)) in (let defsIface = ((v_hashDefs opaqueNames) (Driver_dCache.v_cachedDefs cp)) in (v_digestParts (Core.C_List__x58__x58_ (v_ifaceHashVersion, (Core.C_List__x58__x58_ (name, (Core.C_List__x58__x58_ (pkg, (Core.C_List__x58__x58_ (im, (Core.C_List__x58__x58_ (imi, (Core.C_List__x58__x58_ (fx, (Core.C_List__x58__x58_ (mc, (Core.C_List__x58__x58_ (re, (Core.C_List__x58__x58_ (da, (Core.C_List__x58__x58_ (defsIface, (Core.C_List__x58__x58_ (gl, (Core.C_List__x58__x58_ (inst, (Core.C_List__x58__x58_ (cl, (Core.C_List__x58__x58_ (ex, (Core.C_List__x58__x58_ (op, Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))

# 483 "Vunac/Driver/Iface.vuna"
let v_hashOfIface = (fun (m : t_ModuleState) -> (((((((((v_moduleHashes (v_msNameOf m)) (v_msPackageOf m)) (v_msImportsOf m)) (v_msImplicitImportsOf m)) (v_msFixitiesOf m)) (v_msMacrosOf m)) (v_msRecordsOf m)) (v_msExportsOf m)) (v_msCachedOf m)))

# 507 "Vunac/Driver/Iface.vuna"
let v_tblOwner = (fun (t : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) t))

# 510 "Vunac/Driver/Iface.vuna"
let v_prefixOwner = (fun (knownModules : string Core.t_List) (name : string) -> (let prefix = (Driver_dOwner.v_modulePrefixOfName name) in (if ((B_dData_dList.v_memName prefix) knownModules) then (B_dData_dMaybe.C_Maybe_Just (prefix)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 516 "Vunac/Driver/Iface.vuna"
let v_defOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiDef) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just (dtb__37))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 522 "Vunac/Driver/Iface.vuna"
let v_dataOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiData) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (B_dData_dMaybe.C_Maybe_Just (dtb__38))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vunac/Driver/Iface.vuna"
let rec v_ctorFamilyPairs = (fun (mc0 : Elab_dTypes.t_DtData Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtDataName dtb__39) })) (Elab_dTypes.v_dtDataCtors dtb__39))) (v_ctorFamilyPairs dtb__40))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vunac/Driver/Iface.vuna"
let v_ctorOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiCtor) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> ((v_dataOwnerOf oi) dtb__41)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 542 "Vunac/Driver/Iface.vuna"
let v_stateBuiltinNames = ((B_dData_dList.v_append Elab_dBuiltinEnv.v_builtinNames) Base_dIntrinsics.v_internalIntrinsicNames)

# 547 "Vunac/Driver/Iface.vuna"
let v_globalOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (if ((B_dData_dList.v_memName name) v_stateBuiltinNames) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (B_dData_dMaybe.C_Maybe_Just (dtb__42))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (B_dData_dMaybe.C_Maybe_Just (dtb__43))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 559 "Vunac/Driver/Iface.vuna"
let v_ownerIndexOf = (fun (meta : Driver_dOwner.t_SplitMeta) (datas : Elab_dTypes.t_DtData Core.t_List) -> { f_OwnerIndex_oiDef = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (meta).Driver_dOwner.f_SplitMeta_smDefOwners); f_OwnerIndex_oiData = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (meta).Driver_dOwner.f_SplitMeta_smDataOwners); f_OwnerIndex_oiCtor = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_ctorFamilyPairs datas)); f_OwnerIndex_oiKnown = (meta).Driver_dOwner.f_SplitMeta_smKnownModules })

# 590 "Vunac/Driver/Iface.vuna"
let v_bucketOf = (fun (name : string) tbl -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> dtb__44
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vunac/Driver/Iface.vuna"
let rec v_partitionByOwnerGo = (fun mc0 mc1 mc2 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (match (mc0 dtb__45) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_partitionByOwnerGo mc0) dtb__46) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> (((v_partitionByOwnerGo mc0) dtb__46) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__47) (Core.C_List__x58__x58_ (dtb__45, ((v_bucketOf dtb__47) mc2)))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vunac/Driver/Iface.vuna"
let v_reverseBucket = (fun mc0 -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse dtb__49) }
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vunac/Driver/Iface.vuna"
let v_reverseBuckets = (fun tbl -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map v_reverseBucket) (B_dContainer_dHashMap.v_toList tbl))))

# 580 "Vunac/Driver/Iface.vuna"
let v_partitionByOwner = (fun ownerOf xs -> (v_reverseBuckets (((v_partitionByOwnerGo ownerOf) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))

# 602 "Vunac/Driver/Iface.vuna"
let v_progPartsOf = (fun (oi : t_OwnerIndex) (prog : Elab_dTypes.t_DtProgram) -> { f_ProgParts_ppSols = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) (Elab_dTypes.v_dtProgSols prog)); f_ProgParts_ppDatas = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtData) -> ((v_dataOwnerOf oi) (Elab_dTypes.v_dtDataName d)))) (Elab_dTypes.v_dtProgDatas prog)); f_ProgParts_ppDefs = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtDef) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtDefName d)))) (Elab_dTypes.v_dtProgDefs prog)); f_ProgParts_ppGlobals = ((v_partitionByOwner (fun (p : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> ((v_globalOwnerOf oi) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) (Elab_dTypes.v_dtProgGlobals prog)); f_ProgParts_ppInsts = ((v_partitionByOwner (fun (i : Elab_dTypes.t_DtInst) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtInstSym i)))) (Elab_dTypes.v_dtProgInsts prog)); f_ProgParts_ppClasses = ((v_partitionByOwner (fun (c : Elab_dTypes.t_DtClass) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtClassName c)))) (Elab_dTypes.v_dtProgClasses prog)) })

# 616 "Vunac/Driver/Iface.vuna"
let v_cpOfModule = (fun (rigs : Core_dTerm.t_ArgRigs) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (mod_ : string) (opaqueNames : string Core.t_List) -> (let datas = ((v_bucketOf mod_) (parts).f_ProgParts_ppDatas) in (let defs = ((v_bucketOf mod_) (parts).f_ProgParts_ppDefs) in (let globals = ((v_bucketOf mod_) (parts).f_ProgParts_ppGlobals) in (let insts = ((v_bucketOf mod_) (parts).f_ProgParts_ppInsts) in (let classes = ((v_bucketOf mod_) (parts).f_ProgParts_ppClasses) in (let slice = { Elab_dTypes.f_DtProgram_dtProgDatas = datas; Elab_dTypes.f_DtProgram_dtProgDefs = defs; Elab_dTypes.f_DtProgram_dtProgGoals = Core.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = globals; Elab_dTypes.f_DtProgram_dtProgInsts = insts; Elab_dTypes.f_DtProgram_dtProgClasses = classes; Elab_dTypes.f_DtProgram_dtProgNext = 0; Elab_dTypes.f_DtProgram_dtProgDepths = Core.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgWarnings = Core.C_List_Nil } in ((Driver_dCache.v_withCachedOpaque opaqueNames) ((Driver_dCache.v_freezeCachedProgram mod_) (((Driver_dCache.v_cachedOfProgramWithRigs rigs) (parts).f_ProgParts_ppSols) slice))))))))))

# 629 "Vunac/Driver/Iface.vuna"
let rec v_sourceOf = (fun (mc0 : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (if (dtb__52 = mc1) then dtb__53 else ((v_sourceOf dtb__51) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { f_SourceInfo_siPath = ""; f_SourceInfo_siHash = ""; f_SourceInfo_siMtime = 0; f_SourceInfo_siSize = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vunac/Driver/Iface.vuna"
let v_importNameOf = (fun (imp : Frontend_dAst.t_Import) -> (imp).Frontend_dAst.f_Import_importName)

# 636 "Vunac/Driver/Iface.vuna"
let v_importNamesOfModule = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_importNameOf) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 641 "Vunac/Driver/Iface.vuna"
let rec v_hasMissingDep = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if (dtb__57 = v_depMissingHash) then true else (v_hasMissingDep dtb__55))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vunac/Driver/Iface.vuna"
let v_hashOfImportName = (fun (tbl : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> (match ((B_dData_dList.v_lookupPair name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> dtb__58
  | B_dData_dMaybe.C_Maybe_Nothing -> v_depMissingHash
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vunac/Driver/Iface.vuna"
let v_depHashesOf = (fun (tbl : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_hashOfImportName tbl) n) })) (v_importNamesOfModule m)))

# 664 "Vunac/Driver/Iface.vuna"
let rec v_cleanStateOf = (fun (mc0 : t_ModuleState Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__59, dtb__60) -> (if ((v_msNameOf dtb__59) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__59)) else ((v_cleanStateOf dtb__60) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vunac/Driver/Iface.vuna"
let v_unitOwnersOfModuleWith = (fun (prelude : t_ModuleState Core.t_List) (ifaces : t_ModuleState Core.t_List) (m : Loader_dModules.t_Module) -> (match ((v_cleanStateOf ((B_dData_dList.v_append prelude) ifaces)) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (v_msCachedOf dtb__61))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 673 "Vunac/Driver/Iface.vuna"
let v_mkStateBase = (fun (rigs : Core_dTerm.t_ArgRigs) (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Core.t_List) (clean : t_ModuleState Core.t_List) (norm : (string) -> string) (m : Loader_dModules.t_Module) -> (match ((v_cleanStateOf clean) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> dtb__62
  | B_dData_dMaybe.C_Maybe_Nothing -> (let name = (Loader_dModules.v_moduleNameOf m) in (let cp = (((((v_cpOfModule rigs) parts) prog) name) (Loader_dModules.v_moduleOpaqueOf m)) in (let records = (Elab_dRecords.v_recordsOfDecls (m).Loader_dModules.f_Module_moduleDeclsOf) in (let macros = (m).Loader_dModules.f_Module_moduleMacrosOf in (let h = (((((((((v_moduleHashes name) pkg) (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf) (m).Loader_dModules.f_Module_moduleFixitiesOf) macros) records) (m).Loader_dModules.f_Module_moduleExportsOf) cp) in { f_ModuleState_msName = name; f_ModuleState_msPackage = pkg; f_ModuleState_msSource = ((v_sourceOf sources) name); f_ModuleState_msIfaceHash = h; f_ModuleState_msDepHashes = Core.C_List_Nil; f_ModuleState_msImports = (m).Loader_dModules.f_Module_moduleImportsOf; f_ModuleState_msImplicitImports = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; f_ModuleState_msExports = (m).Loader_dModules.f_Module_moduleExportsOf; f_ModuleState_msFixities = (m).Loader_dModules.f_Module_moduleFixitiesOf; f_ModuleState_msMacros = macros; f_ModuleState_msRecords = records; f_ModuleState_msPrepared = Core.C_List_Nil; f_ModuleState_msCached = cp; f_ModuleState_msDefLocs = ((v_defLocsOfDefs norm) (Driver_dCache.v_cachedDefs cp)); f_ModuleState_msDocs = Core.C_List_Nil })))))
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vunac/Driver/Iface.vuna"
let v_finishState = (fun (tbl : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (clean : t_ModuleState Core.t_List) (m : Loader_dModules.t_Module) (mi : t_ModuleState) -> (match ((v_cleanStateOf clean) (v_msNameOf mi)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> dtb__63
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_ModuleState_msName = (v_msNameOf mi); f_ModuleState_msPackage = (v_msPackageOf mi); f_ModuleState_msSource = (v_msSourceOf mi); f_ModuleState_msIfaceHash = (v_msIfaceHashOf mi); f_ModuleState_msDepHashes = ((v_depHashesOf tbl) m); f_ModuleState_msImports = (v_msImportsOf mi); f_ModuleState_msImplicitImports = (v_msImplicitImportsOf mi); f_ModuleState_msExports = (v_msExportsOf mi); f_ModuleState_msFixities = (v_msFixitiesOf mi); f_ModuleState_msMacros = (v_msMacrosOf mi); f_ModuleState_msRecords = (v_msRecordsOf mi); f_ModuleState_msPrepared = (v_msPreparedOf mi); f_ModuleState_msCached = (v_msCachedOf mi); f_ModuleState_msDefLocs = (v_msDefLocsOf mi); f_ModuleState_msDocs = (v_msDocsOf mi) }
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vunac/Driver/Iface.vuna"
let rec v_preparedStates = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_ModuleState Core.t_List) (mc2 : (Loader_dModules.t_Module, t_ModuleState) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__64 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 } -> ((Base_dCheck.v_bind (v_preparedForModule dtb__66)) (fun (prep : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (((v_preparedStates mc0) mc1) dtb__65)) (fun (tail : t_ModuleState Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (((v_setPrepared prep) ((((v_finishState mc0) mc1) dtb__66) dtb__67)), tail))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vunac/Driver/Iface.vuna"
let v_statesGo = (fun (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Core.t_List) (knownDeps : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (clean : t_ModuleState Core.t_List) (norm : (string) -> string) (modules : Loader_dModules.t_Module Core.t_List) -> (let rigs = (Driver_dCache.v_argRigsOfProgram prog) in (let built = ((B_dData_dList.v_map (fun (m : Loader_dModules.t_Module) -> { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = ((((((((v_mkStateBase rigs) pkg) parts) prog) sources) clean) norm) m) })) modules) in (let hashes = ((B_dData_dList.v_map (fun (p : (Loader_dModules.t_Module, t_ModuleState) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_msNameOf (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (v_msIfaceHashOf (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) built) in (let fullTbl = ((B_dData_dList.v_append knownDeps) hashes) in ((Base_dCheck.v_bind (((v_preparedStates fullTbl) clean) built)) (fun (ifaces : t_ModuleState Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ifaces; B_dData_dTuple.f_Tuple2_t2_u1 = fullTbl })))))))))

# 747 "Vunac/Driver/Iface.vuna"
let v_ownerOfAny = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (dtb__68))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (B_dData_dMaybe.C_Maybe_Just (dtb__69))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vunac/Driver/Iface.vuna"
let v_coverageIssueOf = (fun (oi : t_OwnerIndex) (ourNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (inherited : (string, bool) B_dContainer_dHashMap.t_HashMap) (merged : (string, bool) B_dContainer_dHashMap.t_HashMap) (prelude : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) prelude) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) inherited) then "" else (match ((v_ownerOfAny oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (if (if (dtb__70 = Driver_dOwner.v_entryOwner) then (Core.v_not ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Driver_dOwner.v_entryOwner) ourNames)) else false) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__70) ourNames) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) merged) then "" else (String.concat "" ["missing-from-iface "; name; " -> "; dtb__70])) else ""))
  | B_dData_dMaybe.C_Maybe_Nothing -> ("unowned " ^ name)
  | _ -> failwith "DT: impossible branch"
))))

# 769 "Vunac/Driver/Iface.vuna"
let rec v_coverageIssueGo = (fun (mc0 : t_OwnerIndex) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : string Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__71, dtb__72) -> (let issue = ((((((v_coverageIssueOf mc0) mc1) mc2) mc3) mc4) dtb__71) in (if (issue = "") then ((((((v_coverageIssueGo mc0) mc1) mc2) mc3) mc4) dtb__72) else issue))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vunac/Driver/Iface.vuna"
let v_isSealName = (fun (n : string) -> ((B_dData_dString.v_startsWith "vuna_seal_") n))

# 779 "Vunac/Driver/Iface.vuna"
let v_artifactNamesOf = (fun (prog : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_filter (fun (n : string) -> (Core.v_not (v_isSealName n)))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Elab_dTypes.v_dtProgDatas prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Elab_dTypes.v_dtProgDefs prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Elab_dTypes.v_dtProgClasses prog))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Elab_dTypes.v_dtProgGlobals prog))))))))

# 786 "Vunac/Driver/Iface.vuna"
let v_dataNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp)))

# 789 "Vunac/Driver/Iface.vuna"
let v_ctorNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp)))

# 792 "Vunac/Driver/Iface.vuna"
let v_stateNamesOf = (fun (m : t_ModuleState) -> (let cp = (v_msCachedOf m) in ((B_dData_dList.v_append (v_dataNamesOf cp)) ((B_dData_dList.v_append (v_ctorNamesOf cp)) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp)))))))))

# 800 "Vunac/Driver/Iface.vuna"
let v_stateArtifactNames = (fun (ifaces : t_ModuleState Core.t_List) -> ((B_dData_dList.v_concatMap v_stateNamesOf) ifaces))

# 803 "Vunac/Driver/Iface.vuna"
let v_firstCoverageIssue = (fun (oi : t_OwnerIndex) (ourNames : string Core.t_List) (inherited : string Core.t_List) (ifaces : t_ModuleState Core.t_List) (prog : Elab_dTypes.t_DtProgram) -> (let merged = (v_stateArtifactNames ifaces) in (let mergedTbl = (B_dContainer_dHashMap.v_ofNames merged) in (let ourTbl = (B_dContainer_dHashMap.v_ofNames ourNames) in (let inhTbl = (B_dContainer_dHashMap.v_ofNames inherited) in (let preludeTbl = (B_dContainer_dHashMap.v_ofNames v_stateBuiltinNames) in (let issue = ((((((v_coverageIssueGo oi) ourTbl) inhTbl) mergedTbl) preludeTbl) (v_artifactNamesOf prog)) in (if (issue = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (issue))))))))))

# 820 "Vunac/Driver/Iface.vuna"
let v_coverageResult = (fun (oi : t_OwnerIndex) (ourNames : string Core.t_List) (inherited : string Core.t_List) (ifaces : t_ModuleState Core.t_List) (prog : Elab_dTypes.t_DtProgram) -> (match (((((v_firstCoverageIssue oi) ourNames) inherited) ifaces) prog) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (Base_dDiagnostic.v_icInternal ("iface: " ^ dtb__73))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (ifaces))
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vunac/Driver/Iface.vuna"
let v_stateOfPackage = (fun (pkg : string) (sources : (string, t_SourceInfo) B_dData_dTuple.t_Tuple2 Core.t_List) (knownDeps : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (inherited : string Core.t_List) (clean : t_ModuleState Core.t_List) (prelude : t_ModuleState Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (entryDecls : Frontend_dAst.t_Decl Core.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map ((v_unitOwnersOfModuleWith prelude) clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) entryDecls) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in ((Base_dCheck.v_bind ((((((((v_statesGo pkg) parts) prog) sources) knownDeps) clean) norm) ourModules)) (fun (res : (t_ModuleState Core.t_List, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> (((((v_coverageResult oi) ourNames) inherited) (B_dData_dTuple_dOps.v_firstOf res)) prog))))))))))

# 848 "Vunac/Driver/Iface.vuna"
let rec v_findNamedModule = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (if ((Loader_dModules.v_moduleNameOf dtb__74) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__74)) else ((v_findNamedModule dtb__75) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 855 "Vunac/Driver/Iface.vuna"
let v_sameOwner = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__76) -> (dtb__76 = mc0)
  | _ -> failwith "DT: impossible branch"
))

# 859 "Vunac/Driver/Iface.vuna"
let v_ownedByModule = (fun (oi : t_OwnerIndex) (name : string) (artifact : string) -> ((v_sameOwner name) ((v_globalOwnerOf oi) artifact)))

# 868 "Vunac/Driver/Iface.vuna"
let rec v_allOwnedPresent = (fun (mc0 : t_OwnerIndex) (mc1 : string Core.t_List) (mc2 : string) (mc3 : string Core.t_List) (mc4 : string Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (let skip = (if ((B_dData_dList.v_memName dtb__77) mc1) then true else (Core.v_not (((v_ownedByModule mc0) mc2) dtb__77))) in (if skip then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__78) mc4) else (if ((B_dData_dList.v_memName dtb__77) mc4) then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__78) mc4) else false)))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 862 "Vunac/Driver/Iface.vuna"
let v_moduleCoverageOk = (fun (oi : t_OwnerIndex) (inherited : string Core.t_List) (name : string) (prog : Elab_dTypes.t_DtProgram) (mi : t_ModuleState) -> (let present = (v_stateNamesOf mi) in (((((v_allOwnedPresent oi) inherited) name) (v_artifactNamesOf prog)) present)))

# 878 "Vunac/Driver/Iface.vuna"
let v_stateOfModule = (fun (pkg : string) (si : t_SourceInfo) (knownDeps : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (inherited : string Core.t_List) (clean : t_ModuleState Core.t_List) (prelude : t_ModuleState Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) (name : string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map ((v_unitOwnersOfModuleWith prelude) clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) Core.C_List_Nil) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let _uourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in (match ((v_findNamedModule ourModules) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["iface: module "; name; " is not part of the checked package"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (let mi0 = ((((((((v_mkStateBase (Driver_dCache.v_argRigsOfProgram prog)) pkg) parts) prog) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = si }, Core.C_List_Nil))) Core.C_List_Nil) norm) dtb__79) in (let tbl = ((B_dData_dList.v_append knownDeps) ((B_dData_dList.v_map (fun (x : t_ModuleState) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_msNameOf x); B_dData_dTuple.f_Tuple2_t2_u1 = (v_msIfaceHashOf x) })) ((B_dData_dList.v_append clean) (Core.C_List__x58__x58_ (mi0, Core.C_List_Nil))))) in (let mi = ((((v_finishState tbl) Core.C_List_Nil) dtb__79) mi0) in ((Base_dCheck.v_bind (v_preparedForModule dtb__79)) (fun (prep : Frontend_dAst.t_Decl Core.t_List) -> (let miP = ((v_setPrepared prep) mi) in (if (((((v_moduleCoverageOk oi) inherited) name) prog) miP) then (Base_dDiagnostic.C_Check_OkC (miP)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["iface: module "; name; " has uncovered artifacts"])))))))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 902 "Vunac/Driver/Iface.vuna"
let[@tail_mod_cons] rec v_moduleNamesOf = (fun (mc0 : t_ModuleState Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (Core.C_List__x58__x58_ ((v_msNameOf dtb__80), (v_moduleNamesOf dtb__81)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 907 "Vunac/Driver/Iface.vuna"
let v_encSourceInfo = (fun (s : t_SourceInfo) (acc : string Core.t_List) -> ((Base_dEncoding.v_encStr (s).f_SourceInfo_siPath) ((Base_dEncoding.v_encStr (s).f_SourceInfo_siHash) ((Base_dEncoding.v_encInt (s).f_SourceInfo_siMtime) ((Base_dEncoding.v_encInt (s).f_SourceInfo_siSize) acc)))))

# 910 "Vunac/Driver/Iface.vuna"
let v_decSourceInfo = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (path : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (hash : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (mtime : int) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b3)) (fun (size : int) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { f_SourceInfo_siPath = path; f_SourceInfo_siHash = hash; f_SourceInfo_siMtime = mtime; f_SourceInfo_siSize = size }; B_dData_dTuple.f_Tuple2_t2_u1 = b4 })))))))))))

# 916 "Vunac/Driver/Iface.vuna"
let v_encDepPair = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2) (mc1 : string Core.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__82; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__83 } -> ((Base_dEncoding.v_encStr dtb__82) ((Base_dEncoding.v_encStr dtb__83) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vunac/Driver/Iface.vuna"
let v_decDepPair = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (n : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (h : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = h }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 926 "Vunac/Driver/Iface.vuna"
let v_encModuleStatePayload = (fun (m : t_ModuleState) (acc : string Core.t_List) -> ((Base_dEncoding.v_encStr (m).f_ModuleState_msName) ((Base_dEncoding.v_encStr (m).f_ModuleState_msPackage) ((v_encSourceInfo (m).f_ModuleState_msSource) ((Base_dEncoding.v_encStr (m).f_ModuleState_msIfaceHash) (((Base_dEncoding.v_encList v_encDepPair) (m).f_ModuleState_msDepHashes) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleState_msImports) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleState_msImplicitImports) (((Base_dEncoding.v_encList Elab_dCanonical.v_encExportEntry) (m).f_ModuleState_msExports) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encFixity) (m).f_ModuleState_msFixities) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encMacroDecl) (m).f_ModuleState_msMacros) (((Base_dEncoding.v_encList Elab_dCanonical.v_encRecordMeta) (m).f_ModuleState_msRecords) (((Base_dEncoding.v_encList Frontend_dCanonical_dAst.v_encDecl) (m).f_ModuleState_msPrepared) ((Driver_dCache.v_encCachedProgram (m).f_ModuleState_msCached) (((Base_dEncoding.v_encList Driver_dCache.v_encDefLoc) (m).f_ModuleState_msDefLocs) (((Base_dEncoding.v_encList v_encDepPair) (m).f_ModuleState_msDocs) acc))))))))))))))))

# 933 "Vunac/Driver/Iface.vuna"
let v_encModuleStateAt = v_encModuleStatePayload

# 936 "Vunac/Driver/Iface.vuna"
let v_encModuleState = (fun (m : t_ModuleState) -> ((Base_dEncoding.v_encTop v_encModuleStatePayload) m))

# 942 "Vunac/Driver/Iface.vuna"
let v_decModuleStatePayload = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun p1 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dEncoding.v_decStr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p1))) (fun p2 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((v_decSourceInfo (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p2))) (fun p3 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dEncoding.v_decStr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p3))) (fun p4 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList v_decDepPair) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p4))) (fun p5 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p5))) (fun p6 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p6))) (fun p7 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Elab_dCanonical.v_decExportEntry) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p7))) (fun p8 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decFixity) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p8))) (fun p9 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decMacroDecl) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p9))) (fun p9b -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Elab_dCanonical.v_decRecordMeta) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p9b))) (fun p10 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Frontend_dCanonical_dAst.v_decDecl) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p10))) (fun p11 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Driver_dCache.v_decCachedProgram (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p11))) (fun p12 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList Driver_dCache.v_decDefLoc) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p12))) (fun p13 -> (((Core.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u5e9a06959043f60e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dEncoding.v_decList v_decDepPair) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p13))) (fun p14 -> ((Core.v_pure B_dData_dMaybe.v_Applicative_ue2e0552ca939fe75_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) { B_dData_dTuple.f_Tuple2_t2_u0 = { f_ModuleState_msName = (B_dData_dTuple_dOps.v_firstOf p1); f_ModuleState_msPackage = (B_dData_dTuple_dOps.v_firstOf p2); f_ModuleState_msSource = (B_dData_dTuple_dOps.v_firstOf p3); f_ModuleState_msIfaceHash = (B_dData_dTuple_dOps.v_firstOf p4); f_ModuleState_msDepHashes = (B_dData_dTuple_dOps.v_firstOf p5); f_ModuleState_msImports = (B_dData_dTuple_dOps.v_firstOf p6); f_ModuleState_msImplicitImports = (B_dData_dTuple_dOps.v_firstOf p7); f_ModuleState_msExports = (B_dData_dTuple_dOps.v_firstOf p8); f_ModuleState_msFixities = (B_dData_dTuple_dOps.v_firstOf p9); f_ModuleState_msMacros = (B_dData_dTuple_dOps.v_firstOf p9b); f_ModuleState_msRecords = (B_dData_dTuple_dOps.v_firstOf p10); f_ModuleState_msPrepared = (B_dData_dTuple_dOps.v_firstOf p11); f_ModuleState_msCached = (B_dData_dTuple_dOps.v_firstOf p12); f_ModuleState_msDefLocs = (B_dData_dTuple_dOps.v_firstOf p13); f_ModuleState_msDocs = (B_dData_dTuple_dOps.v_firstOf p14) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p14) }))))))))))))))))))))))))))))))))

# 939 "Vunac/Driver/Iface.vuna"
let v_decModuleStateAt = v_decModuleStatePayload

# 963 "Vunac/Driver/Iface.vuna"
let v_decModuleStateComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decModuleStatePayload (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (match dtb__84 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 } -> (if (Base_dEncoding.v_curAtEnd dtb__86) then (B_dData_dMaybe.C_Maybe_Just (dtb__85)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 59 "Vunac/Driver/Iface.vuna"
let v_siPath = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__87; f_SourceInfo_siHash = dtb__88; f_SourceInfo_siMtime = dtb__89; f_SourceInfo_siSize = dtb__90 } -> dtb__87
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vunac/Driver/Iface.vuna"
let v_siHash = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__91; f_SourceInfo_siHash = dtb__92; f_SourceInfo_siMtime = dtb__93; f_SourceInfo_siSize = dtb__94 } -> dtb__92
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Driver/Iface.vuna"
let v_siMtime = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__95; f_SourceInfo_siHash = dtb__96; f_SourceInfo_siMtime = dtb__97; f_SourceInfo_siSize = dtb__98 } -> dtb__97
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vunac/Driver/Iface.vuna"
let v_siSize = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__99; f_SourceInfo_siHash = dtb__100; f_SourceInfo_siMtime = dtb__101; f_SourceInfo_siSize = dtb__102 } -> dtb__102
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vunac/Driver/Iface.vuna"
let v_msName = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__103; f_ModuleState_msPackage = dtb__104; f_ModuleState_msSource = dtb__105; f_ModuleState_msIfaceHash = dtb__106; f_ModuleState_msDepHashes = dtb__107; f_ModuleState_msImports = dtb__108; f_ModuleState_msImplicitImports = dtb__109; f_ModuleState_msExports = dtb__110; f_ModuleState_msFixities = dtb__111; f_ModuleState_msMacros = dtb__112; f_ModuleState_msRecords = dtb__113; f_ModuleState_msPrepared = dtb__114; f_ModuleState_msCached = dtb__115; f_ModuleState_msDefLocs = dtb__116; f_ModuleState_msDocs = dtb__117 } -> dtb__103
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Driver/Iface.vuna"
let v_msPackage = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__118; f_ModuleState_msPackage = dtb__119; f_ModuleState_msSource = dtb__120; f_ModuleState_msIfaceHash = dtb__121; f_ModuleState_msDepHashes = dtb__122; f_ModuleState_msImports = dtb__123; f_ModuleState_msImplicitImports = dtb__124; f_ModuleState_msExports = dtb__125; f_ModuleState_msFixities = dtb__126; f_ModuleState_msMacros = dtb__127; f_ModuleState_msRecords = dtb__128; f_ModuleState_msPrepared = dtb__129; f_ModuleState_msCached = dtb__130; f_ModuleState_msDefLocs = dtb__131; f_ModuleState_msDocs = dtb__132 } -> dtb__119
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Driver/Iface.vuna"
let v_msSource = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__133; f_ModuleState_msPackage = dtb__134; f_ModuleState_msSource = dtb__135; f_ModuleState_msIfaceHash = dtb__136; f_ModuleState_msDepHashes = dtb__137; f_ModuleState_msImports = dtb__138; f_ModuleState_msImplicitImports = dtb__139; f_ModuleState_msExports = dtb__140; f_ModuleState_msFixities = dtb__141; f_ModuleState_msMacros = dtb__142; f_ModuleState_msRecords = dtb__143; f_ModuleState_msPrepared = dtb__144; f_ModuleState_msCached = dtb__145; f_ModuleState_msDefLocs = dtb__146; f_ModuleState_msDocs = dtb__147 } -> dtb__135
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vunac/Driver/Iface.vuna"
let v_msIfaceHash = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__148; f_ModuleState_msPackage = dtb__149; f_ModuleState_msSource = dtb__150; f_ModuleState_msIfaceHash = dtb__151; f_ModuleState_msDepHashes = dtb__152; f_ModuleState_msImports = dtb__153; f_ModuleState_msImplicitImports = dtb__154; f_ModuleState_msExports = dtb__155; f_ModuleState_msFixities = dtb__156; f_ModuleState_msMacros = dtb__157; f_ModuleState_msRecords = dtb__158; f_ModuleState_msPrepared = dtb__159; f_ModuleState_msCached = dtb__160; f_ModuleState_msDefLocs = dtb__161; f_ModuleState_msDocs = dtb__162 } -> dtb__151
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vunac/Driver/Iface.vuna"
let v_msDepHashes = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__163; f_ModuleState_msPackage = dtb__164; f_ModuleState_msSource = dtb__165; f_ModuleState_msIfaceHash = dtb__166; f_ModuleState_msDepHashes = dtb__167; f_ModuleState_msImports = dtb__168; f_ModuleState_msImplicitImports = dtb__169; f_ModuleState_msExports = dtb__170; f_ModuleState_msFixities = dtb__171; f_ModuleState_msMacros = dtb__172; f_ModuleState_msRecords = dtb__173; f_ModuleState_msPrepared = dtb__174; f_ModuleState_msCached = dtb__175; f_ModuleState_msDefLocs = dtb__176; f_ModuleState_msDocs = dtb__177 } -> dtb__167
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vunac/Driver/Iface.vuna"
let v_msImports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__178; f_ModuleState_msPackage = dtb__179; f_ModuleState_msSource = dtb__180; f_ModuleState_msIfaceHash = dtb__181; f_ModuleState_msDepHashes = dtb__182; f_ModuleState_msImports = dtb__183; f_ModuleState_msImplicitImports = dtb__184; f_ModuleState_msExports = dtb__185; f_ModuleState_msFixities = dtb__186; f_ModuleState_msMacros = dtb__187; f_ModuleState_msRecords = dtb__188; f_ModuleState_msPrepared = dtb__189; f_ModuleState_msCached = dtb__190; f_ModuleState_msDefLocs = dtb__191; f_ModuleState_msDocs = dtb__192 } -> dtb__183
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Driver/Iface.vuna"
let v_msImplicitImports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__193; f_ModuleState_msPackage = dtb__194; f_ModuleState_msSource = dtb__195; f_ModuleState_msIfaceHash = dtb__196; f_ModuleState_msDepHashes = dtb__197; f_ModuleState_msImports = dtb__198; f_ModuleState_msImplicitImports = dtb__199; f_ModuleState_msExports = dtb__200; f_ModuleState_msFixities = dtb__201; f_ModuleState_msMacros = dtb__202; f_ModuleState_msRecords = dtb__203; f_ModuleState_msPrepared = dtb__204; f_ModuleState_msCached = dtb__205; f_ModuleState_msDefLocs = dtb__206; f_ModuleState_msDocs = dtb__207 } -> dtb__199
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Driver/Iface.vuna"
let v_msExports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__208; f_ModuleState_msPackage = dtb__209; f_ModuleState_msSource = dtb__210; f_ModuleState_msIfaceHash = dtb__211; f_ModuleState_msDepHashes = dtb__212; f_ModuleState_msImports = dtb__213; f_ModuleState_msImplicitImports = dtb__214; f_ModuleState_msExports = dtb__215; f_ModuleState_msFixities = dtb__216; f_ModuleState_msMacros = dtb__217; f_ModuleState_msRecords = dtb__218; f_ModuleState_msPrepared = dtb__219; f_ModuleState_msCached = dtb__220; f_ModuleState_msDefLocs = dtb__221; f_ModuleState_msDocs = dtb__222 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Driver/Iface.vuna"
let v_msFixities = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__223; f_ModuleState_msPackage = dtb__224; f_ModuleState_msSource = dtb__225; f_ModuleState_msIfaceHash = dtb__226; f_ModuleState_msDepHashes = dtb__227; f_ModuleState_msImports = dtb__228; f_ModuleState_msImplicitImports = dtb__229; f_ModuleState_msExports = dtb__230; f_ModuleState_msFixities = dtb__231; f_ModuleState_msMacros = dtb__232; f_ModuleState_msRecords = dtb__233; f_ModuleState_msPrepared = dtb__234; f_ModuleState_msCached = dtb__235; f_ModuleState_msDefLocs = dtb__236; f_ModuleState_msDocs = dtb__237 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Driver/Iface.vuna"
let v_msMacros = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__238; f_ModuleState_msPackage = dtb__239; f_ModuleState_msSource = dtb__240; f_ModuleState_msIfaceHash = dtb__241; f_ModuleState_msDepHashes = dtb__242; f_ModuleState_msImports = dtb__243; f_ModuleState_msImplicitImports = dtb__244; f_ModuleState_msExports = dtb__245; f_ModuleState_msFixities = dtb__246; f_ModuleState_msMacros = dtb__247; f_ModuleState_msRecords = dtb__248; f_ModuleState_msPrepared = dtb__249; f_ModuleState_msCached = dtb__250; f_ModuleState_msDefLocs = dtb__251; f_ModuleState_msDocs = dtb__252 } -> dtb__247
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Driver/Iface.vuna"
let v_msRecords = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__253; f_ModuleState_msPackage = dtb__254; f_ModuleState_msSource = dtb__255; f_ModuleState_msIfaceHash = dtb__256; f_ModuleState_msDepHashes = dtb__257; f_ModuleState_msImports = dtb__258; f_ModuleState_msImplicitImports = dtb__259; f_ModuleState_msExports = dtb__260; f_ModuleState_msFixities = dtb__261; f_ModuleState_msMacros = dtb__262; f_ModuleState_msRecords = dtb__263; f_ModuleState_msPrepared = dtb__264; f_ModuleState_msCached = dtb__265; f_ModuleState_msDefLocs = dtb__266; f_ModuleState_msDocs = dtb__267 } -> dtb__263
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Driver/Iface.vuna"
let v_msPrepared = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__268; f_ModuleState_msPackage = dtb__269; f_ModuleState_msSource = dtb__270; f_ModuleState_msIfaceHash = dtb__271; f_ModuleState_msDepHashes = dtb__272; f_ModuleState_msImports = dtb__273; f_ModuleState_msImplicitImports = dtb__274; f_ModuleState_msExports = dtb__275; f_ModuleState_msFixities = dtb__276; f_ModuleState_msMacros = dtb__277; f_ModuleState_msRecords = dtb__278; f_ModuleState_msPrepared = dtb__279; f_ModuleState_msCached = dtb__280; f_ModuleState_msDefLocs = dtb__281; f_ModuleState_msDocs = dtb__282 } -> dtb__279
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vunac/Driver/Iface.vuna"
let v_msCached = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__283; f_ModuleState_msPackage = dtb__284; f_ModuleState_msSource = dtb__285; f_ModuleState_msIfaceHash = dtb__286; f_ModuleState_msDepHashes = dtb__287; f_ModuleState_msImports = dtb__288; f_ModuleState_msImplicitImports = dtb__289; f_ModuleState_msExports = dtb__290; f_ModuleState_msFixities = dtb__291; f_ModuleState_msMacros = dtb__292; f_ModuleState_msRecords = dtb__293; f_ModuleState_msPrepared = dtb__294; f_ModuleState_msCached = dtb__295; f_ModuleState_msDefLocs = dtb__296; f_ModuleState_msDocs = dtb__297 } -> dtb__295
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vunac/Driver/Iface.vuna"
let v_msDefLocs = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__298; f_ModuleState_msPackage = dtb__299; f_ModuleState_msSource = dtb__300; f_ModuleState_msIfaceHash = dtb__301; f_ModuleState_msDepHashes = dtb__302; f_ModuleState_msImports = dtb__303; f_ModuleState_msImplicitImports = dtb__304; f_ModuleState_msExports = dtb__305; f_ModuleState_msFixities = dtb__306; f_ModuleState_msMacros = dtb__307; f_ModuleState_msRecords = dtb__308; f_ModuleState_msPrepared = dtb__309; f_ModuleState_msCached = dtb__310; f_ModuleState_msDefLocs = dtb__311; f_ModuleState_msDocs = dtb__312 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vunac/Driver/Iface.vuna"
let v_msDocs = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__313; f_ModuleState_msPackage = dtb__314; f_ModuleState_msSource = dtb__315; f_ModuleState_msIfaceHash = dtb__316; f_ModuleState_msDepHashes = dtb__317; f_ModuleState_msImports = dtb__318; f_ModuleState_msImplicitImports = dtb__319; f_ModuleState_msExports = dtb__320; f_ModuleState_msFixities = dtb__321; f_ModuleState_msMacros = dtb__322; f_ModuleState_msRecords = dtb__323; f_ModuleState_msPrepared = dtb__324; f_ModuleState_msCached = dtb__325; f_ModuleState_msDefLocs = dtb__326; f_ModuleState_msDocs = dtb__327 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vunac/Driver/Iface.vuna"
let v_oiDef = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__328; f_OwnerIndex_oiData = dtb__329; f_OwnerIndex_oiCtor = dtb__330; f_OwnerIndex_oiKnown = dtb__331 } -> dtb__328
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vunac/Driver/Iface.vuna"
let v_oiData = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__332; f_OwnerIndex_oiData = dtb__333; f_OwnerIndex_oiCtor = dtb__334; f_OwnerIndex_oiKnown = dtb__335 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 503 "Vunac/Driver/Iface.vuna"
let v_oiCtor = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__336; f_OwnerIndex_oiData = dtb__337; f_OwnerIndex_oiCtor = dtb__338; f_OwnerIndex_oiKnown = dtb__339 } -> dtb__338
  | _ -> failwith "DT: impossible branch"
))

# 504 "Vunac/Driver/Iface.vuna"
let v_oiKnown = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__340; f_OwnerIndex_oiData = dtb__341; f_OwnerIndex_oiCtor = dtb__342; f_OwnerIndex_oiKnown = dtb__343 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vunac/Driver/Iface.vuna"
let v_ppSols = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__344; f_ProgParts_ppDatas = dtb__345; f_ProgParts_ppDefs = dtb__346; f_ProgParts_ppGlobals = dtb__347; f_ProgParts_ppInsts = dtb__348; f_ProgParts_ppClasses = dtb__349 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vunac/Driver/Iface.vuna"
let v_ppDatas = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__350; f_ProgParts_ppDatas = dtb__351; f_ProgParts_ppDefs = dtb__352; f_ProgParts_ppGlobals = dtb__353; f_ProgParts_ppInsts = dtb__354; f_ProgParts_ppClasses = dtb__355 } -> dtb__351
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vunac/Driver/Iface.vuna"
let v_ppDefs = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__356; f_ProgParts_ppDatas = dtb__357; f_ProgParts_ppDefs = dtb__358; f_ProgParts_ppGlobals = dtb__359; f_ProgParts_ppInsts = dtb__360; f_ProgParts_ppClasses = dtb__361 } -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 575 "Vunac/Driver/Iface.vuna"
let v_ppGlobals = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__362; f_ProgParts_ppDatas = dtb__363; f_ProgParts_ppDefs = dtb__364; f_ProgParts_ppGlobals = dtb__365; f_ProgParts_ppInsts = dtb__366; f_ProgParts_ppClasses = dtb__367 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vunac/Driver/Iface.vuna"
let v_ppInsts = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__368; f_ProgParts_ppDatas = dtb__369; f_ProgParts_ppDefs = dtb__370; f_ProgParts_ppGlobals = dtb__371; f_ProgParts_ppInsts = dtb__372; f_ProgParts_ppClasses = dtb__373 } -> dtb__372
  | _ -> failwith "DT: impossible branch"
))

# 577 "Vunac/Driver/Iface.vuna"
let v_ppClasses = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__374; f_ProgParts_ppDatas = dtb__375; f_ProgParts_ppDefs = dtb__376; f_ProgParts_ppGlobals = dtb__377; f_ProgParts_ppInsts = dtb__378; f_ProgParts_ppClasses = dtb__379 } -> dtb__379
  | _ -> failwith "DT: impossible branch"
))
