open Vuna_runtime
type t_DependencySource = C_DependencySource_DepPath of (string) | C_DependencySource_DepGit of (string) * (string) | C_DependencySource_DepUrl of (string)
and t_Dependency = { f_Dependency_depAlias : string; f_Dependency_depSource : t_DependencySource; f_Dependency_depHash : string B_dData_dMaybe.t_Maybe; f_Dependency_depIdentity : string B_dData_dMaybe.t_Maybe }
and t_Layer = { f_Layer_layerName : string; f_Layer_layerUses : string Core.t_List; f_Layer_layerLine : int }
and t_Manifest = { f_Manifest_manifestName : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestMembers : string Core.t_List; f_Manifest_manifestIsWorkspace : bool; f_Manifest_manifestExports : string Core.t_List B_dData_dMaybe.t_Maybe; f_Manifest_manifestDependencies : t_Dependency Core.t_List; f_Manifest_manifestAppDependencies : t_Dependency Core.t_List; f_Manifest_manifestTestDependencies : t_Dependency Core.t_List; f_Manifest_manifestPath : string; f_Manifest_manifestDiagFormat : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagMaxErrors : int B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagLang : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagDenyWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestRegistryIndex : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestLayers : t_Layer Core.t_List }
and t_FieldKind = C_FieldKind_FkString | C_FieldKind_FkStringList | C_FieldKind_FkInt | C_FieldKind_FkBool
and t_FieldValue = C_FieldValue_FvString of (string) | C_FieldValue_FvStringList of (string Core.t_List) | C_FieldValue_FvInt of (int) | C_FieldValue_FvBool of (bool)
and t_Field = { f_Field_fieldSection : string Core.t_List; f_Field_fieldKey : string; f_Field_fieldKind : t_FieldKind }
and t_DepSourceField = { f_DepSourceField_depSourceFieldKey : string; f_DepSourceField_depSourceFieldSet : (string) -> (t_DepAcc) -> t_DepAcc }
and t_ManifestSchema = { f_ManifestSchema_schemaFields : t_Field Core.t_List; f_ManifestSchema_schemaDepKeys : t_DepSourceField Core.t_List }
and t_DepAcc = { f_DepAcc_depAccAlias : string; f_DepAcc_depAccPath : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccGit : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccRev : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccUrl : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccHash : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccIdentity : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccTableLine : int }

# 45 "Vunac/Frontend/Manifest.vuna"
let v_depAliasOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__0; f_Dependency_depSource = dtb__1; f_Dependency_depHash = dtb__2; f_Dependency_depIdentity = dtb__3 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vunac/Frontend/Manifest.vuna"
let v_depSourceOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__4; f_Dependency_depSource = dtb__5; f_Dependency_depHash = dtb__6; f_Dependency_depIdentity = dtb__7 } -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vunac/Frontend/Manifest.vuna"
let v_depHashOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__8; f_Dependency_depSource = dtb__9; f_Dependency_depHash = dtb__10; f_Dependency_depIdentity = dtb__11 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Frontend/Manifest.vuna"
let v_depIdentityOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__12; f_Dependency_depSource = dtb__13; f_Dependency_depHash = dtb__14; f_Dependency_depIdentity = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Frontend/Manifest.vuna"
let v_depSourceText = (fun (mc0 : t_DependencySource) -> (match mc0 with
  | C_DependencySource_DepUrl (dtb__16) -> ("url:" ^ dtb__16)
  | C_DependencySource_DepGit (dtb__17, dtb__18) -> (String.concat "" ["git:"; dtb__17; "@"; dtb__18])
  | C_DependencySource_DepPath (dtb__19) -> ("path:" ^ dtb__19)
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vunac/Frontend/Manifest.vuna"
let rec v_lookupDepSourceField = (fun (mc0 : string) (mc1 : t_DepSourceField Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((dtb__20).f_DepSourceField_depSourceFieldKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_lookupDepSourceField mc0) dtb__21))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vunac/Frontend/Manifest.vuna"
let v_emptyDepAcc = (fun (alias : string) (line : int) -> { f_DepAcc_depAccAlias = alias; f_DepAcc_depAccPath = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccGit = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccRev = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccUrl = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccHash = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccIdentity = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccTableLine = line })

# 163 "Vunac/Frontend/Manifest.vuna"
let v_isDigitChar = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 166 "Vunac/Frontend/Manifest.vuna"
let v_isUpperAlphaChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 169 "Vunac/Frontend/Manifest.vuna"
let v_isLowerAlphaChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 172 "Vunac/Frontend/Manifest.vuna"
let rec v_sameSection = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (((Core.v__x61__x61_ _uctx0) dtb__22) dtb__24) then (((v_sameSection _uctx0) dtb__23) dtb__25) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vunac/Frontend/Manifest.vuna"
let rec v_lookupFieldIn = (fun (mc0 : string Core.t_List) (mc1 : string) (mc2 : t_Field Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__26).f_Field_fieldSection) mc0) then ((dtb__26).f_Field_fieldKey = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else (((v_lookupFieldIn mc0) mc1) dtb__27))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vunac/Frontend/Manifest.vuna"
let v_fieldLine = (fun (_upath : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> 1
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vunac/Frontend/Manifest.vuna"
let v_rawStringField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (match dtb__29 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__30) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__30))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 190 "Vunac/Frontend/Manifest.vuna"
let v_rawStringListField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match dtb__31 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__32) -> (match (Frontend_dToml.v_arrayStrings dtb__32) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (key))) key)
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__33))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 200 "Vunac/Frontend/Manifest.vuna"
let v_rawIntField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (match dtb__34 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__35) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__35))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 207 "Vunac/Frontend/Manifest.vuna"
let v_rawBoolField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__37) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__37))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 229 "Vunac/Frontend/Manifest.vuna"
let v_fvString = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvString (dtb__38) -> (B_dData_dMaybe.C_Maybe_Just (dtb__38))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 233 "Vunac/Frontend/Manifest.vuna"
let v_fvStringList = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvStringList (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just (dtb__39))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 237 "Vunac/Frontend/Manifest.vuna"
let v_fvInt = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvInt (dtb__40) -> (B_dData_dMaybe.C_Maybe_Just (dtb__40))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 241 "Vunac/Frontend/Manifest.vuna"
let v_fvBool = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvBool (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (dtb__41))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 262 "Vunac/Frontend/Manifest.vuna"
let v_orEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> dtb__42
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vunac/Frontend/Manifest.vuna"
let v_isLayersSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__43, dtb__44) -> (if (dtb__43 = "layers") then (match dtb__44 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> true
  | _ -> false
) else false)
  | _ -> false
))

# 273 "Vunac/Frontend/Manifest.vuna"
let rec v_layerSeen = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (mc0 = dtb__47) then true else ((v_layerSeen mc0) dtb__48))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vunac/Frontend/Manifest.vuna"
let rec v_collectLayers = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) (mc2 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> (match dtb__49 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__51; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__52; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__53; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__54 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__51) (Core.C_List__x58__x58_ ("layers", Core.C_List_Nil))) then (if ((v_layerSeen dtb__52) mc2) then (((v_collectLayers mc0) dtb__50) mc2) else (match dtb__53 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__55) -> (match (Frontend_dToml.v_arrayStrings dtb__55) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__54) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__52))) dtb__52)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> ((Base_dCheck.v_bind (((v_collectLayers mc0) dtb__50) (Core.C_List__x58__x58_ (dtb__52, mc2)))) (fun (ls : t_Layer Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_Layer_layerName = dtb__52; f_Layer_layerUses = dtb__56; f_Layer_layerLine = dtb__54 }, ls))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__54) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__52))) dtb__52)
)) else (((v_collectLayers mc0) dtb__50) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vunac/Frontend/Manifest.vuna"
let rec v_layerUsesOf = (fun (mc0 : t_Layer Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__57, dtb__58) -> (if ((dtb__57).f_Layer_layerName = mc1) then (dtb__57).f_Layer_layerUses else ((v_layerUsesOf dtb__58) mc1))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vunac/Frontend/Manifest.vuna"
let rec v_reachesFrom = (fun (fuel : int) (layers : t_Layer Core.t_List) (todo : string B_dContainer_dQueue.t_Queue) (seen : string Core.t_List) (target : string) -> (if (fuel <= 0) then false else (let nd_uscrut5 = (B_dContainer_dQueue.v_pop todo) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (if (dtb__60 = target) then true else (if ((v_layerSeen dtb__60) seen) then (((((v_reachesFrom (fuel - 1)) layers) dtb__61) seen) target) else (((((v_reachesFrom (fuel - 1)) layers) ((B_dContainer_dQueue.v_pushAll ((v_layerUsesOf layers) dtb__60)) dtb__61)) (Core.C_List__x58__x58_ (dtb__60, seen))) target)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 311 "Vunac/Frontend/Manifest.vuna"
let rec v_layerUsesTotal = (fun (mc0 : t_Layer Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> ((B_dData_dList.v_length (dtb__62).f_Layer_layerUses) + (v_layerUsesTotal dtb__63))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vunac/Frontend/Manifest.vuna"
let v_layerVisitBound = (fun (layers : t_Layer Core.t_List) -> (((v_layerUsesTotal layers) + (B_dData_dList.v_length layers)) + 1))

# 315 "Vunac/Frontend/Manifest.vuna"
let v_layerHasCycle = (fun (layers : t_Layer Core.t_List) (l : t_Layer) -> (((((v_reachesFrom (v_layerVisitBound layers)) layers) (B_dContainer_dQueue.v_fromList ((v_layerUsesOf layers) (l).f_Layer_layerName))) Core.C_List_Nil) (l).f_Layer_layerName))

# 343 "Vunac/Frontend/Manifest.vuna"
let v_isDepTableSectionFor = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | Core.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | Core.C_List_Nil -> (dtb__64 = mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 347 "Vunac/Frontend/Manifest.vuna"
let v_isDepTableSection = (v_isDepTableSectionFor "dependencies")

# 352 "Vunac/Frontend/Manifest.vuna"
let v_isLintSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (if (dtb__68 = "lint") then true else false)
  | _ -> false
))

# 356 "Vunac/Frontend/Manifest.vuna"
let v_isTestSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__70, dtb__71) -> (if (dtb__70 = "test") then true else false)
  | _ -> false
))

# 360 "Vunac/Frontend/Manifest.vuna"
let v_depAliasOfSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | Core.C_List_Nil -> dtb__74
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 368 "Vunac/Frontend/Manifest.vuna"
let rec v_sectionHasField = (fun (mc0 : string Core.t_List) (mc1 : t_Field Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__76).f_Field_fieldSection) mc0) then true else ((v_sectionHasField mc0) dtb__77))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vunac/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((dtb__78).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__79))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vunac/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc Core.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (Core.C_List__x58__x58_ (((v_emptyDepAcc alias) line), Core.C_List_Nil)))))

# 429 "Vunac/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((dtb__80).f_DepAcc_depAccAlias = mc0) then (Core.C_List__x58__x58_ ((mc1 dtb__80), dtb__81)) else (Core.C_List__x58__x58_ (dtb__80, (((v_mapAcc mc0) mc1) dtb__81))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vunac/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 437 "Vunac/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 440 "Vunac/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 443 "Vunac/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 446 "Vunac/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 449 "Vunac/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 127 "Vunac/Frontend/Manifest.vuna"
let v_manifestSchema = { f_ManifestSchema_schemaFields = (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("package", Core.C_List_Nil)); f_Field_fieldKey = "name"; f_Field_fieldKind = C_FieldKind_FkString }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("workspace", Core.C_List_Nil)); f_Field_fieldKey = "members"; f_Field_fieldKind = C_FieldKind_FkStringList }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("export", Core.C_List_Nil)); f_Field_fieldKey = "modules"; f_Field_fieldKind = C_FieldKind_FkStringList }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "format"; f_Field_fieldKind = C_FieldKind_FkString }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "max-errors"; f_Field_fieldKind = C_FieldKind_FkInt }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "lang"; f_Field_fieldKind = C_FieldKind_FkString }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "deny-warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("registry", Core.C_List_Nil)); f_Field_fieldKey = "index"; f_Field_fieldKind = C_FieldKind_FkString }, Core.C_List_Nil)))))))))))))))))); f_ManifestSchema_schemaDepKeys = (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "path"; f_DepSourceField_depSourceFieldSet = v_setAccPath }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "git"; f_DepSourceField_depSourceFieldSet = v_setAccGit }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "rev"; f_DepSourceField_depSourceFieldSet = v_setAccRev }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "url"; f_DepSourceField_depSourceFieldSet = v_setAccUrl }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "hash"; f_DepSourceField_depSourceFieldSet = v_setAccHash }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "identity"; f_DepSourceField_depSourceFieldSet = v_setAccIdentity }, Core.C_List_Nil)))))))))))) }

# 216 "Vunac/Frontend/Manifest.vuna"
let v_readField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (match (((v_lookupFieldIn section) key) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (match (dtb__82).f_Field_fieldKind with
  | C_FieldKind_FkString -> ((Base_dCheck.v_bind ((((v_rawStringField path) section) key) entries)) (fun (v : string B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvString (_heta0)))) v)))))
  | C_FieldKind_FkStringList -> ((Base_dCheck.v_bind ((((v_rawStringListField path) section) key) entries)) (fun (v : string Core.t_List B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvStringList (_heta0)))) v)))))
  | C_FieldKind_FkInt -> ((Base_dCheck.v_bind ((((v_rawIntField path) section) key) entries)) (fun (v : int B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvInt (_heta0)))) v)))))
  | C_FieldKind_FkBool -> ((Base_dCheck.v_bind ((((v_rawBoolField path) section) key) entries)) (fun (v : bool B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvBool (_heta0)))) v)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["manifest field "; (Base_dLoc.v_joinDots ((B_dData_dList.v_append section) (Core.C_List__x58__x58_ (key, Core.C_List_Nil)))); " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vunac/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvString) v))))))

# 249 "Vunac/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvStringList) v))))))

# 254 "Vunac/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvInt) v))))))

# 258 "Vunac/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvBool) v))))))

# 365 "Vunac/Frontend/Manifest.vuna"
let v_schemaSectionKnown = (fun (section : string Core.t_List) -> ((v_sectionHasField section) (v_manifestSchema).f_ManifestSchema_schemaFields))

# 374 "Vunac/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__83; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__84; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__85; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__86 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) Core.C_List_Nil) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_UnexpectedTopLevelKey (dtb__84))) dtb__84) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) (Core.C_List__x58__x58_ ("layers", Core.C_List_Nil))) then (match dtb__85 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__87) -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__84))) dtb__84)
) else (if (v_isLayersSection dtb__83) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_LayerKeyMustBeQuoted ((Base_dLoc.v_joinDots ((B_dData_dList.v_append dtb__83) (Core.C_List__x58__x58_ (dtb__84, Core.C_List_Nil))))))) (Base_dLoc.v_joinDots ((B_dData_dList.v_append dtb__83) (Core.C_List__x58__x58_ (dtb__84, Core.C_List_Nil))))) else (if ((v_isDepTableSectionFor "app-dependencies") dtb__83) then (match ((v_lookupDepSourceField dtb__84) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__84, (v_depAliasOfSection dtb__83)))) dtb__84) (v_depAliasOfSection dtb__83))
  | _ -> failwith "DT: impossible branch"
) else (if ((v_isDepTableSectionFor "test-dependencies") dtb__83) then (match ((v_lookupDepSourceField dtb__84) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__84, (v_depAliasOfSection dtb__83)))) dtb__84) (v_depAliasOfSection dtb__83))
  | _ -> failwith "DT: impossible branch"
) else (if (v_isDepTableSection dtb__83) then (match ((v_lookupDepSourceField dtb__84) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__84, (v_depAliasOfSection dtb__83)))) dtb__84) (v_depAliasOfSection dtb__83))
  | _ -> failwith "DT: impossible branch"
) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) (Core.C_List__x58__x58_ ("dependencies", Core.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) (Core.C_List__x58__x58_ ("app-dependencies", Core.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) (Core.C_List__x58__x58_ ("test-dependencies", Core.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isLintSection dtb__83) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isTestSection dtb__83) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_schemaSectionKnown dtb__83) then (match (((v_lookupFieldIn dtb__83) dtb__84) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownKey (dtb__84, (Base_dLoc.v_joinDots dtb__83)))) dtb__84) (Base_dLoc.v_joinDots dtb__83))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__86) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSection ((Base_dLoc.v_joinDots dtb__83)))) (Base_dLoc.v_joinDots dtb__83))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vunac/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__92, dtb__93) -> (match ((v_checkOneEntry mc0) dtb__92) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__94) -> (Base_dDiagnostic.C_Check_ErrC (dtb__94))
  | Base_dDiagnostic.C_Check_OkC (dtb__95) -> ((v_checkEntries mc0) dtb__93)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vunac/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__96) -> (Base_dDiagnostic.C_Check_OkC (dtb__96))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) mc3) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedString (mc1))) mc1)
))

# 458 "Vunac/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc Core.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (match ((v_lookupDepSourceField key) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> ((Base_dCheck.v_bind ((((v_stringValueOf path) key) value) line)) (fun (s : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_mapAcc alias) ((dtb__97).f_DepSourceField_depSourceFieldSet s)) ensured)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["dependency source key "; key; " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
)))

# 469 "Vunac/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry Core.t_List) (mc3 : t_DepAcc Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__98 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__100; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__101; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__102; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__103 } -> (if ((v_isDepTableSectionFor mc1) dtb__100) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__100)) dtb__101) dtb__102) dtb__103) mc3) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__104) -> (Base_dDiagnostic.C_Check_ErrC (dtb__104))
  | Base_dDiagnostic.C_Check_OkC (dtb__105) -> ((((v_collectTables mc0) mc1) dtb__99) dtb__105)
  | _ -> failwith "DT: impossible branch"
) else ((((v_collectTables mc0) mc1) dtb__99) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc3))
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vunac/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry Core.t_List) (mc3 : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__106 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__108; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__109; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__110; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__111 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__108) (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))) then (match dtb__110 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__112) -> ((((v_collectStrings mc0) mc1) dtb__107) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__109; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__112; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__111 }, mc3)))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__111) (Base_dErrorCatalog_dPackage.C_PkgError_DependencyPathNotString (dtb__109))) dtb__109)
) else ((((v_collectStrings mc0) mc1) dtb__107) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vunac/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dLoc.v_normalizePath p)))))

# 494 "Vunac/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__113); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__116, dtb__117)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__119)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vunac/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc Core.t_List) (mc2 : t_Dependency Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__120, dtb__121) -> (match ((v_buildDependency mc0) dtb__120) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__122) -> (Base_dDiagnostic.C_Check_ErrC (dtb__122))
  | Base_dDiagnostic.C_Check_OkC (dtb__123) -> (((v_buildTables mc0) dtb__121) (Core.C_List__x58__x58_ (dtb__123, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vunac/Frontend/Manifest.vuna"
let v_depOfString = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__124; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__125; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__126 } -> { f_Dependency_depAlias = dtb__124; f_Dependency_depSource = (v_pathSource dtb__125); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing }
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vunac/Frontend/Manifest.vuna"
let v_collectDependenciesNamed = (fun (path : string) (name : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (match ((((v_collectStrings path) name) entries) Core.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__127) -> (Base_dDiagnostic.C_Check_ErrC (dtb__127))
  | Base_dDiagnostic.C_Check_OkC (dtb__128) -> (match ((((v_collectTables path) name) entries) Core.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__129) -> (Base_dDiagnostic.C_Check_ErrC (dtb__129))
  | Base_dDiagnostic.C_Check_OkC (dtb__130) -> (match (((v_buildTables path) dtb__130) Core.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__131) -> (Base_dDiagnostic.C_Check_ErrC (dtb__131))
  | Base_dDiagnostic.C_Check_OkC (dtb__132) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map v_depOfString) dtb__128)) dtb__132)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 536 "Vunac/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((v_collectDependenciesNamed path) "dependencies") entries))

# 539 "Vunac/Frontend/Manifest.vuna"
let v_collectAppDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((v_collectDependenciesNamed path) "app-dependencies") entries))

# 542 "Vunac/Frontend/Manifest.vuna"
let v_collectTestDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((v_collectDependenciesNamed path) "test-dependencies") entries))

# 562 "Vunac/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 565 "Vunac/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__133, dtb__134) -> (if (v_isHexChar dtb__133) then (v_allHex dtb__134) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vunac/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (Core.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (Core.dtp_unpack s)) else false)))

# 577 "Vunac/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (if (v_validHashText dtb__135) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_HashMalformed (dtb__135))) dtb__135))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vunac/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> (if (v_validHashText dtb__136) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMalformed (dtb__136))) dtb__136))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vunac/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__137; f_Dependency_depSource = dtb__138; f_Dependency_depHash = dtb__139; f_Dependency_depIdentity = dtb__140 } -> (if (dtb__137 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__140) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__141) -> (Base_dDiagnostic.C_Check_ErrC (dtb__141))
  | Base_dDiagnostic.C_Check_OkC (dtb__142) -> (match dtb__138 with
  | C_DependencySource_DepPath (dtb__143) -> (if (dtb__143 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_EmptyDependencyPath (dtb__137))) dtb__137) else (((v_checkHashForm mc0) dtb__137) dtb__139))
  | C_DependencySource_DepGit (dtb__144, dtb__145) -> (match dtb__139 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_MissingHash (dtb__137))) dtb__137)
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> (if (dtb__144 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing (dtb__137))) dtb__137) else (if (dtb__145 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_GitRevRequired (dtb__137))) dtb__137) else (((v_checkHashForm mc0) dtb__137) dtb__139)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__147) -> (match dtb__139 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_MissingHash (dtb__137))) dtb__137)
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (if (dtb__147 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing (dtb__137))) dtb__137) else (((v_checkHashForm mc0) dtb__137) dtb__139))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vunac/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_Dependency Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__149)) mc1) then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DuplicateDependency ((v_depAliasOf dtb__149)))) (v_depAliasOf dtb__149)) else (match ((v_validateDependency mc0) dtb__149) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__151) -> (Base_dDiagnostic.C_Check_ErrC (dtb__151))
  | Base_dDiagnostic.C_Check_OkC (dtb__152) -> (((v_validateDepsSeen mc0) (Core.C_List__x58__x58_ ((v_depAliasOf dtb__149), mc1))) dtb__150)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vunac/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency Core.t_List) -> (((v_validateDepsSeen path) Core.C_List_Nil) deps))

# 620 "Vunac/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (if (if (if (if (dtb__153 = "short") then true else (dtb__153 = "human")) then true else (dtb__153 = "json")) then true else (dtb__153 = "sarif")) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagFormat (dtb__153))) dtb__153))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vunac/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> (if (dtb__154 >= 1) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagMaxErrors ((string_of_int dtb__154)))) (string_of_int dtb__154)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vunac/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__155, dtb__156) -> (dtb__155 = mc1)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vunac/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__157, dtb__158) -> (match dtb__157 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__159; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__160; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__161; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__162 } -> (if ((v_startsWithSection dtb__159) mc1) then true else ((v_sectionPresent dtb__158) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vunac/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__163, dtb__164) -> (if ((v_sectionPresent mc1) dtb__163) then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_PackageSectionInWorkspaceRoot (dtb__163))) dtb__163) else (((v_checkRootSections mc0) mc1) dtb__164))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vunac/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string Core.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_MissingPackageName) else (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) mc3) Core.C_List_Nil) then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (Core.C_List__x58__x58_ ("package", (Core.C_List__x58__x58_ ("export", (Core.C_List__x58__x58_ ("layers", (Core.C_List__x58__x58_ ("dependencies", (Core.C_List__x58__x58_ ("app-dependencies", (Core.C_List__x58__x58_ ("test-dependencies", Core.C_List_Nil)))))))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vunac/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> (if (if (if (v_isLowerAlphaChar dtb__166) then true else (v_isDigitChar dtb__166)) then true else (dtb__166 = 45)) then (v_validPackageChars dtb__167) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 694 "Vunac/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (Core.dtp_unpack name)))

# 716 "Vunac/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (if (if (if (v_isUpperAlphaChar dtb__168) then true else (v_isLowerAlphaChar dtb__168)) then true else (v_isDigitChar dtb__168)) then true else (dtb__168 = 95)) then (v_validModuleTail dtb__169) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vunac/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__170, dtb__171) -> (if (v_isUpperAlphaChar dtb__170) then (v_validModuleTail dtb__171) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vunac/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (Core.dtp_unpack seg)))

# 705 "Vunac/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (v_validModuleSegment dtb__172) then (v_validModuleSegments dtb__173) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 702 "Vunac/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dLoc.v_splitOnDot name)))

# 334 "Vunac/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__174, dtb__175) -> (if (v_validModuleName dtb__174) then ((v_validateLayerTargets mc0) dtb__175) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_LayerInvalidTarget (dtb__174))) dtb__174))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vunac/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer Core.t_List) (mc2 : t_Layer Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__176, dtb__177) -> (if (v_validModuleName (dtb__176).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__176).f_Layer_layerUses) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__178) -> (Base_dDiagnostic.C_Check_ErrC (dtb__178))
  | Base_dDiagnostic.C_Check_OkC (dtb__179) -> (if ((v_layerHasCycle mc1) dtb__176) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) (dtb__176).f_Layer_layerLine) (Base_dErrorCatalog_dPackage.C_PkgError_LayerCycle ((dtb__176).f_Layer_layerName))) (dtb__176).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__177))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) (dtb__176).f_Layer_layerLine) (Base_dErrorCatalog_dPackage.C_PkgError_LayerInvalidName ((dtb__176).f_Layer_layerName))) (dtb__176).f_Layer_layerName))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 726 "Vunac/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (if (dtb__180 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc2) Base_dErrorCatalog_dPackage.C_PkgError_EmptyPackageName) else (if (v_validPackageName dtb__180) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc2) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidPackageName (dtb__180))) dtb__180)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiagnostic.C_Check_OkC (0)) else ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc2) Base_dErrorCatalog_dPackage.C_PkgError_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vunac/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> (if (dtb__181 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyMember) else ((v_validateMembers mc0) dtb__182))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vunac/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__183, dtb__184) -> (if (v_validModuleName dtb__183) then ((v_validateModules mc0) dtb__184) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidExportModule (dtb__183))) dtb__183))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 744 "Vunac/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> ((v_validateModules mc0) dtb__185)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 748 "Vunac/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__186; f_Manifest_manifestMembers = dtb__187; f_Manifest_manifestIsWorkspace = dtb__188; f_Manifest_manifestExports = dtb__189; f_Manifest_manifestDependencies = dtb__190; f_Manifest_manifestAppDependencies = dtb__191; f_Manifest_manifestTestDependencies = dtb__192; f_Manifest_manifestPath = dtb__193; f_Manifest_manifestDiagFormat = dtb__194; f_Manifest_manifestDiagWarnings = dtb__195; f_Manifest_manifestDiagMaxErrors = dtb__196; f_Manifest_manifestDiagLang = dtb__197; f_Manifest_manifestDiagDenyWarnings = dtb__198; f_Manifest_manifestRegistryIndex = dtb__199; f_Manifest_manifestLayers = dtb__200 } -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_validateName dtb__188) dtb__187) dtb__193) dtb__186)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateMembers dtb__193) dtb__187)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateExports dtb__193) dtb__189)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDependencies dtb__193) ((B_dData_dList.v_append dtb__190) dtb__191))) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) (((v_validateLayers dtb__193) dtb__200) dtb__200)) (fun _u -> ((Core.v_pure Base_dDiagnostic.v_Applicative_ue2e0552ca939fe75_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) { f_Manifest_manifestName = dtb__186; f_Manifest_manifestMembers = dtb__187; f_Manifest_manifestIsWorkspace = dtb__188; f_Manifest_manifestExports = dtb__189; f_Manifest_manifestDependencies = dtb__190; f_Manifest_manifestAppDependencies = dtb__191; f_Manifest_manifestTestDependencies = dtb__192; f_Manifest_manifestPath = dtb__193; f_Manifest_manifestDiagFormat = dtb__194; f_Manifest_manifestDiagWarnings = dtb__195; f_Manifest_manifestDiagMaxErrors = dtb__196; f_Manifest_manifestDiagLang = dtb__197; f_Manifest_manifestDiagDenyWarnings = dtb__198; f_Manifest_manifestRegistryIndex = dtb__199; f_Manifest_manifestLayers = dtb__200 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vunac/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 763 "Vunac/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__201, dtb__202) -> (if (dtb__201 = 47) then (v_dirResult (Core.dtp_pack (B_dData_dList.v_reverse dtb__202))) else (v_dirFromRev dtb__202))
  | Core.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 760 "Vunac/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (Core.dtp_unpack path))))

# 771 "Vunac/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dLoc.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 775 "Vunac/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (if (if (dtb__203 = "en") then true else (dtb__203 = "zh")) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagLang (dtb__203))) dtb__203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vunac/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) (((v_collectLayers path) entries) Core.C_List_Nil)) (fun layers -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("package", Core.C_List_Nil))) "name") entries)) (fun name -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringListField path) (Core.C_List__x58__x58_ ("workspace", Core.C_List_Nil))) "members") entries)) (fun members -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringListField path) (Core.C_List__x58__x58_ ("export", Core.C_List_Nil))) "modules") entries)) (fun exports -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectAppDependencies path) entries)) (fun appDeps -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectTestDependencies path) entries)) (fun testDeps -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "format") entries)) (fun diagFmt -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_intField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "lang") entries)) (fun diagLang -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("registry", Core.C_List_Nil))) "index") entries)) (fun regIndex -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((Core.v_pure Base_dDiagnostic.v_Applicative_ue2e0552ca939fe75_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestDependencies = deps; f_Manifest_manifestAppDependencies = appDeps; f_Manifest_manifestTestDependencies = testDeps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers }))))))))))))))))))))))))))))))))))))))

# 689 "Vunac/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCheck.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((v_buildManifest path) entries))))

# 39 "Vunac/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__204; f_Dependency_depSource = dtb__205; f_Dependency_depHash = dtb__206; f_Dependency_depIdentity = dtb__207 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vunac/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__208; f_Dependency_depSource = dtb__209; f_Dependency_depHash = dtb__210; f_Dependency_depIdentity = dtb__211 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vunac/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__212; f_Dependency_depSource = dtb__213; f_Dependency_depHash = dtb__214; f_Dependency_depIdentity = dtb__215 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vunac/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__216; f_Dependency_depSource = dtb__217; f_Dependency_depHash = dtb__218; f_Dependency_depIdentity = dtb__219 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__220; f_Layer_layerUses = dtb__221; f_Layer_layerLine = dtb__222 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__223; f_Layer_layerUses = dtb__224; f_Layer_layerLine = dtb__225 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vunac/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__226; f_Layer_layerUses = dtb__227; f_Layer_layerLine = dtb__228 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vunac/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__229; f_Manifest_manifestMembers = dtb__230; f_Manifest_manifestIsWorkspace = dtb__231; f_Manifest_manifestExports = dtb__232; f_Manifest_manifestDependencies = dtb__233; f_Manifest_manifestAppDependencies = dtb__234; f_Manifest_manifestTestDependencies = dtb__235; f_Manifest_manifestPath = dtb__236; f_Manifest_manifestDiagFormat = dtb__237; f_Manifest_manifestDiagWarnings = dtb__238; f_Manifest_manifestDiagMaxErrors = dtb__239; f_Manifest_manifestDiagLang = dtb__240; f_Manifest_manifestDiagDenyWarnings = dtb__241; f_Manifest_manifestRegistryIndex = dtb__242; f_Manifest_manifestLayers = dtb__243 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vunac/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__244; f_Manifest_manifestMembers = dtb__245; f_Manifest_manifestIsWorkspace = dtb__246; f_Manifest_manifestExports = dtb__247; f_Manifest_manifestDependencies = dtb__248; f_Manifest_manifestAppDependencies = dtb__249; f_Manifest_manifestTestDependencies = dtb__250; f_Manifest_manifestPath = dtb__251; f_Manifest_manifestDiagFormat = dtb__252; f_Manifest_manifestDiagWarnings = dtb__253; f_Manifest_manifestDiagMaxErrors = dtb__254; f_Manifest_manifestDiagLang = dtb__255; f_Manifest_manifestDiagDenyWarnings = dtb__256; f_Manifest_manifestRegistryIndex = dtb__257; f_Manifest_manifestLayers = dtb__258 } -> dtb__245
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__259; f_Manifest_manifestMembers = dtb__260; f_Manifest_manifestIsWorkspace = dtb__261; f_Manifest_manifestExports = dtb__262; f_Manifest_manifestDependencies = dtb__263; f_Manifest_manifestAppDependencies = dtb__264; f_Manifest_manifestTestDependencies = dtb__265; f_Manifest_manifestPath = dtb__266; f_Manifest_manifestDiagFormat = dtb__267; f_Manifest_manifestDiagWarnings = dtb__268; f_Manifest_manifestDiagMaxErrors = dtb__269; f_Manifest_manifestDiagLang = dtb__270; f_Manifest_manifestDiagDenyWarnings = dtb__271; f_Manifest_manifestRegistryIndex = dtb__272; f_Manifest_manifestLayers = dtb__273 } -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__274; f_Manifest_manifestMembers = dtb__275; f_Manifest_manifestIsWorkspace = dtb__276; f_Manifest_manifestExports = dtb__277; f_Manifest_manifestDependencies = dtb__278; f_Manifest_manifestAppDependencies = dtb__279; f_Manifest_manifestTestDependencies = dtb__280; f_Manifest_manifestPath = dtb__281; f_Manifest_manifestDiagFormat = dtb__282; f_Manifest_manifestDiagWarnings = dtb__283; f_Manifest_manifestDiagMaxErrors = dtb__284; f_Manifest_manifestDiagLang = dtb__285; f_Manifest_manifestDiagDenyWarnings = dtb__286; f_Manifest_manifestRegistryIndex = dtb__287; f_Manifest_manifestLayers = dtb__288 } -> dtb__277
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__289; f_Manifest_manifestMembers = dtb__290; f_Manifest_manifestIsWorkspace = dtb__291; f_Manifest_manifestExports = dtb__292; f_Manifest_manifestDependencies = dtb__293; f_Manifest_manifestAppDependencies = dtb__294; f_Manifest_manifestTestDependencies = dtb__295; f_Manifest_manifestPath = dtb__296; f_Manifest_manifestDiagFormat = dtb__297; f_Manifest_manifestDiagWarnings = dtb__298; f_Manifest_manifestDiagMaxErrors = dtb__299; f_Manifest_manifestDiagLang = dtb__300; f_Manifest_manifestDiagDenyWarnings = dtb__301; f_Manifest_manifestRegistryIndex = dtb__302; f_Manifest_manifestLayers = dtb__303 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Frontend/Manifest.vuna"
let v_manifestAppDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__304; f_Manifest_manifestMembers = dtb__305; f_Manifest_manifestIsWorkspace = dtb__306; f_Manifest_manifestExports = dtb__307; f_Manifest_manifestDependencies = dtb__308; f_Manifest_manifestAppDependencies = dtb__309; f_Manifest_manifestTestDependencies = dtb__310; f_Manifest_manifestPath = dtb__311; f_Manifest_manifestDiagFormat = dtb__312; f_Manifest_manifestDiagWarnings = dtb__313; f_Manifest_manifestDiagMaxErrors = dtb__314; f_Manifest_manifestDiagLang = dtb__315; f_Manifest_manifestDiagDenyWarnings = dtb__316; f_Manifest_manifestRegistryIndex = dtb__317; f_Manifest_manifestLayers = dtb__318 } -> dtb__309
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vunac/Frontend/Manifest.vuna"
let v_manifestTestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__319; f_Manifest_manifestMembers = dtb__320; f_Manifest_manifestIsWorkspace = dtb__321; f_Manifest_manifestExports = dtb__322; f_Manifest_manifestDependencies = dtb__323; f_Manifest_manifestAppDependencies = dtb__324; f_Manifest_manifestTestDependencies = dtb__325; f_Manifest_manifestPath = dtb__326; f_Manifest_manifestDiagFormat = dtb__327; f_Manifest_manifestDiagWarnings = dtb__328; f_Manifest_manifestDiagMaxErrors = dtb__329; f_Manifest_manifestDiagLang = dtb__330; f_Manifest_manifestDiagDenyWarnings = dtb__331; f_Manifest_manifestRegistryIndex = dtb__332; f_Manifest_manifestLayers = dtb__333 } -> dtb__325
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__334; f_Manifest_manifestMembers = dtb__335; f_Manifest_manifestIsWorkspace = dtb__336; f_Manifest_manifestExports = dtb__337; f_Manifest_manifestDependencies = dtb__338; f_Manifest_manifestAppDependencies = dtb__339; f_Manifest_manifestTestDependencies = dtb__340; f_Manifest_manifestPath = dtb__341; f_Manifest_manifestDiagFormat = dtb__342; f_Manifest_manifestDiagWarnings = dtb__343; f_Manifest_manifestDiagMaxErrors = dtb__344; f_Manifest_manifestDiagLang = dtb__345; f_Manifest_manifestDiagDenyWarnings = dtb__346; f_Manifest_manifestRegistryIndex = dtb__347; f_Manifest_manifestLayers = dtb__348 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__349; f_Manifest_manifestMembers = dtb__350; f_Manifest_manifestIsWorkspace = dtb__351; f_Manifest_manifestExports = dtb__352; f_Manifest_manifestDependencies = dtb__353; f_Manifest_manifestAppDependencies = dtb__354; f_Manifest_manifestTestDependencies = dtb__355; f_Manifest_manifestPath = dtb__356; f_Manifest_manifestDiagFormat = dtb__357; f_Manifest_manifestDiagWarnings = dtb__358; f_Manifest_manifestDiagMaxErrors = dtb__359; f_Manifest_manifestDiagLang = dtb__360; f_Manifest_manifestDiagDenyWarnings = dtb__361; f_Manifest_manifestRegistryIndex = dtb__362; f_Manifest_manifestLayers = dtb__363 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__364; f_Manifest_manifestMembers = dtb__365; f_Manifest_manifestIsWorkspace = dtb__366; f_Manifest_manifestExports = dtb__367; f_Manifest_manifestDependencies = dtb__368; f_Manifest_manifestAppDependencies = dtb__369; f_Manifest_manifestTestDependencies = dtb__370; f_Manifest_manifestPath = dtb__371; f_Manifest_manifestDiagFormat = dtb__372; f_Manifest_manifestDiagWarnings = dtb__373; f_Manifest_manifestDiagMaxErrors = dtb__374; f_Manifest_manifestDiagLang = dtb__375; f_Manifest_manifestDiagDenyWarnings = dtb__376; f_Manifest_manifestRegistryIndex = dtb__377; f_Manifest_manifestLayers = dtb__378 } -> dtb__373
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__379; f_Manifest_manifestMembers = dtb__380; f_Manifest_manifestIsWorkspace = dtb__381; f_Manifest_manifestExports = dtb__382; f_Manifest_manifestDependencies = dtb__383; f_Manifest_manifestAppDependencies = dtb__384; f_Manifest_manifestTestDependencies = dtb__385; f_Manifest_manifestPath = dtb__386; f_Manifest_manifestDiagFormat = dtb__387; f_Manifest_manifestDiagWarnings = dtb__388; f_Manifest_manifestDiagMaxErrors = dtb__389; f_Manifest_manifestDiagLang = dtb__390; f_Manifest_manifestDiagDenyWarnings = dtb__391; f_Manifest_manifestRegistryIndex = dtb__392; f_Manifest_manifestLayers = dtb__393 } -> dtb__389
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__394; f_Manifest_manifestMembers = dtb__395; f_Manifest_manifestIsWorkspace = dtb__396; f_Manifest_manifestExports = dtb__397; f_Manifest_manifestDependencies = dtb__398; f_Manifest_manifestAppDependencies = dtb__399; f_Manifest_manifestTestDependencies = dtb__400; f_Manifest_manifestPath = dtb__401; f_Manifest_manifestDiagFormat = dtb__402; f_Manifest_manifestDiagWarnings = dtb__403; f_Manifest_manifestDiagMaxErrors = dtb__404; f_Manifest_manifestDiagLang = dtb__405; f_Manifest_manifestDiagDenyWarnings = dtb__406; f_Manifest_manifestRegistryIndex = dtb__407; f_Manifest_manifestLayers = dtb__408 } -> dtb__405
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__409; f_Manifest_manifestMembers = dtb__410; f_Manifest_manifestIsWorkspace = dtb__411; f_Manifest_manifestExports = dtb__412; f_Manifest_manifestDependencies = dtb__413; f_Manifest_manifestAppDependencies = dtb__414; f_Manifest_manifestTestDependencies = dtb__415; f_Manifest_manifestPath = dtb__416; f_Manifest_manifestDiagFormat = dtb__417; f_Manifest_manifestDiagWarnings = dtb__418; f_Manifest_manifestDiagMaxErrors = dtb__419; f_Manifest_manifestDiagLang = dtb__420; f_Manifest_manifestDiagDenyWarnings = dtb__421; f_Manifest_manifestRegistryIndex = dtb__422; f_Manifest_manifestLayers = dtb__423 } -> dtb__421
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vunac/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__424; f_Manifest_manifestMembers = dtb__425; f_Manifest_manifestIsWorkspace = dtb__426; f_Manifest_manifestExports = dtb__427; f_Manifest_manifestDependencies = dtb__428; f_Manifest_manifestAppDependencies = dtb__429; f_Manifest_manifestTestDependencies = dtb__430; f_Manifest_manifestPath = dtb__431; f_Manifest_manifestDiagFormat = dtb__432; f_Manifest_manifestDiagWarnings = dtb__433; f_Manifest_manifestDiagMaxErrors = dtb__434; f_Manifest_manifestDiagLang = dtb__435; f_Manifest_manifestDiagDenyWarnings = dtb__436; f_Manifest_manifestRegistryIndex = dtb__437; f_Manifest_manifestLayers = dtb__438 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vunac/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__439; f_Manifest_manifestMembers = dtb__440; f_Manifest_manifestIsWorkspace = dtb__441; f_Manifest_manifestExports = dtb__442; f_Manifest_manifestDependencies = dtb__443; f_Manifest_manifestAppDependencies = dtb__444; f_Manifest_manifestTestDependencies = dtb__445; f_Manifest_manifestPath = dtb__446; f_Manifest_manifestDiagFormat = dtb__447; f_Manifest_manifestDiagWarnings = dtb__448; f_Manifest_manifestDiagMaxErrors = dtb__449; f_Manifest_manifestDiagLang = dtb__450; f_Manifest_manifestDiagDenyWarnings = dtb__451; f_Manifest_manifestRegistryIndex = dtb__452; f_Manifest_manifestLayers = dtb__453 } -> dtb__453
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vunac/Frontend/Manifest.vuna"
let v_fieldSection = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__454; f_Field_fieldKey = dtb__455; f_Field_fieldKind = dtb__456 } -> dtb__454
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vunac/Frontend/Manifest.vuna"
let v_fieldKey = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__457; f_Field_fieldKey = dtb__458; f_Field_fieldKind = dtb__459 } -> dtb__458
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vunac/Frontend/Manifest.vuna"
let v_fieldKind = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__460; f_Field_fieldKey = dtb__461; f_Field_fieldKind = dtb__462 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vunac/Frontend/Manifest.vuna"
let v_depSourceFieldKey = (fun (p : t_DepSourceField) -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__463; f_DepSourceField_depSourceFieldSet = dtb__464 } -> dtb__463
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vunac/Frontend/Manifest.vuna"
let v_depSourceFieldSet = (fun p -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__465; f_DepSourceField_depSourceFieldSet = dtb__466 } -> dtb__466
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vunac/Frontend/Manifest.vuna"
let v_schemaFields = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__467; f_ManifestSchema_schemaDepKeys = dtb__468 } -> dtb__467
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vunac/Frontend/Manifest.vuna"
let v_schemaDepKeys = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__469; f_ManifestSchema_schemaDepKeys = dtb__470 } -> dtb__470
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vunac/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__471; f_DepAcc_depAccPath = dtb__472; f_DepAcc_depAccGit = dtb__473; f_DepAcc_depAccRev = dtb__474; f_DepAcc_depAccUrl = dtb__475; f_DepAcc_depAccHash = dtb__476; f_DepAcc_depAccIdentity = dtb__477; f_DepAcc_depAccTableLine = dtb__478 } -> dtb__471
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vunac/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__479; f_DepAcc_depAccPath = dtb__480; f_DepAcc_depAccGit = dtb__481; f_DepAcc_depAccRev = dtb__482; f_DepAcc_depAccUrl = dtb__483; f_DepAcc_depAccHash = dtb__484; f_DepAcc_depAccIdentity = dtb__485; f_DepAcc_depAccTableLine = dtb__486 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vunac/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__487; f_DepAcc_depAccPath = dtb__488; f_DepAcc_depAccGit = dtb__489; f_DepAcc_depAccRev = dtb__490; f_DepAcc_depAccUrl = dtb__491; f_DepAcc_depAccHash = dtb__492; f_DepAcc_depAccIdentity = dtb__493; f_DepAcc_depAccTableLine = dtb__494 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vunac/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__495; f_DepAcc_depAccPath = dtb__496; f_DepAcc_depAccGit = dtb__497; f_DepAcc_depAccRev = dtb__498; f_DepAcc_depAccUrl = dtb__499; f_DepAcc_depAccHash = dtb__500; f_DepAcc_depAccIdentity = dtb__501; f_DepAcc_depAccTableLine = dtb__502 } -> dtb__498
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vunac/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__503; f_DepAcc_depAccPath = dtb__504; f_DepAcc_depAccGit = dtb__505; f_DepAcc_depAccRev = dtb__506; f_DepAcc_depAccUrl = dtb__507; f_DepAcc_depAccHash = dtb__508; f_DepAcc_depAccIdentity = dtb__509; f_DepAcc_depAccTableLine = dtb__510 } -> dtb__507
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vunac/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__511; f_DepAcc_depAccPath = dtb__512; f_DepAcc_depAccGit = dtb__513; f_DepAcc_depAccRev = dtb__514; f_DepAcc_depAccUrl = dtb__515; f_DepAcc_depAccHash = dtb__516; f_DepAcc_depAccIdentity = dtb__517; f_DepAcc_depAccTableLine = dtb__518 } -> dtb__516
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vunac/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__519; f_DepAcc_depAccPath = dtb__520; f_DepAcc_depAccGit = dtb__521; f_DepAcc_depAccRev = dtb__522; f_DepAcc_depAccUrl = dtb__523; f_DepAcc_depAccHash = dtb__524; f_DepAcc_depAccIdentity = dtb__525; f_DepAcc_depAccTableLine = dtb__526 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vunac/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__527; f_DepAcc_depAccPath = dtb__528; f_DepAcc_depAccGit = dtb__529; f_DepAcc_depAccRev = dtb__530; f_DepAcc_depAccUrl = dtb__531; f_DepAcc_depAccHash = dtb__532; f_DepAcc_depAccIdentity = dtb__533; f_DepAcc_depAccTableLine = dtb__534 } -> dtb__534
  | _ -> failwith "DT: impossible branch"
))
