open Vuna_runtime
type t_DependencySource = C_DependencySource_DepPath of (string) | C_DependencySource_DepGit of (string) * (string) | C_DependencySource_DepUrl of (string)
and t_Dependency = { f_Dependency_depAlias : string; f_Dependency_depSource : t_DependencySource; f_Dependency_depHash : string B_dData_dMaybe.t_Maybe; f_Dependency_depIdentity : string B_dData_dMaybe.t_Maybe }
and t_Layer = { f_Layer_layerName : string; f_Layer_layerUses : string B_dData_dList.t_List; f_Layer_layerLine : int }
and t_Manifest = { f_Manifest_manifestName : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestMembers : string B_dData_dList.t_List; f_Manifest_manifestIsWorkspace : bool; f_Manifest_manifestExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Manifest_manifestImplicitPrelude : bool; f_Manifest_manifestDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestPath : string; f_Manifest_manifestDiagFormat : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagMaxErrors : int B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagLang : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagDenyWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestRegistryIndex : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestLayers : t_Layer B_dData_dList.t_List }
and t_FieldKind = C_FieldKind_FkString | C_FieldKind_FkStringList | C_FieldKind_FkInt | C_FieldKind_FkBool
and t_FieldValue = C_FieldValue_FvString of (string) | C_FieldValue_FvStringList of (string B_dData_dList.t_List) | C_FieldValue_FvInt of (int) | C_FieldValue_FvBool of (bool)
and t_Field = { f_Field_fieldSection : string B_dData_dList.t_List; f_Field_fieldKey : string; f_Field_fieldKind : t_FieldKind }
and t_DepSourceField = { f_DepSourceField_depSourceFieldKey : string; f_DepSourceField_depSourceFieldSet : (string) -> (t_DepAcc) -> t_DepAcc }
and t_ManifestSchema = { f_ManifestSchema_schemaFields : t_Field B_dData_dList.t_List; f_ManifestSchema_schemaDepKeys : t_DepSourceField B_dData_dList.t_List }
and t_DepAcc = { f_DepAcc_depAccAlias : string; f_DepAcc_depAccPath : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccGit : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccRev : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccUrl : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccHash : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccIdentity : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccTableLine : int }

# 44 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAliasOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__0; f_Dependency_depSource = dtb__1; f_Dependency_depHash = dtb__2; f_Dependency_depIdentity = dtb__3 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__4; f_Dependency_depSource = dtb__5; f_Dependency_depHash = dtb__6; f_Dependency_depIdentity = dtb__7 } -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHashOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__8; f_Dependency_depSource = dtb__9; f_Dependency_depHash = dtb__10; f_Dependency_depIdentity = dtb__11 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentityOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__12; f_Dependency_depSource = dtb__13; f_Dependency_depHash = dtb__14; f_Dependency_depIdentity = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceText = (fun (mc0 : t_DependencySource) -> (match mc0 with
  | C_DependencySource_DepUrl (dtb__16) -> ("url:" ^ dtb__16)
  | C_DependencySource_DepGit (dtb__17, dtb__18) -> (String.concat "" ["git:"; dtb__17; "@"; dtb__18])
  | C_DependencySource_DepPath (dtb__19) -> ("path:" ^ dtb__19)
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_lookupDepSourceField = (fun (mc0 : string) (mc1 : t_DepSourceField B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((dtb__20).f_DepSourceField_depSourceFieldKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_lookupDepSourceField mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_emptyDepAcc = (fun (alias : string) (line : int) -> { f_DepAcc_depAccAlias = alias; f_DepAcc_depAccPath = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccGit = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccRev = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccUrl = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccHash = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccIdentity = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccTableLine = line })

# 160 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDigitChar = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 163 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isUpperAlphaChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 166 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLowerAlphaChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 169 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_atLine = (fun (path : string) (line : int) (msg : string) -> (if (path = "") then (String.concat "" ["line "; (string_of_int line); ": "; msg]) else (String.concat "" [path; ":"; (string_of_int line); ": "; msg])))

# 172 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestErr = (fun (path : string) (msg : string) -> (if (path = "") then msg else (String.concat "" [path; ": "; msg])))

# 175 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sameSection = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) dtb__22) dtb__24) then (((v_sameSection _uctx0) dtb__23) dtb__25) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_lookupFieldIn = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_Field B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__26).f_Field_fieldSection) mc0) then ((dtb__26).f_Field_fieldKey = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else (((v_lookupFieldIn mc0) mc1) dtb__27))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldLine = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> 1
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldLoc = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (if (path = "") then (String.concat "" ["line "; (string_of_int dtb__29); ": "]) else (String.concat "" [path; ":"; (string_of_int dtb__29); ": "]))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (path = "") then "" else (path ^ ": "))
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawStringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (match dtb__30 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__31) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__31))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 199 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawStringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (match dtb__32 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__33) -> (match (Frontend_dToml.v_arrayStrings dtb__33) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (key))) key)
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__34))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 209 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawIntField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> (match dtb__35 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__36) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__36))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 216 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawBoolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (match dtb__37 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__38) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__38))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 238 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvString = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvString (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just (dtb__39))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 242 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvStringList = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvStringList (dtb__40) -> (B_dData_dMaybe.C_Maybe_Just (dtb__40))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 246 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvInt = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvInt (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (dtb__41))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 250 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvBool = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvBool (dtb__42) -> (B_dData_dMaybe.C_Maybe_Just (dtb__42))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 271 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_orEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> dtb__43
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_preludeEnabled = (fun (mc0 : bool B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> dtb__44
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLayersSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (if (dtb__45 = "layers") then (match dtb__46 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> true
  | _ -> false
) else false)
  | _ -> false
))

# 287 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 = dtb__49) then true else ((v_layerSeen mc0) dtb__50))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectLayers = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match dtb__51 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__53; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__54; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__55; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__56 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__53) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (if ((v_layerSeen dtb__54) mc2) then (((v_collectLayers mc0) dtb__52) mc2) else (match dtb__55 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__57) -> (match (Frontend_dToml.v_arrayStrings dtb__57) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__56) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__54))) dtb__54)
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> ((Base_dCommon.v_bind (((v_collectLayers mc0) dtb__52) (B_dData_dList.C_List__x58__x58_ (dtb__54, mc2)))) (fun (ls : t_Layer B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_Layer_layerName = dtb__54; f_Layer_layerUses = dtb__58; f_Layer_layerLine = dtb__56 }, ls))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__56) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__54))) dtb__54)
)) else (((v_collectLayers mc0) dtb__52) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesOf = (fun (mc0 : t_Layer B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (if ((dtb__59).f_Layer_layerName = mc1) then (dtb__59).f_Layer_layerUses else ((v_layerUsesOf dtb__60) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_reachesFrom = (fun (fuel : int) (layers : t_Layer B_dData_dList.t_List) (todo : string B_dContainer_dQueue.t_Queue) (seen : string B_dData_dList.t_List) (target : string) -> (if (fuel <= 0) then false else (let nd_uscrut5 = (B_dContainer_dQueue.v_pop todo) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (match dtb__61 with
  | { B_dData_dPair.f_Pair_first = dtb__62; B_dData_dPair.f_Pair_second = dtb__63 } -> (if (dtb__62 = target) then true else (if ((v_layerSeen dtb__62) seen) then (((((v_reachesFrom (fuel - 1)) layers) dtb__63) seen) target) else (((((v_reachesFrom (fuel - 1)) layers) ((B_dContainer_dQueue.v_pushAll ((v_layerUsesOf layers) dtb__62)) dtb__63)) (B_dData_dList.C_List__x58__x58_ (dtb__62, seen))) target)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 325 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesTotal = (fun (mc0 : t_Layer B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> ((B_dData_dList.v_length (dtb__64).f_Layer_layerUses) + (v_layerUsesTotal dtb__65))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerVisitBound = (fun (layers : t_Layer B_dData_dList.t_List) -> (((v_layerUsesTotal layers) + (B_dData_dList.v_length layers)) + 1))

# 329 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerHasCycle = (fun (layers : t_Layer B_dData_dList.t_List) (l : t_Layer) -> (((((v_reachesFrom (v_layerVisitBound layers)) layers) (B_dContainer_dQueue.v_fromList ((v_layerUsesOf layers) (l).f_Layer_layerName))) B_dData_dList.C_List_Nil) (l).f_Layer_layerName))

# 357 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_orFalse = (fun (mc0 : bool B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> dtb__66
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDepTableSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__68 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (match dtb__70 with
  | B_dData_dList.C_List_Nil -> (dtb__67 = "dependencies")
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 368 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLintSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if (dtb__71 = "lint") then true else false)
  | _ -> false
))

# 372 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAliasOfSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (match dtb__74 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__76 with
  | B_dData_dList.C_List_Nil -> dtb__75
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 380 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionHasField = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Field B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__77).f_Field_fieldSection) mc0) then true else ((v_sectionHasField mc0) dtb__78))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if ((dtb__79).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__80))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (((v_emptyDepAcc alias) line), B_dData_dList.C_List_Nil)))))

# 427 "Vuna/Compiler/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((dtb__81).f_DepAcc_depAccAlias = mc0) then (B_dData_dList.C_List__x58__x58_ ((mc1 dtb__81), dtb__82)) else (B_dData_dList.C_List__x58__x58_ (dtb__81, (((v_mapAcc mc0) mc1) dtb__82))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 435 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 438 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 441 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 444 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 447 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 124 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestSchema = { f_ManifestSchema_schemaFields = (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "name"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "implicit-prelude"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "members"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "modules"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "format"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "max-errors"; f_Field_fieldKind = C_FieldKind_FkInt }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "lang"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "deny-warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "index"; f_Field_fieldKind = C_FieldKind_FkString }, B_dData_dList.C_List_Nil)))))))))))))))))))); f_ManifestSchema_schemaDepKeys = (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "path"; f_DepSourceField_depSourceFieldSet = v_setAccPath }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "git"; f_DepSourceField_depSourceFieldSet = v_setAccGit }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "rev"; f_DepSourceField_depSourceFieldSet = v_setAccRev }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "url"; f_DepSourceField_depSourceFieldSet = v_setAccUrl }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "hash"; f_DepSourceField_depSourceFieldSet = v_setAccHash }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "identity"; f_DepSourceField_depSourceFieldSet = v_setAccIdentity }, B_dData_dList.C_List_Nil)))))))))))) }

# 225 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_readField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((v_lookupFieldIn section) key) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (match (dtb__83).f_Field_fieldKind with
  | C_FieldKind_FkString -> ((Base_dCommon.v_bind ((((v_rawStringField path) section) key) entries)) (fun (v : string B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvString (_heta0)))) v)))))
  | C_FieldKind_FkStringList -> ((Base_dCommon.v_bind ((((v_rawStringListField path) section) key) entries)) (fun (v : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvStringList (_heta0)))) v)))))
  | C_FieldKind_FkInt -> ((Base_dCommon.v_bind ((((v_rawIntField path) section) key) entries)) (fun (v : int B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvInt (_heta0)))) v)))))
  | C_FieldKind_FkBool -> ((Base_dCommon.v_bind ((((v_rawBoolField path) section) key) entries)) (fun (v : bool B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvBool (_heta0)))) v)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["manifest field "; (Base_dSource.v_joinDots ((B_dData_dList.v_append section) (B_dData_dList.C_List__x58__x58_ (key, B_dData_dList.C_List_Nil)))); " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvString) v))))))

# 258 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvStringList) v))))))

# 263 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvInt) v))))))

# 267 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvBool) v))))))

# 377 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaSectionKnown = (fun (section : string B_dData_dList.t_List) -> ((v_sectionHasField section) (v_manifestSchema).f_ManifestSchema_schemaFields))

# 386 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__84; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__85; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__86; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__87 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__84) B_dData_dList.C_List_Nil) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__87) (Base_dDiagnostics_dPkg.C_PkgErr_UnexpectedTopLevelKey (dtb__85))) dtb__85) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__84) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (match dtb__86 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__88) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__87) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__85))) dtb__85)
) else (if (v_isLayersSection dtb__84) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__87) (Base_dDiagnostics_dPkg.C_PkgErr_LayerKeyMustBeQuoted ((Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__84) (B_dData_dList.C_List__x58__x58_ (dtb__85, B_dData_dList.C_List_Nil))))))) (Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__84) (B_dData_dList.C_List__x58__x58_ (dtb__85, B_dData_dList.C_List_Nil))))) else (if (v_isDepTableSection dtb__84) then (match ((v_lookupDepSourceField dtb__85) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__87) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__85, (v_depAliasOfSection dtb__84)))) dtb__85) (v_depAliasOfSection dtb__84))
  | _ -> failwith "DT: impossible branch"
) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__84) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (v_isLintSection dtb__84) then (Base_dDiag.C_Check_OkC (0)) else (if (v_schemaSectionKnown dtb__84) then (match (((v_lookupFieldIn dtb__84) dtb__85) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__87) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__85, (Base_dSource.v_joinDots dtb__84)))) dtb__85) (Base_dSource.v_joinDots dtb__84))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__87) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSection ((Base_dSource.v_joinDots dtb__84)))) (Base_dSource.v_joinDots dtb__84)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match ((v_checkOneEntry mc0) dtb__91) with
  | Base_dDiag.C_Check_ErrC (dtb__93) -> (Base_dDiag.C_Check_ErrC (dtb__93))
  | Base_dDiag.C_Check_OkC (dtb__94) -> ((v_checkEntries mc0) dtb__92)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__95) -> (Base_dDiag.C_Check_OkC (dtb__95))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) mc3) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (mc1))) mc1)
))

# 456 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (match ((v_lookupDepSourceField key) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> ((Base_dCommon.v_bind ((((v_stringValueOf path) key) value) line)) (fun (s : string) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) ((dtb__96).f_DepSourceField_depSourceFieldSet s)) ensured)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["dependency source key "; key; " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
)))

# 467 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__99; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__100; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__101; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__102 } -> (if (v_isDepTableSection dtb__99) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__99)) dtb__100) dtb__101) dtb__102) mc2) with
  | Base_dDiag.C_Check_ErrC (dtb__103) -> (Base_dDiag.C_Check_ErrC (dtb__103))
  | Base_dDiag.C_Check_OkC (dtb__104) -> (((v_collectTables mc0) dtb__98) dtb__104)
  | _ -> failwith "DT: impossible branch"
) else (((v_collectTables mc0) dtb__98) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__105 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__107; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__108; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__109; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__110 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__107) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (match dtb__109 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__111) -> (((v_collectStrings mc0) dtb__106) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__108; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__111; B_dData_dPair.f_Pair_second = dtb__110 } }, mc2)))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__110) (Base_dDiagnostics_dPkg.C_PkgErr_DependencyPathNotString (dtb__108))) dtb__108)
) else (((v_collectStrings mc0) dtb__106) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 489 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dSource.v_normalizePath p)))))

# 492 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__112); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__115, dtb__116)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__118)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match ((v_buildDependency mc0) dtb__119) with
  | Base_dDiag.C_Check_ErrC (dtb__121) -> (Base_dDiag.C_Check_ErrC (dtb__121))
  | Base_dDiag.C_Check_OkC (dtb__122) -> (((v_buildTables mc0) dtb__120) (B_dData_dList.C_List__x58__x58_ (dtb__122, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((v_collectStrings path) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__123) -> (Base_dDiag.C_Check_ErrC (dtb__123))
  | Base_dDiag.C_Check_OkC (dtb__124) -> (match (((v_collectTables path) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__125) -> (Base_dDiag.C_Check_ErrC (dtb__125))
  | Base_dDiag.C_Check_OkC (dtb__126) -> (match (((v_buildTables path) dtb__126) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__127) -> (Base_dDiag.C_Check_ErrC (dtb__127))
  | Base_dDiag.C_Check_OkC (dtb__128) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (p : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> { f_Dependency_depAlias = (B_dData_dPair.v_firstOf (Obj.magic p)); f_Dependency_depSource = (v_pathSource (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf (Obj.magic p)))); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing })) dtb__124)) dtb__128)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 552 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (if (v_isHexChar dtb__129) then (v_allHex dtb__130) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 557 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (B_dData_dList.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (B_dData_dList.dtp_unpack s)) else false)))

# 564 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (if (v_validHashText dtb__131) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_HashMalformed (dtb__131))) dtb__131))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> (if (v_validHashText dtb__132) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMalformed (dtb__132))) dtb__132))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__133; f_Dependency_depSource = dtb__134; f_Dependency_depHash = dtb__135; f_Dependency_depIdentity = dtb__136 } -> (if (dtb__133 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__136) with
  | Base_dDiag.C_Check_ErrC (dtb__137) -> (Base_dDiag.C_Check_ErrC (dtb__137))
  | Base_dDiag.C_Check_OkC (dtb__138) -> (match dtb__134 with
  | C_DependencySource_DepPath (dtb__139) -> (if (dtb__139 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyPath (dtb__133))) dtb__133) else (((v_checkHashForm mc0) dtb__133) dtb__135))
  | C_DependencySource_DepGit (dtb__140, dtb__141) -> (match dtb__135 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__133))) dtb__133)
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (if (dtb__140 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__133))) dtb__133) else (if (dtb__141 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired (dtb__133))) dtb__133) else (((v_checkHashForm mc0) dtb__133) dtb__135)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__143) -> (match dtb__135 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__133))) dtb__133)
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> (if (dtb__143 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__133))) dtb__133) else (((v_checkHashForm mc0) dtb__133) dtb__135))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__145)) mc1) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DuplicateDependency ((v_depAliasOf dtb__145)))) (v_depAliasOf dtb__145)) else (match ((v_validateDependency mc0) dtb__145) with
  | Base_dDiag.C_Check_ErrC (dtb__147) -> (Base_dDiag.C_Check_ErrC (dtb__147))
  | Base_dDiag.C_Check_OkC (dtb__148) -> (((v_validateDepsSeen mc0) (B_dData_dList.C_List__x58__x58_ ((v_depAliasOf dtb__145), mc1))) dtb__146)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency B_dData_dList.t_List) -> (((v_validateDepsSeen path) B_dData_dList.C_List_Nil) deps))

# 607 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (if (if (if (if (dtb__149 = "short") then true else (dtb__149 = "human")) then true else (dtb__149 = "json")) then true else (dtb__149 = "sarif")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagFormat (dtb__149))) dtb__149))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 615 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> (if (dtb__150 >= 1) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagMaxErrors ((string_of_int dtb__150)))) (string_of_int dtb__150)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 626 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (dtb__151 = mc1)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (match dtb__153 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__155; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__156; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__157; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__158 } -> (if ((v_startsWithSection dtb__155) mc1) then true else ((v_sectionPresent dtb__154) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 641 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if ((v_sectionPresent mc1) dtb__159) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_PackageSectionInWorkspaceRoot (dtb__159))) dtb__159) else (((v_checkRootSections mc0) mc1) dtb__160))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (B_dData_dBool.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName) else (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) mc3) B_dData_dList.C_List_Nil) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (B_dData_dList.C_List__x58__x58_ ("package", (B_dData_dList.C_List__x58__x58_ ("export", (B_dData_dList.C_List__x58__x58_ ("layers", (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil)))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 682 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (if (if (v_isLowerAlphaChar dtb__162) then true else (v_isDigitChar dtb__162)) then true else (dtb__162 = 45)) then (v_validPackageChars dtb__163) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 679 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (B_dData_dList.dtp_unpack name)))

# 701 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (if (if (if (if (v_isUpperAlphaChar dtb__164) then true else (v_isLowerAlphaChar dtb__164)) then true else (v_isDigitChar dtb__164)) then true else (dtb__164 = 95)) then (v_validModuleTail dtb__165) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (if (v_isUpperAlphaChar dtb__166) then (v_validModuleTail dtb__167) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 694 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (B_dData_dList.dtp_unpack seg)))

# 690 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (v_validModuleSegment dtb__168) then (v_validModuleSegments dtb__169) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 687 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dSource.v_splitOnDot name)))

# 348 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (if (v_validModuleName dtb__170) then ((v_validateLayerTargets mc0) dtb__171) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidTarget (dtb__170))) dtb__170))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer B_dData_dList.t_List) (mc2 : t_Layer B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (v_validModuleName (dtb__172).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__172).f_Layer_layerUses) with
  | Base_dDiag.C_Check_ErrC (dtb__174) -> (Base_dDiag.C_Check_ErrC (dtb__174))
  | Base_dDiag.C_Check_OkC (dtb__175) -> (if ((v_layerHasCycle mc1) dtb__172) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__172).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerCycle ((dtb__172).f_Layer_layerName))) (dtb__172).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__173))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__172).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidName ((dtb__172).f_Layer_layerName))) (dtb__172).f_Layer_layerName))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (if (dtb__176 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_EmptyPackageName) else (if (v_validPackageName dtb__176) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc2) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidPackageName (dtb__176))) dtb__176)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiag.C_Check_OkC (0)) else ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 719 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (dtb__177 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyMember) else ((v_validateMembers mc0) dtb__178))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (v_validModuleName dtb__179) then ((v_validateModules mc0) dtb__180) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidExportModule (dtb__179))) dtb__179))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> ((v_validateModules mc0) dtb__181)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__182; f_Manifest_manifestMembers = dtb__183; f_Manifest_manifestIsWorkspace = dtb__184; f_Manifest_manifestExports = dtb__185; f_Manifest_manifestImplicitPrelude = dtb__186; f_Manifest_manifestDependencies = dtb__187; f_Manifest_manifestPath = dtb__188; f_Manifest_manifestDiagFormat = dtb__189; f_Manifest_manifestDiagWarnings = dtb__190; f_Manifest_manifestDiagMaxErrors = dtb__191; f_Manifest_manifestDiagLang = dtb__192; f_Manifest_manifestDiagDenyWarnings = dtb__193; f_Manifest_manifestRegistryIndex = dtb__194; f_Manifest_manifestLayers = dtb__195 } -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateName dtb__184) dtb__183) dtb__188) dtb__182)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateMembers dtb__188) dtb__183)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateExports dtb__188) dtb__185)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDependencies dtb__188) dtb__187)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_validateLayers dtb__188) dtb__195) dtb__195)) (fun _u -> ((B_dTrait_dApplicative.v_pure Base_dDiag.v_Applicative_u19070277251d295b_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = dtb__182; f_Manifest_manifestMembers = dtb__183; f_Manifest_manifestIsWorkspace = dtb__184; f_Manifest_manifestExports = dtb__185; f_Manifest_manifestImplicitPrelude = dtb__186; f_Manifest_manifestDependencies = dtb__187; f_Manifest_manifestPath = dtb__188; f_Manifest_manifestDiagFormat = dtb__189; f_Manifest_manifestDiagWarnings = dtb__190; f_Manifest_manifestDiagMaxErrors = dtb__191; f_Manifest_manifestDiagLang = dtb__192; f_Manifest_manifestDiagDenyWarnings = dtb__193; f_Manifest_manifestRegistryIndex = dtb__194; f_Manifest_manifestLayers = dtb__195 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 752 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 748 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (if (dtb__196 = 47) then (v_dirResult (B_dData_dList.dtp_pack (B_dData_dList.v_reverse dtb__197))) else (v_dirFromRev dtb__197))
  | B_dData_dList.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 745 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack path))))

# 756 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dSource.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 760 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (if (if (dtb__198 = "en") then true else (dtb__198 = "zh")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagLang (dtb__198))) dtb__198))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_collectLayers path) entries) B_dData_dList.C_List_Nil)) (fun layers -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "name") entries)) (fun name -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "implicit-prelude") entries)) (fun preludeField -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil))) "members") entries)) (fun members -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil))) "modules") entries)) (fun exports -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "format") entries)) (fun diagFmt -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_intField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "lang") entries)) (fun diagLang -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil))) "index") entries)) (fun regIndex -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((B_dTrait_dApplicative.v_pure Base_dDiag.v_Applicative_u19070277251d295b_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestImplicitPrelude = (v_preludeEnabled preludeField); f_Manifest_manifestDependencies = deps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers }))))))))))))))))))))))))))))))))))))

# 672 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCommon.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((v_buildManifest path) entries))))

# 38 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__199; f_Dependency_depSource = dtb__200; f_Dependency_depHash = dtb__201; f_Dependency_depIdentity = dtb__202 } -> dtb__199
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__203; f_Dependency_depSource = dtb__204; f_Dependency_depHash = dtb__205; f_Dependency_depIdentity = dtb__206 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__207; f_Dependency_depSource = dtb__208; f_Dependency_depHash = dtb__209; f_Dependency_depIdentity = dtb__210 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__211; f_Dependency_depSource = dtb__212; f_Dependency_depHash = dtb__213; f_Dependency_depIdentity = dtb__214 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__215; f_Layer_layerUses = dtb__216; f_Layer_layerLine = dtb__217 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__218; f_Layer_layerUses = dtb__219; f_Layer_layerLine = dtb__220 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__221; f_Layer_layerUses = dtb__222; f_Layer_layerLine = dtb__223 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__224; f_Manifest_manifestMembers = dtb__225; f_Manifest_manifestIsWorkspace = dtb__226; f_Manifest_manifestExports = dtb__227; f_Manifest_manifestImplicitPrelude = dtb__228; f_Manifest_manifestDependencies = dtb__229; f_Manifest_manifestPath = dtb__230; f_Manifest_manifestDiagFormat = dtb__231; f_Manifest_manifestDiagWarnings = dtb__232; f_Manifest_manifestDiagMaxErrors = dtb__233; f_Manifest_manifestDiagLang = dtb__234; f_Manifest_manifestDiagDenyWarnings = dtb__235; f_Manifest_manifestRegistryIndex = dtb__236; f_Manifest_manifestLayers = dtb__237 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__238; f_Manifest_manifestMembers = dtb__239; f_Manifest_manifestIsWorkspace = dtb__240; f_Manifest_manifestExports = dtb__241; f_Manifest_manifestImplicitPrelude = dtb__242; f_Manifest_manifestDependencies = dtb__243; f_Manifest_manifestPath = dtb__244; f_Manifest_manifestDiagFormat = dtb__245; f_Manifest_manifestDiagWarnings = dtb__246; f_Manifest_manifestDiagMaxErrors = dtb__247; f_Manifest_manifestDiagLang = dtb__248; f_Manifest_manifestDiagDenyWarnings = dtb__249; f_Manifest_manifestRegistryIndex = dtb__250; f_Manifest_manifestLayers = dtb__251 } -> dtb__239
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__252; f_Manifest_manifestMembers = dtb__253; f_Manifest_manifestIsWorkspace = dtb__254; f_Manifest_manifestExports = dtb__255; f_Manifest_manifestImplicitPrelude = dtb__256; f_Manifest_manifestDependencies = dtb__257; f_Manifest_manifestPath = dtb__258; f_Manifest_manifestDiagFormat = dtb__259; f_Manifest_manifestDiagWarnings = dtb__260; f_Manifest_manifestDiagMaxErrors = dtb__261; f_Manifest_manifestDiagLang = dtb__262; f_Manifest_manifestDiagDenyWarnings = dtb__263; f_Manifest_manifestRegistryIndex = dtb__264; f_Manifest_manifestLayers = dtb__265 } -> dtb__254
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__266; f_Manifest_manifestMembers = dtb__267; f_Manifest_manifestIsWorkspace = dtb__268; f_Manifest_manifestExports = dtb__269; f_Manifest_manifestImplicitPrelude = dtb__270; f_Manifest_manifestDependencies = dtb__271; f_Manifest_manifestPath = dtb__272; f_Manifest_manifestDiagFormat = dtb__273; f_Manifest_manifestDiagWarnings = dtb__274; f_Manifest_manifestDiagMaxErrors = dtb__275; f_Manifest_manifestDiagLang = dtb__276; f_Manifest_manifestDiagDenyWarnings = dtb__277; f_Manifest_manifestRegistryIndex = dtb__278; f_Manifest_manifestLayers = dtb__279 } -> dtb__269
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestImplicitPrelude = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__280; f_Manifest_manifestMembers = dtb__281; f_Manifest_manifestIsWorkspace = dtb__282; f_Manifest_manifestExports = dtb__283; f_Manifest_manifestImplicitPrelude = dtb__284; f_Manifest_manifestDependencies = dtb__285; f_Manifest_manifestPath = dtb__286; f_Manifest_manifestDiagFormat = dtb__287; f_Manifest_manifestDiagWarnings = dtb__288; f_Manifest_manifestDiagMaxErrors = dtb__289; f_Manifest_manifestDiagLang = dtb__290; f_Manifest_manifestDiagDenyWarnings = dtb__291; f_Manifest_manifestRegistryIndex = dtb__292; f_Manifest_manifestLayers = dtb__293 } -> dtb__284
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__294; f_Manifest_manifestMembers = dtb__295; f_Manifest_manifestIsWorkspace = dtb__296; f_Manifest_manifestExports = dtb__297; f_Manifest_manifestImplicitPrelude = dtb__298; f_Manifest_manifestDependencies = dtb__299; f_Manifest_manifestPath = dtb__300; f_Manifest_manifestDiagFormat = dtb__301; f_Manifest_manifestDiagWarnings = dtb__302; f_Manifest_manifestDiagMaxErrors = dtb__303; f_Manifest_manifestDiagLang = dtb__304; f_Manifest_manifestDiagDenyWarnings = dtb__305; f_Manifest_manifestRegistryIndex = dtb__306; f_Manifest_manifestLayers = dtb__307 } -> dtb__299
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__308; f_Manifest_manifestMembers = dtb__309; f_Manifest_manifestIsWorkspace = dtb__310; f_Manifest_manifestExports = dtb__311; f_Manifest_manifestImplicitPrelude = dtb__312; f_Manifest_manifestDependencies = dtb__313; f_Manifest_manifestPath = dtb__314; f_Manifest_manifestDiagFormat = dtb__315; f_Manifest_manifestDiagWarnings = dtb__316; f_Manifest_manifestDiagMaxErrors = dtb__317; f_Manifest_manifestDiagLang = dtb__318; f_Manifest_manifestDiagDenyWarnings = dtb__319; f_Manifest_manifestRegistryIndex = dtb__320; f_Manifest_manifestLayers = dtb__321 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__322; f_Manifest_manifestMembers = dtb__323; f_Manifest_manifestIsWorkspace = dtb__324; f_Manifest_manifestExports = dtb__325; f_Manifest_manifestImplicitPrelude = dtb__326; f_Manifest_manifestDependencies = dtb__327; f_Manifest_manifestPath = dtb__328; f_Manifest_manifestDiagFormat = dtb__329; f_Manifest_manifestDiagWarnings = dtb__330; f_Manifest_manifestDiagMaxErrors = dtb__331; f_Manifest_manifestDiagLang = dtb__332; f_Manifest_manifestDiagDenyWarnings = dtb__333; f_Manifest_manifestRegistryIndex = dtb__334; f_Manifest_manifestLayers = dtb__335 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__336; f_Manifest_manifestMembers = dtb__337; f_Manifest_manifestIsWorkspace = dtb__338; f_Manifest_manifestExports = dtb__339; f_Manifest_manifestImplicitPrelude = dtb__340; f_Manifest_manifestDependencies = dtb__341; f_Manifest_manifestPath = dtb__342; f_Manifest_manifestDiagFormat = dtb__343; f_Manifest_manifestDiagWarnings = dtb__344; f_Manifest_manifestDiagMaxErrors = dtb__345; f_Manifest_manifestDiagLang = dtb__346; f_Manifest_manifestDiagDenyWarnings = dtb__347; f_Manifest_manifestRegistryIndex = dtb__348; f_Manifest_manifestLayers = dtb__349 } -> dtb__344
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__350; f_Manifest_manifestMembers = dtb__351; f_Manifest_manifestIsWorkspace = dtb__352; f_Manifest_manifestExports = dtb__353; f_Manifest_manifestImplicitPrelude = dtb__354; f_Manifest_manifestDependencies = dtb__355; f_Manifest_manifestPath = dtb__356; f_Manifest_manifestDiagFormat = dtb__357; f_Manifest_manifestDiagWarnings = dtb__358; f_Manifest_manifestDiagMaxErrors = dtb__359; f_Manifest_manifestDiagLang = dtb__360; f_Manifest_manifestDiagDenyWarnings = dtb__361; f_Manifest_manifestRegistryIndex = dtb__362; f_Manifest_manifestLayers = dtb__363 } -> dtb__359
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__364; f_Manifest_manifestMembers = dtb__365; f_Manifest_manifestIsWorkspace = dtb__366; f_Manifest_manifestExports = dtb__367; f_Manifest_manifestImplicitPrelude = dtb__368; f_Manifest_manifestDependencies = dtb__369; f_Manifest_manifestPath = dtb__370; f_Manifest_manifestDiagFormat = dtb__371; f_Manifest_manifestDiagWarnings = dtb__372; f_Manifest_manifestDiagMaxErrors = dtb__373; f_Manifest_manifestDiagLang = dtb__374; f_Manifest_manifestDiagDenyWarnings = dtb__375; f_Manifest_manifestRegistryIndex = dtb__376; f_Manifest_manifestLayers = dtb__377 } -> dtb__374
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__378; f_Manifest_manifestMembers = dtb__379; f_Manifest_manifestIsWorkspace = dtb__380; f_Manifest_manifestExports = dtb__381; f_Manifest_manifestImplicitPrelude = dtb__382; f_Manifest_manifestDependencies = dtb__383; f_Manifest_manifestPath = dtb__384; f_Manifest_manifestDiagFormat = dtb__385; f_Manifest_manifestDiagWarnings = dtb__386; f_Manifest_manifestDiagMaxErrors = dtb__387; f_Manifest_manifestDiagLang = dtb__388; f_Manifest_manifestDiagDenyWarnings = dtb__389; f_Manifest_manifestRegistryIndex = dtb__390; f_Manifest_manifestLayers = dtb__391 } -> dtb__389
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__392; f_Manifest_manifestMembers = dtb__393; f_Manifest_manifestIsWorkspace = dtb__394; f_Manifest_manifestExports = dtb__395; f_Manifest_manifestImplicitPrelude = dtb__396; f_Manifest_manifestDependencies = dtb__397; f_Manifest_manifestPath = dtb__398; f_Manifest_manifestDiagFormat = dtb__399; f_Manifest_manifestDiagWarnings = dtb__400; f_Manifest_manifestDiagMaxErrors = dtb__401; f_Manifest_manifestDiagLang = dtb__402; f_Manifest_manifestDiagDenyWarnings = dtb__403; f_Manifest_manifestRegistryIndex = dtb__404; f_Manifest_manifestLayers = dtb__405 } -> dtb__404
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__406; f_Manifest_manifestMembers = dtb__407; f_Manifest_manifestIsWorkspace = dtb__408; f_Manifest_manifestExports = dtb__409; f_Manifest_manifestImplicitPrelude = dtb__410; f_Manifest_manifestDependencies = dtb__411; f_Manifest_manifestPath = dtb__412; f_Manifest_manifestDiagFormat = dtb__413; f_Manifest_manifestDiagWarnings = dtb__414; f_Manifest_manifestDiagMaxErrors = dtb__415; f_Manifest_manifestDiagLang = dtb__416; f_Manifest_manifestDiagDenyWarnings = dtb__417; f_Manifest_manifestRegistryIndex = dtb__418; f_Manifest_manifestLayers = dtb__419 } -> dtb__419
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldSection = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__420; f_Field_fieldKey = dtb__421; f_Field_fieldKind = dtb__422 } -> dtb__420
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKey = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__423; f_Field_fieldKey = dtb__424; f_Field_fieldKind = dtb__425 } -> dtb__424
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKind = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__426; f_Field_fieldKey = dtb__427; f_Field_fieldKind = dtb__428 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldKey = (fun (p : t_DepSourceField) -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__429; f_DepSourceField_depSourceFieldSet = dtb__430 } -> dtb__429
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldSet = (fun p -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__431; f_DepSourceField_depSourceFieldSet = dtb__432 } -> dtb__432
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaFields = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__433; f_ManifestSchema_schemaDepKeys = dtb__434 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaDepKeys = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__435; f_ManifestSchema_schemaDepKeys = dtb__436 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__437; f_DepAcc_depAccPath = dtb__438; f_DepAcc_depAccGit = dtb__439; f_DepAcc_depAccRev = dtb__440; f_DepAcc_depAccUrl = dtb__441; f_DepAcc_depAccHash = dtb__442; f_DepAcc_depAccIdentity = dtb__443; f_DepAcc_depAccTableLine = dtb__444 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__445; f_DepAcc_depAccPath = dtb__446; f_DepAcc_depAccGit = dtb__447; f_DepAcc_depAccRev = dtb__448; f_DepAcc_depAccUrl = dtb__449; f_DepAcc_depAccHash = dtb__450; f_DepAcc_depAccIdentity = dtb__451; f_DepAcc_depAccTableLine = dtb__452 } -> dtb__446
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__453; f_DepAcc_depAccPath = dtb__454; f_DepAcc_depAccGit = dtb__455; f_DepAcc_depAccRev = dtb__456; f_DepAcc_depAccUrl = dtb__457; f_DepAcc_depAccHash = dtb__458; f_DepAcc_depAccIdentity = dtb__459; f_DepAcc_depAccTableLine = dtb__460 } -> dtb__455
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__461; f_DepAcc_depAccPath = dtb__462; f_DepAcc_depAccGit = dtb__463; f_DepAcc_depAccRev = dtb__464; f_DepAcc_depAccUrl = dtb__465; f_DepAcc_depAccHash = dtb__466; f_DepAcc_depAccIdentity = dtb__467; f_DepAcc_depAccTableLine = dtb__468 } -> dtb__464
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__469; f_DepAcc_depAccPath = dtb__470; f_DepAcc_depAccGit = dtb__471; f_DepAcc_depAccRev = dtb__472; f_DepAcc_depAccUrl = dtb__473; f_DepAcc_depAccHash = dtb__474; f_DepAcc_depAccIdentity = dtb__475; f_DepAcc_depAccTableLine = dtb__476 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__477; f_DepAcc_depAccPath = dtb__478; f_DepAcc_depAccGit = dtb__479; f_DepAcc_depAccRev = dtb__480; f_DepAcc_depAccUrl = dtb__481; f_DepAcc_depAccHash = dtb__482; f_DepAcc_depAccIdentity = dtb__483; f_DepAcc_depAccTableLine = dtb__484 } -> dtb__482
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__485; f_DepAcc_depAccPath = dtb__486; f_DepAcc_depAccGit = dtb__487; f_DepAcc_depAccRev = dtb__488; f_DepAcc_depAccUrl = dtb__489; f_DepAcc_depAccHash = dtb__490; f_DepAcc_depAccIdentity = dtb__491; f_DepAcc_depAccTableLine = dtb__492 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__493; f_DepAcc_depAccPath = dtb__494; f_DepAcc_depAccGit = dtb__495; f_DepAcc_depAccRev = dtb__496; f_DepAcc_depAccUrl = dtb__497; f_DepAcc_depAccHash = dtb__498; f_DepAcc_depAccIdentity = dtb__499; f_DepAcc_depAccTableLine = dtb__500 } -> dtb__500
  | _ -> failwith "DT: impossible branch"
))
