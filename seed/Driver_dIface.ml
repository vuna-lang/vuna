open Vuna_runtime
type t_SourceInfo = { f_SourceInfo_siPath : string; f_SourceInfo_siHash : string; f_SourceInfo_siMtime : int; f_SourceInfo_siSize : int }
and t_ModuleIface = { f_ModuleIface_miName : string; f_ModuleIface_miPackage : string; f_ModuleIface_miSource : t_SourceInfo; f_ModuleIface_miIfaceHash : string; f_ModuleIface_miDepHashes : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List; f_ModuleIface_miImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_ModuleIface_miImplicitImports : Frontend_dAst.t_Import B_dData_dList.t_List; f_ModuleIface_miExports : Loader_dModules.t_ExportEntry B_dData_dList.t_List; f_ModuleIface_miFixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List; f_ModuleIface_miRecords : Elab_dRecords.t_RecordMeta B_dData_dList.t_List; f_ModuleIface_miPrepared : Frontend_dAst.t_Decl B_dData_dList.t_List; f_ModuleIface_miCached : Driver_dCache.t_CachedProgram; f_ModuleIface_miDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List }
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
let v_miNameOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miName)

# 107 "Vuna/Compiler/Driver/Iface.vuna"
let v_miPackageOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miPackage)

# 110 "Vuna/Compiler/Driver/Iface.vuna"
let v_miCachedOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miCached)

# 113 "Vuna/Compiler/Driver/Iface.vuna"
let v_miIfaceHashOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miIfaceHash)

# 116 "Vuna/Compiler/Driver/Iface.vuna"
let v_miDepHashesOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miDepHashes)

# 119 "Vuna/Compiler/Driver/Iface.vuna"
let v_miSourceOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miSource)

# 122 "Vuna/Compiler/Driver/Iface.vuna"
let v_miImportsOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miImports)

# 125 "Vuna/Compiler/Driver/Iface.vuna"
let v_miImplicitImportsOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miImplicitImports)

# 128 "Vuna/Compiler/Driver/Iface.vuna"
let v_miExportsOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miExports)

# 131 "Vuna/Compiler/Driver/Iface.vuna"
let v_miFixitiesOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miFixities)

# 135 "Vuna/Compiler/Driver/Iface.vuna"
let v_miRecordsOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miRecords)

# 138 "Vuna/Compiler/Driver/Iface.vuna"
let v_miPreparedOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miPrepared)

# 143 "Vuna/Compiler/Driver/Iface.vuna"
let v_miDefLocsOf = (fun (m : t_ModuleIface) -> (m).f_ModuleIface_miDefLocs)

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
let v_restoreDefLocsSpansIface = (fun (mi : t_ModuleIface) -> (let cp = (mi).f_ModuleIface_miCached in (let cp2 = { Driver_dCache.f_CachedProgram_cachedDatas = (Driver_dCache.v_cachedDatas cp); Driver_dCache.f_CachedProgram_cachedDefs = ((B_dData_dList.v_map (v_restoreDefLocsSpansDef (mi).f_ModuleIface_miDefLocs)) (Driver_dCache.v_cachedDefs cp)); Driver_dCache.f_CachedProgram_cachedGlobals = (Driver_dCache.v_cachedGlobals cp); Driver_dCache.f_CachedProgram_cachedInsts = (Driver_dCache.v_cachedInsts cp); Driver_dCache.f_CachedProgram_cachedClasses = (Driver_dCache.v_cachedClasses cp); Driver_dCache.f_CachedProgram_cachedOpaque = (Driver_dCache.v_cachedOpaque cp) } in { f_ModuleIface_miName = (mi).f_ModuleIface_miName; f_ModuleIface_miPackage = (mi).f_ModuleIface_miPackage; f_ModuleIface_miSource = (mi).f_ModuleIface_miSource; f_ModuleIface_miIfaceHash = (mi).f_ModuleIface_miIfaceHash; f_ModuleIface_miDepHashes = (mi).f_ModuleIface_miDepHashes; f_ModuleIface_miImports = (mi).f_ModuleIface_miImports; f_ModuleIface_miImplicitImports = (mi).f_ModuleIface_miImplicitImports; f_ModuleIface_miExports = (mi).f_ModuleIface_miExports; f_ModuleIface_miFixities = (mi).f_ModuleIface_miFixities; f_ModuleIface_miRecords = (mi).f_ModuleIface_miRecords; f_ModuleIface_miPrepared = (mi).f_ModuleIface_miPrepared; f_ModuleIface_miCached = cp2; f_ModuleIface_miDefLocs = (mi).f_ModuleIface_miDefLocs })))

# 149 "Vuna/Compiler/Driver/Iface.vuna"
let v_restoreDefLocsSpans = (fun (ifaces : t_ModuleIface B_dData_dList.t_List) -> ((B_dData_dList.v_map v_restoreDefLocsSpansIface) ifaces))

# 199 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocOf = (fun (norm : (string) -> string) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (norm (dtb__21).Base_dSource.f_Span_spanFile); B_dData_dPair.f_Pair_second = (dtb__21).Base_dSource.f_Span_spanStartLine } }))
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vuna/Compiler/Driver/Iface.vuna"
let v_defLocsOfDefs = (fun (norm : (string) -> string) (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((B_dData_dSort.v_sortBy (fun (a : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (b : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic a))) (B_dData_dPair.v_firstOf (Obj.magic b))))) ((B_dData_dList.v_mapMaybe (v_defLocOf norm)) ds)))

# 213 "Vuna/Compiler/Driver/Iface.vuna"
let v_preparedForModule = (fun (m : Loader_dModules.t_Module) -> (Driver_dOwner.v_moduleTerminationContext (Loader_dModules.v_moduleDeclsOf m)))

# 224 "Vuna/Compiler/Driver/Iface.vuna"
let v_setPrepared = (fun (prepared : Frontend_dAst.t_Decl B_dData_dList.t_List) (mi : t_ModuleIface) -> { f_ModuleIface_miName = (mi).f_ModuleIface_miName; f_ModuleIface_miPackage = (mi).f_ModuleIface_miPackage; f_ModuleIface_miSource = (mi).f_ModuleIface_miSource; f_ModuleIface_miIfaceHash = (mi).f_ModuleIface_miIfaceHash; f_ModuleIface_miDepHashes = (mi).f_ModuleIface_miDepHashes; f_ModuleIface_miImports = (mi).f_ModuleIface_miImports; f_ModuleIface_miImplicitImports = (mi).f_ModuleIface_miImplicitImports; f_ModuleIface_miExports = (mi).f_ModuleIface_miExports; f_ModuleIface_miFixities = (mi).f_ModuleIface_miFixities; f_ModuleIface_miRecords = (mi).f_ModuleIface_miRecords; f_ModuleIface_miPrepared = prepared; f_ModuleIface_miCached = (mi).f_ModuleIface_miCached; f_ModuleIface_miDefLocs = (mi).f_ModuleIface_miDefLocs })

# 242 "Vuna/Compiler/Driver/Iface.vuna"
let v_withCachedPayload = (fun (cp : Driver_dCache.t_CachedProgram) (locs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mi : t_ModuleIface) -> { f_ModuleIface_miName = (mi).f_ModuleIface_miName; f_ModuleIface_miPackage = (mi).f_ModuleIface_miPackage; f_ModuleIface_miSource = (mi).f_ModuleIface_miSource; f_ModuleIface_miIfaceHash = (mi).f_ModuleIface_miIfaceHash; f_ModuleIface_miDepHashes = (mi).f_ModuleIface_miDepHashes; f_ModuleIface_miImports = (mi).f_ModuleIface_miImports; f_ModuleIface_miImplicitImports = (mi).f_ModuleIface_miImplicitImports; f_ModuleIface_miExports = (mi).f_ModuleIface_miExports; f_ModuleIface_miFixities = (mi).f_ModuleIface_miFixities; f_ModuleIface_miRecords = (mi).f_ModuleIface_miRecords; f_ModuleIface_miPrepared = (mi).f_ModuleIface_miPrepared; f_ModuleIface_miCached = cp; f_ModuleIface_miDefLocs = locs })

# 260 "Vuna/Compiler/Driver/Iface.vuna"
let v_setDefLocs = (fun (locs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mi : t_ModuleIface) -> { f_ModuleIface_miName = (mi).f_ModuleIface_miName; f_ModuleIface_miPackage = (mi).f_ModuleIface_miPackage; f_ModuleIface_miSource = (mi).f_ModuleIface_miSource; f_ModuleIface_miIfaceHash = (mi).f_ModuleIface_miIfaceHash; f_ModuleIface_miDepHashes = (mi).f_ModuleIface_miDepHashes; f_ModuleIface_miImports = (mi).f_ModuleIface_miImports; f_ModuleIface_miImplicitImports = (mi).f_ModuleIface_miImplicitImports; f_ModuleIface_miExports = (mi).f_ModuleIface_miExports; f_ModuleIface_miFixities = (mi).f_ModuleIface_miFixities; f_ModuleIface_miRecords = (mi).f_ModuleIface_miRecords; f_ModuleIface_miPrepared = (mi).f_ModuleIface_miPrepared; f_ModuleIface_miCached = (mi).f_ModuleIface_miCached; f_ModuleIface_miDefLocs = locs })

# 277 "Vuna/Compiler/Driver/Iface.vuna"
let v_hasLocName = (fun (names : string B_dData_dList.t_List) (p : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf p)) names))

# 284 "Vuna/Compiler/Driver/Iface.vuna"
let v_mergeDefLocsFrom = (fun (mc0 : t_ModuleIface B_dData_dMaybe.t_Maybe) (mc1 : t_ModuleIface) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (if ((B_dData_dList.v_length (mc1).f_ModuleIface_miDefLocs) > 0) then mc1 else (let names = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs (mc1).f_ModuleIface_miCached)) in (let kept = ((B_dData_dList.v_filter (v_hasLocName names)) (dtb__22).f_ModuleIface_miDefLocs) in (if ((B_dData_dList.v_length kept) = 0) then mc1 else ((v_setDefLocs kept) mc1)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceSchema = "vuna-iface 38"

# 301 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceHashVersion = "vuna-iface-hash 15 (drop source decls)"

# 311 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashTextStrong = (fun (s : string) -> (Base_dHash.v_contentKey s))

# 315 "Vuna/Compiler/Driver/Iface.vuna"
let v_shaText = (fun (s : string) -> (Base_dHash.v_digestHex (Base_dHash.v_digestOfString s)))

# 320 "Vuna/Compiler/Driver/Iface.vuna"
let v_payloadDigest = (fun (s : string) -> (Base_dHash.v_contentAddress s))

# 324 "Vuna/Compiler/Driver/Iface.vuna"
let v_partOf = (fun (s : string) -> (B_dData_dList.C_List__x58__x58_ ((string_of_int (String.length s)), (B_dData_dList.C_List__x58__x58_ (":", (B_dData_dList.C_List__x58__x58_ (s, B_dData_dList.C_List_Nil)))))))

# 331 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_flatParts = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> ((B_dData_dList.v_append (v_partOf dtb__23)) (v_flatParts dtb__24))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Driver/Iface.vuna"
let v_digestParts = (fun (ps : string B_dData_dList.t_List) -> (v_shaText (B_dData_dList.dtp_concatMany (v_flatParts ps))))

# 336 "Vuna/Compiler/Driver/Iface.vuna"
let v_depMissingHash = "missing"

# 343 "Vuna/Compiler/Driver/Iface.vuna"
let v_sortTextPairs = (fun ps -> ((B_dData_dSort.v_sortBy (fun a b -> (((B_dTrait_dOrd.v__x60__x61_ B_dData_dString.v_Ord_u5afb3bbeddafcb50_uString) (B_dData_dPair.v_firstOf (Obj.magic a))) (B_dData_dPair.v_firstOf (Obj.magic b))))) ps))

# 346 "Vuna/Compiler/Driver/Iface.vuna"
let v_sortByText = (fun key xs -> ((B_dData_dList.v_map B_dData_dPair.v_secondOf) (v_sortTextPairs ((B_dData_dList.v_map (fun x -> { B_dData_dPair.f_Pair_first = (key x); B_dData_dPair.f_Pair_second = x })) xs))))

# 356 "Vuna/Compiler/Driver/Iface.vuna"
let v_canonStateEmpty = { f_CanonState_csNext = 0; f_CanonState_csMap = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil) }

# 359 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_canonTerm = (fun (mc0 : t_CanonState) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__25, dtb__26, dtb__27) -> (let pc = ((v_canonTerm mc0) dtb__25) in (let pt = ((v_canonTerm (B_dData_dPair.v_secondOf pc)) dtb__26) in (let pe = ((v_canonTerm (B_dData_dPair.v_secondOf pt)) dtb__27) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TIf ((B_dData_dPair.v_firstOf pc), (B_dData_dPair.v_firstOf pt), (B_dData_dPair.v_firstOf pe))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pe) })))
  | Core_dTerm.C_Term_TCase (dtb__28, dtb__29) -> (let ps = ((v_canonTerm mc0) dtb__28) in (let pa = ((v_canonAlts (B_dData_dPair.v_secondOf ps)) dtb__29) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TCase ((B_dData_dPair.v_firstOf ps), (B_dData_dPair.v_firstOf pa))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pa) }))
  | Core_dTerm.C_Term_TRecord (dtb__30, dtb__31) -> (let pr = ((v_canonArgs mc0) dtb__31) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TRecord (dtb__30, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) })
  | Core_dTerm.C_Term_TMk (dtb__32, dtb__33) -> (let pr = ((v_canonArgs mc0) dtb__33) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMk (dtb__32, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) })
  | Core_dTerm.C_Term_TCon (dtb__34, dtb__35) -> (let pr = ((v_canonArgs mc0) dtb__35) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TCon (dtb__34, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) })
  | Core_dTerm.C_Term_TApp (dtb__36, dtb__37, dtb__38) -> (let pf = ((v_canonTerm mc0) dtb__36) in (let pa = ((v_canonTerm (B_dData_dPair.v_secondOf pf)) dtb__37) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TApp ((B_dData_dPair.v_firstOf pf), (B_dData_dPair.v_firstOf pa), dtb__38)); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pa) }))
  | Core_dTerm.C_Term_TLam (dtb__39, dtb__40, dtb__41, dtb__42, dtb__43) -> (let pb = ((v_canonTerm mc0) dtb__43) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TLam (dtb__39, dtb__40, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (B_dData_dPair.v_firstOf pb))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pb) })
  | Core_dTerm.C_Term_TPi (dtb__44, dtb__45, dtb__46, dtb__47, dtb__48) -> (let pd = ((v_canonTerm mc0) dtb__47) in (let pc = ((v_canonTerm (B_dData_dPair.v_secondOf pd)) dtb__48) in { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TPi (dtb__44, dtb__45, dtb__46, (B_dData_dPair.v_firstOf pd), (B_dData_dPair.v_firstOf pc))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pc) }))
  | Core_dTerm.C_Term_TMeta (dtb__49) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) dtb__49) (mc0).f_CanonState_csMap) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta (dtb__50)); B_dData_dPair.f_Pair_second = mc0 }
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TMeta ((mc0).f_CanonState_csNext)); B_dData_dPair.f_Pair_second = { f_CanonState_csNext = ((mc0).f_CanonState_csNext + 1); f_CanonState_csMap = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) dtb__49) (mc0).f_CanonState_csNext) (mc0).f_CanonState_csMap) } }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc0 }
))
# 403 "Vuna/Compiler/Driver/Iface.vuna"
and v_canonArgs = (fun (mc0 : t_CanonState) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match dtb__51 with
  | { B_dData_dPair.f_Pair_first = dtb__53; B_dData_dPair.f_Pair_second = dtb__54 } -> (let pt = ((v_canonTerm mc0) dtb__53) in (let pr = ((v_canonArgs (B_dData_dPair.v_secondOf pt)) dtb__52) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf pt); B_dData_dPair.f_Pair_second = dtb__54 }, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc0 }
  | _ -> failwith "DT: impossible branch"
))
# 411 "Vuna/Compiler/Driver/Iface.vuna"
and v_canonAlts = (fun (mc0 : t_CanonState) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__55 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__57; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__58; Core_dTerm.f_CaseAlt_caseAltBody = dtb__59 } -> (let pb = ((v_canonTerm mc0) dtb__59) in (let pr = ((v_canonAlts (B_dData_dPair.v_secondOf pb)) dtb__56) in { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__57; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__58; Core_dTerm.f_CaseAlt_caseAltBody = (B_dData_dPair.v_firstOf pb) }, (B_dData_dPair.v_firstOf pr))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf pr) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Driver/Iface.vuna"
let v_canonTermTop = (fun (t : Core_dTerm.t_Term) -> (B_dData_dPair.v_firstOf ((v_canonTerm v_canonStateEmpty) t)))

# 422 "Vuna/Compiler/Driver/Iface.vuna"
let v_canonMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dMaybe.C_Maybe_Just ((v_canonTermTop dtb__60)))
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Driver/Iface.vuna"
let v_defView = (fun (d : Elab_dTypes.t_DtDef) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDefName d); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (v_canonTermTop (Elab_dTypes.v_dtDefType d)); B_dData_dPair.f_Pair_second = (v_canonMaybe (Elab_dTypes.v_dtDefBody d)) } })

# 436 "Vuna/Compiler/Driver/Iface.vuna"
let v_encDefView = (fun (mc0 : (string, (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__61; B_dData_dPair.f_Pair_second = dtb__62 } -> (match dtb__62 with
  | { B_dData_dPair.f_Pair_first = dtb__63; B_dData_dPair.f_Pair_second = dtb__64 } -> ((Base_dBytes.v_encStr dtb__61) ((Core_dCanonical.v_encTerm dtb__63) (((Base_dBytes.v_encMaybe Core_dCanonical.v_encTerm) dtb__64) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDefView = (fun (names : string B_dData_dList.t_List) (d : Elab_dTypes.t_DtDef) -> (let name = (Elab_dTypes.v_dtDefName d) in (let body = (if ((B_dData_dList.v_memName name) names) then B_dData_dMaybe.C_Maybe_Nothing else (Elab_dTypes.v_dtDefBody d)) in { B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (v_canonTermTop (Elab_dTypes.v_dtDefType d)); B_dData_dPair.f_Pair_second = (v_canonMaybe body) } })))

# 446 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDefs = (fun (names : string B_dData_dList.t_List) (ds : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList v_encDefView)) ((v_sortByText (fun (p : (string, (Core_dTerm.t_Term, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic p)))) ((B_dData_dList.v_map (v_hashDefView names)) ds)))))

# 451 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOpaque = (fun (names : string B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Base_dBytes.v_encStr)) ((v_sortByText (fun (n : string) -> n)) names))))

# 455 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashDatas = (fun (ds : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encDtData)) ((v_sortByText (fun (d : Elab_dTypes.t_DtData) -> (Elab_dTypes.v_dtDataName d))) ds))))

# 458 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashInsts = (fun (is : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encDtInstSem)) ((v_sortByText Elab_dTypes.v_dtInstKey) is))))

# 461 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashClasses = (fun (cs : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encDtClassSem)) ((v_sortByText (fun (c : Elab_dTypes.t_DtClass) -> (Elab_dTypes.v_dtClassName c))) cs))))

# 466 "Vuna/Compiler/Driver/Iface.vuna"
let v_encGlobal = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__65; B_dData_dPair.f_Pair_second = dtb__66 } -> ((Base_dBytes.v_encStr dtb__65) ((Core_dCanonical.v_encTerm dtb__66) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashGlobals = (fun (gs : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList v_encGlobal)) ((v_sortByText (fun (p : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_firstOf (Obj.magic p)))) gs))))

# 473 "Vuna/Compiler/Driver/Iface.vuna"
let v_exportKeyOf = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 476 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashExports = (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encExportEntry)) ((v_sortByText v_exportKeyOf) es))))

# 480 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashFixities = (fun (fs : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encFixity)) fs)))

# 484 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashRecords = (fun (recs : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Elab_dCanonical.v_encRecordMeta)) recs)))

# 488 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashImports = (fun (is : Frontend_dAst.t_Import B_dData_dList.t_List) -> (v_payloadDigest ((Base_dBytes.v_encTop (Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encImport)) is)))

# 492 "Vuna/Compiler/Driver/Iface.vuna"
let v_moduleHashes = (fun (name : string) (pkg : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicitImports : Frontend_dAst.t_Import B_dData_dList.t_List) (fixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (exports : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (cp : Driver_dCache.t_CachedProgram) -> (let opaqueNames = ((B_dData_dList.v_map Loader_dFlatten.v_opaqueBaseName) (Driver_dCache.v_cachedOpaqueOf cp)) in (let im = (v_hashImports imports) in (let imi = (v_hashImports implicitImports) in (let fx = (v_hashFixities fixities) in (let re = (v_hashRecords records) in (let ex = (v_hashExports exports) in (let da = (v_hashDatas (Driver_dCache.v_cachedDatas cp)) in (let gl = (v_hashGlobals (Driver_dCache.v_cachedGlobals cp)) in (let inst = (v_hashInsts (Driver_dCache.v_cachedInsts cp)) in (let cl = (v_hashClasses (Driver_dCache.v_cachedClasses cp)) in (let op = (v_hashOpaque (Driver_dCache.v_cachedOpaqueOf cp)) in (let defsIface = ((v_hashDefs opaqueNames) (Driver_dCache.v_cachedDefs cp)) in (v_digestParts (B_dData_dList.C_List__x58__x58_ (v_ifaceHashVersion, (B_dData_dList.C_List__x58__x58_ (name, (B_dData_dList.C_List__x58__x58_ (pkg, (B_dData_dList.C_List__x58__x58_ (im, (B_dData_dList.C_List__x58__x58_ (imi, (B_dData_dList.C_List__x58__x58_ (fx, (B_dData_dList.C_List__x58__x58_ (re, (B_dData_dList.C_List__x58__x58_ (da, (B_dData_dList.C_List__x58__x58_ (defsIface, (B_dData_dList.C_List__x58__x58_ (gl, (B_dData_dList.C_List__x58__x58_ (inst, (B_dData_dList.C_List__x58__x58_ (cl, (B_dData_dList.C_List__x58__x58_ (ex, (B_dData_dList.C_List__x58__x58_ (op, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))

# 509 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOfIface = (fun (m : t_ModuleIface) -> ((((((((v_moduleHashes (v_miNameOf m)) (v_miPackageOf m)) (v_miImportsOf m)) (v_miImplicitImportsOf m)) (v_miFixitiesOf m)) (v_miRecordsOf m)) (v_miExportsOf m)) (v_miCachedOf m)))

# 532 "Vuna/Compiler/Driver/Iface.vuna"
let v_tblOwner = (fun (t : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) t))

# 535 "Vuna/Compiler/Driver/Iface.vuna"
let v_prefixOwner = (fun (knownModules : string B_dData_dList.t_List) (name : string) -> (let prefix = (Driver_dOwner.v_modulePrefixOfName name) in (if ((B_dData_dList.v_memName prefix) knownModules) then (B_dData_dMaybe.C_Maybe_Just (prefix)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 541 "Vuna/Compiler/Driver/Iface.vuna"
let v_defOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiDef) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__67))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dSource.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Driver/Iface.vuna"
let v_dataOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiData) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (dtb__68))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dSource.v_containsDot name) then ((v_prefixOwner (oi).f_OwnerIndex_oiKnown) name) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_ctorFamilyPairs = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName c); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtDataName dtb__69) })) (Elab_dTypes.v_dtDataCtors dtb__69))) (v_ctorFamilyPairs dtb__70))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Driver/Iface.vuna"
let v_ctorOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_tblOwner (oi).f_OwnerIndex_oiCtor) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> ((v_dataOwnerOf oi) dtb__71)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifacePreludeNames = ((B_dData_dList.v_append Elab_dPrelude.v_preludeNames) Base_dIntrinsics.v_internalIntrinsicNames)

# 572 "Vuna/Compiler/Driver/Iface.vuna"
let v_globalOwnerOf = (fun (oi : t_OwnerIndex) (name : string) -> (if ((B_dData_dList.v_memName name) v_ifacePreludeNames) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (B_dData_dMaybe.C_Maybe_Just (dtb__72))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (B_dData_dMaybe.C_Maybe_Just (dtb__73))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 584 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownerIndexOf = (fun (meta : Driver_dOwner.t_SplitMeta) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> { f_OwnerIndex_oiDef = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (meta).Driver_dOwner.f_SplitMeta_smDefOwners); f_OwnerIndex_oiData = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (meta).Driver_dOwner.f_SplitMeta_smDataOwners); f_OwnerIndex_oiCtor = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (v_ctorFamilyPairs datas)); f_OwnerIndex_oiKnown = (meta).Driver_dOwner.f_SplitMeta_smKnownModules })

# 615 "Vuna/Compiler/Driver/Iface.vuna"
let v_bucketOf = (fun (name : string) tbl -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> dtb__74
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_partitionByOwnerGo = (fun mc0 mc1 mc2 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match (mc0 dtb__75) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_partitionByOwnerGo mc0) dtb__76) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (((v_partitionByOwnerGo mc0) dtb__76) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__77) (B_dData_dList.C_List__x58__x58_ (dtb__75, ((v_bucketOf dtb__77) mc2)))) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Compiler/Driver/Iface.vuna"
let v_reverseBucket = (fun mc0 -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__78; B_dData_dPair.f_Pair_second = dtb__79 } -> { B_dData_dPair.f_Pair_first = dtb__78; B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse dtb__79) }
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Driver/Iface.vuna"
let v_reverseBuckets = (fun tbl -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map v_reverseBucket) (B_dContainer_dHashMap.v_toList tbl))))

# 605 "Vuna/Compiler/Driver/Iface.vuna"
let v_partitionByOwner = (fun ownerOf xs -> (v_reverseBuckets (((v_partitionByOwnerGo ownerOf) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil))))

# 627 "Vuna/Compiler/Driver/Iface.vuna"
let v_progPartsOf = (fun (oi : t_OwnerIndex) (prog : Elab_dTypes.t_DtProgram) -> { f_ProgParts_ppSols = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) (Elab_dTypes.v_dtProgSols prog)); f_ProgParts_ppDatas = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtData) -> ((v_dataOwnerOf oi) (Elab_dTypes.v_dtDataName d)))) (Elab_dTypes.v_dtProgDatas prog)); f_ProgParts_ppDefs = ((v_partitionByOwner (fun (d : Elab_dTypes.t_DtDef) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtDefName d)))) (Elab_dTypes.v_dtProgDefs prog)); f_ProgParts_ppGlobals = ((v_partitionByOwner (fun (p : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> ((v_globalOwnerOf oi) (B_dData_dPair.v_firstOf (Obj.magic p))))) (Elab_dTypes.v_dtProgGlobals prog)); f_ProgParts_ppInsts = ((v_partitionByOwner (fun (i : Elab_dTypes.t_DtInst) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtInstSym i)))) (Elab_dTypes.v_dtProgInsts prog)); f_ProgParts_ppClasses = ((v_partitionByOwner (fun (c : Elab_dTypes.t_DtClass) -> ((v_defOwnerOf oi) (Elab_dTypes.v_dtClassName c)))) (Elab_dTypes.v_dtProgClasses prog)) })

# 639 "Vuna/Compiler/Driver/Iface.vuna"
let v_cpOfModule = (fun (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (mod_ : string) (opaqueNames : string B_dData_dList.t_List) -> (let datas = ((v_bucketOf mod_) (parts).f_ProgParts_ppDatas) in (let defs = ((v_bucketOf mod_) (parts).f_ProgParts_ppDefs) in (let globals = ((v_bucketOf mod_) (parts).f_ProgParts_ppGlobals) in (let insts = ((v_bucketOf mod_) (parts).f_ProgParts_ppInsts) in (let classes = ((v_bucketOf mod_) (parts).f_ProgParts_ppClasses) in (let slice = { Elab_dTypes.f_DtProgram_dtProgDatas = datas; Elab_dTypes.f_DtProgram_dtProgDefs = defs; Elab_dTypes.f_DtProgram_dtProgGoals = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgSols = (Elab_dTypes.v_dtProgSols prog); Elab_dTypes.f_DtProgram_dtProgGlobals = globals; Elab_dTypes.f_DtProgram_dtProgInsts = insts; Elab_dTypes.f_DtProgram_dtProgClasses = classes; Elab_dTypes.f_DtProgram_dtProgNext = 0; Elab_dTypes.f_DtProgram_dtProgDepths = B_dData_dList.C_List_Nil; Elab_dTypes.f_DtProgram_dtProgWarnings = B_dData_dList.C_List_Nil } in ((Driver_dCache.v_withCachedOpaque opaqueNames) ((Driver_dCache.v_cachedOfProgramWith (parts).f_ProgParts_ppSols) slice)))))))))

# 650 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_sourceOf = (fun (mc0 : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (match dtb__80 with
  | { B_dData_dPair.f_Pair_first = dtb__82; B_dData_dPair.f_Pair_second = dtb__83 } -> (if (dtb__82 = mc1) then dtb__83 else ((v_sourceOf dtb__81) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { f_SourceInfo_siPath = ""; f_SourceInfo_siHash = ""; f_SourceInfo_siMtime = 0; f_SourceInfo_siSize = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Driver/Iface.vuna"
let v_importNameOf = (fun (imp : Frontend_dAst.t_Import) -> (imp).Frontend_dAst.f_Import_importName)

# 657 "Vuna/Compiler/Driver/Iface.vuna"
let v_importNamesOfModule = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map v_importNameOf) ((B_dData_dList.v_append (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 662 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_hasMissingDep = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__84 with
  | { B_dData_dPair.f_Pair_first = dtb__86; B_dData_dPair.f_Pair_second = dtb__87 } -> (if (dtb__87 = v_depMissingHash) then true else (v_hasMissingDep dtb__85))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Driver/Iface.vuna"
let v_hashOfImportName = (fun (tbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (name : string) -> (match ((B_dData_dList.v_lookupPair name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> dtb__88
  | B_dData_dMaybe.C_Maybe_Nothing -> v_depMissingHash
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vuna/Compiler/Driver/Iface.vuna"
let v_depHashesOf = (fun (tbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = ((v_hashOfImportName tbl) n) })) (v_importNamesOfModule m)))

# 683 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_cleanIfaceOf = (fun (mc0 : t_ModuleIface B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (if ((v_miNameOf dtb__89) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__89)) else ((v_cleanIfaceOf dtb__90) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 677 "Vuna/Compiler/Driver/Iface.vuna"
let v_unitOwnersOfModuleWith = (fun (ifaces : t_ModuleIface B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (match ((v_cleanIfaceOf ifaces) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> ((Driver_dOwner.v_unitOwnersOfCached (Loader_dModules.v_moduleNameOf m)) (v_miCachedOf dtb__91))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Driver_dOwner.v_unitOwnersOfDecls (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleDeclsOf m))
  | _ -> failwith "DT: impossible branch"
))

# 692 "Vuna/Compiler/Driver/Iface.vuna"
let v_mkIfaceBase = (fun (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : t_ModuleIface B_dData_dList.t_List) (norm : (string) -> string) (m : Loader_dModules.t_Module) -> (match ((v_cleanIfaceOf clean) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> dtb__92
  | B_dData_dMaybe.C_Maybe_Nothing -> (let name = (Loader_dModules.v_moduleNameOf m) in (let cp = ((((v_cpOfModule parts) prog) name) (Loader_dModules.v_moduleOpaqueOf m)) in (let records = (Elab_dRecords.v_recordsOfDecls (m).Loader_dModules.f_Module_moduleDeclsOf) in (let h = ((((((((v_moduleHashes name) pkg) (m).Loader_dModules.f_Module_moduleImportsOf) (m).Loader_dModules.f_Module_moduleImplicitImportsOf) (m).Loader_dModules.f_Module_moduleFixitiesOf) records) (m).Loader_dModules.f_Module_moduleExportsOf) cp) in { f_ModuleIface_miName = name; f_ModuleIface_miPackage = pkg; f_ModuleIface_miSource = ((v_sourceOf sources) name); f_ModuleIface_miIfaceHash = h; f_ModuleIface_miDepHashes = B_dData_dList.C_List_Nil; f_ModuleIface_miImports = (m).Loader_dModules.f_Module_moduleImportsOf; f_ModuleIface_miImplicitImports = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; f_ModuleIface_miExports = (m).Loader_dModules.f_Module_moduleExportsOf; f_ModuleIface_miFixities = (m).Loader_dModules.f_Module_moduleFixitiesOf; f_ModuleIface_miRecords = records; f_ModuleIface_miPrepared = B_dData_dList.C_List_Nil; f_ModuleIface_miCached = cp; f_ModuleIface_miDefLocs = ((v_defLocsOfDefs norm) (Driver_dCache.v_cachedDefs cp)) }))))
  | _ -> failwith "DT: impossible branch"
))

# 726 "Vuna/Compiler/Driver/Iface.vuna"
let v_finishIface = (fun (tbl : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : t_ModuleIface B_dData_dList.t_List) (m : Loader_dModules.t_Module) (mi : t_ModuleIface) -> (match ((v_cleanIfaceOf clean) (v_miNameOf mi)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> dtb__93
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_ModuleIface_miName = (v_miNameOf mi); f_ModuleIface_miPackage = (v_miPackageOf mi); f_ModuleIface_miSource = (v_miSourceOf mi); f_ModuleIface_miIfaceHash = (v_miIfaceHashOf mi); f_ModuleIface_miDepHashes = ((v_depHashesOf tbl) m); f_ModuleIface_miImports = (v_miImportsOf mi); f_ModuleIface_miImplicitImports = (v_miImplicitImportsOf mi); f_ModuleIface_miExports = (v_miExportsOf mi); f_ModuleIface_miFixities = (v_miFixitiesOf mi); f_ModuleIface_miRecords = (v_miRecordsOf mi); f_ModuleIface_miPrepared = (v_miPreparedOf mi); f_ModuleIface_miCached = (v_miCachedOf mi); f_ModuleIface_miDefLocs = (v_miDefLocsOf mi) }
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_preparedIfaces = (fun (mc0 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : t_ModuleIface B_dData_dList.t_List) (mc2 : (Loader_dModules.t_Module, t_ModuleIface) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__94 with
  | { B_dData_dPair.f_Pair_first = dtb__96; B_dData_dPair.f_Pair_second = dtb__97 } -> ((Base_dCommon.v_bind (v_preparedForModule dtb__96)) (fun (prep : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_preparedIfaces mc0) mc1) dtb__95)) (fun (tail : t_ModuleIface B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_setPrepared prep) ((((v_finishIface mc0) mc1) dtb__96) dtb__97)), tail))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 746 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifacesGo = (fun (pkg : string) (parts : t_ProgParts) (prog : Elab_dTypes.t_DtProgram) (sources : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (knownDeps : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (clean : t_ModuleIface B_dData_dList.t_List) (norm : (string) -> string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> (let built = ((B_dData_dList.v_map (fun (m : Loader_dModules.t_Module) -> { B_dData_dPair.f_Pair_first = m; B_dData_dPair.f_Pair_second = (((((((v_mkIfaceBase pkg) parts) prog) sources) clean) norm) m) })) modules) in (let hashes = ((B_dData_dList.v_map (fun (p : (Loader_dModules.t_Module, t_ModuleIface) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (v_miNameOf (B_dData_dPair.v_secondOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (v_miIfaceHashOf (B_dData_dPair.v_secondOf (Obj.magic p))) })) built) in (let fullTbl = ((B_dData_dList.v_append knownDeps) hashes) in ((Base_dCommon.v_bind (((v_preparedIfaces fullTbl) clean) built)) (fun (ifaces : t_ModuleIface B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ifaces; B_dData_dPair.f_Pair_second = fullTbl }))))))))

# 761 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownerOfAny = (fun (oi : t_OwnerIndex) (name : string) -> (match ((v_defOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (B_dData_dMaybe.C_Maybe_Just (dtb__98))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataOwnerOf oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (B_dData_dMaybe.C_Maybe_Just (dtb__99))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_ctorOwnerOf oi) name)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Driver/Iface.vuna"
let v_coverageIssueOf = (fun (oi : t_OwnerIndex) (ourNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (inherited : (string, bool) B_dContainer_dHashMap.t_HashMap) (merged : (string, bool) B_dContainer_dHashMap.t_HashMap) (prelude : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) prelude) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) inherited) then "" else (match ((v_ownerOfAny oi) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (if (dtb__100 = Driver_dOwner.v_entryOwner) then "" else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__100) ourNames) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) merged) then "" else (String.concat "" ["missing-from-iface "; name; " -> "; dtb__100])) else ""))
  | B_dData_dMaybe.C_Maybe_Nothing -> ("unowned " ^ name)
  | _ -> failwith "DT: impossible branch"
))))

# 781 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_coverageIssueGo = (fun (mc0 : t_OwnerIndex) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : string B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (let issue = ((((((v_coverageIssueOf mc0) mc1) mc2) mc3) mc4) dtb__101) in (if (issue = "") then ((((((v_coverageIssueGo mc0) mc1) mc2) mc3) mc4) dtb__102) else issue))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Driver/Iface.vuna"
let v_isSealName = (fun (n : string) -> ((B_dData_dString.v_startsWith "vuna_seal_") n))

# 791 "Vuna/Compiler/Driver/Iface.vuna"
let v_artifactNamesOf = (fun (prog : Elab_dTypes.t_DtProgram) -> ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not (v_isSealName n)))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Elab_dTypes.v_dtProgDatas prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Elab_dTypes.v_dtProgDefs prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Elab_dTypes.v_dtProgInsts prog))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Elab_dTypes.v_dtProgClasses prog))) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Elab_dTypes.v_dtProgGlobals prog))))))))

# 798 "Vuna/Compiler/Driver/Iface.vuna"
let v_dataNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp)))

# 801 "Vuna/Compiler/Driver/Iface.vuna"
let v_ctorNamesOf = (fun (cp : Driver_dCache.t_CachedProgram) -> ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) (Elab_dTypes.v_dtDataCtors d)))) (Driver_dCache.v_cachedDatas cp)))

# 804 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceNamesOf = (fun (m : t_ModuleIface) -> (let cp = (v_miCachedOf m) in ((B_dData_dList.v_append (v_dataNamesOf cp)) ((B_dData_dList.v_append (v_ctorNamesOf cp)) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (Driver_dCache.v_cachedGlobals cp)))))))))

# 812 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceArtifactNames = (fun (ifaces : t_ModuleIface B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_ifaceNamesOf) ifaces))

# 815 "Vuna/Compiler/Driver/Iface.vuna"
let v_firstCoverageIssue = (fun (oi : t_OwnerIndex) (ourNames : string B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (ifaces : t_ModuleIface B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) -> (let merged = (v_ifaceArtifactNames ifaces) in (let mergedTbl = (B_dContainer_dHashMap.v_ofNames merged) in (let ourTbl = (B_dContainer_dHashMap.v_ofNames ourNames) in (let inhTbl = (B_dContainer_dHashMap.v_ofNames inherited) in (let preludeTbl = (B_dContainer_dHashMap.v_ofNames v_ifacePreludeNames) in (let issue = ((((((v_coverageIssueGo oi) ourTbl) inhTbl) mergedTbl) preludeTbl) (v_artifactNamesOf prog)) in (if (issue = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (issue))))))))))

# 831 "Vuna/Compiler/Driver/Iface.vuna"
let v_coverageResult = (fun (oi : t_OwnerIndex) (ourNames : string B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (ifaces : t_ModuleIface B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) -> (match (((((v_firstCoverageIssue oi) ourNames) inherited) ifaces) prog) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (Base_dDiag.v_icInternal ("iface: " ^ dtb__103))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (ifaces))
  | _ -> failwith "DT: impossible branch"
))

# 837 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceOfPackage = (fun (pkg : string) (sources : (string, t_SourceInfo) B_dData_dPair.t_Pair B_dData_dList.t_List) (knownDeps : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (clean : t_ModuleIface B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map (v_unitOwnersOfModuleWith clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) entryDecls) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in ((Base_dCommon.v_bind ((((((((v_ifacesGo pkg) parts) prog) sources) knownDeps) clean) norm) ourModules)) (fun (res : (t_ModuleIface B_dData_dList.t_List, (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (((((v_coverageResult oi) ourNames) inherited) (B_dData_dPair.v_firstOf res)) prog))))))))))

# 859 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_findNamedModule = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (if ((Loader_dModules.v_moduleNameOf dtb__104) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__104)) else ((v_findNamedModule dtb__105) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 866 "Vuna/Compiler/Driver/Iface.vuna"
let v_sameOwner = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (dtb__106 = mc0)
  | _ -> failwith "DT: impossible branch"
))

# 870 "Vuna/Compiler/Driver/Iface.vuna"
let v_ownedByModule = (fun (oi : t_OwnerIndex) (name : string) (artifact : string) -> ((v_sameOwner name) ((v_globalOwnerOf oi) artifact)))

# 879 "Vuna/Compiler/Driver/Iface.vuna"
let rec v_allOwnedPresent = (fun (mc0 : t_OwnerIndex) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (let skip = (if ((B_dData_dList.v_memName dtb__107) mc1) then true else (B_dData_dBool.v_not (((v_ownedByModule mc0) mc2) dtb__107))) in (if skip then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__108) mc4) else (if ((B_dData_dList.v_memName dtb__107) mc4) then (((((v_allOwnedPresent mc0) mc1) mc2) dtb__108) mc4) else false)))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 873 "Vuna/Compiler/Driver/Iface.vuna"
let v_moduleCoverageOk = (fun (oi : t_OwnerIndex) (inherited : string B_dData_dList.t_List) (name : string) (prog : Elab_dTypes.t_DtProgram) (mi : t_ModuleIface) -> (let present = (v_ifaceNamesOf mi) in (((((v_allOwnedPresent oi) inherited) name) (v_artifactNamesOf prog)) present)))

# 889 "Vuna/Compiler/Driver/Iface.vuna"
let v_ifaceOfModule = (fun (pkg : string) (si : t_SourceInfo) (knownDeps : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (inherited : string B_dData_dList.t_List) (clean : t_ModuleIface B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (norm : (string) -> string) (name : string) -> (let ourModules = (Loader_dModules.v_moduleTopoOrder ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> ((Loader_dModules.v_modulePackageOf m) = pkg))) modules)) in (let declModules = ((B_dData_dList.v_map (v_unitOwnersOfModuleWith clean)) modules) in (let meta = ((Driver_dOwner.v_splitMetaOf declModules) B_dData_dList.C_List_Nil) in (let oi = ((v_ownerIndexOf meta) (Elab_dTypes.v_dtProgDatas prog)) in (let parts = ((v_progPartsOf oi) prog) in (let ourNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) ourModules) in (match ((v_findNamedModule ourModules) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["iface: module "; name; " is not part of the checked package"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__109) -> (let mi0 = (((((((v_mkIfaceBase pkg) parts) prog) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = si }, B_dData_dList.C_List_Nil))) B_dData_dList.C_List_Nil) norm) dtb__109) in (let tbl = ((B_dData_dList.v_append knownDeps) ((B_dData_dList.v_map (fun (x : t_ModuleIface) -> { B_dData_dPair.f_Pair_first = (v_miNameOf x); B_dData_dPair.f_Pair_second = (v_miIfaceHashOf x) })) ((B_dData_dList.v_append clean) (B_dData_dList.C_List__x58__x58_ (mi0, B_dData_dList.C_List_Nil))))) in (let mi = ((((v_finishIface tbl) B_dData_dList.C_List_Nil) dtb__109) mi0) in ((Base_dCommon.v_bind (v_preparedForModule dtb__109)) (fun (prep : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let miP = ((v_setPrepared prep) mi) in (if (((((v_moduleCoverageOk oi) inherited) name) prog) miP) then (Base_dDiag.C_Check_OkC (miP)) else (Base_dDiag.v_icInternal (String.concat "" ["iface: module "; name; " has uncovered artifacts"])))))))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 913 "Vuna/Compiler/Driver/Iface.vuna"
let[@tail_mod_cons] rec v_moduleNamesOf = (fun (mc0 : t_ModuleIface B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (B_dData_dList.C_List__x58__x58_ ((v_miNameOf dtb__110), (v_moduleNamesOf dtb__111)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 918 "Vuna/Compiler/Driver/Iface.vuna"
let v_encSourceInfo = (fun (s : t_SourceInfo) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (s).f_SourceInfo_siPath) ((Base_dBytes.v_encStr (s).f_SourceInfo_siHash) ((Base_dBytes.v_encInt (s).f_SourceInfo_siMtime) ((Base_dBytes.v_encInt (s).f_SourceInfo_siSize) acc)))))

# 921 "Vuna/Compiler/Driver/Iface.vuna"
let v_decSourceInfo = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (path : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (hash : string) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decInt (fuel - 1)) b2)) (fun (mtime : int) (b3 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decInt (fuel - 1)) b3)) (fun (size : int) (b4 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { f_SourceInfo_siPath = path; f_SourceInfo_siHash = hash; f_SourceInfo_siMtime = mtime; f_SourceInfo_siSize = size }; B_dData_dPair.f_Pair_second = b4 })))))))))))

# 927 "Vuna/Compiler/Driver/Iface.vuna"
let v_encDepPair = (fun (mc0 : (string, string) B_dData_dPair.t_Pair) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__112; B_dData_dPair.f_Pair_second = dtb__113 } -> ((Base_dBytes.v_encStr dtb__112) ((Base_dBytes.v_encStr dtb__113) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 930 "Vuna/Compiler/Driver/Iface.vuna"
let v_decDepPair = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (n : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (h : string) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = { B_dData_dPair.f_Pair_first = n; B_dData_dPair.f_Pair_second = h }; B_dData_dPair.f_Pair_second = b2 })))))))

# 937 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleIfacePayload = (fun (m : t_ModuleIface) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (m).f_ModuleIface_miName) ((Base_dBytes.v_encStr (m).f_ModuleIface_miPackage) ((v_encSourceInfo (m).f_ModuleIface_miSource) ((Base_dBytes.v_encStr (m).f_ModuleIface_miIfaceHash) (((Base_dBytes.v_encList v_encDepPair) (m).f_ModuleIface_miDepHashes) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleIface_miImports) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encImport) (m).f_ModuleIface_miImplicitImports) (((Base_dBytes.v_encList Elab_dCanonical.v_encExportEntry) (m).f_ModuleIface_miExports) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encFixity) (m).f_ModuleIface_miFixities) (((Base_dBytes.v_encList Elab_dCanonical.v_encRecordMeta) (m).f_ModuleIface_miRecords) (((Base_dBytes.v_encList Frontend_dCanonical_dAst.v_encDecl) (m).f_ModuleIface_miPrepared) ((Driver_dCache.v_encCachedProgram (m).f_ModuleIface_miCached) (((Base_dBytes.v_encList Driver_dCache.v_encDefLoc) (m).f_ModuleIface_miDefLocs) acc))))))))))))))

# 944 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleIfaceAt = v_encModuleIfacePayload

# 947 "Vuna/Compiler/Driver/Iface.vuna"
let v_encModuleIface = (fun (m : t_ModuleIface) -> ((Base_dBytes.v_encTop v_encModuleIfacePayload) m))

# 953 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleIfacePayload = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun p1 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dBytes.v_decStr (fuel - 1)) (B_dData_dPair.v_secondOf p1))) (fun p2 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((v_decSourceInfo (fuel - 1)) (B_dData_dPair.v_secondOf p2))) (fun p3 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Base_dBytes.v_decStr (fuel - 1)) (B_dData_dPair.v_secondOf p3))) (fun p4 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList v_decDepPair) (fuel - 1)) (B_dData_dPair.v_secondOf p4))) (fun p5 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dPair.v_secondOf p5))) (fun p6 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decImport) (fuel - 1)) (B_dData_dPair.v_secondOf p6))) (fun p7 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Elab_dCanonical.v_decExportEntry) (fuel - 1)) (B_dData_dPair.v_secondOf p7))) (fun p8 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decFixity) (fuel - 1)) (B_dData_dPair.v_secondOf p8))) (fun p9 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Elab_dCanonical.v_decRecordMeta) (fuel - 1)) (B_dData_dPair.v_secondOf p9))) (fun p10 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Frontend_dCanonical_dAst.v_decDecl) (fuel - 1)) (B_dData_dPair.v_secondOf p10))) (fun p11 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) ((Driver_dCache.v_decCachedProgram (fuel - 1)) (B_dData_dPair.v_secondOf p11))) (fun p12 -> (((B_dTrait_dMonad.v__x62__x62__x61_ B_dData_dMaybe.v_Monad_ucc99eea03f4e7df1_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (((Base_dBytes.v_decList Driver_dCache.v_decDefLoc) (fuel - 1)) (B_dData_dPair.v_secondOf p12))) (fun p13 -> ((B_dTrait_dApplicative.v_pure B_dData_dMaybe.v_Applicative_u19070277251d295b_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) { B_dData_dPair.f_Pair_first = { f_ModuleIface_miName = (B_dData_dPair.v_firstOf p1); f_ModuleIface_miPackage = (B_dData_dPair.v_firstOf p2); f_ModuleIface_miSource = (B_dData_dPair.v_firstOf p3); f_ModuleIface_miIfaceHash = (B_dData_dPair.v_firstOf p4); f_ModuleIface_miDepHashes = (B_dData_dPair.v_firstOf p5); f_ModuleIface_miImports = (B_dData_dPair.v_firstOf p6); f_ModuleIface_miImplicitImports = (B_dData_dPair.v_firstOf p7); f_ModuleIface_miExports = (B_dData_dPair.v_firstOf p8); f_ModuleIface_miFixities = (B_dData_dPair.v_firstOf p9); f_ModuleIface_miRecords = (B_dData_dPair.v_firstOf p10); f_ModuleIface_miPrepared = (B_dData_dPair.v_firstOf p11); f_ModuleIface_miCached = (B_dData_dPair.v_firstOf p12); f_ModuleIface_miDefLocs = (B_dData_dPair.v_firstOf p13) }; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p13) }))))))))))))))))))))))))))))

# 950 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleIfaceAt = v_decModuleIfacePayload

# 972 "Vuna/Compiler/Driver/Iface.vuna"
let v_decModuleIfaceComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decModuleIfacePayload (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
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
let v_miName = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__133; f_ModuleIface_miPackage = dtb__134; f_ModuleIface_miSource = dtb__135; f_ModuleIface_miIfaceHash = dtb__136; f_ModuleIface_miDepHashes = dtb__137; f_ModuleIface_miImports = dtb__138; f_ModuleIface_miImplicitImports = dtb__139; f_ModuleIface_miExports = dtb__140; f_ModuleIface_miFixities = dtb__141; f_ModuleIface_miRecords = dtb__142; f_ModuleIface_miPrepared = dtb__143; f_ModuleIface_miCached = dtb__144; f_ModuleIface_miDefLocs = dtb__145 } -> dtb__133
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Driver/Iface.vuna"
let v_miPackage = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__146; f_ModuleIface_miPackage = dtb__147; f_ModuleIface_miSource = dtb__148; f_ModuleIface_miIfaceHash = dtb__149; f_ModuleIface_miDepHashes = dtb__150; f_ModuleIface_miImports = dtb__151; f_ModuleIface_miImplicitImports = dtb__152; f_ModuleIface_miExports = dtb__153; f_ModuleIface_miFixities = dtb__154; f_ModuleIface_miRecords = dtb__155; f_ModuleIface_miPrepared = dtb__156; f_ModuleIface_miCached = dtb__157; f_ModuleIface_miDefLocs = dtb__158 } -> dtb__147
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Iface.vuna"
let v_miSource = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__159; f_ModuleIface_miPackage = dtb__160; f_ModuleIface_miSource = dtb__161; f_ModuleIface_miIfaceHash = dtb__162; f_ModuleIface_miDepHashes = dtb__163; f_ModuleIface_miImports = dtb__164; f_ModuleIface_miImplicitImports = dtb__165; f_ModuleIface_miExports = dtb__166; f_ModuleIface_miFixities = dtb__167; f_ModuleIface_miRecords = dtb__168; f_ModuleIface_miPrepared = dtb__169; f_ModuleIface_miCached = dtb__170; f_ModuleIface_miDefLocs = dtb__171 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Driver/Iface.vuna"
let v_miIfaceHash = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__172; f_ModuleIface_miPackage = dtb__173; f_ModuleIface_miSource = dtb__174; f_ModuleIface_miIfaceHash = dtb__175; f_ModuleIface_miDepHashes = dtb__176; f_ModuleIface_miImports = dtb__177; f_ModuleIface_miImplicitImports = dtb__178; f_ModuleIface_miExports = dtb__179; f_ModuleIface_miFixities = dtb__180; f_ModuleIface_miRecords = dtb__181; f_ModuleIface_miPrepared = dtb__182; f_ModuleIface_miCached = dtb__183; f_ModuleIface_miDefLocs = dtb__184 } -> dtb__175
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Iface.vuna"
let v_miDepHashes = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__185; f_ModuleIface_miPackage = dtb__186; f_ModuleIface_miSource = dtb__187; f_ModuleIface_miIfaceHash = dtb__188; f_ModuleIface_miDepHashes = dtb__189; f_ModuleIface_miImports = dtb__190; f_ModuleIface_miImplicitImports = dtb__191; f_ModuleIface_miExports = dtb__192; f_ModuleIface_miFixities = dtb__193; f_ModuleIface_miRecords = dtb__194; f_ModuleIface_miPrepared = dtb__195; f_ModuleIface_miCached = dtb__196; f_ModuleIface_miDefLocs = dtb__197 } -> dtb__189
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/Iface.vuna"
let v_miImports = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__198; f_ModuleIface_miPackage = dtb__199; f_ModuleIface_miSource = dtb__200; f_ModuleIface_miIfaceHash = dtb__201; f_ModuleIface_miDepHashes = dtb__202; f_ModuleIface_miImports = dtb__203; f_ModuleIface_miImplicitImports = dtb__204; f_ModuleIface_miExports = dtb__205; f_ModuleIface_miFixities = dtb__206; f_ModuleIface_miRecords = dtb__207; f_ModuleIface_miPrepared = dtb__208; f_ModuleIface_miCached = dtb__209; f_ModuleIface_miDefLocs = dtb__210 } -> dtb__203
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/Iface.vuna"
let v_miImplicitImports = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__211; f_ModuleIface_miPackage = dtb__212; f_ModuleIface_miSource = dtb__213; f_ModuleIface_miIfaceHash = dtb__214; f_ModuleIface_miDepHashes = dtb__215; f_ModuleIface_miImports = dtb__216; f_ModuleIface_miImplicitImports = dtb__217; f_ModuleIface_miExports = dtb__218; f_ModuleIface_miFixities = dtb__219; f_ModuleIface_miRecords = dtb__220; f_ModuleIface_miPrepared = dtb__221; f_ModuleIface_miCached = dtb__222; f_ModuleIface_miDefLocs = dtb__223 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/Iface.vuna"
let v_miExports = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__224; f_ModuleIface_miPackage = dtb__225; f_ModuleIface_miSource = dtb__226; f_ModuleIface_miIfaceHash = dtb__227; f_ModuleIface_miDepHashes = dtb__228; f_ModuleIface_miImports = dtb__229; f_ModuleIface_miImplicitImports = dtb__230; f_ModuleIface_miExports = dtb__231; f_ModuleIface_miFixities = dtb__232; f_ModuleIface_miRecords = dtb__233; f_ModuleIface_miPrepared = dtb__234; f_ModuleIface_miCached = dtb__235; f_ModuleIface_miDefLocs = dtb__236 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Iface.vuna"
let v_miFixities = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__237; f_ModuleIface_miPackage = dtb__238; f_ModuleIface_miSource = dtb__239; f_ModuleIface_miIfaceHash = dtb__240; f_ModuleIface_miDepHashes = dtb__241; f_ModuleIface_miImports = dtb__242; f_ModuleIface_miImplicitImports = dtb__243; f_ModuleIface_miExports = dtb__244; f_ModuleIface_miFixities = dtb__245; f_ModuleIface_miRecords = dtb__246; f_ModuleIface_miPrepared = dtb__247; f_ModuleIface_miCached = dtb__248; f_ModuleIface_miDefLocs = dtb__249 } -> dtb__245
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/Iface.vuna"
let v_miRecords = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__250; f_ModuleIface_miPackage = dtb__251; f_ModuleIface_miSource = dtb__252; f_ModuleIface_miIfaceHash = dtb__253; f_ModuleIface_miDepHashes = dtb__254; f_ModuleIface_miImports = dtb__255; f_ModuleIface_miImplicitImports = dtb__256; f_ModuleIface_miExports = dtb__257; f_ModuleIface_miFixities = dtb__258; f_ModuleIface_miRecords = dtb__259; f_ModuleIface_miPrepared = dtb__260; f_ModuleIface_miCached = dtb__261; f_ModuleIface_miDefLocs = dtb__262 } -> dtb__259
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/Iface.vuna"
let v_miPrepared = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__263; f_ModuleIface_miPackage = dtb__264; f_ModuleIface_miSource = dtb__265; f_ModuleIface_miIfaceHash = dtb__266; f_ModuleIface_miDepHashes = dtb__267; f_ModuleIface_miImports = dtb__268; f_ModuleIface_miImplicitImports = dtb__269; f_ModuleIface_miExports = dtb__270; f_ModuleIface_miFixities = dtb__271; f_ModuleIface_miRecords = dtb__272; f_ModuleIface_miPrepared = dtb__273; f_ModuleIface_miCached = dtb__274; f_ModuleIface_miDefLocs = dtb__275 } -> dtb__273
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/Iface.vuna"
let v_miCached = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__276; f_ModuleIface_miPackage = dtb__277; f_ModuleIface_miSource = dtb__278; f_ModuleIface_miIfaceHash = dtb__279; f_ModuleIface_miDepHashes = dtb__280; f_ModuleIface_miImports = dtb__281; f_ModuleIface_miImplicitImports = dtb__282; f_ModuleIface_miExports = dtb__283; f_ModuleIface_miFixities = dtb__284; f_ModuleIface_miRecords = dtb__285; f_ModuleIface_miPrepared = dtb__286; f_ModuleIface_miCached = dtb__287; f_ModuleIface_miDefLocs = dtb__288 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/Iface.vuna"
let v_miDefLocs = (fun (p : t_ModuleIface) -> (match p with
  | { f_ModuleIface_miName = dtb__289; f_ModuleIface_miPackage = dtb__290; f_ModuleIface_miSource = dtb__291; f_ModuleIface_miIfaceHash = dtb__292; f_ModuleIface_miDepHashes = dtb__293; f_ModuleIface_miImports = dtb__294; f_ModuleIface_miImplicitImports = dtb__295; f_ModuleIface_miExports = dtb__296; f_ModuleIface_miFixities = dtb__297; f_ModuleIface_miRecords = dtb__298; f_ModuleIface_miPrepared = dtb__299; f_ModuleIface_miCached = dtb__300; f_ModuleIface_miDefLocs = dtb__301 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Driver/Iface.vuna"
let v_csNext = (fun (p : t_CanonState) -> (match p with
  | { f_CanonState_csNext = dtb__302; f_CanonState_csMap = dtb__303 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Driver/Iface.vuna"
let v_csMap = (fun (p : t_CanonState) -> (match p with
  | { f_CanonState_csNext = dtb__304; f_CanonState_csMap = dtb__305 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiDef = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__306; f_OwnerIndex_oiData = dtb__307; f_OwnerIndex_oiCtor = dtb__308; f_OwnerIndex_oiKnown = dtb__309 } -> dtb__306
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiData = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__310; f_OwnerIndex_oiData = dtb__311; f_OwnerIndex_oiCtor = dtb__312; f_OwnerIndex_oiKnown = dtb__313 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiCtor = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__314; f_OwnerIndex_oiData = dtb__315; f_OwnerIndex_oiCtor = dtb__316; f_OwnerIndex_oiKnown = dtb__317 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vuna/Compiler/Driver/Iface.vuna"
let v_oiKnown = (fun (p : t_OwnerIndex) -> (match p with
  | { f_OwnerIndex_oiDef = dtb__318; f_OwnerIndex_oiData = dtb__319; f_OwnerIndex_oiCtor = dtb__320; f_OwnerIndex_oiKnown = dtb__321 } -> dtb__321
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppSols = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__322; f_ProgParts_ppDatas = dtb__323; f_ProgParts_ppDefs = dtb__324; f_ProgParts_ppGlobals = dtb__325; f_ProgParts_ppInsts = dtb__326; f_ProgParts_ppClasses = dtb__327 } -> dtb__322
  | _ -> failwith "DT: impossible branch"
))

# 598 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppDatas = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__328; f_ProgParts_ppDatas = dtb__329; f_ProgParts_ppDefs = dtb__330; f_ProgParts_ppGlobals = dtb__331; f_ProgParts_ppInsts = dtb__332; f_ProgParts_ppClasses = dtb__333 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppDefs = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__334; f_ProgParts_ppDatas = dtb__335; f_ProgParts_ppDefs = dtb__336; f_ProgParts_ppGlobals = dtb__337; f_ProgParts_ppInsts = dtb__338; f_ProgParts_ppClasses = dtb__339 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppGlobals = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__340; f_ProgParts_ppDatas = dtb__341; f_ProgParts_ppDefs = dtb__342; f_ProgParts_ppGlobals = dtb__343; f_ProgParts_ppInsts = dtb__344; f_ProgParts_ppClasses = dtb__345 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppInsts = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__346; f_ProgParts_ppDatas = dtb__347; f_ProgParts_ppDefs = dtb__348; f_ProgParts_ppGlobals = dtb__349; f_ProgParts_ppInsts = dtb__350; f_ProgParts_ppClasses = dtb__351 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/Iface.vuna"
let v_ppClasses = (fun (p : t_ProgParts) -> (match p with
  | { f_ProgParts_ppSols = dtb__352; f_ProgParts_ppDatas = dtb__353; f_ProgParts_ppDefs = dtb__354; f_ProgParts_ppGlobals = dtb__355; f_ProgParts_ppInsts = dtb__356; f_ProgParts_ppClasses = dtb__357 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))
