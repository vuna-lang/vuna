open Vuna_runtime
type t_SourceInfo = { f_SourceInfo_siPath : string; f_SourceInfo_siHash : string; f_SourceInfo_siMtime : int; f_SourceInfo_siSize : int }
and t_ModuleState = { f_ModuleState_msName : string; f_ModuleState_msPackage : string; f_ModuleState_msSource : t_SourceInfo; f_ModuleState_msIfaceHash : string; f_ModuleState_msDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ModuleState_msImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_ModuleState_msImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_ModuleState_msExports : Loader_dModules.t_ExportEntry B_dData_dList.t_List; f_ModuleState_msFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_ModuleState_msRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_ModuleState_msPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_ModuleState_msCached : Driver_dCache.t_CachedProgram; f_ModuleState_msDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List }
and t_CanonState = { f_CanonState_csNext : int; f_CanonState_csMap : (int, int) B_dContainer_dHashMap.t_HashMap }
and t_OwnerIndex = { f_OwnerIndex_oiDef : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiData : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiCtor : (string, string) B_dContainer_dHashMap.t_HashMap; f_OwnerIndex_oiKnown : string B_dData_dList.t_List }
and t_ProgParts = { f_ProgParts_ppSols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppDatas : (string, Elab_dTypes.t_DtData B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppDefs : (string, Elab_dTypes.t_DtDef B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppGlobals : (string, (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppInsts : (string, Elab_dTypes.t_DtInst B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_ProgParts_ppClasses : (string, Elab_dTypes.t_DtClass B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap }

# 92 "Vuna/Compiler/Driver/Iface.vuna"
let v_siPathOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siPath)

# 95 "Vuna/Compiler/Driver/Iface.vuna"
let v_siHashOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siHash)

# 98 "Vuna/Compiler/Driver/Iface.vuna"
let v_siMtimeOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siMtime)

# 101 "Vuna/Compiler/Driver/Iface.vuna"
let v_siSizeOf = (fun (s : t_SourceInfo) -> (s).f_SourceInfo_siSize)

# 104 "Vuna/Compiler/Driver/Iface.vuna"
let v_msNameOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msName)

# 107 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPackageOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msPackage)

# 110 "Vuna/Compiler/Driver/Iface.vuna"
let v_msCachedOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msCached)

# 113 "Vuna/Compiler/Driver/Iface.vuna"
let v_msIfaceHashOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msIfaceHash)

# 116 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDepHashesOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDepHashes)

# 119 "Vuna/Compiler/Driver/Iface.vuna"
let v_msSourceOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msSource)

# 122 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msImports)

# 125 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImplicitImportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msImplicitImports)

# 128 "Vuna/Compiler/Driver/Iface.vuna"
let v_msExportsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msExports)

# 131 "Vuna/Compiler/Driver/Iface.vuna"
let v_msFixitiesOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msFixities)

# 135 "Vuna/Compiler/Driver/Iface.vuna"
let v_msRecordsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msRecords)

# 138 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPreparedOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msPrepared)

# 143 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDefLocsOf = (fun (m : t_ModuleState) -> (m).f_ModuleState_msDefLocs)

# 194 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_lookupDefLoc = (fun (mc0 : string) (mc1 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | { B_dData_dPair.f_Pair_first = dtb__2; B_dData_dPair.f_Pair_second = dtb__3 } -> (match dtb__3 with
  | { B_dData_dPair.f_Pair_first = dtb__4; B_dData_dPair.f_Pair_second = dtb__5 } -> (if (mc0 = dtb__2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__4; B_dData_dPair.f_Pair_second = dtb__5 })) else ((v_lookupDefLoc mc0) dtb__1))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpansDef = (fun (locs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> d
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = ((v_lookupDefLoc (Elab_dTypes.v_dtDefName d)) locs) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (match dtb__7 with
  | { B_dData_dPair.f_Pair_first = dtb__8; B_dData_dPair.f_Pair_second = dtb__9 } -> (let sp = (B_dData_dMaybe.C_Maybe_Just ({ Base_dSource.f_Span_spanFile = dtb__8; Base_dSource.f_Span_spanStartLine = dtb__9; Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = dtb__9; Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })) in (match d with
  | Elab_dTypes.C_DtDef_DtDef (dtb__10, dtb__11, dtb__12, dtb__13) -> (Elab_dTypes.C_DtDef_DtDef (dtb__10, dtb__11, dtb__12, sp))
  | Elab_dTypes.C_DtDef_DtAxiom (dtb__14, dtb__15, dtb__16) -> (Elab_dTypes.C_DtDef_DtAxiom (dtb__14, dtb__15, sp))
  | Elab_dTypes.C_DtDef_DtExtern (dtb__17, dtb__18, dtb__19, dtb__20) -> (Elab_dTypes.C_DtDef_DtExtern (dtb__17, dtb__18, dtb__19, sp))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpansState = (fun (mi : t_ModuleState) -> (let cp = (mi).f_ModuleState_msCached in (let cp2 = { Driver_dCache.f_CachedProgram_cachedDatas = (Driver_dCache.v_cachedDatas cp); Driver_dCache.f_CachedProgram_cachedDefs = ((B_dData_dList.v_map (v_restoreDefLocsSpansDef (mi).f_ModuleState_msDefLocs)) (Driver_dCache.v_cachedDefs cp)); Driver_dCache.f_CachedProgram_cachedGlobals = (Driver_dCache.v_cachedGlobals cp); Driver_dCache.f_CachedProgram_cachedInsts = (Driver_dCache.v_cachedInsts cp); Driver_dCache.f_CachedProgram_cachedClasses = (Driver_dCache.v_cachedClasses cp); Driver_dCache.f_CachedProgram_cachedOpaque = (Driver_dCache.v_cachedOpaque cp) } in { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = cp2; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs })))

# 149 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpans = (fun (ifaces : t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_map v_restoreDefLocsSpansState) ifaces))

# 199 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocOf = (fun (norm : (string) -> string) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (norm (dtb__21).Base_dSource.f_Span_spanFile); B_dData_dPair.f_Pair_second = (dtb__21).Base_dSource.f_Span_spanStartLine } }))
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocsOfDefs = (fun (norm : (string) -> string) (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy (fun (a : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (b : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dPair.v_firstOf (Obj.magic a))) (B_dData_dPair.v_firstOf (Obj.magic b))))) ((B_dData_dList.v_mapMaybe (v_defLocOf norm)) ds)))

# 213 "Vuna/Compiler/Driver/Iface.vuna"
let v_preparedForModule = (fun (m : Loader_dModules.t_Module) -> (Driver_dOwner.v_moduleTerminationContext (Loader_dModules.v_moduleDeclsOf m)))

# 224 "Vuna/Compiler/Driver/Iface.vuna"
let v_setPrepared = (fun (prepared : Frontend_dAst.t_Decl B_dData_dList.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = prepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = (mi).f_ModuleState_msDefLocs })

# 242 "Vuna/Compiler/Driver/Iface.vuna"
let v_setDefLocs = (fun (locs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mi : t_ModuleState) -> { f_ModuleState_msName = (mi).f_ModuleState_msName; f_ModuleState_msPackage = (mi).f_ModuleState_msPackage; f_ModuleState_msSource = (mi).f_ModuleState_msSource; f_ModuleState_msIfaceHash = (mi).f_ModuleState_msIfaceHash; f_ModuleState_msDepHashes = (mi).f_ModuleState_msDepHashes; f_ModuleState_msImports = (mi).f_ModuleState_msImports; f_ModuleState_msImplicitImports = (mi).f_ModuleState_msImplicitImports; f_ModuleState_msExports = (mi).f_ModuleState_msExports; f_ModuleState_msFixities = (mi).f_ModuleState_msFixities; f_ModuleState_msRecords = (mi).f_ModuleState_msRecords; f_ModuleState_msPrepared = (mi).f_ModuleState_msPrepared; f_ModuleState_msCached = (mi).f_ModuleState_msCached; f_ModuleState_msDefLocs = locs })

# 259 "Vuna/Compiler/Driver/Iface.vuna"
let v_hasLocName = (fun (names : string B_dData_dList.t_List) (p : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf p)) names))

# 266 "Vuna/Compiler/Driver/Iface.vuna"
let v_mergeDefLocsFrom = (fun (mc0 : t_ModuleState B_dData_dMaybe.t_Maybe) (mc1 : t_ModuleState) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (if ((B_dData_dList.v_length (mc1).f_ModuleState_msDefLocs) > 0) then mc1 else (let names = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs (mc1).f_ModuleState_msCached)) in (let kept = ((B_dData_dList.v_filter (v_hasLocName names)) (dtb__22).f_ModuleState_msDefLocs) in (if ((B_dData_dList.v_length kept) = 0) then mc1 else ((v_setDefLocs kept) mc1)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceHashVersion = "vuna-iface-hash 16 (canonical Nat literal)"

# 289 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashTextStrong = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 293 "Vuna/Compiler/Driver/Iface.vuna"
let v_shaText = (fun (s : string) -> (Base_dHash.v_digestHex (Base_dHash.v_digestOfString s)))

# 298 "Vuna/Compiler/Driver/Iface.vuna"
let v_payloadDigest = (fun (s : string) -> (Base_dHash.v_contentAddress s))

# 302 "Vuna/Compiler/Driver/Iface.vuna"
let v_partOf = (fun (s : string) -> (B_dData_dList.C_List__x58__x58_ ((string_of_int (String.length s)), (B_dData_dList.C_List__x58__x58_ (":", (B_dData_dList.C_List__x58__x58_ (s, B_dData_dList.C_List_Nil)))))))

# 309 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_flatParts = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> ((B_dData_dList.v_append (v_partOf dtb__23)) (v_flatParts dtb__24))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Driver/Iface.vuna"
let v_digestParts = (fun (ps : string B_dData_dList.t_List) -> (v_shaText (B_dData_dList.dtp_concatMany (v_flatParts ps))))

# 314 "Vuna/Compiler/Driver/Iface.vuna"
let v_depMissingHash = "missing"

# 321 "Vuna/Compiler/Driver/Iface.vuna"
let v_sortTextPairs = (fun ps -> ((B_dData_dSort.v_sortBy (fun a b -> (((B_dClass_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u771918f7a616b309_uString) (B_dData_dPair.v_firstOf (Obj.magic a))) (B_dData_dPair.v_firstOf (Obj.magic b))))) ps))

# 324 "Vuna/Compiler/Driver/Iface.vuna"
let v_sortByText = (fun key xs -> ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (v_sortTextPairs ((B_dData_dList.v_map (fun x -> { B_dData_dPair.f_Pair_first = (key x); B_dData_dPair.f_Pair_second = x })) xs))))

# 334 "Vuna/Compiler/Driver/Iface.vuna"
let v_canonStateEmpty = { f_CanonState_csNext = 0; f_CanonState_csMap = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 337 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_canonTerm = (fun (mc0 : t_CanonState) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__25, dtb__26, dtb__27) -> (let pc = ((v_canonTerm mc0) dtb__25) in (let pt = ((v_canonTerm (B_dData_dPair.v_secondOf pc)) dtb__26) in (let pe = ((v_canonTerm (B_dData_dPair.v_secondOf pt)) dtb__27) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf ((B_dData_dPair.v_firstOf pc), (B_dData_dPair.v_firstOf pt), (B_dData_dPair.v_firstOf pe))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pe) })))
  | Core_dTerm.C_Term_TCase (dtb__28, dtb__29) -> (let ps = ((v_canonTerm mc0) dtb__28) in (let pa = ((v_canonAlts (B_dData_dPair.v_secondOf ps)) dtb__29) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TCase ((B_dData_dPair.v_firstOf ps), (B_dData_dPair.v_firstOf pa))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pa) }))
  | Core_dTerm.C_Term_TRecord (dtb__30, dtb__31) -> (let pr = ((v_canonArgs mc0) dtb__31) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TRecord (dtb__30, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) })
  | Core_dTerm.C_Term_TMk (dtb__32, dtb__33) -> (let pr = ((v_canonArgs mc0) dtb__33) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMk (dtb__32, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) })
  | Core_dTerm.C_Term_TCon (dtb__34, dtb__35) -> (let pr = ((v_canonArgs mc0) dtb__35) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TCon (dtb__34, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) })
  | Core_dTerm.C_Term_TApp (dtb__36, dtb__37, dtb__38) -> (let pf = ((v_canonTerm mc0) dtb__36) in (let pa = ((v_canonTerm (B_dData_dPair.v_secondOf pf)) dtb__37) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((B_dData_dPair.v_firstOf pf), (B_dData_dPair.v_firstOf pa), dtb__38)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pa) }))
  | Core_dTerm.C_Term_TLam (dtb__39, dtb__40, dtb__41, dtb__42, dtb__43) -> (let pb = ((v_canonTerm mc0) dtb__43) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TLam (dtb__39, dtb__40, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (B_dData_dPair.v_firstOf pb))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pb) })
  | Core_dTerm.C_Term_TPi (dtb__44, dtb__45, dtb__46, dtb__47, dtb__48) -> (let pd = ((v_canonTerm mc0) dtb__47) in (let pc = ((v_canonTerm (B_dData_dPair.v_secondOf pd)) dtb__48) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TPi (dtb__44, dtb__45, dtb__46, (B_dData_dPair.v_firstOf pd), (B_dData_dPair.v_firstOf pc))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pc) }))
  | Core_dTerm.C_Term_TMeta (dtb__49) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) dtb__49) (mc0).f_CanonState_csMap) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta (dtb__50)); B_dData_dPair.f_Pair_second = mc0 }
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta ((mc0).f_CanonState_csNext)); B_dData_dPair.f_Pair_second = { f_CanonState_csNext = ((mc0).f_CanonState_csNext + 1); f_CanonState_csMap = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) dtb__49) (mc0).f_CanonState_csNext) (mc0).f_CanonState_csMap) } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc0 }
))
# 381 "Vuna/Compiler/Driver/Iface.vuna"
and v_canonArgs = (fun (mc0 : t_CanonState) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match dtb__51 with
  | { B_dData_dPair.f_Pair_first = dtb__53; B_dData_dPair.f_Pair_second = dtb__54 } -> (let pt = ((v_canonTerm mc0) dtb__53) in (let pr = ((v_canonArgs (B_dData_dPair.v_secondOf pt)) dtb__52) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf pt); B_dData_dPair.f_Pair_second = dtb__54 }, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc0 }
  | _ -> failwith "DT: impossible branch"
))
# 389 "Vuna/Compiler/Driver/Iface.vuna"
and v_canonAlts = (fun (mc0 : t_CanonState) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__55 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__57; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__58; Core_dTerm.f_CaseAlt_caseAltBody = dtb__59 } -> (let pb = ((v_canonTerm mc0) dtb__59) in (let pr = ((v_canonAlts (B_dData_dPair.v_secondOf pb)) dtb__56) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__57; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__58; Core_dTerm.f_CaseAlt_caseAltBody = (B_dData_dPair.v_firstOf pb) }, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Driver/Iface.vuna"
let v_canonTermTop = (fun (t : Core_dTerm.t_Term) -> (B_dData_dPair.v_firstOf ((v_canonTerm v_canonStateEmpty) t)))

# 400 "Vuna/Compiler/Driver/Iface.vuna"
let v_canonMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dMaybe.C_Maybe_Just ((v_canonTermTop dtb__60)))
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Driver/Iface.vuna"
let v_encDefView = (fun (mc0 : (string, (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__61; B_dData_dPair.f_Pair_second = dtb__62 } -> (match dtb__62 with
  | { B_dData_dPair.f_Pair_first = dtb__63; B_dData_dPair.f_Pair_second = dtb__64 } -> ((Base_dBytes.v_encStr dtb__61) ((Core_dCanonical.v_encTerm dtb__63) (((Base_dBytes.v_encMaybe Core_dCanonical.v_encTerm) dtb__64) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDefView = (fun (names : string B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (let name = (Elab_dTypes.v_dtDefName d) in (let body = (if ((B_dData_dList.v_memName name) names) then B_dData_dMaybe.C_Maybe_Nothing else (Elab_dTypes.v_dtDefBody d)) in { B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (v_canonTermTop (Elab_dTypes.v_dtDefType d)); B_dData_dPair.f_Pair_second = (v_canonMaybe body) } })))

# 419 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDefs = (fun (names : string B_dData_dList.t_List) (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList v_encDefView)) ((v_sortByText (fun (p : (string, (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic p)))) ((B_dData_dList.v_map (v_hashDefView names)) ds)))))

# 424 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOpaque = (fun (names : string B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Base_dBytes.v_encStr)) ((v_sortByText (fun (n : string) -> n)) names))))

# 428 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDatas = (fun (ds : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encDtData)) ((v_sortByText (fun (d : Elab_dTypes.t_DtData) -> (Elab_dTypes.v_dtDataName d))) ds))))

# 431 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashInsts = (fun (is : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encDtInstSem)) ((v_sortByText Elab_dTypes.v_dtInstKey) is))))

# 434 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashClasses = (fun (cs : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encDtClassSem)) ((v_sortByText (fun (c : Elab_dTypes.t_DtClass) -> (Elab_dTypes.v_dtClassName c))) cs))))

# 439 "Vuna/Compiler/Driver/Iface.vuna"
let v_encGlobal = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__65; B_dData_dPair.f_Pair_second = dtb__66 } -> ((Base_dBytes.v_encStr dtb__65) ((Core_dCanonical.v_encTerm dtb__66) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList v_encGlobal)) ((v_sortByText (fun (p : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic p)))) gs))))

# 446 "Vuna/Compiler/Driver/Iface.vuna"
let v_exportKeyOf = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 449 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashExports = (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encExportEntry)) ((v_sortByText v_exportKeyOf) es))))

# 453 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashFixities = (fun (fs : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encFixity)) fs)))

# 457 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashRecords = (fun (recs : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encRecordMeta)) recs)))

# 461 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashImports = (fun (is : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encImport)) is)))

# 465 "Vuna/Compiler/Driver/Iface.vuna"
let v_moduleHashes = (fun (name : string) (pkg : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicitImports : Frontend_dAst.t_Import B_dData_dList.t_List) (fixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (exports : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (cp : Driver_dCache.t_CachedProgram) -> (let opaqueNames = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) (Driver_dCache.v_cachedOpaqueOf cp)) in (let im = (v_hashImports imports) in (let imi = (v_hashImports implicitImports) in (let fx = (v_hashFixities fixities) in (let re = (v_hashRecords records) in (let ex = (v_hashExports exports) in (let da = (v_hashDatas (Driver_dCache.v_cachedDatas cp)) in (let gl = (v_hashGlobals (Driver_dCache.v_cachedGlobals cp)) in (let inst = (v_hashInsts (Driver_dCache.v_cachedInsts cp)) in (let cl = (v_hashClasses (Driver_dCache.v_cachedClasses cp)) in (let op = (v_hashOpaque (Driver_dCache.v_cachedOpaqueOf cp)) in (let defsIface = ((v_hashDefs opaqueNames) (Driver_dCache.v_cachedDefs cp)) in (v_digestParts (B_dData_dList.C_List__x58__x58_ (v_ifaceHashVersion, (B_dData_dList.C_List__x58__x58_ (name, (B_dData_dList.C_List__x58__x58_ (pkg, (B_dData_dList.C_List__x58__x58_ (im, (B_dData_dList.C_List__x58__x58_ (imi, (B_dData_dList.C_List__x58__x58_ (fx, (B_dData_dList.C_List__x58__x58_ (re, (B_dData_dList.C_List__x58__x58_ (da, (B_dData_dList.C_List__x58__x58_ (defsIface, (B_dData_dList.C_List__x58__x58_ (gl, (B_dData_dList.C_List__x58__x58_ (inst, (B_dData_dList.C_List__x58__x58_ (cl, (B_dData_dList.C_List__x58__x58_ (ex, (B_dData_dList.C_List__x58__x58_ (op, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))

# 482 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOfIface = (fun (m : t_ModuleState) -> ((((((((v_moduleHashes (v_msNameOf m)) (v_msPackageOf m)) (v_msImportsOf m)) (v_msImplicitImportsOf m)) (v_msFixitiesOf m)) (v_msRecordsOf m)) (v_msExportsOf m)) (v_msCachedOf m)))

# 505 "Vuna/Compiler/Driver/Iface.vuna"
let v_tblOwner = (fun (t : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) t))

# 508 "Vuna/Compiler/Driver/Iface.vuna"
let v_prefixOwner = (fun (knownModules : string B_dData_dList.t_List) (name : string) -> (let prefix = (Driver_dOwner.v_modulePrefixOfName name) in (if ((B_dData_dList.v_memName prefix) knownModules) then (B_dData_dMaybe.C_Maybe_Just (prefix)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 514 "Vuna/Compiler/Driver/Iface.vuna"
let v_defOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiDef) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__67))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dSource.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vuna/Compiler/Driver/Iface.vuna"
let v_dataOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiData) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (dtb__68))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dSource.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_ctorFamilyPairs = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName c); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtDataName dtb__69) })) (Elab_dTypes.v_dtDataCtors dtb__69))) (v_ctorFamilyPairs dtb__70))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Driver/Iface.vuna"
let v_ctorOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiCtor) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> ((v_dataOwnerOf oi) dtb__71)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vuna/Compiler/Driver/Iface.vuna"
let v_statePreludeNames = ((B_dData_dList.v_append Elab_dPrelude.v_preludeNames) Base_dIntrinsics.v_internalIntrinsicNames)

# 545 "Vuna/Compiler/Driver/Iface.vuna"
let v_globalOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (if ((B_dData_dList.v_memName name) v_statePreludeNames) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (B_dData_dMaybe.C_Maybe_Just (dtb__72))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (B_dData_dMaybe.C_Maybe_Just (dtb__73))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 557 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownerIndexOf = (fun (meta : Driver_dOwner.t_SplitMeta) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> { f_OwnerIndex_oiDef = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (meta).Driver_dOwner.f_SplitMeta_smDefOwners); f_OwnerIndex_oiData = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (meta).Driver_dOwner.f_SplitMeta_smDataOwners); f_OwnerIndex_oiCtor = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_ctorFamilyPairs datas)); f_OwnerIndex_oiKnown = (meta).Driver_dOwner.f_SplitMeta_smKnownModules })

# 588 "Vuna/Compiler/Driver/Iface.vuna"
let v_bucketOf = (fun (name : string) tbl -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> dtb__74
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_partitionByOwnerGo = (fun mc0 mc1 mc2 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match (mc0 dtb__75) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_partitionByOwnerGo mc0) dtb__76) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (((v_partitionByOwnerGo mc0) dtb__76) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__77) (B_dData_dList.C_List__x58__x58_ (dtb__75, ((v_bucketOf dtb__77) mc2)))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Compiler/Driver/Iface.vuna"
let v_reverseBucket = (fun mc0 -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__78; B_dData_dPair.f_Pair_second = dtb__79 } -> { B_dData_dPair.f_Pair_first = dtb__78; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse dtb__79) }
  | _ -> failwith "DT: impossible branch"
))

# 594 "Vuna/Compiler/Driver/Iface.vuna"
let v_reverseBuckets = (fun tbl -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map v_reverseBucket) (B_dContainer_dHashMap.v_toList tbl))))

# 578 "Vuna/Compiler/Driver/Iface.vuna"
let v_partitionByOwner = (fun ownerOf xs -> (v_reverseBuckets (((v_partitionByOwnerGo ownerOf) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil))))

# 600 "Vuna/Compiler/Driver/Iface.vuna"
let v_progPartsOf = (fun (oi : t_OwnerIndex) (prog : Elab_dTypes.t_DtProgram) -> { f_ProgParts_ppSols = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) (Elab_dTypes.v_dtProgSols prog)); f_ProgParts_ppDatas = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtData) -> ((v_dataOwnerOf oi) (Elab_dTypes.v_dtDataName d)))) (Elab_dTypes.v_dtProgDatas prog)); f_ProgParts_ppDefs = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtDef) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtDefName d)))) (Elab_dTypes.v_dtProgDefs prog)); f_ProgParts_ppGlobals = ((v_partitionByOwner (fun (p : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> ((v_globalOwnerOf oi) (B_dData_dPair.v_firstOf (Obj.magic p))))) (Elab_dTypes.v_dtProgGlobals prog)); f_ProgParts_ppInsts = ((v_partitionByOwner (fun (i : Elab_dTypes.t_DtInst) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtInstSym i)))) (Elab_dTypes.v_dtProgInsts prog)); f_ProgParts_ppClasses = ((v_partitionByOwner (fun (c : Elab_dTypes.t_DtClass) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtClassName c)))) (Elab_dTypes.v_dtProgClasses prog)) })

# 612 "Vuna/Compiler/Driver/Iface.vuna"
let v_cpOfModule = (fun (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (mod_ : string) (opaqueNames : string B_dData_dList.t_List) -> (let datas = ((v_bucketOf mod_) (parts).f_ProgParts_ppDatas) in (let defs = ((v_bucketOf mod_) (parts).f_ProgParts_ppDefs) in (let globals = ((v_bucketOf mod_) (parts).f_ProgParts_ppGlobals) in (let insts = ((v_bucketOf mod_) (parts).f_ProgParts_ppInsts) in (let classes = ((v_bucketOf mod_) (parts).f_ProgParts_ppClasses) in (let slice = { Elab_dTypes.f_DtProgram_dtProgDatas = datas; Elab_dTypes.f_DtProgram_dtProgDefs = defs; Elab_dTypes.f_DtProgram_dtProgGoals = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = globals; Elab_dTypes.f_DtProgram_dtProgInsts = insts; Elab_dTypes.f_DtProgram_dtProgClasses = classes; Elab_dTypes.f_DtProgram_dtProgNext = 0; Elab_dTypes.f_DtProgram_dtProgDepths = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgWarnings = B_dData_dList.C_List_Nil } in ((Driver_dCache.v_withCachedOpaque opaqueNames) ((Driver_dCache.v_cachedOfProgramWith (parts).f_ProgParts_ppSols) slice)))))))))

# 623 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_sourceOf = (fun (mc0 : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (match dtb__80 with
  | { B_dData_dPair.f_Pair_first = dtb__82; B_dData_dPair.f_Pair_second = dtb__83 } -> (if (dtb__82 = mc1) then dtb__83 else ((v_sourceOf dtb__81) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { f_SourceInfo_siPath = ""; f_SourceInfo_siHash = ""; f_SourceInfo_siMtime = 0; f_SourceInfo_siSize = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 627 "Vuna/Compiler/Driver/Iface.vuna"
let v_importNameOf = (fun (imp : Frontend_dAst.t_Import) -> (imp).Frontend_dAst.f_Import_importName)

# 630 "Vuna/Compiler/Driver/Iface.vuna"
let v_importNamesOfModule = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_importNameOf) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 635 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_hasMissingDep = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__84 with
  | { B_dData_dPair.f_Pair_first = dtb__86; B_dData_dPair.f_Pair_second = dtb__87 } -> (if (dtb__87 = v_depMissingHash) then true else (v_hasMissingDep dtb__85))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOfImportName = (fun (tbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (name : string) -> (match ((B_dData_dList.v_lookupPair name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> dtb__88
  | B_dData_dMaybe.C_Maybe_Nothing -> v_depMissingHash
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Driver/Iface.vuna"
let v_depHashesOf = (fun (tbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = ((v_hashOfImportName tbl) n) })) (v_importNamesOfModule m)))

# 656 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_cleanStateOf = (fun (mc0 : t_ModuleState B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (if ((v_msNameOf dtb__89) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__89)) else ((v_cleanStateOf dtb__90) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vuna/Compiler/Driver/Iface.vuna"
let v_unitOwnersOfModuleWith = (fun (ifaces : t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_cleanStateOf ifaces) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (v_msCachedOf dtb__91))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Compiler/Driver/Iface.vuna"
let v_mkStateBase = (fun (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : t_ModuleState B_dData_dList.t_List) (norm : (string) -> string) (m : Loader_dModules.t_Module) -> (match ((v_cleanStateOf clean) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> dtb__92
  | B_dData_dMaybe.C_Maybe_Nothing -> (let name = (Loader_dModules.v_moduleNameOf m) in (let cp = ((((v_cpOfModule parts) prog) name) (Loader_dModules.v_moduleOpaqueOf m)) in (let records = (Elab_dRecords.v_recordsOfDecls (m).Loader_dModules.f_Module_moduleDeclsOf) in (let h = ((((((((v_moduleHashes name) pkg) (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf) (m).Loader_dModules.f_Module_moduleFixitiesOf) records) (m).Loader_dModules.f_Module_moduleExportsOf) cp) in { f_ModuleState_msName = name; f_ModuleState_msPackage = pkg; f_ModuleState_msSource = ((v_sourceOf sources) name); f_ModuleState_msIfaceHash = h; f_ModuleState_msDepHashes = B_dData_dList.C_List_Nil; f_ModuleState_msImports = (m).Loader_dModules.f_Module_moduleImportsOf; f_ModuleState_msImplicitImports = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; f_ModuleState_msExports = (m).Loader_dModules.f_Module_moduleExportsOf; f_ModuleState_msFixities = (m).Loader_dModules.f_Module_moduleFixitiesOf; f_ModuleState_msRecords = records; f_ModuleState_msPrepared = B_dData_dList.C_List_Nil; f_ModuleState_msCached = cp; f_ModuleState_msDefLocs = ((v_defLocsOfDefs norm) (Driver_dCache.v_cachedDefs cp)) }))))
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Driver/Iface.vuna"
let v_finishState = (fun (tbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : t_ModuleState B_dData_dList.t_List) (m : Loader_dModules.t_Module) (mi : t_ModuleState) -> (match ((v_cleanStateOf clean) (v_msNameOf mi)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> dtb__93
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_ModuleState_msName = (v_msNameOf mi); f_ModuleState_msPackage = (v_msPackageOf mi); f_ModuleState_msSource = (v_msSourceOf mi); f_ModuleState_msIfaceHash = (v_msIfaceHashOf mi); f_ModuleState_msDepHashes = ((v_depHashesOf tbl) m); f_ModuleState_msImports = (v_msImportsOf mi); f_ModuleState_msImplicitImports = (v_msImplicitImportsOf mi); f_ModuleState_msExports = (v_msExportsOf mi); f_ModuleState_msFixities = (v_msFixitiesOf mi); f_ModuleState_msRecords = (v_msRecordsOf mi); f_ModuleState_msPrepared = (v_msPreparedOf mi); f_ModuleState_msCached = (v_msCachedOf mi); f_ModuleState_msDefLocs = (v_msDefLocsOf mi) }
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_preparedStates = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : t_ModuleState B_dData_dList.t_List) (mc2 : (Loader_dModules.t_Module, t_ModuleState) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { B_dData_dPair.f_Pair_first = dtb__96; B_dData_dPair.f_Pair_second = dtb__97 } -> ((Base_dCommon.v_bind (v_preparedForModule dtb__96)) (fun (prep : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_preparedStates mc0) mc1) dtb__95)) (fun (tail : t_ModuleState B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_setPrepared prep) ((((v_finishState mc0) mc1) dtb__96) dtb__97)), tail))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 719 "Vuna/Compiler/Driver/Iface.vuna"
let v_statesGo = (fun (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (knownDeps : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : t_ModuleState B_dData_dList.t_List) (norm : (string) -> string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> (let built = ((B_dData_dList.v_map (fun (m : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = (((((((v_mkStateBase pkg) parts) prog) sources) clean) norm) m) })) modules) in (let hashes = ((B_dData_dList.v_map (fun (p : (Loader_dModules.t_Module, t_ModuleState) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (v_msNameOf (B_dData_dPair.v_secondOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (v_msIfaceHashOf (B_dData_dPair.v_secondOf (Obj.magic p))) })) built) in (let fullTbl = ((B_dData_dList.v_append knownDeps) hashes) in ((Base_dCommon.v_bind (((v_preparedStates fullTbl) clean) built)) (fun (ifaces : t_ModuleState B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ifaces; B_dData_dPair.f_Pair_second = fullTbl }))))))))

# 734 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownerOfAny = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (B_dData_dMaybe.C_Maybe_Just (dtb__98))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (B_dData_dMaybe.C_Maybe_Just (dtb__99))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 743 "Vuna/Compiler/Driver/Iface.vuna"
let v_coverageIssueOf = (fun (oi : t_OwnerIndex) (ourNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (inherited : (string, bool) B_dContainer_dHashMap.t_HashMap) (merged : (string, bool) B_dContainer_dHashMap.t_HashMap) (prelude : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) prelude) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) inherited) then "" else (match ((v_ownerOfAny oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (if (dtb__100 = Driver_dOwner.v_entryOwner) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__100) ourNames) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) merged) then "" else (String.concat "" ["missing-from-iface "; name; " -> "; dtb__100])) else ""))
  | B_dData_dMaybe.C_Maybe_Nothing -> ("unowned " ^ name)
  | _ -> failwith "DT: impossible branch"
))))

# 754 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_coverageIssueGo = (fun (mc0 : t_OwnerIndex) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (let issue = ((((((v_coverageIssueOf mc0) mc1) mc2) mc3) mc4) dtb__101) in (if (issue = "") then ((((((v_coverageIssueGo mc0) mc1) mc2) mc3) mc4) dtb__102) else issue))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Driver/Iface.vuna"
let v_isSealName = (fun (n : string) -> ((B_dData_dString.v_startsWith "vuna_seal_") n))

# 764 "Vuna/Compiler/Driver/Iface.vuna"
let v_artifactNamesOf = (fun (prog : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (v_isSealName n)))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Elab_dTypes.v_dtProgDatas prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Elab_dTypes.v_dtProgDefs prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Elab_dTypes.v_dtProgClasses prog))) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Elab_dTypes.v_dtProgGlobals prog))))))))

# 771 "Vuna/Compiler/Driver/Iface.vuna"
let v_dataNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp)))

# 774 "Vuna/Compiler/Driver/Iface.vuna"
let v_ctorNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp)))

# 777 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateNamesOf = (fun (m : t_ModuleState) -> (let cp = (v_msCachedOf m) in ((B_dData_dList.v_append (v_dataNamesOf cp)) ((B_dData_dList.v_append (v_ctorNamesOf cp)) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp)))))))))

# 785 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateArtifactNames = (fun (ifaces : t_ModuleState B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_stateNamesOf) ifaces))

# 788 "Vuna/Compiler/Driver/Iface.vuna"
let v_firstCoverageIssue = (fun (oi : t_OwnerIndex) (ourNames : string B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (ifaces : t_ModuleState B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) -> (let merged = (v_stateArtifactNames ifaces) in (let mergedTbl = (B_dContainer_dHashMap.v_ofNames merged) in (let ourTbl = (B_dContainer_dHashMap.v_ofNames ourNames) in (let inhTbl = (B_dContainer_dHashMap.v_ofNames inherited) in (let preludeTbl = (B_dContainer_dHashMap.v_ofNames v_statePreludeNames) in (let issue = ((((((v_coverageIssueGo oi) ourTbl) inhTbl) mergedTbl) preludeTbl) (v_artifactNamesOf prog)) in (if (issue = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (issue))))))))))

# 804 "Vuna/Compiler/Driver/Iface.vuna"
let v_coverageResult = (fun (oi : t_OwnerIndex) (ourNames : string B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (ifaces : t_ModuleState B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) -> (match (((((v_firstCoverageIssue oi) ourNames) inherited) ifaces) prog) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (Base_dDiag.v_icInternal ("iface: " ^ dtb__103))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifaces))
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateOfPackage = (fun (pkg : string) (sources : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (knownDeps : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (clean : t_ModuleState B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map (v_unitOwnersOfModuleWith clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) entryDecls) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in ((Base_dCommon.v_bind ((((((((v_statesGo pkg) parts) prog) sources) knownDeps) clean) norm) ourModules)) (fun (res : (t_ModuleState B_dData_dList.t_List, (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (((((v_coverageResult oi) ourNames) inherited) (B_dData_dPair.v_firstOf res)) prog))))))))))

# 832 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_findNamedModule = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (if ((Loader_dModules.v_moduleNameOf dtb__104) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__104)) else ((v_findNamedModule dtb__105) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Compiler/Driver/Iface.vuna"
let v_sameOwner = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (dtb__106 = mc0)
  | _ -> failwith "DT: impossible branch"
))

# 843 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownedByModule = (fun (oi : t_OwnerIndex) (name : string) (artifact : string) -> ((v_sameOwner name) ((v_globalOwnerOf oi) artifact)))

# 852 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_allOwnedPresent = (fun (mc0 : t_OwnerIndex) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (let skip = (if ((B_dData_dList.v_memName dtb__107) mc1) then true else (B_dData_dBool.v_not (((v_ownedByModule mc0) mc2) dtb__107))) in (if skip then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__108) mc4) else (if ((B_dData_dList.v_memName dtb__107) mc4) then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__108) mc4) else false)))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vuna/Compiler/Driver/Iface.vuna"
let v_moduleCoverageOk = (fun (oi : t_OwnerIndex) (inherited : string B_dData_dList.t_List) (name : string) (prog : Elab_dTypes.t_DtProgram) (mi : t_ModuleState) -> (let present = (v_stateNamesOf mi) in (((((v_allOwnedPresent oi) inherited) name) (v_artifactNamesOf prog)) present)))

# 862 "Vuna/Compiler/Driver/Iface.vuna"
let v_stateOfModule = (fun (pkg : string) (si : t_SourceInfo) (knownDeps : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (clean : t_ModuleState B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) (name : string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map (v_unitOwnersOfModuleWith clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) B_dData_dList.C_List_Nil) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let _uourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in (match ((v_findNamedModule ourModules) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["iface: module "; name; " is not part of the checked package"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__109) -> (let mi0 = (((((((v_mkStateBase pkg) parts) prog) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = si }, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) norm) dtb__109) in (let tbl = ((B_dData_dList.v_append knownDeps) ((B_dData_dList.v_map (fun (x : t_ModuleState) -> { B_dData_dPair.f_Pair_first = (v_msNameOf x); B_dData_dPair.f_Pair_second = (v_msIfaceHashOf x) })) ((B_dData_dList.v_append clean) (B_dData_dList.C_List__x58__x58_ (mi0, B_dData_dList.C_List_Nil))))) in (let mi = ((((v_finishState tbl) B_dData_dList.C_List_Nil) dtb__109) mi0) in ((Base_dCommon.v_bind (v_preparedForModule dtb__109)) (fun (prep : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let miP = ((v_setPrepared prep) mi) in (if (((((v_moduleCoverageOk oi) inherited) name) prog) miP) then (Base_dDiag.C_Check_OkC (miP)) else (Base_dDiag.v_icInternal (String.concat "" ["iface: module "; name; " has uncovered artifacts"])))))))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 886 "Vuna/Compiler/Driver/Iface.vuna"
let[@tail_mod_cons] rec v_moduleNamesOf = (fun (mc0 : t_ModuleState B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (B_dData_dList.C_List__x58__x58_ ((v_msNameOf dtb__110), (v_moduleNamesOf dtb__111)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 891 "Vuna/Compiler/Driver/Iface.vuna"
let v_encSourceInfo = (fun (s : t_SourceInfo) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (s).f_SourceInfo_siPath) ((Base_dBytes.v_encStr (s).f_SourceInfo_siHash) ((Base_dBytes.v_encInt (s).f_SourceInfo_siMtime) ((Base_dBytes.v_encInt (s).f_SourceInfo_siSize) acc)))))

# 894 "Vuna/Compiler/Driver/Iface.vuna"
let v_decSourceInfo = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (path : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (hash : string) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decInt (fuel - 1)) b2)) (fun (mtime : int) (b3 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decInt (fuel - 1)) b3)) (fun (size : int) (b4 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { f_SourceInfo_siPath = path; f_SourceInfo_siHash = hash; f_SourceInfo_siMtime = mtime; f_SourceInfo_siSize = size }; B_dData_dPair.f_Pair_second = b4 })))))))))))

# 900 "Vuna/Compiler/Driver/Iface.vuna"
let v_encDepPair = (fun (mc0 : (string, string) B_dData_dPair.t_Pair) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__112; B_dData_dPair.f_Pair_second = dtb__113 } -> ((Base_dBytes.v_encStr dtb__112) ((Base_dBytes.v_encStr dtb__113) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 903 "Vuna/Compiler/Driver/Iface.vuna"
let v_decDepPair = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (n : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (h : string) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = h }; B_dData_dPair.f_Pair_second = b2 })))))))

# 910 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleStatePayload = (fun (m : t_ModuleState) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (m).f_ModuleState_msName) ((Base_dBytes.v_encStr (m).f_ModuleState_msPackage) ((v_encSourceInfo (m).f_ModuleState_msSource) ((Base_dBytes.v_encStr (m).f_ModuleState_msIfaceHash) (((Base_dBytes.v_encList v_encDepPair) (m).f_ModuleState_msDepHashes) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleState_msImports) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleState_msImplicitImports) (((Base_dBytes.v_encList Elab_dCanonical.v_encExportEntry) (m).f_ModuleState_msExports) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encFixity) (m).f_ModuleState_msFixities) (((Base_dBytes.v_encList Elab_dCanonical.v_encRecordMeta) (m).f_ModuleState_msRecords) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encDecl) (m).f_ModuleState_msPrepared) ((Driver_dCache.v_encCachedProgram (m).f_ModuleState_msCached) (((Base_dBytes.v_encList Driver_dCache.v_encDefLoc) (m).f_ModuleState_msDefLocs) acc))))))))))))))

# 917 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleStateAt = v_encModuleStatePayload

# 920 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleState = (fun (m : t_ModuleState) -> ((Base_dBytes.v_encTop v_encModuleStatePayload) m))

# 926 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleStatePayload = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun p1 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dBytes.v_decStr (fuel - 1)) (B_dData_dPair.v_secondOf p1))) (fun p2 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((v_decSourceInfo (fuel - 1)) (B_dData_dPair.v_secondOf p2))) (fun p3 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dBytes.v_decStr (fuel - 1)) (B_dData_dPair.v_secondOf p3))) (fun p4 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList v_decDepPair) (fuel - 1)) (B_dData_dPair.v_secondOf p4))) (fun p5 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dPair.v_secondOf p5))) (fun p6 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dPair.v_secondOf p6))) (fun p7 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Elab_dCanonical.v_decExportEntry) (fuel - 1)) (B_dData_dPair.v_secondOf p7))) (fun p8 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decFixity) (fuel - 1)) (B_dData_dPair.v_secondOf p8))) (fun p9 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Elab_dCanonical.v_decRecordMeta) (fuel - 1)) (B_dData_dPair.v_secondOf p9))) (fun p10 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decDecl) (fuel - 1)) (B_dData_dPair.v_secondOf p10))) (fun p11 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Driver_dCache.v_decCachedProgram (fuel - 1)) (B_dData_dPair.v_secondOf p11))) (fun p12 -> (((B_dClass_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_u36d5386002e94315_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Driver_dCache.v_decDefLoc) (fuel - 1)) (B_dData_dPair.v_secondOf p12))) (fun p13 -> ((B_dClass_dApplicative.v_pure B_dData_dMaybe.v_Applicative_u83f629f6859439d4_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) { B_dData_dPair.f_Pair_first = { f_ModuleState_msName = (B_dData_dPair.v_firstOf p1); f_ModuleState_msPackage = (B_dData_dPair.v_firstOf p2); f_ModuleState_msSource = (B_dData_dPair.v_firstOf p3); f_ModuleState_msIfaceHash = (B_dData_dPair.v_firstOf p4); f_ModuleState_msDepHashes = (B_dData_dPair.v_firstOf p5); f_ModuleState_msImports = (B_dData_dPair.v_firstOf p6); f_ModuleState_msImplicitImports = (B_dData_dPair.v_firstOf p7); f_ModuleState_msExports = (B_dData_dPair.v_firstOf p8); f_ModuleState_msFixities = (B_dData_dPair.v_firstOf p9); f_ModuleState_msRecords = (B_dData_dPair.v_firstOf p10); f_ModuleState_msPrepared = (B_dData_dPair.v_firstOf p11); f_ModuleState_msCached = (B_dData_dPair.v_firstOf p12); f_ModuleState_msDefLocs = (B_dData_dPair.v_firstOf p13) }; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p13) }))))))))))))))))))))))))))))

# 923 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleStateAt = v_decModuleStatePayload

# 945 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleStateComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decModuleStatePayload (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match dtb__114 with
  | { B_dData_dPair.f_Pair_first = dtb__115; B_dData_dPair.f_Pair_second = dtb__116 } -> (if (Base_dBytes.v_curAtEnd dtb__116) then (B_dData_dMaybe.C_Maybe_Just (dtb__115)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 57 "Vuna/Compiler/Driver/Iface.vuna"
let v_siPath = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__117; f_SourceInfo_siHash = dtb__118; f_SourceInfo_siMtime = dtb__119; f_SourceInfo_siSize = dtb__120 } -> dtb__117
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Driver/Iface.vuna"
let v_siHash = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__121; f_SourceInfo_siHash = dtb__122; f_SourceInfo_siMtime = dtb__123; f_SourceInfo_siSize = dtb__124 } -> dtb__122
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Driver/Iface.vuna"
let v_siMtime = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__125; f_SourceInfo_siHash = dtb__126; f_SourceInfo_siMtime = dtb__127; f_SourceInfo_siSize = dtb__128 } -> dtb__127
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Driver/Iface.vuna"
let v_siSize = (fun (p : t_SourceInfo) -> (match p with
  | { f_SourceInfo_siPath = dtb__129; f_SourceInfo_siHash = dtb__130; f_SourceInfo_siMtime = dtb__131; f_SourceInfo_siSize = dtb__132 } -> dtb__132
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Driver/Iface.vuna"
let v_msName = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__133; f_ModuleState_msPackage = dtb__134; f_ModuleState_msSource = dtb__135; f_ModuleState_msIfaceHash = dtb__136; f_ModuleState_msDepHashes = dtb__137; f_ModuleState_msImports = dtb__138; f_ModuleState_msImplicitImports = dtb__139; f_ModuleState_msExports = dtb__140; f_ModuleState_msFixities = dtb__141; f_ModuleState_msRecords = dtb__142; f_ModuleState_msPrepared = dtb__143; f_ModuleState_msCached = dtb__144; f_ModuleState_msDefLocs = dtb__145 } -> dtb__133
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPackage = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__146; f_ModuleState_msPackage = dtb__147; f_ModuleState_msSource = dtb__148; f_ModuleState_msIfaceHash = dtb__149; f_ModuleState_msDepHashes = dtb__150; f_ModuleState_msImports = dtb__151; f_ModuleState_msImplicitImports = dtb__152; f_ModuleState_msExports = dtb__153; f_ModuleState_msFixities = dtb__154; f_ModuleState_msRecords = dtb__155; f_ModuleState_msPrepared = dtb__156; f_ModuleState_msCached = dtb__157; f_ModuleState_msDefLocs = dtb__158 } -> dtb__147
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Iface.vuna"
let v_msSource = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__159; f_ModuleState_msPackage = dtb__160; f_ModuleState_msSource = dtb__161; f_ModuleState_msIfaceHash = dtb__162; f_ModuleState_msDepHashes = dtb__163; f_ModuleState_msImports = dtb__164; f_ModuleState_msImplicitImports = dtb__165; f_ModuleState_msExports = dtb__166; f_ModuleState_msFixities = dtb__167; f_ModuleState_msRecords = dtb__168; f_ModuleState_msPrepared = dtb__169; f_ModuleState_msCached = dtb__170; f_ModuleState_msDefLocs = dtb__171 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Driver/Iface.vuna"
let v_msIfaceHash = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__172; f_ModuleState_msPackage = dtb__173; f_ModuleState_msSource = dtb__174; f_ModuleState_msIfaceHash = dtb__175; f_ModuleState_msDepHashes = dtb__176; f_ModuleState_msImports = dtb__177; f_ModuleState_msImplicitImports = dtb__178; f_ModuleState_msExports = dtb__179; f_ModuleState_msFixities = dtb__180; f_ModuleState_msRecords = dtb__181; f_ModuleState_msPrepared = dtb__182; f_ModuleState_msCached = dtb__183; f_ModuleState_msDefLocs = dtb__184 } -> dtb__175
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDepHashes = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__185; f_ModuleState_msPackage = dtb__186; f_ModuleState_msSource = dtb__187; f_ModuleState_msIfaceHash = dtb__188; f_ModuleState_msDepHashes = dtb__189; f_ModuleState_msImports = dtb__190; f_ModuleState_msImplicitImports = dtb__191; f_ModuleState_msExports = dtb__192; f_ModuleState_msFixities = dtb__193; f_ModuleState_msRecords = dtb__194; f_ModuleState_msPrepared = dtb__195; f_ModuleState_msCached = dtb__196; f_ModuleState_msDefLocs = dtb__197 } -> dtb__189
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__198; f_ModuleState_msPackage = dtb__199; f_ModuleState_msSource = dtb__200; f_ModuleState_msIfaceHash = dtb__201; f_ModuleState_msDepHashes = dtb__202; f_ModuleState_msImports = dtb__203; f_ModuleState_msImplicitImports = dtb__204; f_ModuleState_msExports = dtb__205; f_ModuleState_msFixities = dtb__206; f_ModuleState_msRecords = dtb__207; f_ModuleState_msPrepared = dtb__208; f_ModuleState_msCached = dtb__209; f_ModuleState_msDefLocs = dtb__210 } -> dtb__203
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/Iface.vuna"
let v_msImplicitImports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__211; f_ModuleState_msPackage = dtb__212; f_ModuleState_msSource = dtb__213; f_ModuleState_msIfaceHash = dtb__214; f_ModuleState_msDepHashes = dtb__215; f_ModuleState_msImports = dtb__216; f_ModuleState_msImplicitImports = dtb__217; f_ModuleState_msExports = dtb__218; f_ModuleState_msFixities = dtb__219; f_ModuleState_msRecords = dtb__220; f_ModuleState_msPrepared = dtb__221; f_ModuleState_msCached = dtb__222; f_ModuleState_msDefLocs = dtb__223 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Iface.vuna"
let v_msExports = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__224; f_ModuleState_msPackage = dtb__225; f_ModuleState_msSource = dtb__226; f_ModuleState_msIfaceHash = dtb__227; f_ModuleState_msDepHashes = dtb__228; f_ModuleState_msImports = dtb__229; f_ModuleState_msImplicitImports = dtb__230; f_ModuleState_msExports = dtb__231; f_ModuleState_msFixities = dtb__232; f_ModuleState_msRecords = dtb__233; f_ModuleState_msPrepared = dtb__234; f_ModuleState_msCached = dtb__235; f_ModuleState_msDefLocs = dtb__236 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Iface.vuna"
let v_msFixities = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__237; f_ModuleState_msPackage = dtb__238; f_ModuleState_msSource = dtb__239; f_ModuleState_msIfaceHash = dtb__240; f_ModuleState_msDepHashes = dtb__241; f_ModuleState_msImports = dtb__242; f_ModuleState_msImplicitImports = dtb__243; f_ModuleState_msExports = dtb__244; f_ModuleState_msFixities = dtb__245; f_ModuleState_msRecords = dtb__246; f_ModuleState_msPrepared = dtb__247; f_ModuleState_msCached = dtb__248; f_ModuleState_msDefLocs = dtb__249 } -> dtb__245
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Iface.vuna"
let v_msRecords = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__250; f_ModuleState_msPackage = dtb__251; f_ModuleState_msSource = dtb__252; f_ModuleState_msIfaceHash = dtb__253; f_ModuleState_msDepHashes = dtb__254; f_ModuleState_msImports = dtb__255; f_ModuleState_msImplicitImports = dtb__256; f_ModuleState_msExports = dtb__257; f_ModuleState_msFixities = dtb__258; f_ModuleState_msRecords = dtb__259; f_ModuleState_msPrepared = dtb__260; f_ModuleState_msCached = dtb__261; f_ModuleState_msDefLocs = dtb__262 } -> dtb__259
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/Iface.vuna"
let v_msPrepared = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__263; f_ModuleState_msPackage = dtb__264; f_ModuleState_msSource = dtb__265; f_ModuleState_msIfaceHash = dtb__266; f_ModuleState_msDepHashes = dtb__267; f_ModuleState_msImports = dtb__268; f_ModuleState_msImplicitImports = dtb__269; f_ModuleState_msExports = dtb__270; f_ModuleState_msFixities = dtb__271; f_ModuleState_msRecords = dtb__272; f_ModuleState_msPrepared = dtb__273; f_ModuleState_msCached = dtb__274; f_ModuleState_msDefLocs = dtb__275 } -> dtb__273
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/Iface.vuna"
let v_msCached = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__276; f_ModuleState_msPackage = dtb__277; f_ModuleState_msSource = dtb__278; f_ModuleState_msIfaceHash = dtb__279; f_ModuleState_msDepHashes = dtb__280; f_ModuleState_msImports = dtb__281; f_ModuleState_msImplicitImports = dtb__282; f_ModuleState_msExports = dtb__283; f_ModuleState_msFixities = dtb__284; f_ModuleState_msRecords = dtb__285; f_ModuleState_msPrepared = dtb__286; f_ModuleState_msCached = dtb__287; f_ModuleState_msDefLocs = dtb__288 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/Iface.vuna"
let v_msDefLocs = (fun (p : t_ModuleState) -> (match p with
  | { f_ModuleState_msName = dtb__289; f_ModuleState_msPackage = dtb__290; f_ModuleState_msSource = dtb__291; f_ModuleState_msIfaceHash = dtb__292; f_ModuleState_msDepHashes = dtb__293; f_ModuleState_msImports = dtb__294; f_ModuleState_msImplicitImports = dtb__295; f_ModuleState_msExports = dtb__296; f_ModuleState_msFixities = dtb__297; f_ModuleState_msRecords = dtb__298; f_ModuleState_msPrepared = dtb__299; f_ModuleState_msCached = dtb__300; f_ModuleState_msDefLocs = dtb__301 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Driver/Iface.vuna"
let v_csNext = (fun (p : t_CanonState) -> (match p with
  | { f_CanonState_csNext = dtb__302; f_CanonState_csMap = dtb__303 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Driver/Iface.vuna"
let v_csMap = (fun (p : t_CanonState) -> (match p with
  | { f_CanonState_csNext = dtb__304; f_CanonState_csMap = dtb__305 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiDef = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__306; f_OwnerIndex_oiData = dtb__307; f_OwnerIndex_oiCtor = dtb__308; f_OwnerIndex_oiKnown = dtb__309 } -> dtb__306
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiData = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__310; f_OwnerIndex_oiData = dtb__311; f_OwnerIndex_oiCtor = dtb__312; f_OwnerIndex_oiKnown = dtb__313 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiCtor = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__314; f_OwnerIndex_oiData = dtb__315; f_OwnerIndex_oiCtor = dtb__316; f_OwnerIndex_oiKnown = dtb__317 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiKnown = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__318; f_OwnerIndex_oiData = dtb__319; f_OwnerIndex_oiCtor = dtb__320; f_OwnerIndex_oiKnown = dtb__321 } -> dtb__321
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppSols = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__322; f_ProgParts_ppDatas = dtb__323; f_ProgParts_ppDefs = dtb__324; f_ProgParts_ppGlobals = dtb__325; f_ProgParts_ppInsts = dtb__326; f_ProgParts_ppClasses = dtb__327 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppDatas = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__328; f_ProgParts_ppDatas = dtb__329; f_ProgParts_ppDefs = dtb__330; f_ProgParts_ppGlobals = dtb__331; f_ProgParts_ppInsts = dtb__332; f_ProgParts_ppClasses = dtb__333 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppDefs = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__334; f_ProgParts_ppDatas = dtb__335; f_ProgParts_ppDefs = dtb__336; f_ProgParts_ppGlobals = dtb__337; f_ProgParts_ppInsts = dtb__338; f_ProgParts_ppClasses = dtb__339 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppGlobals = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__340; f_ProgParts_ppDatas = dtb__341; f_ProgParts_ppDefs = dtb__342; f_ProgParts_ppGlobals = dtb__343; f_ProgParts_ppInsts = dtb__344; f_ProgParts_ppClasses = dtb__345 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppInsts = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__346; f_ProgParts_ppDatas = dtb__347; f_ProgParts_ppDefs = dtb__348; f_ProgParts_ppGlobals = dtb__349; f_ProgParts_ppInsts = dtb__350; f_ProgParts_ppClasses = dtb__351 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))

# 575 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppClasses = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__352; f_ProgParts_ppDatas = dtb__353; f_ProgParts_ppDefs = dtb__354; f_ProgParts_ppGlobals = dtb__355; f_ProgParts_ppInsts = dtb__356; f_ProgParts_ppClasses = dtb__357 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))
