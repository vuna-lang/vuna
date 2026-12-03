open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }
and t_CheckTestKind = C_CheckTestKind_CheckTestEntry | C_CheckTestKind_CheckTestModule
and t_CheckTestSource = { f_CheckTestSource_checkTestPath : string; f_CheckTestSource_checkTestKind : t_CheckTestKind }

# 49 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 68 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 102 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 106 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 110 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 114 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 125 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 129 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 155 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 180 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u16 : t_CliOpts) (dtb_u_u17 : int B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u22 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u23 = Obj.obj (dtb_u_u17) in (let dtb_u_u25 = (dtb_u_u23 dtb_u_u22) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u16 } in dtb_u_u27)))))))

# 180 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u23 = Obj.obj (m) in (let dtb_u_u25 = (dtb_u_u23 _u_ueffTok) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u27))))

# 186 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiag.t_Diagnostic) -> (if (d).Base_dDiag.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> 1
  | _ -> 0
)))

# 222 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyManifestOpts = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (mc1 : t_CliOpts) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> (let man = (dtb__3).Frontend_dPackages_dPkg.f_Package_packageManifest in (let fmt0 = (match (man).Frontend_dManifest.f_Manifest_manifestDiagFormat with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> dtb__8
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagFormat
  | _ -> failwith "DT: impossible branch"
) in (let lang = (if (mc1).f_CliOpts_optLangExplicit then (mc1).f_CliOpts_optDiagLang else (match (man).Frontend_dManifest.f_Manifest_manifestDiagLang with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagLang
  | _ -> failwith "DT: impossible branch"
)) in (let fmt = (if (mc1).f_CliOpts_optFormatExplicit then (mc1).f_CliOpts_optDiagFormat else (if (lang = "en") then fmt0 else (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (man).Frontend_dManifest.f_Manifest_manifestDiagFormat) B_dData_dMaybe.C_Maybe_Nothing) then "human" else fmt0))) in (let showW = (if (mc1).f_CliOpts_optWarningsExplicit then (mc1).f_CliOpts_optShowWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optShowWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let deny = (if (mc1).f_CliOpts_optDenyExplicit then (mc1).f_CliOpts_optDenyWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagDenyWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> dtb__5
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDenyWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let showW2 = (if deny then true else showW) in (let maxE = (match (man).Frontend_dManifest.f_Manifest_manifestDiagMaxErrors with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> dtb__4
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optMaxErrors
  | _ -> failwith "DT: impossible branch"
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain; f_CliOpts_optFix = (mc1).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (mc1).f_CliOpts_optCheckScopes }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 286 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 294 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__9, ((v_takeDiagsGo (mc0 - 1)) dtb__10))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 311 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> true
  | _ -> false
))

# 303 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (v_isErrorDiag dtb__11) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__12) else (B_dData_dList.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__12)))) else (B_dData_dList.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo mc0) dtb__12))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 318 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (if (if (if (dtb__13 = "--deny-warnings") then true else (dtb__13 = "--warnings")) then true else (dtb__13 = "-W")) then (v_stripDenyWarnings dtb__14) else (B_dData_dList.C_List__x58__x58_ (dtb__13, (v_stripDenyWarnings dtb__14))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (if (dtb__15 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__16))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (dtb__17 = "--show-cascade") then true else (v_hasShowCascade dtb__18))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = "--show-cascade") then (v_stripShowCascade dtb__20) else (B_dData_dList.C_List__x58__x58_ (dtb__19, (v_stripShowCascade dtb__20))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (if (dtb__21 = "--with-sources") then true else (v_hasWithSources dtb__22))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (dtb__23 = "--fail-fast") then true else (v_hasFailFast dtb__24))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (dtb__25 = "--fail-fast") then (v_stripFailFast dtb__26) else (B_dData_dList.C_List__x58__x58_ (dtb__25, (v_stripFailFast dtb__26))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (dtb__27 = "--with-sources") then (v_stripWithSources dtb__28) else (B_dData_dList.C_List__x58__x58_ (dtb__27, (v_stripWithSources dtb__28))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (mc0 = dtb__29) then true else ((v_memStr mc0) dtb__30))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiag.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_labelFiles dtb__32) (match (dtb__31).Base_dDiag.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (if (if ((dtb__33).Base_dSource.f_Span_spanFile = "") then true else ((v_memStr (dtb__33).Base_dSource.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__33).Base_dSource.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_collectLabelFiles dtb__35) ((v_labelFiles (dtb__34).Base_dDiag.f_Diagnostic_diagLabels) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (((v_lastSlashGo dtb__37) (mc1 + 1)) (if (dtb__36 = 47) then mc1 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (B_dData_dList.dtp_unpack s)) 0) (0 - 1)))

# 385 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 391 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 404 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = 47) then (((v_splitSlashGo dtb__39) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__39) (B_dData_dList.C_List__x58__x58_ (dtb__38, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (B_dData_dList.dtp_unpack s)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 412 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 426 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u118 : string) (dtb_u_u121 : int) (dtb_u_u122 : string) -> (if (dtb_u_u121 <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun (dtb_u_u125 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u124)))) else (let dtb_u_u126 = (if (dtb_u_u122 = "/") then "/vuna.toml" else (dtb_u_u122 ^ "/vuna.toml")) in (Obj.repr ((fun (dtb_u_u131 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiag.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dtb_u_u122 = "/") then true else (dtb_u_u122 = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((Obj.magic (((v_findPkgRootGo dtb_u_u118) (dtb_u_u121 - 1)) (v_dirOf dtb_u_u122))) dtb_u_u131))))))))))
# 426 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u124) else (let dtb_u_u126 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiag.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((Obj.magic (((v_findPkgRootGo nFs) (fuel - 1)) (v_dirOf dir))) _u_ueffTok)))))))

# 449 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u158 : string) -> (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u154) dtb_u_u158) dtb_u_u163) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u163) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 dtb_u_u163) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect dtb_u_u153) 12) (v_dirOf dtb_u_u166)) dtb_u_u163) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then dtb_u_u158 else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiag_dFormat.f_SourceRef_srcFile = dtb_u_u158; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209)))))))))))))

# 449 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u166) _u_ueffTok) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 _u_ueffTok) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u166)) _u_ueffTok) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then file else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiag_dFormat.f_SourceRef_srcFile = file; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209))))))))))

# 468 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u211 : string) (dtb_u_u212 : string) (dtb_u_u216 : string B_dData_dList.t_List) -> (match dtb_u_u216 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u218) dtb_u_u223) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u217) dtb_u_u223) in (let dtb_u_u236 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u239 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u240 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u239))))
  | _ -> failwith "DT: impossible branch"
))
# 468 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u218) _u_ueffTok) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u217) _u_ueffTok) in (let dtb_u_u236 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u239 = B_dData_dList.C_List_Nil in dtb_u_u239)
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u241 : string) (dtb_u_u242 : string) (dtb_u_u243 : string) (dtb_u_u248 : int) (dtb_u_u249 : t_CliOpts) -> (let dtb_u_u250 = ((v_takeErrorDiags (dtb_u_u249).f_CliOpts_optMaxErrors) (dtb_u_u249).f_CliOpts_optSarifItems) in (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u250) ^ "\n")) dtb_u_u255) in (let dtb_u_u260 = dtb_u_u248 in dtb_u_u260))))) else (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u249).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u266 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect dtb_u_u241) dtb_u_u243) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) B_dData_dList.C_List_Nil))) dtb_u_u266) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) dtb_u_u266) in (let dtb_u_u279 = dtb_u_u248 in dtb_u_u279)))))) else (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) (((Base_dDiag_dFormat.v_renderJsonList (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) dtb_u_u285) in (let dtb_u_u290 = dtb_u_u248 in dtb_u_u290)))))) else (let dtb_u_u293 = dtb_u_u248 in (Obj.repr ((fun (dtb_u_u294 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u293))))))))

# 196 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u250 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u260 = code in dtb_u_u260)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) _u_ueffTok) in (let dtb_u_u279 = code in dtb_u_u279))) else (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiag_dFormat.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u290 = code in dtb_u_u290))) else (let dtb_u_u293 = code in dtb_u_u293)))))

# 476 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagOrigin with
  | Base_dDiag.C_Origin_OriginCascade (dtb__71) -> true
  | Base_dDiag.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 486 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 496 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (if (if (dtb__72 = "--warnings") then true else (dtb__72 = "-W")) then true else (v_hasShowWarnings dtb__73))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (if (if (if (dtb__74 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__74)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__74)) then true else (v_hasFormatFlag dtb__75))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (dtb__76 = "--json") then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__76 = "--error-format") then (match dtb__77 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (((v_stripDiagFormatGo dtb__79) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__78)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__76) - 15))) dtb__76)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__76) - 17))) dtb__76)))) else (((v_stripDiagFormatGo dtb__77) (B_dData_dList.C_List__x58__x58_ (dtb__76, mc1))) mc2)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string B_dData_dList.t_List) -> (((v_stripDiagFormatGo args) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 567 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (if (dtb__80 >= 48) then (dtb__80 <= 57) else false) then ((((v_parseIntChars dtb__81) ((mc1 * 10) + (dtb__80 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (B_dData_dList.dtp_unpack s)) 0) 0) fallback))

# 575 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 586 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (if (dtb__82 = "--max-errors") then (match dtb__83 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (((v_stripMaxErrorsGo dtb__85) mc1) ((v_parseIntOr dtb__84) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__82) then (((v_stripMaxErrorsGo dtb__83) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__82) - 13))) dtb__82)) mc2)) else (((v_stripMaxErrorsGo dtb__83) (B_dData_dList.C_List__x58__x58_ (dtb__82, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string B_dData_dList.t_List) -> (((v_stripMaxErrorsGo args) B_dData_dList.C_List_Nil) 20))

# 623 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u334 : string) (dtb_u_u337 : int) -> (Obj.repr ((fun (dtb_u_u342 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u334) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u342) in (let dtb_u_u347 = 0 in dtb_u_u347))))))

# 623 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u347 = 0 in dtb_u_u347)))

# 630 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (if (if (dtb__88 = "-h") then true else (dtb__88 = "--help")) then true else (v_anyHelp dtb__89))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u352 : string) (dtb_u_u355 : string) -> (Obj.repr ((fun (dtb_u_u360 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u352) (v_compilerUsage dtb_u_u355)) dtb_u_u360) in (let dtb_u_u365 = 0 in dtb_u_u365))))))

# 635 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u365 = 0 in dtb_u_u365)))

# 642 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u367 : string) (dtb_u_u370 : string) -> (Obj.repr ((fun (dtb_u_u375 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u367) (v_compilerUsage dtb_u_u370)) dtb_u_u375) in (let dtb_u_u380 = 2 in dtb_u_u380))))))

# 642 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u380 = 2 in dtb_u_u380)))

# 649 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u382 : string) (dtb_u_u385 : string) (dtb_u_u386 : string) -> (Obj.repr ((fun (dtb_u_u391 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u382) (String.concat "" ["error: unknown command "; dtb_u_u386; "\nrun "; dtb_u_u385; " help for the command list\n"])) dtb_u_u391) in (let dtb_u_u396 = 2 in dtb_u_u396))))))

# 649 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u396 = 2 in dtb_u_u396)))

# 655 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u398 : string) (dtb_u_u401 : string) (dtb_u_u402 : string) (dtb_u_u403 : string) -> (Obj.repr ((fun (dtb_u_u408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u398) (String.concat "" ["error: "; dtb_u_u402; " has been removed; "; dtb_u_u403; "\n"])) dtb_u_u408) in (let dtb_u_u413 = 2 in dtb_u_u413))))))

# 655 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u413 = 2 in dtb_u_u413)))

# 663 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 666 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 685 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u417 : string) (dtb_u_u420 : string) (dtb_u_u421 : string) -> (match (v_removedFlagHint dtb_u_u421) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u417) dtb_u_u420)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (Obj.repr ((fun (dtb_u_u427 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u417) (String.concat "" ["error: "; dtb_u_u421; " has been removed; "; dtb_u_u422; "\n"])) dtb_u_u427) in (let dtb_u_u432 = 2 in dtb_u_u432)))))
  | _ -> failwith "DT: impossible branch"
))

# 685 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u422; "\n"])) _u_ueffTok) in (let dtb_u_u432 = 2 in dtb_u_u432))
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u434 : string) (dtb_u_u437 : string) -> (Obj.repr ((fun (dtb_u_u442 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u434) dtb_u_u437) dtb_u_u442) in (let dtb_u_u447 = 1 in dtb_u_u447))))))

# 697 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u447 = 1 in dtb_u_u447)))

# 704 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> "error"
  | Base_dDiag.C_Severity_SevWarning -> "warning"
  | Base_dDiag.C_Severity_SevNote -> "note"
  | Base_dDiag.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 713 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u452 : string) (dtb_u_u453 : string) (dtb_u_u457 : t_CliOpts) (dtb_u_u458 : string) (dtb_u_u459 : Base_dDiag.t_Diagnostic) -> (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun (dtb_u_u462 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u461)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u470 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect dtb_u_u452) (dtb_u_u457).f_CliOpts_optDiagLang) dtb_u_u459) dtb_u_u467) in (let dtb_u_u478 = (((v_printErrText_u_udirect dtb_u_u453) (dtb_u_u470 ^ "\n")) dtb_u_u467) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u480)))))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun (dtb_u_u484 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u483)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u492 = (((v_printErrText_u_udirect dtb_u_u453) ((Base_dDiag_dFormat.v_renderGithub dtb_u_u459) ^ "\n")) dtb_u_u489) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u494))))) else (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect dtb_u_u452) dtb_u_u459) dtb_u_u500) in (let dtb_u_u511 = (((v_printErrText_u_udirect dtb_u_u453) (String.concat "" [(v_severityLabelOf dtb_u_u459); ": "; dtb_u_u458; (Base_dDiag_dFormat.v_renderShort dtb_u_u459); dtb_u_u503; (Base_dDiag_dFormat.v_callFieldSuffix (dtb_u_u459).Base_dDiag.f_Diagnostic_diagFields); "\n"])) dtb_u_u500) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u513)))))))))))

# 713 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u461) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u470 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u478 = (((v_printErrText_u_udirect nConsole) (dtb_u_u470 ^ "\n")) _u_ueffTok) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u480))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u483) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u492 = (((v_printErrText_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u494)) else (let dtb_u_u503 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u511 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiag_dFormat.v_renderShort d); dtb_u_u503; (Base_dDiag_dFormat.v_callFieldSuffix (d).Base_dDiag.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u513))))))))

# 744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u520 : t_CliOpts) (dtb_u_u521 : string) (dtb_u_u522 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u522 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (Obj.repr ((fun (dtb_u_u529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u520) dtb_u_u521) dtb_u_u523) dtb_u_u529) in ((Obj.magic (((((v_emitDiagSeq dtb_u_u515) dtb_u_u516) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) dtb_u_u521) dtb_u_u524)) dtb_u_u529)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u534 = dtb_u_u520 in (Obj.repr ((fun (dtb_u_u535 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u534))))
  | _ -> failwith "DT: impossible branch"
))
# 744 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u523) _u_ueffTok) in ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) mc1) dtb_u_u524)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u534 = mc0 in dtb_u_u534)
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 741 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds))) _u_ueffTok))

# 751 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u544 : string) (dtb_u_u545 : string) (dtb_u_u549 : t_CliOpts) (dtb_u_u550 : string) (dtb_u_u551 : Base_dDiag.t_Diagnostic) -> (match (dtb_u_u551).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u551)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u549)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u551, ((v_visibleDiags dtb_u_u549) (dtb_u_u551).Base_dDiag.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u551); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562))))))
))

# 751 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((v_emitDiag nFs) nConsole) o) extra) d)) _u_ueffTok)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiag.f_Diagnostic_diagChildren)))) in (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u552) _u_ueffTok) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562)))
))

# 763 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 763 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) "") d)) _u_ueffTok))

# 767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> ((Obj.magic ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"]))) _u_ueffTok))

# 771 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u575 : string) (dtb_u_u576 : string) (dtb_u_u580 : t_CliOpts) (dtb_u_u581 : string) (dtb_u_u582 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u580)) ((v_visibleDiags dtb_u_u580) dtb_u_u582)) in (Obj.repr ((fun (dtb_u_u588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u575) dtb_u_u576) dtb_u_u580) dtb_u_u581) dtb_u_u583) dtb_u_u588) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593)))))))

# 771 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u583) _u_ueffTok) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593))))

# 779 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 786 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 786 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> ((Obj.magic ((v_printErr nConsole) ("no such file or package directory: " ^ path))) _u_ueffTok))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u601 : string) (dtb_u_u602 : string) (dtb_u_u606 : string) (dtb_u_u607 : string) -> (Obj.repr ((fun (dtb_u_u612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u601) dtb_u_u602) dtb_u_u607) dtb_u_u612) in (match dtb_u_u615 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiag.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiag.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u601) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) dtb_u_u612) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiag.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiag.v_err (String.concat "" [dtb_u_u606; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
))))))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u615 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiag.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiag.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) _u_ueffTok) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiag.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiag.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
)))

# 790 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u635 : string) (dtb_u_u636 : string) (dtb_u_u640 : string) (dtb_u_u641 : string) -> (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u657 then ((Obj.magic ((((v_executablePackageAt dtb_u_u635) dtb_u_u636) dtb_u_u640) dtb_u_u641)) dtb_u_u646) else (let dtb_u_u659 = (Base_dDiag.v_err (String.concat "" [dtb_u_u640; ": expected a package directory, not a file: "; dtb_u_u641])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiag.v_err ("no such file or package directory: " ^ dtb_u_u641)) in dtb_u_u662)))))))

# 790 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u657 then ((Obj.magic ((((v_executablePackageAt nFs) nEnv) label) dir)) _u_ueffTok) else (let dtb_u_u659 = (Base_dDiag.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiag.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u662))))

# 843 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 865 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u676 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u677 : string) (dtb_u_u678 : bool) (dtb_u_u679 : string) (dtb_u_u680 : string) -> (if (dtb_u_u680 = "ocaml") then (Obj.repr ((fun (dtb_u_u685 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u677) dtb_u_u678) dtb_u_u679) dtb_u_u685) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u692) -> (Base_dDiag.C_Check_ErrC (dtb_u_u692))
  | Base_dDiag.C_Check_OkC (dtb_u_u693) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u665) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u680) dtb_u_u677) dtb_u_u678) dtb_u_u679)))

# 865 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u692) -> (Base_dDiag.C_Check_ErrC (dtb_u_u692))
  | Base_dDiag.C_Check_OkC (dtb_u_u693) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690)) else ((Obj.magic ((((((((Driver_dTarget.v_compileBackend nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir)) _u_ueffTok)))

# 962 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csLib then (B_dData_dList.C_List__x58__x58_ ("--lib", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csApp then (B_dData_dList.C_List__x58__x58_ ("--app", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)) (if (dtb__136).Driver_dCompile.f_CheckScopes_csTests then (B_dData_dList.C_List__x58__x58_ ("--tests", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 969 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (B_dData_dList.C_List__x58__x58_ ("check", (B_dData_dList.C_List__x58__x58_ ("--release", B_dData_dList.C_List_Nil)))) else (B_dData_dList.C_List__x58__x58_ ("check", B_dData_dList.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ ("--fix", B_dData_dList.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil))) else ((B_dData_dList.v_append base0) (B_dData_dList.C_List__x58__x58_ ("--error-format", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (B_dData_dList.C_List__x58__x58_ ("--warnings", B_dData_dList.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (B_dData_dList.C_List__x58__x58_ ("--deny-warnings", B_dData_dList.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (B_dData_dList.C_List__x58__x58_ ("--lang", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (B_dData_dList.C_List__x58__x58_ ("--show-cascade", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (B_dData_dList.C_List__x58__x58_ ("--with-sources", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (B_dData_dList.C_List__x58__x58_ ("--fail-fast", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (B_dData_dList.C_List__x58__x58_ ("--explain", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (B_dData_dList.C_List__x58__x58_ ("--max-errors", (B_dData_dList.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 994 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1030 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u711 : string) (dtb_u_u714 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u719 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u722 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u711) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u719) in (let dtb_u_u724 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u714 } in dtb_u_u724))))))

# 1030 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u722 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u724 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u724)))

# 1050 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1053 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1081 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1104 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u729 : string) (dtb_u_u732 : string B_dData_dList.t_List) -> (match dtb_u_u732 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (Obj.repr ((fun (dtb_u_u739 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u729) (dtb_u_u733 ^ "\n")) dtb_u_u739) in ((Obj.magic ((v_printExplainLines dtb_u_u729) dtb_u_u734)) dtb_u_u739)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u744 = 0 in (Obj.repr ((fun (dtb_u_u745 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u744))))
  | _ -> failwith "DT: impossible branch"
))
# 1104 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u733 ^ "\n")) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u734)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u744 = 0 in dtb_u_u744)
  | _ -> failwith "DT: impossible branch"
))

# 1111 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u757 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u762 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u746) dtb_u_u748) dtb_u_u749) dtb_u_u750) dtb_u_u757) dtb_u_u762) in ((Obj.magic ((v_printExplainLines dtb_u_u747) dtb_u_u765)) dtb_u_u762))))))

# 1111 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u765)) _u_ueffTok)))

# 1123 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_UnusedBinder (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantCtorBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantLiteralBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode Base_dDiagnostics_dWarning.C_WarnErr_WarnBranchAfterCatchAll), B_dData_dList.C_List_Nil))))))))))

# 1141 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (if (mc0 = dtb__145) then true else ((v_memCodeOf mc0) dtb__146))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevWarning -> (let c = (d).Base_dDiag.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1145 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiag.t_Suggestion) -> (match (s).Base_dDiag.f_Suggestion_suggestionApplicability with
  | Base_dDiag.C_Applicability_MachineApplicable -> (s).Base_dDiag.f_Suggestion_suggestionEdits
  | _ -> B_dData_dList.C_List_Nil
))

# 1151 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiag.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiag.f_Diagnostic_diagSuggestions) else B_dData_dList.C_List_Nil))

# 1154 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__147)) (v_collectFixableEdits dtb__148))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1162 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiag.t_DiagEdit) (mc2 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (if (dtb__151 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__152)) }, dtb__150)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }, (((v_addEditByFile mc0) mc1) dtb__150))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1158 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (((v_addEditByFile ((dtb__153).Base_dDiag.f_DiagEdit_editSpan).Base_dSource.f_Span_spanFile) dtb__153) (v_groupEditsByFile dtb__154))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1174 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1177 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if (v_isLineSpace dtb__155) then (v_allLineSpaceChars dtb__156) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1181 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (B_dData_dList.dtp_unpack s)))

# 1188 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (mc1 >= mc3) then mc2 else (if (dtb__157 = 10) then ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1185 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (B_dData_dList.dtp_unpack text)) 0) 0) off))

# 1202 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if (if (mc1 >= mc2) then (dtb__159 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__160) (mc1 + 1)) mc2))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1199 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (B_dData_dList.dtp_unpack text)) 0) off))

# 1211 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__161 = 10) then ((((((v_offsetAtLineColGo dtb__162) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__162) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1208 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (B_dData_dList.dtp_unpack text)) 1) 1) line) col) 0))

# 1223 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dSource.t_Span) -> (if ((sp).Base_dSource.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dSource.f_Span_spanStartLine) (sp).Base_dSource.f_Span_spanStartCol) else (sp).Base_dSource.f_Span_spanStartOffset))

# 1230 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dSource.t_Span) -> (if ((sp).Base_dSource.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dSource.f_Span_spanEndLine) (sp).Base_dSource.f_Span_spanEndCol) else (sp).Base_dSource.f_Span_spanEndOffset))

# 1235 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiag.t_DiagEdit) -> (let sp = (e).Base_dDiag.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiag.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiag.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiag.f_DiagEdit_editNewText })))))

# 1260 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (if ((mc0).f_RangeEdit_reStart > (dtb__163).f_RangeEdit_reStart) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164)))) else (B_dData_dList.C_List__x58__x58_ (dtb__163, ((v_insertRangeDesc mc0) dtb__164))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1256 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> ((v_insertRangeDesc dtb__165) (v_sortRangesDesc dtb__166))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1273 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (if (if (if ((dtb__167).f_RangeEdit_reStart < 0) then true else ((dtb__167).f_RangeEdit_reEnd < (dtb__167).f_RangeEdit_reStart)) then true else ((dtb__167).f_RangeEdit_reEnd > mc3)) then true else ((dtb__167).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__168) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__167).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__167).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__167).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__167).f_RangeEdit_reText; suffix])) dtb__168) (dtb__167).f_RangeEdit_reStart) (mc4 + 1)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1267 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1289 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1292 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u852 : string) (dtb_u_u855 : string) (dtb_u_u856 : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (if (dtb_u_u855 = "") then (let dtb_u_u858 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u859 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u858)))) else (Obj.repr ((fun (dtb_u_u864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u852) dtb_u_u855) dtb_u_u864) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) dtb_u_u856) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource dtb_u_u855) dtb_u_u870) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiag.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiag.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u855; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, B_dData_dList.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1292 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiag.t_DiagEdit B_dData_dList.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u858 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u858) else (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) edits) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u870) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiag.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiag.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, B_dData_dList.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1306 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u882 : string) (dtb_u_u885 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u886 : t_PreparedFix B_dData_dList.t_List) -> (match dtb_u_u885 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u887, dtb_u_u888) -> (match dtb_u_u887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u890 } -> (Obj.repr ((fun (dtb_u_u895 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u898 = ((((v_prepareFileFix_u_udirect dtb_u_u882) dtb_u_u889) dtb_u_u890) dtb_u_u895) in (match dtb_u_u898 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiag.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiag.C_Check_OkC (dtb_u_u903) -> ((Obj.magic (((v_prepareGroups dtb_u_u882) dtb_u_u888) ((B_dData_dList.v_append dtb_u_u886) dtb_u_u903))) dtb_u_u895)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u905 = (Base_dDiag.C_Check_OkC (dtb_u_u886)) in (Obj.repr ((fun (dtb_u_u906 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u905))))
  | _ -> failwith "DT: impossible branch"
))
# 1306 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : t_PreparedFix B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u887, dtb_u_u888) -> (match dtb_u_u887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u890 } -> (let dtb_u_u898 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u889) dtb_u_u890) _u_ueffTok) in (match dtb_u_u898 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiag.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiag.C_Check_OkC (dtb_u_u903) -> ((Obj.magic (((v_prepareGroups nFs) dtb_u_u888) ((B_dData_dList.v_append mc1) dtb_u_u903))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u905 = (Base_dDiag.C_Check_OkC (mc1)) in dtb_u_u905)
  | _ -> failwith "DT: impossible branch"
))

# 1315 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u907 : string) (dtb_u_u910 : t_PreparedFix B_dData_dList.t_List) (dtb_u_u911 : int) -> (match dtb_u_u910 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (Obj.repr ((fun (dtb_u_u918 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u907) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) dtb_u_u918) in ((Obj.magic (((v_writePrepared dtb_u_u907) dtb_u_u913) (dtb_u_u911 + (dtb_u_u912).f_PreparedFix_pfCount))) dtb_u_u918)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiag.C_Check_OkC (dtb_u_u911)) in (Obj.repr ((fun (dtb_u_u924 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u923))))
  | _ -> failwith "DT: impossible branch"
))
# 1315 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix B_dData_dList.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) _u_ueffTok) in ((Obj.magic (((v_writePrepared nFs) dtb_u_u913) (mc1 + (dtb_u_u912).f_PreparedFix_pfCount))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiag.C_Check_OkC (mc1)) in dtb_u_u923)
  | _ -> failwith "DT: impossible branch"
))

# 1324 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u925 : string) (dtb_u_u928 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match (v_collectFixableEdits dtb_u_u928) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u930 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u931 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u930))))
  | dtb_u_u932 -> (Obj.repr ((fun (dtb_u_u937 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u940 = ((((v_prepareGroups_u_udirect dtb_u_u925) (v_groupEditsByFile dtb_u_u932)) B_dData_dList.C_List_Nil) dtb_u_u937) in (match dtb_u_u940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiag.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((v_writePrepared_u_udirect dtb_u_u925) dtb_u_u945) 0) dtb_u_u937) in (let dtb_u_u955 = (match dtb_u_u953 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u957) -> (Base_dDiag.C_Check_ErrC (dtb_u_u957))
  | Base_dDiag.C_Check_OkC (dtb_u_u958) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u958; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u945) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1324 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u930 = (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in dtb_u_u930)
  | dtb_u_u932 -> (let dtb_u_u940 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u932)) B_dData_dList.C_List_Nil) _u_ueffTok) in (match dtb_u_u940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiag.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((v_writePrepared_u_udirect nFs) dtb_u_u945) 0) _u_ueffTok) in (let dtb_u_u955 = (match dtb_u_u953 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u957) -> (Base_dDiag.C_Check_ErrC (dtb_u_u957))
  | Base_dDiag.C_Check_OkC (dtb_u_u958) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u958; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u945) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955))
  | _ -> failwith "DT: impossible branch"
))
))

# 1343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u959 : string) (dtb_u_u960 : string) (dtb_u_u964 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u965 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u966 : t_CliOpts) -> (let dtb_u_u967 = (if (if (if (dtb_u_u966).f_CliOpts_optShowWarnings then true else (dtb_u_u966).f_CliOpts_optDenyWarnings) then true else (dtb_u_u966).f_CliOpts_optFix) then dtb_u_u965 else B_dData_dList.C_List_Nil) in (let dtb_u_u968 = (if (if (dtb_u_u966).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u965) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u976 = ((((((v_printDiagList_u_udirect dtb_u_u959) dtb_u_u960) dtb_u_u966) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u964); "] "])) dtb_u_u967) dtb_u_u973) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978))))))))

# 1343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u967 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u968 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u976 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u967) _u_ueffTok) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978)))))

# 1354 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1389 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u980 : string) (dtb_u_u983 : string) -> (Obj.repr ((fun (dtb_u_u988 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) in (if dtb_u_u991 then ((Obj.magic ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u980) dtb_u_u983)) dtb_u_u988) else (let dtb_u_u993 = false in dtb_u_u993)))))))

# 1389 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u991 then ((Obj.magic ((B_dEffect_dFs.v_fsIsDirectory nFs) path)) _u_ueffTok) else (let dtb_u_u993 = false in dtb_u_u993))))

# 1395 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1398 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u996 : string) (dtb_u_u999 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u999) ^ "/test") in (Obj.repr ((fun (dtb_u_u1005 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1008 = (((v_checkDirExists_u_udirect dtb_u_u996) dtb_u_u1000) dtb_u_u1005) in (if (B_dData_dBool.v_not dtb_u_u1008) then (let dtb_u_u1010 = B_dData_dList.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u996) dtb_u_u1000) dtb_u_u1005) in (let dtb_u_u1020 = ((B_dData_dList.v_map (fun (dtb_u_u1055 : string) -> { f_CheckTestSource_checkTestPath = (String.concat "" [dtb_u_u1000; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u1055))]); f_CheckTestSource_checkTestKind = C_CheckTestKind_CheckTestEntry })) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1019)) in (let dtb_u_u1028 = (((v_checkDirExists_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (let dtb_u_u1034 = Obj.obj ((if dtb_u_u1028 then (Obj.repr ((fun (dtb_u_u1040 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1043 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1040) in (let dtb_u_u1045 = ((B_dData_dList.v_map (fun (dtb_u_u1047 : string) -> { f_CheckTestSource_checkTestPath = (String.concat "" [dtb_u_u1000; "/Typed/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u1047))]); f_CheckTestSource_checkTestKind = C_CheckTestKind_CheckTestModule })) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1043)) in dtb_u_u1045))))) else (let dtb_u_u1049 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1050 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1049)))))) in (let dtb_u_u1051 = (dtb_u_u1034 dtb_u_u1005) in (let dtb_u_u1053 = ((B_dData_dList.v_append dtb_u_u1020) dtb_u_u1051) in dtb_u_u1053)))))))))))))

# 1398 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1008 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1000) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1008) then (let dtb_u_u1010 = B_dData_dList.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dtb_u_u1000) _u_ueffTok) in (let dtb_u_u1020 = ((B_dData_dList.v_map (fun (dtb_u_u1055 : string) -> { f_CheckTestSource_checkTestPath = (String.concat "" [dtb_u_u1000; "/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u1055))]); f_CheckTestSource_checkTestKind = C_CheckTestKind_CheckTestEntry })) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1019)) in (let dtb_u_u1028 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1034 = Obj.obj ((if dtb_u_u1028 then (Obj.repr ((fun (dtb_u_u1040 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1043 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1040) in (let dtb_u_u1045 = ((B_dData_dList.v_map (fun (dtb_u_u1047 : string) -> { f_CheckTestSource_checkTestPath = (String.concat "" [dtb_u_u1000; "/Typed/"; ((B_dClass_dInterp.v_interp B_dClass_dInterp.v_Interp_u51011357a64af849_uString) (Obj.magic dtb_u_u1047))]); f_CheckTestSource_checkTestKind = C_CheckTestKind_CheckTestModule })) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1043)) in dtb_u_u1045))))) else (let dtb_u_u1049 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u1050 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1049)))))) in (let dtb_u_u1051 = (dtb_u_u1034 _u_ueffTok) in (let dtb_u_u1053 = ((B_dData_dList.v_append dtb_u_u1020) dtb_u_u1051) in dtb_u_u1053))))))))))

# 1445 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1056 : string) (dtb_u_u1059 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1059) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1060) -> (let dtb_u_u1062 = true in (Obj.repr ((fun (dtb_u_u1063 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1062))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1056) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1059) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1445 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1060) -> (let dtb_u_u1062 = true in dtb_u_u1062)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_checkDirExists nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib"))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1064 : string) (dtb_u_u1067 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1068 : t_CliOpts) -> (match (dtb_u_u1068).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1069) -> (let dtb_u_u1071 = dtb_u_u1069 in (Obj.repr ((fun (dtb_u_u1072 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1071))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun (dtb_u_u1077 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1080 = (((v_packageHasLibSurface_u_udirect dtb_u_u1064) dtb_u_u1067) dtb_u_u1077) in (let dtb_u_u1082 = (if dtb_u_u1080 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1082)))))
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1069) -> (let dtb_u_u1071 = dtb_u_u1069 in dtb_u_u1071)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1080 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1082 = (if dtb_u_u1080 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1082))
  | _ -> failwith "DT: impossible branch"
))

# 1485 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (if (dtb__214 = 0) then ((v_countFailures mc0) dtb__215) else ((v_countFailures 1) dtb__215))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1057 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1088 : string) (dtb_u_u1089 : string) (dtb_u_u1090 : string) (dtb_u_u1091 : string) (dtb_u_u1092 : string) (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1103 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1104 : int) (dtb_u_u1105 : t_CliOpts) -> (match dtb_u_u1103 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1107 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1104; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1105 } in (Obj.repr ((fun (dtb_u_u1108 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1107))))
  | _ -> (Obj.repr ((fun (dtb_u_u1113 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1128 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1116 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1121 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1124 = (((B_dEffect_dProcess.v_processSpawn_u_udirect dtb_u_u1092) ((v_checkSpawnArgs dtb_u_u1105) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1116))) dtb_u_u1121) in (let dtb_u_u1126 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1116; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1124 } in dtb_u_u1126))))))) dtb_u_u1103) dtb_u_u1113) in (let dtb_u_u1137 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1136 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_processWait dtb_u_u1092) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1136))))) dtb_u_u1128) dtb_u_u1113) in (let dtb_u_u1139 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1104) dtb_u_u1137); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1105 } in dtb_u_u1139))))))
))

# 1057 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1107 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1107)
  | _ -> (let dtb_u_u1128 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1116 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1121 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1124 = (((B_dEffect_dProcess.v_processSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1116))) dtb_u_u1121) in (let dtb_u_u1126 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1116; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1124 } in dtb_u_u1126))))))) mc0) _u_ueffTok) in (let dtb_u_u1137 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1136 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_processWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1136))))) dtb_u_u1128) _u_ueffTok) in (let dtb_u_u1139 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1137); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1139)))
))

# 1043 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1141 : string) (dtb_u_u1142 : string) (dtb_u_u1143 : string) (dtb_u_u1144 : string) (dtb_u_u1145 : string) (dtb_u_u1146 : string) (dtb_u_u1147 : string) (dtb_u_u1156 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u1157 : int) (dtb_u_u1158 : t_CliOpts) -> (match dtb_u_u1156 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1159, dtb_u_u1160) -> (Obj.repr ((fun (dtb_u_u1165 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1168 = (((((((((((v_checkMembersParallel_u_udirect dtb_u_u1141) dtb_u_u1142) dtb_u_u1143) dtb_u_u1144) dtb_u_u1145) dtb_u_u1146) dtb_u_u1147) dtb_u_u1159) dtb_u_u1157) dtb_u_u1158) dtb_u_u1165) in ((Obj.magic ((((((((((v_runMemberLayers dtb_u_u1141) dtb_u_u1142) dtb_u_u1143) dtb_u_u1144) dtb_u_u1145) dtb_u_u1146) dtb_u_u1147) dtb_u_u1160) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1168)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1168))) dtb_u_u1165)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1170 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1157; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1158 } in (Obj.repr ((fun (dtb_u_u1171 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1170))))
  | _ -> failwith "DT: impossible branch"
))
# 1043 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1159, dtb_u_u1160) -> (let dtb_u_u1168 = (((((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1159) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1160) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1168)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1168))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1170 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1170)
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb__226) -> ((v_memberCycleError nConsole) o)
  | Base_dDiag.C_Check_OkC (dtb__227) -> ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__227) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1190) -> ((Obj.magic ((v_memberCycleError nConsole) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1191) -> ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1191) code) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1192 : string) (dtb_u_u1193 : string) (dtb_u_u1194 : string) (dtb_u_u1199 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1200 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1200) then (let dtb_u_u1202 = false in (Obj.repr ((fun (dtb_u_u1203 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1202)))) else ((((Driver_dDt.v_dtFileHasModuleHeader dtb_u_u1192) dtb_u_u1193) dtb_u_u1194) dtb_u_u1200)))

# 1507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1202 = false in dtb_u_u1202) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader nFs) nEnv) nProcess) path)) _u_ueffTok)))

# 1512 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1204 : string) (dtb_u_u1205 : string) (dtb_u_u1209 : string) (dtb_u_u1210 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1211 : t_CliOpts) -> (let dtb_u_u1212 = (if (if (if (dtb_u_u1211).f_CliOpts_optShowWarnings then true else (dtb_u_u1211).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1211).f_CliOpts_optFix) then dtb_u_u1210 else B_dData_dList.C_List_Nil) in (let dtb_u_u1213 = (if (if (dtb_u_u1211).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1210) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u1218 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1221 = ((((((v_printDiagList_u_udirect dtb_u_u1204) dtb_u_u1205) dtb_u_u1211) "") dtb_u_u1212) dtb_u_u1218) in (let dtb_u_u1223 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1213; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1221) } in dtb_u_u1223))))))))

# 1512 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1212 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u1213 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1221 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1212) _u_ueffTok) in (let dtb_u_u1223 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1213; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1221) } in dtb_u_u1223)))))

# 1582 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1225 : string) (dtb_u_u1226 : string) (dtb_u_u1227 : string) (dtb_u_u1228 : string) (dtb_u_u1234 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1235 : string) (dtb_u_u1236 : t_CliOpts) (dtb_u_u1237 : Base_dDiag.t_Diagnostic) -> (if (dtb_u_u1236).f_CliOpts_optContinueOnError then (Obj.repr ((fun (dtb_u_u1242 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1245 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1225) dtb_u_u1227) dtb_u_u1228) dtb_u_u1234) dtb_u_u1235) dtb_u_u1242) in (match dtb_u_u1245 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1246) -> (let dtb_u_u1247 = ((v_takeDiags (dtb_u_u1236).f_CliOpts_optMaxErrors) dtb_u_u1246) in (let dtb_u_u1255 = ((((((v_printDiagList_u_udirect dtb_u_u1225) dtb_u_u1226) dtb_u_u1236) "") dtb_u_u1247) dtb_u_u1242) in (if ((B_dData_dList.v_length dtb_u_u1247) = 0) then ((Obj.magic ((((v_printDiag dtb_u_u1225) dtb_u_u1226) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1255)) dtb_u_u1237)) dtb_u_u1242) else (let dtb_u_u1257 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1255) } in dtb_u_u1257))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1259) -> ((Obj.magic ((((v_printDiag dtb_u_u1225) dtb_u_u1226) dtb_u_u1236) dtb_u_u1237)) dtb_u_u1242)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1225) dtb_u_u1226) dtb_u_u1236) dtb_u_u1237)))

# 1582 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1245 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1245 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1246) -> (let dtb_u_u1247 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1246) in (let dtb_u_u1255 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1247) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1247) = 0) then ((Obj.magic ((((v_printDiag nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1255)) e)) _u_ueffTok) else (let dtb_u_u1257 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1255) } in dtb_u_u1257))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1259) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag nFs) nConsole) o) e)) _u_ueffTok)))

# 1676 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (v_isWorkspaceRoot dtb__236)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1684 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1262 : string) (dtb_u_u1265 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u1265 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1266, dtb_u_u1267) -> (match dtb_u_u1267 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u1272 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1275 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1262) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1266)) dtb_u_u1272) in (let dtb_u_u1277 = (B_dData_dBool.v_not dtb_u_u1275) in dtb_u_u1277)))))
  | _ -> (let dtb_u_u1280 = false in (Obj.repr ((fun (dtb_u_u1281 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1280))))
)
  | _ -> (let dtb_u_u1283 = false in (Obj.repr ((fun (dtb_u_u1284 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1283))))
))

# 1684 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1266, dtb_u_u1267) -> (match dtb_u_u1267 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1275 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1266)) _u_ueffTok) in (let dtb_u_u1277 = (B_dData_dBool.v_not dtb_u_u1275) in dtb_u_u1277))
  | _ -> (let dtb_u_u1280 = false in dtb_u_u1280)
)
  | _ -> (let dtb_u_u1283 = false in dtb_u_u1283)
))

# 1691 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__241); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1703 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__243, dtb__244) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__243) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__243)) else ((v_findPackageByName mc0) dtb__244))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1696 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (match ((v_findPackageByName dtb__245) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("no such package in workspace: " ^ dtb__245))
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__246, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1724 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1738 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (if mc0 then (String.concat "" [dtb__247; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__247)
  | _ -> failwith "DT: impossible branch"
))

# 1853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1305 : string) (dtb_u_u1306 : string) (dtb_u_u1310 : bool) (dtb_u_u1311 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1316 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1319 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1305) dtb_u_u1306) dtb_u_u1311) dtb_u_u1316) in (let dtb_u_u1321 = (match dtb_u_u1319 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1323) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1323))
  | Base_dDiag.C_Check_OkC (dtb_u_u1324) -> (Base_dDiag.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1310) dtb_u_u1324)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1321))))))

# 1853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1319 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1321 = (match dtb_u_u1319 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1323) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1323))
  | Base_dDiag.C_Check_OkC (dtb_u_u1324) -> (Base_dDiag.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1324)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1321)))

# 1864 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1325 : string) (dtb_u_u1328 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1329 : string) -> (match dtb_u_u1328 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1330) -> (let dtb_u_u1332 = 0 in (Obj.repr ((fun (dtb_u_u1333 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1332))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1325) dtb_u_u1329)
  | _ -> failwith "DT: impossible branch"
))

# 1864 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1330) -> (let dtb_u_u1332 = 0 in dtb_u_u1332)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveTree nFs) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1870 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1334 : string) (dtb_u_u1335 : string) (dtb_u_u1336 : string) (dtb_u_u1337 : string) (dtb_u_u1343 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1344 : string) (dtb_u_u1345 : string) (dtb_u_u1346 : string) (dtb_u_u1347 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1352 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1355 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1334) dtb_u_u1337) (dtb_u_u1345 ^ "/bin")) dtb_u_u1352) in (let dtb_u_u1363 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1337) dtb_u_u1345) ("bin/" ^ dtb_u_u1346)) dtb_u_u1346) dtb_u_u1352) in (match dtb_u_u1363 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> ((Obj.magic ((((v_printDiag dtb_u_u1334) dtb_u_u1335) dtb_u_u1347) dtb_u_u1364)) dtb_u_u1352)
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> (let dtb_u_u1373 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect dtb_u_u1334) dtb_u_u1336) dtb_u_u1345) dtb_u_u1343) dtb_u_u1344) true) dtb_u_u1352) in (let dtb_u_u1381 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1335) (String.concat "" ["built "; dtb_u_u1345; "/bin/"; dtb_u_u1346; "\n"])) dtb_u_u1352) in (let dtb_u_u1383 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1347 } in dtb_u_u1383)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1870 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1355 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1363 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1363 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1364) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1364)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1365) -> (let dtb_u_u1373 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1381 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1383 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1383)))
  | _ -> failwith "DT: impossible branch"
))))

# 1887 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1892 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiag.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiag.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1534 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1388 : string) (dtb_u_u1389 : string) (dtb_u_u1390 : string) (dtb_u_u1391 : string) (dtb_u_u1397 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1398 : string) (dtb_u_u1399 : t_CliOpts) (dtb_u_u1400 : int) -> (Obj.repr ((fun (dtb_u_u1405 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1408 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1388) dtb_u_u1390) dtb_u_u1391) dtb_u_u1397) dtb_u_u1398) dtb_u_u1405) in (match dtb_u_u1408 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1409) -> ((Obj.magic ((((v_printDiag dtb_u_u1388) dtb_u_u1389) dtb_u_u1399) dtb_u_u1409)) dtb_u_u1405)
  | Base_dDiag.C_Check_OkC (dtb_u_u1410) -> (let dtb_u_u1411 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1398)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1410)) in (if (dtb_u_u1400 <= 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1388) dtb_u_u1389) dtb_u_u1398) dtb_u_u1411) dtb_u_u1399)) dtb_u_u1405) else (let dtb_u_u1419 = (((v_applyFixableWarnings_u_udirect dtb_u_u1388) dtb_u_u1411) dtb_u_u1405) in (let dtb_u_u1420 = dtb_u_u1419 in (match dtb_u_u1420 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1421) -> (match dtb_u_u1421 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1422; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1423 } -> (if (dtb_u_u1422 = 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1388) dtb_u_u1389) dtb_u_u1398) dtb_u_u1411) dtb_u_u1399)) dtb_u_u1405) else ((Obj.magic ((((((((v_checkModuleFileFixes dtb_u_u1388) dtb_u_u1389) dtb_u_u1390) dtb_u_u1391) dtb_u_u1397) dtb_u_u1398) dtb_u_u1399) (dtb_u_u1400 - 1))) dtb_u_u1405))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1424) -> ((Obj.magic ((((v_printDiag dtb_u_u1388) dtb_u_u1389) dtb_u_u1399) dtb_u_u1424)) dtb_u_u1405)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1534 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1408 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1408 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1409) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1409)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1410) -> (let dtb_u_u1411 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1410)) in (if (passes <= 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1411) o)) _u_ueffTok) else (let dtb_u_u1419 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1411) _u_ueffTok) in (let dtb_u_u1420 = dtb_u_u1419 in (match dtb_u_u1420 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1421) -> (match dtb_u_u1421 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1422; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1423 } -> (if (dtb_u_u1422 = 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1411) o)) _u_ueffTok) else ((Obj.magic ((((((((v_checkModuleFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1424) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1424)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1523 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1425 : string) (dtb_u_u1426 : string) (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1434 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1435 : string) (dtb_u_u1436 : t_CliOpts) -> (if (dtb_u_u1436).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1425) dtb_u_u1426) dtb_u_u1427) dtb_u_u1428) dtb_u_u1434) dtb_u_u1435) dtb_u_u1436) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1441 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1444 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1425) dtb_u_u1427) dtb_u_u1428) dtb_u_u1434) dtb_u_u1435) dtb_u_u1441) in (match dtb_u_u1444 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1445) -> ((Obj.magic ((((v_printDiag dtb_u_u1425) dtb_u_u1426) dtb_u_u1436) dtb_u_u1445)) dtb_u_u1441)
  | Base_dDiag.C_Check_OkC (dtb_u_u1446) -> ((Obj.magic (((((v_finishFileWarnings dtb_u_u1425) dtb_u_u1426) dtb_u_u1435) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1435)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1446))) dtb_u_u1436)) dtb_u_u1441)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1523 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then ((Obj.magic ((((((((v_checkModuleFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u1444 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1444 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1445) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1445)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1446) -> ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1446))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1564 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1447 : string) (dtb_u_u1448 : string) (dtb_u_u1449 : string) (dtb_u_u1450 : string) (dtb_u_u1456 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1457 : string) (dtb_u_u1458 : t_CliOpts) (dtb_u_u1459 : int) -> (Obj.repr ((fun (dtb_u_u1464 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1467 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1447) dtb_u_u1449) dtb_u_u1450) dtb_u_u1456) dtb_u_u1457) dtb_u_u1464) in (match dtb_u_u1467 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1468) -> ((Obj.magic ((((((((v_handleEntryCheckError dtb_u_u1447) dtb_u_u1448) dtb_u_u1449) dtb_u_u1450) dtb_u_u1456) dtb_u_u1457) dtb_u_u1458) dtb_u_u1468)) dtb_u_u1464)
  | Base_dDiag.C_Check_OkC (dtb_u_u1469) -> (let dtb_u_u1470 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1457)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1469)) in (if (dtb_u_u1459 <= 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1447) dtb_u_u1448) dtb_u_u1457) dtb_u_u1470) dtb_u_u1458)) dtb_u_u1464) else (let dtb_u_u1478 = (((v_applyFixableWarnings_u_udirect dtb_u_u1447) dtb_u_u1470) dtb_u_u1464) in (let dtb_u_u1479 = dtb_u_u1478 in (match dtb_u_u1479 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1480) -> (match dtb_u_u1480 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1481; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1482 } -> (if (dtb_u_u1481 = 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1447) dtb_u_u1448) dtb_u_u1457) dtb_u_u1470) dtb_u_u1458)) dtb_u_u1464) else ((Obj.magic ((((((((v_checkEntryFileFixes dtb_u_u1447) dtb_u_u1448) dtb_u_u1449) dtb_u_u1450) dtb_u_u1456) dtb_u_u1457) dtb_u_u1458) (dtb_u_u1459 - 1))) dtb_u_u1464))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1483) -> ((Obj.magic ((((v_printDiag dtb_u_u1447) dtb_u_u1448) dtb_u_u1458) dtb_u_u1483)) dtb_u_u1464)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1564 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1467 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1467 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1468) -> ((Obj.magic ((((((((v_handleEntryCheckError nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1468)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1469) -> (let dtb_u_u1470 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1469)) in (if (passes <= 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1470) o)) _u_ueffTok) else (let dtb_u_u1478 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1470) _u_ueffTok) in (let dtb_u_u1479 = dtb_u_u1478 in (match dtb_u_u1479 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1480) -> (match dtb_u_u1480 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1481; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1482 } -> (if (dtb_u_u1481 = 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1470) o)) _u_ueffTok) else ((Obj.magic ((((((((v_checkEntryFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1483) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1483)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1553 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1484 : string) (dtb_u_u1485 : string) (dtb_u_u1486 : string) (dtb_u_u1487 : string) (dtb_u_u1493 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1494 : string) (dtb_u_u1495 : t_CliOpts) -> (if (dtb_u_u1495).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1484) dtb_u_u1485) dtb_u_u1486) dtb_u_u1487) dtb_u_u1493) dtb_u_u1494) dtb_u_u1495) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1503 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1484) dtb_u_u1486) dtb_u_u1487) dtb_u_u1493) dtb_u_u1494) dtb_u_u1500) in (match dtb_u_u1503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1504) -> ((Obj.magic ((((((((v_handleEntryCheckError dtb_u_u1484) dtb_u_u1485) dtb_u_u1486) dtb_u_u1487) dtb_u_u1493) dtb_u_u1494) dtb_u_u1495) dtb_u_u1504)) dtb_u_u1500)
  | Base_dDiag.C_Check_OkC (dtb_u_u1505) -> ((Obj.magic (((((v_finishFileWarnings dtb_u_u1484) dtb_u_u1485) dtb_u_u1494) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1494)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1505))) dtb_u_u1495)) dtb_u_u1500)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1553 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then ((Obj.magic ((((((((v_checkEntryFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u1503 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1503 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1504) -> ((Obj.magic ((((((((v_handleEntryCheckError nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1504)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1505) -> ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1505))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1420 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1506 : string) (dtb_u_u1507 : string) (dtb_u_u1508 : string) (dtb_u_u1509 : string) (dtb_u_u1515 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1516 : t_CheckTestSource B_dData_dList.t_List) (dtb_u_u1517 : int) (dtb_u_u1518 : t_CliOpts) -> (match dtb_u_u1516 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1519, dtb_u_u1520) -> (Obj.repr ((fun (dtb_u_u1525 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1526 = Obj.obj ((match (dtb_u_u1519).f_CheckTestSource_checkTestKind with
  | C_CheckTestKind_CheckTestEntry -> (((((((v_checkEntryFile dtb_u_u1506) dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1515) (dtb_u_u1519).f_CheckTestSource_checkTestPath) dtb_u_u1518)
  | C_CheckTestKind_CheckTestModule -> (((((((v_checkModuleFileEntry dtb_u_u1506) dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1515) (dtb_u_u1519).f_CheckTestSource_checkTestPath) dtb_u_u1518)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1528 = (dtb_u_u1526 dtb_u_u1525) in (let dtb_u_u1529 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1528) > dtb_u_u1517) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1528) else dtb_u_u1517) in ((Obj.magic ((((((((v_checkTestSources dtb_u_u1506) dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1515) dtb_u_u1520) dtb_u_u1529) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1528))) dtb_u_u1525)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1531 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1517; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1518 } in (Obj.repr ((fun (dtb_u_u1532 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1531))))
  | _ -> failwith "DT: impossible branch"
))
# 1420 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : t_CheckTestSource B_dData_dList.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1519, dtb_u_u1520) -> (let dtb_u_u1526 = Obj.obj ((match (dtb_u_u1519).f_CheckTestSource_checkTestKind with
  | C_CheckTestKind_CheckTestEntry -> (((((((v_checkEntryFile nFs) nConsole) nEnv) nProcess) mc0) (dtb_u_u1519).f_CheckTestSource_checkTestPath) mc3)
  | C_CheckTestKind_CheckTestModule -> (((((((v_checkModuleFileEntry nFs) nConsole) nEnv) nProcess) mc0) (dtb_u_u1519).f_CheckTestSource_checkTestPath) mc3)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1528 = (dtb_u_u1526 _u_ueffTok) in (let dtb_u_u1529 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1528) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1528) else mc2) in ((Obj.magic ((((((((v_checkTestSources nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1520) dtb_u_u1529) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1528))) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1531 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1531)
  | _ -> failwith "DT: impossible branch"
))

# 1431 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1533 : string) (dtb_u_u1534 : string) (dtb_u_u1535 : string) (dtb_u_u1536 : string) (dtb_u_u1542 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1543 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1548 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1551 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1533) dtb_u_u1535) dtb_u_u1542) dtb_u_u1548) in (match dtb_u_u1551 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1552) -> ((Obj.magic ((((v_printDiag dtb_u_u1533) dtb_u_u1534) dtb_u_u1543) dtb_u_u1552)) dtb_u_u1548)
  | Base_dDiag.C_Check_OkC (dtb_u_u1553) -> (let dtb_u_u1561 = (((v_collectCheckTestSources_u_udirect dtb_u_u1533) dtb_u_u1542) dtb_u_u1548) in (let dtb_u_u1562 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1543).f_CliOpts_optRelease) dtb_u_u1553) in ((Obj.magic ((((((((v_checkTestSources dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1536) dtb_u_u1562) dtb_u_u1561) 0) dtb_u_u1543)) dtb_u_u1548)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1431 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1551 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1551 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1552) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1552)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1553) -> (let dtb_u_u1561 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1562 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1553) in ((Obj.magic ((((((((v_checkTestSources nFs) nConsole) nEnv) nProcess) dtb_u_u1562) dtb_u_u1561) 0) o)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1489 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1563 : string) (dtb_u_u1564 : string) (dtb_u_u1565 : string) (dtb_u_u1566 : string) (dtb_u_u1572 : string) (dtb_u_u1573 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1578 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1581 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1563) dtb_u_u1565) dtb_u_u1572) dtb_u_u1578) in (match dtb_u_u1581 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1582) -> ((Obj.magic ((((v_printDiag dtb_u_u1563) dtb_u_u1564) dtb_u_u1573) dtb_u_u1582)) dtb_u_u1578)
  | Base_dDiag.C_Check_OkC (dtb_u_u1583) -> (let dtb_u_u1584 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1573).f_CliOpts_optRelease) dtb_u_u1583) in (let dtb_u_u1585 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1584)) dtb_u_u1573) in (let dtb_u_u1593 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1563) dtb_u_u1565) dtb_u_u1566) dtb_u_u1584) dtb_u_u1572) dtb_u_u1578) in (if dtb_u_u1593 then ((Obj.magic (((((((v_checkModuleFileEntry dtb_u_u1563) dtb_u_u1564) dtb_u_u1565) dtb_u_u1566) dtb_u_u1584) dtb_u_u1572) dtb_u_u1585)) dtb_u_u1578) else ((Obj.magic (((((((v_checkEntryFile dtb_u_u1563) dtb_u_u1564) dtb_u_u1565) dtb_u_u1566) dtb_u_u1584) dtb_u_u1572) dtb_u_u1585)) dtb_u_u1578)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1489 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1581 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1581 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1582) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1582)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1583) -> (let dtb_u_u1584 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1583) in (let dtb_u_u1585 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1584)) o) in (let dtb_u_u1593 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1584) path) _u_ueffTok) in (if dtb_u_u1593 then ((Obj.magic (((((((v_checkModuleFileEntry nFs) nConsole) nEnv) nProcess) dtb_u_u1584) path) dtb_u_u1585)) _u_ueffTok) else ((Obj.magic (((((((v_checkEntryFile nFs) nConsole) nEnv) nProcess) dtb_u_u1584) path) dtb_u_u1585)) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1896 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiag.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiag.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1907 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1599 : string) (dtb_u_u1600 : string) (dtb_u_u1601 : string) (dtb_u_u1606 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1607 : t_CliOpts) (dtb_u_u1608 : string) (dtb_u_u1609 : int) -> (let dtb_u_u1610 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1606) in (let dtb_u_u1611 = (if (if (dtb_u_u1607).f_CliOpts_optShowWarnings then true else (dtb_u_u1607).f_CliOpts_optDenyWarnings) then dtb_u_u1610 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1616 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1619 = ((((((v_printDiagList_u_udirect dtb_u_u1599) dtb_u_u1600) dtb_u_u1607) "") dtb_u_u1611) dtb_u_u1616) in (if (if (dtb_u_u1607).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1610) > 0) else false) then (let dtb_u_u1627 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1599) dtb_u_u1608) dtb_u_u1616) in (let dtb_u_u1629 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1619) } in dtb_u_u1629)) else (let dtb_u_u1632 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1609; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1619) } in dtb_u_u1632)))))))))

# 1907 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1610 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1611 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1610 else B_dData_dList.C_List_Nil) in (let dtb_u_u1619 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1611) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1610) > 0) else false) then (let dtb_u_u1627 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1629 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1619) } in dtb_u_u1629)) else (let dtb_u_u1632 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1619) } in dtb_u_u1632))))))

# 878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1634 : string) (dtb_u_u1635 : string) (dtb_u_u1636 : string) (dtb_u_u1637 : string) (dtb_u_u1638 : string) (dtb_u_u1645 : bool) (dtb_u_u1646 : string) (dtb_u_u1647 : string) (dtb_u_u1648 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1656 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1634) dtb_u_u1637) dtb_u_u1646) dtb_u_u1653) in (match dtb_u_u1656 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1657) -> ((Obj.magic ((((v_printDiag dtb_u_u1634) dtb_u_u1635) dtb_u_u1648) dtb_u_u1657)) dtb_u_u1653)
  | Base_dDiag.C_Check_OkC (dtb_u_u1658) -> (let dtb_u_u1659 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1648).f_CliOpts_optRelease) dtb_u_u1658) in (let dtb_u_u1660 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1659)) dtb_u_u1648) in (let dtb_u_u1668 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1637) dtb_u_u1638) dtb_u_u1659) dtb_u_u1646) dtb_u_u1645) dtb_u_u1647) (dtb_u_u1648).f_CliOpts_optTarget) dtb_u_u1653) in (match dtb_u_u1668 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1669) -> ((Obj.magic ((((v_printDiag dtb_u_u1634) dtb_u_u1635) dtb_u_u1660) dtb_u_u1669)) dtb_u_u1653)
  | Base_dDiag.C_Check_OkC (dtb_u_u1670) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1634) dtb_u_u1635) dtb_u_u1638) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1670)) dtb_u_u1660) dtb_u_u1647) 0)) dtb_u_u1653)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1656 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1656 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1657) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1657)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1658) -> (let dtb_u_u1659 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1658) in (let dtb_u_u1660 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1659)) o) in (let dtb_u_u1668 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1659) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1668 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1669) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1660) dtb_u_u1669)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1670) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1670)) dtb_u_u1660) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 894 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1671 : string) (dtb_u_u1672 : string) (dtb_u_u1673 : string) (dtb_u_u1674 : string) (dtb_u_u1675 : string) (dtb_u_u1682 : bool) (dtb_u_u1683 : string) (dtb_u_u1684 : string) (dtb_u_u1685 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1690 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1693 = (((((v_executablePackage_u_udirect dtb_u_u1671) dtb_u_u1674) "compile") dtb_u_u1683) dtb_u_u1690) in (match dtb_u_u1693 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1694) -> ((Obj.magic ((((v_printDiag dtb_u_u1671) dtb_u_u1672) dtb_u_u1685) dtb_u_u1694)) dtb_u_u1690)
  | Base_dDiag.C_Check_OkC (dtb_u_u1695) -> (let dtb_u_u1696 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1695))) dtb_u_u1685) in (let dtb_u_u1704 = (((((v_appContextEff_u_udirect dtb_u_u1671) dtb_u_u1674) (dtb_u_u1685).f_CliOpts_optRelease) dtb_u_u1695) dtb_u_u1690) in (match dtb_u_u1704 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1705) -> ((Obj.magic ((((v_printDiag dtb_u_u1671) dtb_u_u1672) dtb_u_u1696) dtb_u_u1705)) dtb_u_u1690)
  | Base_dDiag.C_Check_OkC (dtb_u_u1706) -> (let dtb_u_u1714 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1671) dtb_u_u1672) dtb_u_u1673) dtb_u_u1674) dtb_u_u1675) dtb_u_u1706) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1695)) dtb_u_u1682) dtb_u_u1684) (dtb_u_u1685).f_CliOpts_optTarget) dtb_u_u1690) in (match dtb_u_u1714 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1715) -> ((Obj.magic ((((v_printDiag dtb_u_u1671) dtb_u_u1672) dtb_u_u1696) dtb_u_u1715)) dtb_u_u1690)
  | Base_dDiag.C_Check_OkC (dtb_u_u1716) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1671) dtb_u_u1672) dtb_u_u1675) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1716)) dtb_u_u1696) dtb_u_u1684) 0)) dtb_u_u1690)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 894 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1693 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1693 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1694) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1694)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1695) -> (let dtb_u_u1696 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1695))) o) in (let dtb_u_u1704 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1695) _u_ueffTok) in (match dtb_u_u1704 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1705) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1696) dtb_u_u1705)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1706) -> (let dtb_u_u1714 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1706) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1695)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1714 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1715) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1696) dtb_u_u1715)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1716) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1716)) dtb_u_u1696) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1717 : string) (dtb_u_u1718 : string) (dtb_u_u1719 : string) (dtb_u_u1720 : string) (dtb_u_u1721 : string) (dtb_u_u1728 : bool) (dtb_u_u1729 : string) (dtb_u_u1730 : string) (dtb_u_u1731 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1736 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1739 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1717) dtb_u_u1729) dtb_u_u1736) in (if dtb_u_u1739 then (let dtb_u_u1747 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1717) dtb_u_u1729) dtb_u_u1736) in (if dtb_u_u1747 then ((Obj.magic (((((((((v_compilePkgDir dtb_u_u1717) dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1731)) dtb_u_u1736) else ((Obj.magic (((((((((v_compileFileEntry dtb_u_u1717) dtb_u_u1718) dtb_u_u1719) dtb_u_u1720) dtb_u_u1721) dtb_u_u1728) dtb_u_u1729) dtb_u_u1730) dtb_u_u1731)) dtb_u_u1736))) else ((Obj.magic ((v_withOpts dtb_u_u1731) ((v_dtPathErr dtb_u_u1718) dtb_u_u1729))) dtb_u_u1736)))))))

# 853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1739 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1739 then (let dtb_u_u1747 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1747 then ((Obj.magic (((((((((v_compilePkgDir nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok) else ((Obj.magic (((((((((v_compileFileEntry nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) entry))) _u_ueffTok))))

# 846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__335) dtb__336) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1764) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1765) -> ((Obj.magic (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1764) dtb_u_u1765) mc4)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 820 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> (if (dtb__337 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__338) o) else (if (dtb__337 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__338) (v_markRelease o)) else (if (dtb__337 = "--target") then (match dtb__338 with
  | B_dData_dList.C_List__x58__x58_ (dtb__339, dtb__340) -> (if (v_isKnownTarget dtb__339) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__340) ((v_markTarget dtb__339) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__337) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__337)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__337))) outDir) dtb__338) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__337))) dtb__338) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__342) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__337) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__337)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__337))) outDir) dtb__338) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__337))) dtb__338) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__344) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 820 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1783 = args in (match dtb_u_u1783 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1784, dtb_u_u1785) -> (if (dtb_u_u1784 = "--no-print") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1785) o)) _u_ueffTok) else (if (dtb_u_u1784 = "--release") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1785) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1784 = "--target") then (match dtb_u_u1785 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1786, dtb_u_u1787) -> (if (v_isKnownTarget dtb_u_u1786) then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1787) ((v_markTarget dtb_u_u1786) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1784) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1784))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1784))) outDir) dtb_u_u1785) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1788) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1784))) dtb_u_u1785) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1789) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1784) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1784))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1784))) outDir) dtb_u_u1785) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1790) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1784))) dtb_u_u1785) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1791) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 817 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 817 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1806 : string) (dtb_u_u1807 : string) (dtb_u_u1808 : string) (dtb_u_u1809 : string) (dtb_u_u1815 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1816 : string) (dtb_u_u1817 : bool) (dtb_u_u1818 : bool) (dtb_u_u1819 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1820 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1821 : t_CliOpts) -> (let dtb_u_u1822 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1820) in (let dtb_u_u1823 = (dtb_u_u1816 = "native") in (let dtb_u_u1824 = (((v_buildOutDir dtb_u_u1818) dtb_u_u1819) dtb_u_u1820) in (let dtb_u_u1825 = (dtb_u_u1824 ^ "/build.sh") in (let dtb_u_u1826 = (if dtb_u_u1823 then dtb_u_u1825 else (dtb_u_u1824 ^ "/main.wat")) in (let dtb_u_u1827 = (if dtb_u_u1823 then (String.concat "" [dtb_u_u1824; "/bin/"; dtb_u_u1822]) else (dtb_u_u1824 ^ "/main.wasm")) in (Obj.repr ((fun (dtb_u_u1832 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1835 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1806) dtb_u_u1808) dtb_u_u1809) dtb_u_u1815) dtb_u_u1816) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1820)) true) dtb_u_u1824) dtb_u_u1832) in (match dtb_u_u1835 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1836) -> ((Obj.magic ((((v_printDiag dtb_u_u1806) dtb_u_u1807) dtb_u_u1821) dtb_u_u1836)) dtb_u_u1832)
  | Base_dDiag.C_Check_OkC (dtb_u_u1837) -> (let dtb_u_u1838 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1837) in (let dtb_u_u1839 = (if dtb_u_u1823 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1822) dtb_u_u1838) else (v_wasmBuildScript (dtb_u_u1821).f_CliOpts_optWasmOpt)) in (let dtb_u_u1847 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u1806) dtb_u_u1808) dtb_u_u1809) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1820)) dtb_u_u1832) in (let dtb_u_u1855 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1806) (dtb_u_u1824 ^ "/build-id")) (dtb_u_u1847 ^ "\n")) dtb_u_u1832) in (let dtb_u_u1863 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1806) dtb_u_u1825) dtb_u_u1839) dtb_u_u1832) in (let dtb_u_u1869 = Obj.obj ((if dtb_u_u1817 then (Obj.repr ((fun (dtb_u_u1875 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1878 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1807) (String.concat "" ["wrote "; dtb_u_u1826; "\n"])) dtb_u_u1875) in (let dtb_u_u1880 = 0 in dtb_u_u1880))))) else (Obj.repr ((fun (dtb_u_u1886 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1887 = Obj.obj ((if dtb_u_u1823 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1806) dtb_u_u1809) (dtb_u_u1824 ^ "/bin")) else (let dtb_u_u1890 = 0 in (Obj.repr ((fun (dtb_u_u1891 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1890)))))) in (let dtb_u_u1892 = (dtb_u_u1887 dtb_u_u1886) in (let dtb_u_u1900 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u1809) dtb_u_u1824) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1886) in (if (dtb_u_u1900 = 0) then (let dtb_u_u1908 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1807) (String.concat "" ["wrote "; dtb_u_u1827; "\n"])) dtb_u_u1886) in (let dtb_u_u1910 = 0 in dtb_u_u1910)) else (let dtb_u_u1919 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1807) (if dtb_u_u1823 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1900); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1900); "\n"]))) dtb_u_u1886) in (let dtb_u_u1921 = 1 in dtb_u_u1921))))))))))) in (let dtb_u_u1923 = (dtb_u_u1869 dtb_u_u1832) in (if (dtb_u_u1923 = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1806) dtb_u_u1807) dtb_u_u1809) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1837)) dtb_u_u1821) dtb_u_u1824) 0)) dtb_u_u1832) else (let dtb_u_u1925 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1821 } in dtb_u_u1925)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1822 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1823 = (target = "native") in (let dtb_u_u1824 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1825 = (dtb_u_u1824 ^ "/build.sh") in (let dtb_u_u1826 = (if dtb_u_u1823 then dtb_u_u1825 else (dtb_u_u1824 ^ "/main.wat")) in (let dtb_u_u1827 = (if dtb_u_u1823 then (String.concat "" [dtb_u_u1824; "/bin/"; dtb_u_u1822]) else (dtb_u_u1824 ^ "/main.wasm")) in (let dtb_u_u1835 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u1824) _u_ueffTok) in (match dtb_u_u1835 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1836) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1836)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1837) -> (let dtb_u_u1838 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1837) in (let dtb_u_u1839 = (if dtb_u_u1823 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1822) dtb_u_u1838) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1847 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1855 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1824 ^ "/build-id")) (dtb_u_u1847 ^ "\n")) _u_ueffTok) in (let dtb_u_u1863 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1825) dtb_u_u1839) _u_ueffTok) in (let dtb_u_u1869 = Obj.obj ((if noCompile then (Obj.repr ((fun (dtb_u_u1875 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1878 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1826; "\n"])) dtb_u_u1875) in (let dtb_u_u1880 = 0 in dtb_u_u1880))))) else (Obj.repr ((fun (dtb_u_u1886 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1887 = Obj.obj ((if dtb_u_u1823 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1824 ^ "/bin")) else (let dtb_u_u1890 = 0 in (Obj.repr ((fun (dtb_u_u1891 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1890)))))) in (let dtb_u_u1892 = (dtb_u_u1887 dtb_u_u1886) in (let dtb_u_u1900 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u1824) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1886) in (if (dtb_u_u1900 = 0) then (let dtb_u_u1908 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1827; "\n"])) dtb_u_u1886) in (let dtb_u_u1910 = 0 in dtb_u_u1910)) else (let dtb_u_u1919 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1823 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1900); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1900); "\n"]))) dtb_u_u1886) in (let dtb_u_u1921 = 1 in dtb_u_u1921))))))))))) in (let dtb_u_u1923 = (dtb_u_u1869 _u_ueffTok) in (if (dtb_u_u1923 = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1837)) o) dtb_u_u1824) 0)) _u_ueffTok) else (let dtb_u_u1925 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1925)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1785 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1927 : string) (dtb_u_u1928 : string) (dtb_u_u1929 : string) (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1932 : string) (dtb_u_u1933 : string) (dtb_u_u1942 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1943 : bool) (dtb_u_u1944 : bool) (dtb_u_u1945 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1946 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1947 : t_CliOpts) -> (let dtb_u_u1948 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1946) in (let dtb_u_u1949 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1946) in (Obj.repr ((fun (dtb_u_u1954 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1957 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1927) dtb_u_u1949) dtb_u_u1954) in (if dtb_u_u1957 then (let dtb_u_u1958 = (((v_buildOutDir dtb_u_u1944) dtb_u_u1945) dtb_u_u1946) in (if dtb_u_u1943 then (let dtb_u_u1966 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1931) dtb_u_u1942) dtb_u_u1949) true) dtb_u_u1958) dtb_u_u1954) in (match dtb_u_u1966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1967) -> ((Obj.magic ((((v_printDiag dtb_u_u1927) dtb_u_u1928) dtb_u_u1947) dtb_u_u1967)) dtb_u_u1954)
  | Base_dDiag.C_Check_OkC (dtb_u_u1968) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1927) dtb_u_u1928) dtb_u_u1931) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1968)) dtb_u_u1947) dtb_u_u1958) 0)) dtb_u_u1954)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1969 = (String.concat "" [dtb_u_u1958; "/bin/"; dtb_u_u1948]) in (let dtb_u_u1977 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect dtb_u_u1927) dtb_u_u1930) dtb_u_u1958) dtb_u_u1942) dtb_u_u1949) dtb_u_u1969) dtb_u_u1954) in (if dtb_u_u1977 then (let dtb_u_u1985 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1928) (String.concat "" ["up to date: "; dtb_u_u1969; "\n"])) dtb_u_u1954) in (let dtb_u_u1987 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1947 } in dtb_u_u1987)) else (let dtb_u_u1996 = ((((v_cleanOutDir_u_udirect dtb_u_u1927) dtb_u_u1945) dtb_u_u1958) dtb_u_u1954) in (let dtb_u_u2004 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1931) dtb_u_u1942) dtb_u_u1949) true) dtb_u_u1958) dtb_u_u1954) in (match dtb_u_u2004 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2005) -> ((Obj.magic ((((v_printDiag dtb_u_u1927) dtb_u_u1928) dtb_u_u1947) dtb_u_u2005)) dtb_u_u1954)
  | Base_dDiag.C_Check_OkC (dtb_u_u2006) -> (let dtb_u_u2014 = ((((((((((v_buildLinked_u_udirect dtb_u_u1927) dtb_u_u1928) dtb_u_u1930) dtb_u_u1931) dtb_u_u1942) dtb_u_u1949) dtb_u_u1958) dtb_u_u1948) dtb_u_u1947) dtb_u_u1954) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2014) = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1927) dtb_u_u1928) dtb_u_u1931) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2006)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2014)) dtb_u_u1958) 0)) dtb_u_u1954) else (let dtb_u_u2016 = dtb_u_u2014 in dtb_u_u2016)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2025 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1927) dtb_u_u1929) dtb_u_u1930) dtb_u_u1931) (dtb_u_u1947).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u1946) dtb_u_u1954) in (match dtb_u_u2025 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2026) -> ((Obj.magic ((((v_printDiag dtb_u_u1927) dtb_u_u1928) dtb_u_u1947) dtb_u_u2026)) dtb_u_u1954)
  | Base_dDiag.C_Check_OkC (dtb_u_u2027) -> (let dtb_u_u2035 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1928) (String.concat "" ["skipped (library): "; dtb_u_u1948; "\n"])) dtb_u_u1954) in (let dtb_u_u2037 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1947 } in dtb_u_u2037))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1785 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1948 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1949 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1957 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1949) _u_ueffTok) in (if dtb_u_u1957 then (let dtb_u_u1958 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1966 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) dtb_u_u1949) true) dtb_u_u1958) _u_ueffTok) in (match dtb_u_u1966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1967) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1967)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1968) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1968)) o) dtb_u_u1958) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1969 = (String.concat "" [dtb_u_u1958; "/bin/"; dtb_u_u1948]) in (let dtb_u_u1977 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1958) ctx) dtb_u_u1949) dtb_u_u1969) _u_ueffTok) in (if dtb_u_u1977 then (let dtb_u_u1985 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1969; "\n"])) _u_ueffTok) in (let dtb_u_u1987 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1987)) else (let dtb_u_u1996 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1958) _u_ueffTok) in (let dtb_u_u2004 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) dtb_u_u1949) true) dtb_u_u1958) _u_ueffTok) in (match dtb_u_u2004 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2005) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2005)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2006) -> (let dtb_u_u2014 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1949) dtb_u_u1958) dtb_u_u1948) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2014) = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2006)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2014)) dtb_u_u1958) 0)) _u_ueffTok) else (let dtb_u_u2016 = dtb_u_u2014 in dtb_u_u2016)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2025 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u2025 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2026) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2026)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2027) -> (let dtb_u_u2035 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1948; "\n"])) _u_ueffTok) in (let dtb_u_u2037 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2037))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1840 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2039 : string) (dtb_u_u2040 : string) (dtb_u_u2041 : string) (dtb_u_u2042 : string) (dtb_u_u2043 : string) (dtb_u_u2044 : string) (dtb_u_u2045 : string) (dtb_u_u2054 : bool) (dtb_u_u2055 : bool) (dtb_u_u2056 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2057 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2058 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2063 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2066 = (((((v_appContextEff_u_udirect dtb_u_u2039) dtb_u_u2042) (dtb_u_u2058).f_CliOpts_optRelease) dtb_u_u2057) dtb_u_u2063) in (match dtb_u_u2066 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2067) -> ((Obj.magic ((((v_printDiag dtb_u_u2039) dtb_u_u2040) dtb_u_u2058) dtb_u_u2067)) dtb_u_u2063)
  | Base_dDiag.C_Check_OkC (dtb_u_u2068) -> (if ((dtb_u_u2058).f_CliOpts_optTarget = "wasm") then ((Obj.magic (((((((((((v_buildBackendOne dtb_u_u2039) dtb_u_u2040) dtb_u_u2042) dtb_u_u2043) dtb_u_u2068) "wasm") dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058)) dtb_u_u2063) else (if ((dtb_u_u2058).f_CliOpts_optTarget = "native") then ((Obj.magic (((((((((((v_buildBackendOne dtb_u_u2039) dtb_u_u2040) dtb_u_u2042) dtb_u_u2043) dtb_u_u2068) "native") dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058)) dtb_u_u2063) else ((Obj.magic (((((((((((((v_buildOcamlOne dtb_u_u2039) dtb_u_u2040) dtb_u_u2041) dtb_u_u2042) dtb_u_u2043) dtb_u_u2044) dtb_u_u2045) dtb_u_u2068) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058)) dtb_u_u2063)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1840 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2066 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2066 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2067) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2067)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2068) -> (if ((o).f_CliOpts_optTarget = "wasm") then ((Obj.magic (((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) dtb_u_u2068) "wasm") noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((Obj.magic (((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) dtb_u_u2068) "native") noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else ((Obj.magic (((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2068) noCompile) multiOut) outM) pkg) o)) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1831 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2069 : string) (dtb_u_u2070 : string) (dtb_u_u2071 : string) (dtb_u_u2072 : string) (dtb_u_u2073 : string) (dtb_u_u2074 : string) (dtb_u_u2075 : string) (dtb_u_u2084 : bool) (dtb_u_u2085 : bool) (dtb_u_u2086 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2087 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2088 : t_CliOpts) -> (if (dtb_u_u2088).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u2093 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2094 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2088).f_CliOpts_optDiagFormat) then (let dtb_u_u2097 = 0 in (Obj.repr ((fun (dtb_u_u2098 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2097)))) else ((((((v_printExplainEff dtb_u_u2069) dtb_u_u2070) dtb_u_u2071) dtb_u_u2072) dtb_u_u2073) dtb_u_u2087))) in (let dtb_u_u2099 = (dtb_u_u2094 dtb_u_u2093) in ((Obj.magic ((((((((((((v_buildOneGo dtb_u_u2069) dtb_u_u2070) dtb_u_u2071) dtb_u_u2072) dtb_u_u2073) dtb_u_u2074) dtb_u_u2075) dtb_u_u2084) dtb_u_u2085) dtb_u_u2086) dtb_u_u2087) dtb_u_u2088)) dtb_u_u2093)))))) else ((((((((((((v_buildOneGo dtb_u_u2069) dtb_u_u2070) dtb_u_u2071) dtb_u_u2072) dtb_u_u2073) dtb_u_u2074) dtb_u_u2075) dtb_u_u2084) dtb_u_u2085) dtb_u_u2086) dtb_u_u2087) dtb_u_u2088)))

# 1831 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2094 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2097 = 0 in (Obj.repr ((fun (dtb_u_u2098 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2097)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2099 = (dtb_u_u2094 _u_ueffTok) in ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))) else ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok)))

# 1709 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2100 : string) (dtb_u_u2101 : string) (dtb_u_u2102 : string) (dtb_u_u2103 : string) (dtb_u_u2104 : string) (dtb_u_u2105 : string) (dtb_u_u2106 : string) (dtb_u_u2115 : bool) (dtb_u_u2116 : bool) (dtb_u_u2117 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2118 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2119 : int) (dtb_u_u2120 : t_CliOpts) -> (match dtb_u_u2118 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2121, dtb_u_u2122) -> (Obj.repr ((fun (dtb_u_u2127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2130 = (((((((((((((v_buildOne_u_udirect dtb_u_u2100) dtb_u_u2101) dtb_u_u2102) dtb_u_u2103) dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2115) dtb_u_u2116) dtb_u_u2117) dtb_u_u2121) dtb_u_u2120) dtb_u_u2127) in (let dtb_u_u2131 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2130) > dtb_u_u2119) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2130) else dtb_u_u2119) in ((Obj.magic (((((((((((((v_buildTargets dtb_u_u2100) dtb_u_u2101) dtb_u_u2102) dtb_u_u2103) dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2115) dtb_u_u2116) dtb_u_u2117) dtb_u_u2122) dtb_u_u2131) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2130))) dtb_u_u2127))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2133 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2119; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2120 } in (Obj.repr ((fun (dtb_u_u2134 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2133))))
  | _ -> failwith "DT: impossible branch"
))
# 1709 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2121, dtb_u_u2122) -> (let dtb_u_u2130 = (((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u2121) mc5) _u_ueffTok) in (let dtb_u_u2131 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2130) > mc4) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2130) else mc4) in ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u2122) dtb_u_u2131) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2130))) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2133 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 } in dtb_u_u2133)
  | _ -> failwith "DT: impossible branch"
))

# 1659 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2135 : string) (dtb_u_u2136 : string) (dtb_u_u2137 : string) (dtb_u_u2138 : string) (dtb_u_u2139 : string) (dtb_u_u2140 : string) (dtb_u_u2141 : string) (dtb_u_u2150 : bool) (dtb_u_u2151 : string) (dtb_u_u2152 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2153 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2154 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2159 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2162 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2135) dtb_u_u2138) dtb_u_u2151) dtb_u_u2159) in (match dtb_u_u2162 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2163) -> ((Obj.magic ((((v_printDiag dtb_u_u2135) dtb_u_u2136) dtb_u_u2154) dtb_u_u2163)) dtb_u_u2159)
  | Base_dDiag.C_Check_OkC (dtb_u_u2164) -> (let dtb_u_u2172 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u2135) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2164)) dtb_u_u2159) in (if dtb_u_u2172 then ((Obj.magic ((v_withOpts dtb_u_u2154) ((v_printErr dtb_u_u2136) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2164))))) dtb_u_u2159) else (match ((v_selectBuildTargets dtb_u_u2153) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2164)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2173) -> ((Obj.magic ((((v_printDiag dtb_u_u2135) dtb_u_u2136) dtb_u_u2154) dtb_u_u2173)) dtb_u_u2159)
  | Base_dDiag.C_Check_OkC (dtb_u_u2174) -> ((Obj.magic (((((((((((((v_buildTargets dtb_u_u2135) dtb_u_u2136) dtb_u_u2137) dtb_u_u2138) dtb_u_u2139) dtb_u_u2140) dtb_u_u2141) dtb_u_u2150) (v_workspaceMultiOut dtb_u_u2164)) dtb_u_u2152) dtb_u_u2174) 0) dtb_u_u2154)) dtb_u_u2159)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1659 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2162 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2162 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2163) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2163)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2164) -> (let dtb_u_u2172 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2164)) _u_ueffTok) in (if dtb_u_u2172 then ((Obj.magic ((v_withOpts o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2164))))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2164)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2173) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2173)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2174) -> ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_workspaceMultiOut dtb_u_u2164)) outM) dtb_u_u2174) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1609 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut22 = args in (match nd_uscrut22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__409, dtb__410) -> (if (dtb__409 = "--no-compile") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb__410) o) else (if (dtb__409 = "--explain") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__410) (v_markExplain o)) else (if (dtb__409 = "--release") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__410) (v_markRelease o)) else (if (dtb__409 = "--wasm-opt") then (match dtb__410 with
  | B_dData_dList.C_List__x58__x58_ (dtb__411, dtb__412) -> (if ((B_dData_dString.v_startsWith "-") dtb__411) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__411)) else (match (v_parseWasmOptLevel dtb__411) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__412) ((v_markWasmOpt dtb__413) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__409 = "--target") then (match dtb__410 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (if (v_isKnownTarget dtb__414) then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__415) ((v_markTarget dtb__414) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__409) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__409)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__409))) pkg) dtb__410) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__416) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__409 = "--out") then (match dtb__410 with
  | B_dData_dList.C_List__x58__x58_ (dtb__417, dtb__418) -> (if ((B_dData_dString.v_startsWith "-") dtb__417) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__417)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__417))) dir) pkg) dtb__418) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__409 = "--package") then (match dtb__410 with
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (if ((B_dData_dString.v_startsWith "-") dtb__420) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__420)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__420))) dtb__421) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__422) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__409) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__409)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__409))) pkg) dtb__410) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__423) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1609 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2197 = args in (match dtb_u_u2197 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2198, dtb_u_u2199) -> (if (dtb_u_u2198 = "--no-compile") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb_u_u2199) o)) _u_ueffTok) else (if (dtb_u_u2198 = "--explain") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2199) (v_markExplain o))) _u_ueffTok) else (if (dtb_u_u2198 = "--release") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2199) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u2198 = "--wasm-opt") then (match dtb_u_u2199 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2200, dtb_u_u2201) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2200) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2200))) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2200) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2202) -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2201) ((v_markWasmOpt dtb_u_u2202) o))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2198 = "--target") then (match dtb_u_u2199 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2203, dtb_u_u2204) -> (if (v_isKnownTarget dtb_u_u2203) then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2204) ((v_markTarget dtb_u_u2203) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2198) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2198))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2198))) pkg) dtb_u_u2199) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2205) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2198 = "--out") then (match dtb_u_u2199 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2206, dtb_u_u2207) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2206) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2206))) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2206))) dir) pkg) dtb_u_u2207) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2208) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2198 = "--package") then (match dtb_u_u2199 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2209, dtb_u_u2210) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2209) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2209))) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2209))) dtb_u_u2210) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2211) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2198) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2198))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2198))) pkg) dtb_u_u2199) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2212) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1606 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1606 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1927 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__424, dtb__425) -> (if (dtb__424 = "--lang") then (match dtb__425 with
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (((v_stripLangGo dtb__427) mc1) dtb__426)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__424) then (((v_stripLangGo dtb__425) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__424) - 7))) dtb__424)) else (((v_stripLangGo dtb__425) (B_dData_dList.C_List__x58__x58_ (dtb__424, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1923 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1940 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (if (if (dtb__428 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__428)) then true else (v_hasLangFlag dtb__429))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1948 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__430, dtb__431) -> (if (dtb__430 = "--continue-on-error") then (((v_stripContinueGo dtb__431) mc1) true) else (((v_stripContinueGo dtb__431) (B_dData_dList.C_List__x58__x58_ (dtb__430, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1945 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1996 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2248 : string) (dtb_u_u2249 : string) (dtb_u_u2253 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2254 : Base_dDiag.t_Diagnostic) (dtb_u_u2255 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u2256 : t_CliOpts) -> (let dtb_u_u2257 = ((v_takeDiags (dtb_u_u2256).f_CliOpts_optMaxErrors) dtb_u_u2255) in (Obj.repr ((fun (dtb_u_u2262 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2265 = ((((((v_printDiagList_u_udirect dtb_u_u2248) dtb_u_u2249) dtb_u_u2256) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2253); "] "])) dtb_u_u2257) dtb_u_u2262) in (if ((B_dData_dList.v_length dtb_u_u2257) = 0) then ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2248) dtb_u_u2249) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2265)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2253); "] "])) dtb_u_u2254)) dtb_u_u2262) else (let dtb_u_u2267 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2265) } in dtb_u_u2267))))))))

# 1996 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2257 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2265 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2257) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2257) = 0) then ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2265)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok) else (let dtb_u_u2267 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2265) } in dtb_u_u2267)))))

# 1969 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2269 : string) (dtb_u_u2270 : string) (dtb_u_u2271 : string) (dtb_u_u2272 : string) (dtb_u_u2278 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2279 : Base_dDiag.t_Diagnostic) (dtb_u_u2280 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2288 = (((((v_appContextEff_u_udirect dtb_u_u2269) dtb_u_u2271) (dtb_u_u2280).f_CliOpts_optRelease) dtb_u_u2278) dtb_u_u2285) in (match dtb_u_u2288 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2289) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2269) dtb_u_u2270) dtb_u_u2280) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2278); "] "])) dtb_u_u2289)) dtb_u_u2285)
  | Base_dDiag.C_Check_OkC (dtb_u_u2290) -> (let dtb_u_u2298 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u2269) dtb_u_u2271) dtb_u_u2272) dtb_u_u2290) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2278)) dtb_u_u2285) in (match dtb_u_u2298 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2299) -> ((Obj.magic ((((((v_printRecovered dtb_u_u2269) dtb_u_u2270) dtb_u_u2278) dtb_u_u2279) dtb_u_u2299) dtb_u_u2280)) dtb_u_u2285)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2300) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2269) dtb_u_u2270) dtb_u_u2280) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2278); "] "])) dtb_u_u2300)) dtb_u_u2285)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 1969 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2288 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2288 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2289) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2289)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2290) -> (let dtb_u_u2298 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2290) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2298 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2299) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u2299) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2300) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2300)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1983 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2301 : string) (dtb_u_u2302 : string) (dtb_u_u2303 : string) (dtb_u_u2304 : string) (dtb_u_u2310 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2311 : Base_dDiag.t_Diagnostic) (dtb_u_u2312 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2310) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2313) -> (Obj.repr ((fun (dtb_u_u2318 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2321 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2301) dtb_u_u2303) dtb_u_u2304) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2312).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2310))) dtb_u_u2313) dtb_u_u2318) in (match dtb_u_u2321 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2322) -> ((Obj.magic ((((((v_printRecovered dtb_u_u2301) dtb_u_u2302) dtb_u_u2310) dtb_u_u2311) dtb_u_u2322) dtb_u_u2312)) dtb_u_u2318)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2323) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2301) dtb_u_u2302) dtb_u_u2312) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2310); "] "])) dtb_u_u2323)) dtb_u_u2318)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2301) dtb_u_u2302) dtb_u_u2312) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2310); "] "])) dtb_u_u2311)
  | _ -> failwith "DT: impossible branch"
))

# 1983 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2313) -> (let dtb_u_u2321 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2313) _u_ueffTok) in (match dtb_u_u2321 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2322) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u2322) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2323) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2323)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1962 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2324 : string) (dtb_u_u2325 : string) (dtb_u_u2326 : string) (dtb_u_u2327 : string) (dtb_u_u2333 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2334 : Base_dDiag.t_Diagnostic) (dtb_u_u2335 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2340 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2343 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2324) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2333)) dtb_u_u2340) in (if dtb_u_u2343 then ((Obj.magic (((((((v_packageRecoverExe dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) dtb_u_u2327) dtb_u_u2333) dtb_u_u2334) dtb_u_u2335)) dtb_u_u2340) else ((Obj.magic (((((((v_packageRecoverLib dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) dtb_u_u2327) dtb_u_u2333) dtb_u_u2334) dtb_u_u2335)) dtb_u_u2340)))))))

# 1962 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2343 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2343 then ((Obj.magic (((((((v_packageRecoverExe nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((((v_packageRecoverLib nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok))))

# 1953 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1953 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((Obj.magic (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)))

# 1357 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2356 : string) (dtb_u_u2357 : string) (dtb_u_u2358 : string) (dtb_u_u2359 : string) (dtb_u_u2360 : string) (dtb_u_u2361 : string) (dtb_u_u2362 : string) (dtb_u_u2371 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2372 : bool) (dtb_u_u2373 : Driver_dCompile.t_CheckScopes) (dtb_u_u2374 : t_CliOpts) (dtb_u_u2375 : int) -> (Obj.repr ((fun (dtb_u_u2380 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2383 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2356) dtb_u_u2358) dtb_u_u2359) dtb_u_u2360) (dtb_u_u2374).f_CliOpts_optRelease) (if dtb_u_u2372 then true else (dtb_u_u2374).f_CliOpts_optFix)) dtb_u_u2373) dtb_u_u2371) dtb_u_u2380) in (match dtb_u_u2383 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2384) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2356) dtb_u_u2357) dtb_u_u2359) dtb_u_u2360) dtb_u_u2371) dtb_u_u2384) dtb_u_u2374)) dtb_u_u2380)
  | Base_dDiag.C_Check_OkC (dtb_u_u2385) -> (let dtb_u_u2386 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2371)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2385)) in (if (dtb_u_u2375 <= 0) then ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2356) dtb_u_u2357) dtb_u_u2371) dtb_u_u2386) dtb_u_u2374)) dtb_u_u2380) else (let dtb_u_u2394 = (((v_applyFixableWarnings_u_udirect dtb_u_u2356) dtb_u_u2386) dtb_u_u2380) in (let dtb_u_u2395 = dtb_u_u2394 in (match dtb_u_u2395 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2396) -> (match dtb_u_u2396 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2397; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2398 } -> (if (dtb_u_u2397 = 0) then ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2356) dtb_u_u2357) dtb_u_u2371) dtb_u_u2386) dtb_u_u2374)) dtb_u_u2380) else ((Obj.magic ((((((((((((v_checkPackageWithFixes dtb_u_u2356) dtb_u_u2357) dtb_u_u2358) dtb_u_u2359) dtb_u_u2360) dtb_u_u2361) dtb_u_u2362) dtb_u_u2371) dtb_u_u2372) dtb_u_u2373) dtb_u_u2374) (dtb_u_u2375 - 1))) dtb_u_u2380))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2399) -> ((Obj.magic ((((v_printDiag dtb_u_u2356) dtb_u_u2357) dtb_u_u2374) dtb_u_u2399)) dtb_u_u2380)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1357 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2383 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2383 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2384) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2384) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2385) -> (let dtb_u_u2386 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2385)) in (if (passes <= 0) then ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) dtb_u_u2386) o)) _u_ueffTok) else (let dtb_u_u2394 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2386) _u_ueffTok) in (let dtb_u_u2395 = dtb_u_u2394 in (match dtb_u_u2395 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2396) -> (match dtb_u_u2396 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2397; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2398 } -> (if (dtb_u_u2397 = 0) then ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) dtb_u_u2386) o)) _u_ueffTok) else ((Obj.magic ((((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) scopes) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2399) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2399)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1460 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2400 : string) (dtb_u_u2401 : string) (dtb_u_u2402 : string) (dtb_u_u2403 : string) (dtb_u_u2404 : string) (dtb_u_u2405 : string) (dtb_u_u2406 : string) (dtb_u_u2415 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2416 : bool) (dtb_u_u2417 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2422 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2425 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2400) dtb_u_u2415) dtb_u_u2417) dtb_u_u2422) in (let dtb_u_u2431 = Obj.obj ((if (if (dtb_u_u2417).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u2417).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2400) dtb_u_u2401) dtb_u_u2402) dtb_u_u2403) dtb_u_u2404) dtb_u_u2415) else (let dtb_u_u2434 = 0 in (Obj.repr ((fun (dtb_u_u2435 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2434)))))) in (let dtb_u_u2436 = (dtb_u_u2431 dtb_u_u2422) in (let dtb_u_u2442 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2425) then (if (dtb_u_u2417).f_CliOpts_optFix then ((((((((((((v_checkPackageWithFixes dtb_u_u2400) dtb_u_u2401) dtb_u_u2402) dtb_u_u2403) dtb_u_u2404) dtb_u_u2405) dtb_u_u2406) dtb_u_u2415) dtb_u_u2416) dtb_u_u2425) dtb_u_u2417) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u2448 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2451 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2400) dtb_u_u2402) dtb_u_u2403) dtb_u_u2404) (dtb_u_u2417).f_CliOpts_optRelease) dtb_u_u2416) dtb_u_u2425) dtb_u_u2415) dtb_u_u2448) in (match dtb_u_u2451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2452) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2400) dtb_u_u2401) dtb_u_u2403) dtb_u_u2404) dtb_u_u2415) dtb_u_u2452) dtb_u_u2417)) dtb_u_u2448)
  | Base_dDiag.C_Check_OkC (dtb_u_u2453) -> ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2400) dtb_u_u2401) dtb_u_u2415) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2415)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2453))) dtb_u_u2417)) dtb_u_u2448)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2455 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2417 } in (Obj.repr ((fun (dtb_u_u2456 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2455)))))) in (let dtb_u_u2457 = (dtb_u_u2442 dtb_u_u2422) in (if (B_dData_dBool.v_not (dtb_u_u2425).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2459 = dtb_u_u2457 in dtb_u_u2459) else (let dtb_u_u2468 = (((((((v_checkPackageTests_u_udirect dtb_u_u2400) dtb_u_u2401) dtb_u_u2403) dtb_u_u2404) dtb_u_u2415) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2457)) dtb_u_u2422) in (let dtb_u_u2470 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2468) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2457)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2468) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2457)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2468) } in dtb_u_u2470))))))))))))

# 1460 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2425 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2431 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2434 = 0 in (Obj.repr ((fun (dtb_u_u2435 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2434)))))) in (let dtb_u_u2436 = (dtb_u_u2431 _u_ueffTok) in (let dtb_u_u2442 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2425) then (if (o).f_CliOpts_optFix then ((((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) dtb_u_u2425) o) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u2448 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2451 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2425) pkg) dtb_u_u2448) in (match dtb_u_u2451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2452) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2452) o)) dtb_u_u2448)
  | Base_dDiag.C_Check_OkC (dtb_u_u2453) -> ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2453))) o)) dtb_u_u2448)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2455 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun (dtb_u_u2456 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2455)))))) in (let dtb_u_u2457 = (dtb_u_u2442 _u_ueffTok) in (if (B_dData_dBool.v_not (dtb_u_u2425).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2459 = dtb_u_u2457 in dtb_u_u2459) else (let dtb_u_u2468 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2457)) _u_ueffTok) in (let dtb_u_u2470 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2468) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2457)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2468) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2457)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2468) } in dtb_u_u2470)))))))))

# 1093 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2472 : string) (dtb_u_u2473 : string) (dtb_u_u2474 : string) (dtb_u_u2475 : string) (dtb_u_u2476 : string) (dtb_u_u2477 : string) (dtb_u_u2478 : string) (dtb_u_u2487 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2488 : int) (dtb_u_u2489 : t_CliOpts) -> (let dtb_u_u2490 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2487))) dtb_u_u2489) in (let dtb_u_u2491 = (if (if (dtb_u_u2490).f_CliOpts_optShowWarnings then true else (dtb_u_u2490).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2490).f_CliOpts_optFix) in (Obj.repr ((fun (dtb_u_u2496 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2499 = (((((((((((v_checkPackageCode_u_udirect dtb_u_u2472) dtb_u_u2473) dtb_u_u2474) dtb_u_u2475) dtb_u_u2476) dtb_u_u2477) dtb_u_u2478) dtb_u_u2487) dtb_u_u2491) dtb_u_u2490) dtb_u_u2496) in (let dtb_u_u2501 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2499) > dtb_u_u2488) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2499) else dtb_u_u2488); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2499) } in dtb_u_u2501))))))))

# 1093 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2490 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2491 = (if (if (dtb_u_u2490).f_CliOpts_optShowWarnings then true else (dtb_u_u2490).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2490).f_CliOpts_optFix) in (let dtb_u_u2499 = (((((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) dtb_u_u2491) dtb_u_u2490) _u_ueffTok) in (let dtb_u_u2501 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2499) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2499) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2499) } in dtb_u_u2501)))))

# 1072 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2503 : string) (dtb_u_u2504 : string) (dtb_u_u2505 : string) (dtb_u_u2506 : string) (dtb_u_u2507 : string) (dtb_u_u2508 : string) (dtb_u_u2509 : string) (dtb_u_u2518 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2519 : int) (dtb_u_u2520 : t_CliOpts) -> (match dtb_u_u2518 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2521, dtb_u_u2522) -> (Obj.repr ((fun (dtb_u_u2527 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2530 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2503) dtb_u_u2504) dtb_u_u2505) dtb_u_u2506) dtb_u_u2507) dtb_u_u2508) dtb_u_u2509) dtb_u_u2521) dtb_u_u2519) dtb_u_u2520) dtb_u_u2527) in ((Obj.magic ((((((((((v_checkPkgsInProcess dtb_u_u2503) dtb_u_u2504) dtb_u_u2505) dtb_u_u2506) dtb_u_u2507) dtb_u_u2508) dtb_u_u2509) dtb_u_u2522) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2530)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2530))) dtb_u_u2527)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2532 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2520 } in (Obj.repr ((fun (dtb_u_u2533 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2532))))
  | _ -> failwith "DT: impossible branch"
))
# 1072 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2521, dtb_u_u2522) -> (let dtb_u_u2530 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2521) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2522) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2530)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2530))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2532 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2532)
  | _ -> failwith "DT: impossible branch"
))

# 1084 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2534 : string) (dtb_u_u2535 : string) (dtb_u_u2536 : string) (dtb_u_u2537 : string) (dtb_u_u2538 : string) (dtb_u_u2539 : string) (dtb_u_u2540 : string) (dtb_u_u2549 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2550 : int) (dtb_u_u2551 : t_CliOpts) -> (match dtb_u_u2549 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2552, dtb_u_u2553) -> (Obj.repr ((fun (dtb_u_u2558 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2561 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2534) dtb_u_u2535) dtb_u_u2536) dtb_u_u2537) dtb_u_u2538) dtb_u_u2539) dtb_u_u2540) dtb_u_u2552) dtb_u_u2550) dtb_u_u2551) dtb_u_u2558) in (let dtb_u_u2562 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2561) in (if (if (dtb_u_u2551).f_CliOpts_optFailFast then (dtb_u_u2562 <> 0) else false) then (let dtb_u_u2564 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2562; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2561) } in dtb_u_u2564) else ((Obj.magic ((((((((((v_checkRootsSeq dtb_u_u2534) dtb_u_u2535) dtb_u_u2536) dtb_u_u2537) dtb_u_u2538) dtb_u_u2539) dtb_u_u2540) dtb_u_u2553) dtb_u_u2562) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2561))) dtb_u_u2558)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2567 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2550; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2551 } in (Obj.repr ((fun (dtb_u_u2568 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2567))))
  | _ -> failwith "DT: impossible branch"
))
# 1084 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2552, dtb_u_u2553) -> (let dtb_u_u2561 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2552) mc1) mc2) _u_ueffTok) in (let dtb_u_u2562 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2561) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2562 <> 0) else false) then (let dtb_u_u2564 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2562; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2561) } in dtb_u_u2564) else ((Obj.magic ((((((((((v_checkRootsSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2553) dtb_u_u2562) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2561))) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2567 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2567)
  | _ -> failwith "DT: impossible branch"
))

# 1017 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2569 : string) (dtb_u_u2570 : string) (dtb_u_u2571 : string) (dtb_u_u2572 : string) (dtb_u_u2573 : string) (dtb_u_u2574 : string) (dtb_u_u2575 : string) (dtb_u_u2584 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2585 : int) (dtb_u_u2586 : t_CliOpts) -> (match dtb_u_u2584 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2588 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2585; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2586 } in (Obj.repr ((fun (dtb_u_u2589 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2588))))
  | _ -> (let dtb_u_u2590 = ((B_dData_dList.v_filter (fun (dtb_u_u2601 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2601)))) dtb_u_u2584) in (let dtb_u_u2591 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2584) in (let dtb_u_u2592 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2590) in (Obj.repr ((fun (dtb_u_u2597 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2600 = (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2569) dtb_u_u2570) dtb_u_u2571) dtb_u_u2572) dtb_u_u2573) dtb_u_u2574) dtb_u_u2575) dtb_u_u2591) dtb_u_u2585) dtb_u_u2586) dtb_u_u2597) in ((Obj.magic ((((((((((v_checkMemberLayers dtb_u_u2569) dtb_u_u2570) dtb_u_u2571) dtb_u_u2572) dtb_u_u2573) dtb_u_u2574) dtb_u_u2575) dtb_u_u2590) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2600)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2600))) dtb_u_u2597))))))))
))

# 1017 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2588 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2588)
  | _ -> (let dtb_u_u2590 = ((B_dData_dList.v_filter (fun (dtb_u_u2601 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2601)))) mc0) in (let dtb_u_u2591 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2592 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2590) in (let dtb_u_u2600 = (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2591) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2590) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2600)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2600))) _u_ueffTok)))))
))

# 997 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2602 : string) (dtb_u_u2603 : string) (dtb_u_u2604 : string) (dtb_u_u2605 : string) (dtb_u_u2606 : string) (dtb_u_u2607 : string) (dtb_u_u2608 : string) (dtb_u_u2617 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2618 : int) (dtb_u_u2619 : t_CliOpts) -> (match dtb_u_u2617 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2620, dtb_u_u2621) -> (match dtb_u_u2621 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkPackageSeq dtb_u_u2602) dtb_u_u2603) dtb_u_u2604) dtb_u_u2605) dtb_u_u2606) dtb_u_u2607) dtb_u_u2608) dtb_u_u2620) dtb_u_u2618) dtb_u_u2619)
  | _ -> (let dtb_u_u2622 = (v_markFormatExplicit dtb_u_u2619) in (if (v_isMachineFormat (dtb_u_u2619).f_CliOpts_optDiagFormat) then ((((((((((v_checkPkgsInProcess dtb_u_u2602) dtb_u_u2603) dtb_u_u2604) dtb_u_u2605) dtb_u_u2606) dtb_u_u2607) dtb_u_u2608) dtb_u_u2617) dtb_u_u2618) dtb_u_u2622) else ((((((((((v_checkPackagesSpawn dtb_u_u2602) dtb_u_u2603) dtb_u_u2604) dtb_u_u2605) dtb_u_u2606) dtb_u_u2607) dtb_u_u2608) dtb_u_u2617) dtb_u_u2618) dtb_u_u2619)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2624 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2618; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2619 } in (Obj.repr ((fun (dtb_u_u2625 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2624))))
  | _ -> failwith "DT: impossible branch"
))

# 997 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2620, dtb_u_u2621) -> (match dtb_u_u2621 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_checkPackageSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2620) mc1) mc2)) _u_ueffTok)
  | _ -> (let dtb_u_u2622 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) dtb_u_u2622)) _u_ueffTok) else ((Obj.magic ((((((((((v_checkPackagesSpawn nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2)) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2624 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2624)
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2626 : string) (dtb_u_u2627 : string) (dtb_u_u2628 : string) (dtb_u_u2629 : string) (dtb_u_u2630 : string) (dtb_u_u2631 : string) (dtb_u_u2632 : string) (dtb_u_u2641 : string) (dtb_u_u2642 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2647 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2650 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2626) dtb_u_u2629) dtb_u_u2641) dtb_u_u2647) in (match dtb_u_u2650 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2651) -> ((Obj.magic ((((v_printDiag dtb_u_u2626) dtb_u_u2627) dtb_u_u2642) dtb_u_u2651)) dtb_u_u2647)
  | Base_dDiag.C_Check_OkC (dtb_u_u2652) -> ((Obj.magic ((((((((((v_checkPackages dtb_u_u2626) dtb_u_u2627) dtb_u_u2628) dtb_u_u2629) dtb_u_u2630) dtb_u_u2631) dtb_u_u2632) dtb_u_u2652) 0) dtb_u_u2642)) dtb_u_u2647)
  | _ -> failwith "DT: impossible branch"
))))))

# 947 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2650 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2650 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2651) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2651)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2652) -> ((Obj.magic ((((((((((v_checkPackages nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2652) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 936 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2653 : string) (dtb_u_u2654 : string) (dtb_u_u2655 : string) (dtb_u_u2656 : string) (dtb_u_u2657 : string) (dtb_u_u2658 : string) (dtb_u_u2659 : string) (dtb_u_u2668 : string) (dtb_u_u2669 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2674 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2677 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2653) dtb_u_u2668) dtb_u_u2674) in (if dtb_u_u2677 then (let dtb_u_u2685 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2653) dtb_u_u2668) dtb_u_u2674) in (if dtb_u_u2685 then ((Obj.magic (((((((((v_checkPkgDir dtb_u_u2653) dtb_u_u2654) dtb_u_u2655) dtb_u_u2656) dtb_u_u2657) dtb_u_u2658) dtb_u_u2659) dtb_u_u2668) dtb_u_u2669)) dtb_u_u2674) else ((Obj.magic ((((((v_checkFileEntry dtb_u_u2653) dtb_u_u2654) dtb_u_u2656) dtb_u_u2657) dtb_u_u2668) dtb_u_u2669)) dtb_u_u2674))) else ((Obj.magic ((v_withOpts dtb_u_u2669) ((v_dtPathErr dtb_u_u2654) dtb_u_u2668))) dtb_u_u2674)))))))

# 936 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2677 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2677 then (let dtb_u_u2685 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2685 then ((Obj.magic (((((((((v_checkPkgDir nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) path) o)) _u_ueffTok) else ((Obj.magic ((((((v_checkFileEntry nFs) nConsole) nEnv) nProcess) path) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) path))) _u_ueffTok))))

# 918 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__493, dtb__494) -> (if (dtb__493 = "--release") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) (v_markRelease mc2)) else (if (dtb__493 = "--explain") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) (v_markExplain mc2)) else (if (dtb__493 = "--fix") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) (v_markFix mc2)) else (if (dtb__493 = "--lib") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__493 = "--app") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__493 = "--tests") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__493 = "--all") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__494) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__493) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__493)) else (match dtb__494 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__493) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 918 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2704, dtb_u_u2705) -> (if (dtb_u_u2704 = "--release") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) (v_markRelease mc2))) _u_ueffTok) else (if (dtb_u_u2704 = "--explain") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) (v_markExplain mc2))) _u_ueffTok) else (if (dtb_u_u2704 = "--fix") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) (v_markFix mc2))) _u_ueffTok) else (if (dtb_u_u2704 = "--lib") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2))) _u_ueffTok) else (if (dtb_u_u2704 = "--app") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2))) _u_ueffTok) else (if (dtb_u_u2704 = "--tests") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2))) _u_ueffTok) else (if (dtb_u_u2704 = "--all") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2705) (v_markCheckAll mc2))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2704) then ((Obj.magic ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2704))) _u_ueffTok) else (match dtb_u_u2705 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2704) mc2)) _u_ueffTok)
  | _ -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
)))))))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__495, dtb__496) -> (if (dtb__495 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__496) o) else (if (dtb__495 = "check") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__496) o) else (if (dtb__495 = "build") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__496) o) else (if (dtb__495 = "pack") then ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__496) o) else (if (dtb__495 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__495 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__495 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__495 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__495) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__495)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__495)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2726, dtb_u_u2727) -> (if (dtb_u_u2726 = "compile") then ((Obj.magic ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2727) o)) _u_ueffTok) else (if (dtb_u_u2726 = "check") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2727) o)) _u_ueffTok) else (if (dtb_u_u2726 = "build") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2727) o)) _u_ueffTok) else (if (dtb_u_u2726 = "pack") then ((Obj.magic ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2727) o)) _u_ueffTok) else (if (dtb_u_u2726 = "version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2726 = "--version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2726 = "seed") then ((Obj.magic ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT"))) _u_ueffTok) else (if (dtb_u_u2726 = "help") then ((Obj.magic ((v_withOpts o) ((v_helpFor nConsole) prog))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2726) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2726))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb_u_u2726))) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2728 : string) (dtb_u_u2729 : string) (dtb_u_u2730 : string) (dtb_u_u2731 : string) (dtb_u_u2732 : string) (dtb_u_u2733 : string) (dtb_u_u2734 : string) (dtb_u_u2735 : string) (dtb_u_u2745 : string) (dtb_u_u2746 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2751 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2754 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2735) dtb_u_u2751) in (let dtb_u_u2755 = (v_stripDiagFormat dtb_u_u2746) in (let dtb_u_u2756 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2755)) in (let dtb_u_u2757 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2756)) in (let dtb_u_u2758 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2757)) in (let dtb_u_u2759 = (v_stripContinueOnError dtb_u_u2758) in (let dtb_u_u2760 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2756) in (let dtb_u_u2761 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2771) -> dtb_u_u2771
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2760 = "en") then (if dtb_u_u2754 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2762 = { f_CliOpts_optDiagFormat = dtb_u_u2761; f_CliOpts_optDiagLang = dtb_u_u2760; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2746); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2746); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2746) then true else (v_hasShowWarnings dtb_u_u2746)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2746); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2746) then true else (v_hasShowWarnings dtb_u_u2746)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2746); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2757); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2759); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2746); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2746); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2746); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2759)) then ((Obj.magic ((v_helpFor dtb_u_u2729) dtb_u_u2745)) dtb_u_u2751) else (let dtb_u_u2770 = ((((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2728) dtb_u_u2729) dtb_u_u2730) dtb_u_u2731) dtb_u_u2732) dtb_u_u2733) dtb_u_u2734) dtb_u_u2735) dtb_u_u2745) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2759))))) dtb_u_u2762) dtb_u_u2751) in ((Obj.magic (((((v_flushSarif dtb_u_u2728) dtb_u_u2729) dtb_u_u2731) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2770)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2770))) dtb_u_u2751))))))))))))))))

# 537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2754 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2755 = (v_stripDiagFormat args) in (let dtb_u_u2756 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2755)) in (let dtb_u_u2757 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2756)) in (let dtb_u_u2758 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2757)) in (let dtb_u_u2759 = (v_stripContinueOnError dtb_u_u2758) in (let dtb_u_u2760 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2756) in (let dtb_u_u2761 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2755) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2771) -> dtb_u_u2771
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2760 = "en") then (if dtb_u_u2754 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2762 = { f_CliOpts_optDiagFormat = dtb_u_u2761; f_CliOpts_optDiagLang = dtb_u_u2760; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2757); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2759); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2759)) then ((Obj.magic ((v_helpFor nConsole) prog)) _u_ueffTok) else (let dtb_u_u2770 = ((((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2759))))) dtb_u_u2762) _u_ueffTok) in ((Obj.magic (((((v_flushSarif nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2770)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2770))) _u_ueffTok)))))))))))))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args)) _u_ueffTok))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__502; f_CliOpts_optDiagLang = dtb__503; f_CliOpts_optLangExplicit = dtb__504; f_CliOpts_optDenyWarnings = dtb__505; f_CliOpts_optShowWarnings = dtb__506; f_CliOpts_optFormatExplicit = dtb__507; f_CliOpts_optWarningsExplicit = dtb__508; f_CliOpts_optDenyExplicit = dtb__509; f_CliOpts_optMaxErrors = dtb__510; f_CliOpts_optContinueOnError = dtb__511; f_CliOpts_optSarifItems = dtb__512; f_CliOpts_optRelease = dtb__513; f_CliOpts_optShowCascade = dtb__514; f_CliOpts_optWithSources = dtb__515; f_CliOpts_optFailFast = dtb__516; f_CliOpts_optTarget = dtb__517; f_CliOpts_optWasmOpt = dtb__518; f_CliOpts_optExplain = dtb__519; f_CliOpts_optFix = dtb__520; f_CliOpts_optCheckScopes = dtb__521 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__522; f_CliOpts_optDiagLang = dtb__523; f_CliOpts_optLangExplicit = dtb__524; f_CliOpts_optDenyWarnings = dtb__525; f_CliOpts_optShowWarnings = dtb__526; f_CliOpts_optFormatExplicit = dtb__527; f_CliOpts_optWarningsExplicit = dtb__528; f_CliOpts_optDenyExplicit = dtb__529; f_CliOpts_optMaxErrors = dtb__530; f_CliOpts_optContinueOnError = dtb__531; f_CliOpts_optSarifItems = dtb__532; f_CliOpts_optRelease = dtb__533; f_CliOpts_optShowCascade = dtb__534; f_CliOpts_optWithSources = dtb__535; f_CliOpts_optFailFast = dtb__536; f_CliOpts_optTarget = dtb__537; f_CliOpts_optWasmOpt = dtb__538; f_CliOpts_optExplain = dtb__539; f_CliOpts_optFix = dtb__540; f_CliOpts_optCheckScopes = dtb__541 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__542; f_CliOpts_optDiagLang = dtb__543; f_CliOpts_optLangExplicit = dtb__544; f_CliOpts_optDenyWarnings = dtb__545; f_CliOpts_optShowWarnings = dtb__546; f_CliOpts_optFormatExplicit = dtb__547; f_CliOpts_optWarningsExplicit = dtb__548; f_CliOpts_optDenyExplicit = dtb__549; f_CliOpts_optMaxErrors = dtb__550; f_CliOpts_optContinueOnError = dtb__551; f_CliOpts_optSarifItems = dtb__552; f_CliOpts_optRelease = dtb__553; f_CliOpts_optShowCascade = dtb__554; f_CliOpts_optWithSources = dtb__555; f_CliOpts_optFailFast = dtb__556; f_CliOpts_optTarget = dtb__557; f_CliOpts_optWasmOpt = dtb__558; f_CliOpts_optExplain = dtb__559; f_CliOpts_optFix = dtb__560; f_CliOpts_optCheckScopes = dtb__561 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__562; f_CliOpts_optDiagLang = dtb__563; f_CliOpts_optLangExplicit = dtb__564; f_CliOpts_optDenyWarnings = dtb__565; f_CliOpts_optShowWarnings = dtb__566; f_CliOpts_optFormatExplicit = dtb__567; f_CliOpts_optWarningsExplicit = dtb__568; f_CliOpts_optDenyExplicit = dtb__569; f_CliOpts_optMaxErrors = dtb__570; f_CliOpts_optContinueOnError = dtb__571; f_CliOpts_optSarifItems = dtb__572; f_CliOpts_optRelease = dtb__573; f_CliOpts_optShowCascade = dtb__574; f_CliOpts_optWithSources = dtb__575; f_CliOpts_optFailFast = dtb__576; f_CliOpts_optTarget = dtb__577; f_CliOpts_optWasmOpt = dtb__578; f_CliOpts_optExplain = dtb__579; f_CliOpts_optFix = dtb__580; f_CliOpts_optCheckScopes = dtb__581 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__582; f_CliOpts_optDiagLang = dtb__583; f_CliOpts_optLangExplicit = dtb__584; f_CliOpts_optDenyWarnings = dtb__585; f_CliOpts_optShowWarnings = dtb__586; f_CliOpts_optFormatExplicit = dtb__587; f_CliOpts_optWarningsExplicit = dtb__588; f_CliOpts_optDenyExplicit = dtb__589; f_CliOpts_optMaxErrors = dtb__590; f_CliOpts_optContinueOnError = dtb__591; f_CliOpts_optSarifItems = dtb__592; f_CliOpts_optRelease = dtb__593; f_CliOpts_optShowCascade = dtb__594; f_CliOpts_optWithSources = dtb__595; f_CliOpts_optFailFast = dtb__596; f_CliOpts_optTarget = dtb__597; f_CliOpts_optWasmOpt = dtb__598; f_CliOpts_optExplain = dtb__599; f_CliOpts_optFix = dtb__600; f_CliOpts_optCheckScopes = dtb__601 } -> dtb__586
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__602; f_CliOpts_optDiagLang = dtb__603; f_CliOpts_optLangExplicit = dtb__604; f_CliOpts_optDenyWarnings = dtb__605; f_CliOpts_optShowWarnings = dtb__606; f_CliOpts_optFormatExplicit = dtb__607; f_CliOpts_optWarningsExplicit = dtb__608; f_CliOpts_optDenyExplicit = dtb__609; f_CliOpts_optMaxErrors = dtb__610; f_CliOpts_optContinueOnError = dtb__611; f_CliOpts_optSarifItems = dtb__612; f_CliOpts_optRelease = dtb__613; f_CliOpts_optShowCascade = dtb__614; f_CliOpts_optWithSources = dtb__615; f_CliOpts_optFailFast = dtb__616; f_CliOpts_optTarget = dtb__617; f_CliOpts_optWasmOpt = dtb__618; f_CliOpts_optExplain = dtb__619; f_CliOpts_optFix = dtb__620; f_CliOpts_optCheckScopes = dtb__621 } -> dtb__607
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__622; f_CliOpts_optDiagLang = dtb__623; f_CliOpts_optLangExplicit = dtb__624; f_CliOpts_optDenyWarnings = dtb__625; f_CliOpts_optShowWarnings = dtb__626; f_CliOpts_optFormatExplicit = dtb__627; f_CliOpts_optWarningsExplicit = dtb__628; f_CliOpts_optDenyExplicit = dtb__629; f_CliOpts_optMaxErrors = dtb__630; f_CliOpts_optContinueOnError = dtb__631; f_CliOpts_optSarifItems = dtb__632; f_CliOpts_optRelease = dtb__633; f_CliOpts_optShowCascade = dtb__634; f_CliOpts_optWithSources = dtb__635; f_CliOpts_optFailFast = dtb__636; f_CliOpts_optTarget = dtb__637; f_CliOpts_optWasmOpt = dtb__638; f_CliOpts_optExplain = dtb__639; f_CliOpts_optFix = dtb__640; f_CliOpts_optCheckScopes = dtb__641 } -> dtb__628
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__642; f_CliOpts_optDiagLang = dtb__643; f_CliOpts_optLangExplicit = dtb__644; f_CliOpts_optDenyWarnings = dtb__645; f_CliOpts_optShowWarnings = dtb__646; f_CliOpts_optFormatExplicit = dtb__647; f_CliOpts_optWarningsExplicit = dtb__648; f_CliOpts_optDenyExplicit = dtb__649; f_CliOpts_optMaxErrors = dtb__650; f_CliOpts_optContinueOnError = dtb__651; f_CliOpts_optSarifItems = dtb__652; f_CliOpts_optRelease = dtb__653; f_CliOpts_optShowCascade = dtb__654; f_CliOpts_optWithSources = dtb__655; f_CliOpts_optFailFast = dtb__656; f_CliOpts_optTarget = dtb__657; f_CliOpts_optWasmOpt = dtb__658; f_CliOpts_optExplain = dtb__659; f_CliOpts_optFix = dtb__660; f_CliOpts_optCheckScopes = dtb__661 } -> dtb__649
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__662; f_CliOpts_optDiagLang = dtb__663; f_CliOpts_optLangExplicit = dtb__664; f_CliOpts_optDenyWarnings = dtb__665; f_CliOpts_optShowWarnings = dtb__666; f_CliOpts_optFormatExplicit = dtb__667; f_CliOpts_optWarningsExplicit = dtb__668; f_CliOpts_optDenyExplicit = dtb__669; f_CliOpts_optMaxErrors = dtb__670; f_CliOpts_optContinueOnError = dtb__671; f_CliOpts_optSarifItems = dtb__672; f_CliOpts_optRelease = dtb__673; f_CliOpts_optShowCascade = dtb__674; f_CliOpts_optWithSources = dtb__675; f_CliOpts_optFailFast = dtb__676; f_CliOpts_optTarget = dtb__677; f_CliOpts_optWasmOpt = dtb__678; f_CliOpts_optExplain = dtb__679; f_CliOpts_optFix = dtb__680; f_CliOpts_optCheckScopes = dtb__681 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__682; f_CliOpts_optDiagLang = dtb__683; f_CliOpts_optLangExplicit = dtb__684; f_CliOpts_optDenyWarnings = dtb__685; f_CliOpts_optShowWarnings = dtb__686; f_CliOpts_optFormatExplicit = dtb__687; f_CliOpts_optWarningsExplicit = dtb__688; f_CliOpts_optDenyExplicit = dtb__689; f_CliOpts_optMaxErrors = dtb__690; f_CliOpts_optContinueOnError = dtb__691; f_CliOpts_optSarifItems = dtb__692; f_CliOpts_optRelease = dtb__693; f_CliOpts_optShowCascade = dtb__694; f_CliOpts_optWithSources = dtb__695; f_CliOpts_optFailFast = dtb__696; f_CliOpts_optTarget = dtb__697; f_CliOpts_optWasmOpt = dtb__698; f_CliOpts_optExplain = dtb__699; f_CliOpts_optFix = dtb__700; f_CliOpts_optCheckScopes = dtb__701 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__702; f_CliOpts_optDiagLang = dtb__703; f_CliOpts_optLangExplicit = dtb__704; f_CliOpts_optDenyWarnings = dtb__705; f_CliOpts_optShowWarnings = dtb__706; f_CliOpts_optFormatExplicit = dtb__707; f_CliOpts_optWarningsExplicit = dtb__708; f_CliOpts_optDenyExplicit = dtb__709; f_CliOpts_optMaxErrors = dtb__710; f_CliOpts_optContinueOnError = dtb__711; f_CliOpts_optSarifItems = dtb__712; f_CliOpts_optRelease = dtb__713; f_CliOpts_optShowCascade = dtb__714; f_CliOpts_optWithSources = dtb__715; f_CliOpts_optFailFast = dtb__716; f_CliOpts_optTarget = dtb__717; f_CliOpts_optWasmOpt = dtb__718; f_CliOpts_optExplain = dtb__719; f_CliOpts_optFix = dtb__720; f_CliOpts_optCheckScopes = dtb__721 } -> dtb__712
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__722; f_CliOpts_optDiagLang = dtb__723; f_CliOpts_optLangExplicit = dtb__724; f_CliOpts_optDenyWarnings = dtb__725; f_CliOpts_optShowWarnings = dtb__726; f_CliOpts_optFormatExplicit = dtb__727; f_CliOpts_optWarningsExplicit = dtb__728; f_CliOpts_optDenyExplicit = dtb__729; f_CliOpts_optMaxErrors = dtb__730; f_CliOpts_optContinueOnError = dtb__731; f_CliOpts_optSarifItems = dtb__732; f_CliOpts_optRelease = dtb__733; f_CliOpts_optShowCascade = dtb__734; f_CliOpts_optWithSources = dtb__735; f_CliOpts_optFailFast = dtb__736; f_CliOpts_optTarget = dtb__737; f_CliOpts_optWasmOpt = dtb__738; f_CliOpts_optExplain = dtb__739; f_CliOpts_optFix = dtb__740; f_CliOpts_optCheckScopes = dtb__741 } -> dtb__733
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__742; f_CliOpts_optDiagLang = dtb__743; f_CliOpts_optLangExplicit = dtb__744; f_CliOpts_optDenyWarnings = dtb__745; f_CliOpts_optShowWarnings = dtb__746; f_CliOpts_optFormatExplicit = dtb__747; f_CliOpts_optWarningsExplicit = dtb__748; f_CliOpts_optDenyExplicit = dtb__749; f_CliOpts_optMaxErrors = dtb__750; f_CliOpts_optContinueOnError = dtb__751; f_CliOpts_optSarifItems = dtb__752; f_CliOpts_optRelease = dtb__753; f_CliOpts_optShowCascade = dtb__754; f_CliOpts_optWithSources = dtb__755; f_CliOpts_optFailFast = dtb__756; f_CliOpts_optTarget = dtb__757; f_CliOpts_optWasmOpt = dtb__758; f_CliOpts_optExplain = dtb__759; f_CliOpts_optFix = dtb__760; f_CliOpts_optCheckScopes = dtb__761 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__762; f_CliOpts_optDiagLang = dtb__763; f_CliOpts_optLangExplicit = dtb__764; f_CliOpts_optDenyWarnings = dtb__765; f_CliOpts_optShowWarnings = dtb__766; f_CliOpts_optFormatExplicit = dtb__767; f_CliOpts_optWarningsExplicit = dtb__768; f_CliOpts_optDenyExplicit = dtb__769; f_CliOpts_optMaxErrors = dtb__770; f_CliOpts_optContinueOnError = dtb__771; f_CliOpts_optSarifItems = dtb__772; f_CliOpts_optRelease = dtb__773; f_CliOpts_optShowCascade = dtb__774; f_CliOpts_optWithSources = dtb__775; f_CliOpts_optFailFast = dtb__776; f_CliOpts_optTarget = dtb__777; f_CliOpts_optWasmOpt = dtb__778; f_CliOpts_optExplain = dtb__779; f_CliOpts_optFix = dtb__780; f_CliOpts_optCheckScopes = dtb__781 } -> dtb__775
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__782; f_CliOpts_optDiagLang = dtb__783; f_CliOpts_optLangExplicit = dtb__784; f_CliOpts_optDenyWarnings = dtb__785; f_CliOpts_optShowWarnings = dtb__786; f_CliOpts_optFormatExplicit = dtb__787; f_CliOpts_optWarningsExplicit = dtb__788; f_CliOpts_optDenyExplicit = dtb__789; f_CliOpts_optMaxErrors = dtb__790; f_CliOpts_optContinueOnError = dtb__791; f_CliOpts_optSarifItems = dtb__792; f_CliOpts_optRelease = dtb__793; f_CliOpts_optShowCascade = dtb__794; f_CliOpts_optWithSources = dtb__795; f_CliOpts_optFailFast = dtb__796; f_CliOpts_optTarget = dtb__797; f_CliOpts_optWasmOpt = dtb__798; f_CliOpts_optExplain = dtb__799; f_CliOpts_optFix = dtb__800; f_CliOpts_optCheckScopes = dtb__801 } -> dtb__796
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__802; f_CliOpts_optDiagLang = dtb__803; f_CliOpts_optLangExplicit = dtb__804; f_CliOpts_optDenyWarnings = dtb__805; f_CliOpts_optShowWarnings = dtb__806; f_CliOpts_optFormatExplicit = dtb__807; f_CliOpts_optWarningsExplicit = dtb__808; f_CliOpts_optDenyExplicit = dtb__809; f_CliOpts_optMaxErrors = dtb__810; f_CliOpts_optContinueOnError = dtb__811; f_CliOpts_optSarifItems = dtb__812; f_CliOpts_optRelease = dtb__813; f_CliOpts_optShowCascade = dtb__814; f_CliOpts_optWithSources = dtb__815; f_CliOpts_optFailFast = dtb__816; f_CliOpts_optTarget = dtb__817; f_CliOpts_optWasmOpt = dtb__818; f_CliOpts_optExplain = dtb__819; f_CliOpts_optFix = dtb__820; f_CliOpts_optCheckScopes = dtb__821 } -> dtb__817
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__822; f_CliOpts_optDiagLang = dtb__823; f_CliOpts_optLangExplicit = dtb__824; f_CliOpts_optDenyWarnings = dtb__825; f_CliOpts_optShowWarnings = dtb__826; f_CliOpts_optFormatExplicit = dtb__827; f_CliOpts_optWarningsExplicit = dtb__828; f_CliOpts_optDenyExplicit = dtb__829; f_CliOpts_optMaxErrors = dtb__830; f_CliOpts_optContinueOnError = dtb__831; f_CliOpts_optSarifItems = dtb__832; f_CliOpts_optRelease = dtb__833; f_CliOpts_optShowCascade = dtb__834; f_CliOpts_optWithSources = dtb__835; f_CliOpts_optFailFast = dtb__836; f_CliOpts_optTarget = dtb__837; f_CliOpts_optWasmOpt = dtb__838; f_CliOpts_optExplain = dtb__839; f_CliOpts_optFix = dtb__840; f_CliOpts_optCheckScopes = dtb__841 } -> dtb__838
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__842; f_CliOpts_optDiagLang = dtb__843; f_CliOpts_optLangExplicit = dtb__844; f_CliOpts_optDenyWarnings = dtb__845; f_CliOpts_optShowWarnings = dtb__846; f_CliOpts_optFormatExplicit = dtb__847; f_CliOpts_optWarningsExplicit = dtb__848; f_CliOpts_optDenyExplicit = dtb__849; f_CliOpts_optMaxErrors = dtb__850; f_CliOpts_optContinueOnError = dtb__851; f_CliOpts_optSarifItems = dtb__852; f_CliOpts_optRelease = dtb__853; f_CliOpts_optShowCascade = dtb__854; f_CliOpts_optWithSources = dtb__855; f_CliOpts_optFailFast = dtb__856; f_CliOpts_optTarget = dtb__857; f_CliOpts_optWasmOpt = dtb__858; f_CliOpts_optExplain = dtb__859; f_CliOpts_optFix = dtb__860; f_CliOpts_optCheckScopes = dtb__861 } -> dtb__859
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__862; f_CliOpts_optDiagLang = dtb__863; f_CliOpts_optLangExplicit = dtb__864; f_CliOpts_optDenyWarnings = dtb__865; f_CliOpts_optShowWarnings = dtb__866; f_CliOpts_optFormatExplicit = dtb__867; f_CliOpts_optWarningsExplicit = dtb__868; f_CliOpts_optDenyExplicit = dtb__869; f_CliOpts_optMaxErrors = dtb__870; f_CliOpts_optContinueOnError = dtb__871; f_CliOpts_optSarifItems = dtb__872; f_CliOpts_optRelease = dtb__873; f_CliOpts_optShowCascade = dtb__874; f_CliOpts_optWithSources = dtb__875; f_CliOpts_optFailFast = dtb__876; f_CliOpts_optTarget = dtb__877; f_CliOpts_optWasmOpt = dtb__878; f_CliOpts_optExplain = dtb__879; f_CliOpts_optFix = dtb__880; f_CliOpts_optCheckScopes = dtb__881 } -> dtb__880
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__882; f_CliOpts_optDiagLang = dtb__883; f_CliOpts_optLangExplicit = dtb__884; f_CliOpts_optDenyWarnings = dtb__885; f_CliOpts_optShowWarnings = dtb__886; f_CliOpts_optFormatExplicit = dtb__887; f_CliOpts_optWarningsExplicit = dtb__888; f_CliOpts_optDenyExplicit = dtb__889; f_CliOpts_optMaxErrors = dtb__890; f_CliOpts_optContinueOnError = dtb__891; f_CliOpts_optSarifItems = dtb__892; f_CliOpts_optRelease = dtb__893; f_CliOpts_optShowCascade = dtb__894; f_CliOpts_optWithSources = dtb__895; f_CliOpts_optFailFast = dtb__896; f_CliOpts_optTarget = dtb__897; f_CliOpts_optWasmOpt = dtb__898; f_CliOpts_optExplain = dtb__899; f_CliOpts_optFix = dtb__900; f_CliOpts_optCheckScopes = dtb__901 } -> dtb__901
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__902; f_RangeEdit_reEnd = dtb__903; f_RangeEdit_reText = dtb__904 } -> dtb__902
  | _ -> failwith "DT: impossible branch"
))

# 1170 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__905; f_RangeEdit_reEnd = dtb__906; f_RangeEdit_reText = dtb__907 } -> dtb__906
  | _ -> failwith "DT: impossible branch"
))

# 1171 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__908; f_RangeEdit_reEnd = dtb__909; f_RangeEdit_reText = dtb__910 } -> dtb__910
  | _ -> failwith "DT: impossible branch"
))

# 1284 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__911; f_PreparedFix_pfText = dtb__912; f_PreparedFix_pfCount = dtb__913 } -> dtb__911
  | _ -> failwith "DT: impossible branch"
))

# 1285 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__914; f_PreparedFix_pfText = dtb__915; f_PreparedFix_pfCount = dtb__916 } -> dtb__915
  | _ -> failwith "DT: impossible branch"
))

# 1286 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__917; f_PreparedFix_pfText = dtb__918; f_PreparedFix_pfCount = dtb__919 } -> dtb__919
  | _ -> failwith "DT: impossible branch"
))

# 1385 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkTestPath = (fun (p : t_CheckTestSource) -> (match p with
  | { f_CheckTestSource_checkTestPath = dtb__920; f_CheckTestSource_checkTestKind = dtb__921 } -> dtb__920
  | _ -> failwith "DT: impossible branch"
))

# 1386 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkTestKind = (fun (p : t_CheckTestSource) -> (match p with
  | { f_CheckTestSource_checkTestPath = dtb__922; f_CheckTestSource_checkTestKind = dtb__923 } -> dtb__923
  | _ -> failwith "DT: impossible branch"
))
