open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic Core.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 49 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--entry FILE] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 68 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 102 "app/Vunac/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 106 "app/Vunac/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 110 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 114 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 121 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 125 "app/Vunac/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 129 "app/Vunac/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 155 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 180 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u16 : t_CliOpts) (dtb_u_u17 : int Core.t_Eff) -> (Obj.repr ((fun dtb_u_u22 -> (let dtb_u_u23 = Obj.obj (dtb_u_u17) in (let dtb_u_u25 = (dtb_u_u23 dtb_u_u22) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u16 } in dtb_u_u27)))))))

# 180 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int Core.t_Eff) _u_ueffTok -> (let dtb_u_u23 = Obj.obj (m) in (let dtb_u_u25 = (dtb_u_u23 _u_ueffTok) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u27))))

# 186 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
  | _ -> 0
)))

# 222 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyManifestOpts = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (mc1 : t_CliOpts) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> (let man = (dtb__3).Frontend_dPackages_dPkg.f_Package_packageManifest in (let fmt0 = (match (man).Frontend_dManifest.f_Manifest_manifestDiagFormat with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> dtb__8
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagFormat
  | _ -> failwith "DT: impossible branch"
) in (let lang = (if (mc1).f_CliOpts_optLangExplicit then (mc1).f_CliOpts_optDiagLang else (match (man).Frontend_dManifest.f_Manifest_manifestDiagLang with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagLang
  | _ -> failwith "DT: impossible branch"
)) in (let fmt = (if (mc1).f_CliOpts_optFormatExplicit then (mc1).f_CliOpts_optDiagFormat else (if (lang = "en") then fmt0 else (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (man).Frontend_dManifest.f_Manifest_manifestDiagFormat) B_dData_dMaybe.C_Maybe_Nothing) then "human" else fmt0))) in (let showW = (if (mc1).f_CliOpts_optWarningsExplicit then (mc1).f_CliOpts_optShowWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagWarnings with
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

# 219 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 286 "app/Vunac/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 294 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__9, ((v_takeDiagsGo (mc0 - 1)) dtb__10))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 290 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 311 "app/Vunac/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 303 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (v_isErrorDiag dtb__11) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__12) else (Core.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__12)))) else (Core.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo mc0) dtb__12))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 318 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (if (if (if (dtb__13 = "--deny-warnings") then true else (dtb__13 = "--warnings")) then true else (dtb__13 = "-W")) then (v_stripDenyWarnings dtb__14) else (Core.C_List__x58__x58_ (dtb__13, (v_stripDenyWarnings dtb__14))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 327 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__15, dtb__16) -> (if (dtb__15 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__16))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (dtb__17 = "--show-cascade") then true else (v_hasShowCascade dtb__18))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 336 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = "--show-cascade") then (v_stripShowCascade dtb__20) else (Core.C_List__x58__x58_ (dtb__19, (v_stripShowCascade dtb__20))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 341 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (if (dtb__21 = "--with-sources") then true else (v_hasWithSources dtb__22))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 345 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (dtb__23 = "--fail-fast") then true else (v_hasFailFast dtb__24))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 349 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (dtb__25 = "--fail-fast") then (v_stripFailFast dtb__26) else (Core.C_List__x58__x58_ (dtb__25, (v_stripFailFast dtb__26))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 354 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (dtb__27 = "--with-sources") then (v_stripWithSources dtb__28) else (Core.C_List__x58__x58_ (dtb__27, (v_stripWithSources dtb__28))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 373 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (mc0 = dtb__29) then true else ((v_memStr mc0) dtb__30))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 364 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_labelFiles dtb__32) (match (dtb__31).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (if (if ((dtb__33).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__33).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (Core.C_List__x58__x58_ ((dtb__33).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 360 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_collectLabelFiles dtb__35) ((v_labelFiles (dtb__34).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 378 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__36, dtb__37) -> (((v_lastSlashGo dtb__37) (mc1 + 1)) (if (dtb__36 = 47) then mc1 else mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 382 "app/Vunac/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (Core.dtp_unpack s)) 0) (0 - 1)))

# 385 "app/Vunac/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 391 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 404 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = 47) then (((v_splitSlashGo dtb__39) Core.C_List_Nil) (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__39) (Core.C_List__x58__x58_ (dtb__38, mc1))) mc2))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 401 "app/Vunac/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (Core.dtp_unpack s)) Core.C_List_Nil) Core.C_List_Nil))

# 412 "app/Vunac/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 426 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u118 : string) (dtb_u_u121 : int) (dtb_u_u122 : string) -> (if (dtb_u_u121 <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun dtb_u_u125 -> dtb_u_u124)))) else (let dtb_u_u126 = (if (dtb_u_u122 = "/") then "/vuna.toml" else (dtb_u_u122 ^ "/vuna.toml")) in (Obj.repr ((fun dtb_u_u131 -> (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dtb_u_u122 = "/") then true else (dtb_u_u122 = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect dtb_u_u118) (dtb_u_u121 - 1)) (v_dirOf dtb_u_u122)) dtb_u_u131))))))))))
# 426 "app/Vunac/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u124) else (let dtb_u_u126 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 449 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u158 : string) -> (Obj.repr ((fun dtb_u_u163 -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u154) dtb_u_u158) dtb_u_u163) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u163) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun dtb_u_u186 -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun dtb_u_u195 -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 dtb_u_u163) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect dtb_u_u153) 12) (v_dirOf dtb_u_u166)) dtb_u_u163) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then dtb_u_u158 else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u158; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209)))))))))))))

# 449 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u166) _u_ueffTok) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun dtb_u_u186 -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun dtb_u_u195 -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 _u_ueffTok) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u166)) _u_ueffTok) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then file else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209))))))))))

# 468 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u211 : string) (dtb_u_u212 : string) (dtb_u_u216 : string Core.t_List) -> (match dtb_u_u216 with
  | Core.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (Obj.repr ((fun dtb_u_u223 -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u218) dtb_u_u223) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u217) dtb_u_u223) in (let dtb_u_u236 = (Core.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236))))))
  | Core.C_List_Nil -> (let dtb_u_u239 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u240 -> dtb_u_u239))))
  | _ -> failwith "DT: impossible branch"
))
# 468 "app/Vunac/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u218) _u_ueffTok) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u217) _u_ueffTok) in (let dtb_u_u236 = (Core.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236)))
  | Core.C_List_Nil -> (let dtb_u_u239 = Core.C_List_Nil in dtb_u_u239)
  | _ -> failwith "DT: impossible branch"
))

# 196 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u241 : string) (dtb_u_u242 : string) (dtb_u_u243 : string) (dtb_u_u248 : int) (dtb_u_u249 : t_CliOpts) -> (let dtb_u_u250 = ((v_takeErrorDiags (dtb_u_u249).f_CliOpts_optMaxErrors) (dtb_u_u249).f_CliOpts_optSarifItems) in (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun dtb_u_u255 -> (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) dtb_u_u255) in (let dtb_u_u260 = dtb_u_u248 in dtb_u_u260))))) else (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u249).f_CliOpts_optWithSources then (Obj.repr ((fun dtb_u_u266 -> (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect dtb_u_u241) dtb_u_u243) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) Core.C_List_Nil))) dtb_u_u266) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) dtb_u_u266) in (let dtb_u_u279 = dtb_u_u248 in dtb_u_u279)))))) else (Obj.repr ((fun dtb_u_u285 -> (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) dtb_u_u285) in (let dtb_u_u290 = dtb_u_u248 in dtb_u_u290)))))) else (let dtb_u_u293 = dtb_u_u248 in (Obj.repr ((fun dtb_u_u294 -> dtb_u_u293))))))))

# 196 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u250 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u260 = code in dtb_u_u260)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) Core.C_List_Nil))) _u_ueffTok) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) _u_ueffTok) in (let dtb_u_u279 = code in dtb_u_u279))) else (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u290 = code in dtb_u_u290))) else (let dtb_u_u293 = code in dtb_u_u293)))))

# 476 "app/Vunac/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__71) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 483 "app/Vunac/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 486 "app/Vunac/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (Core.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (Core.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 496 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (if (if (dtb__72 = "--warnings") then true else (dtb__72 = "-W")) then true else (v_hasShowWarnings dtb__73))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 502 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (if (if (if (dtb__74 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__74)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__74)) then true else (v_hasFormatFlag dtb__75))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 515 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (dtb__76 = "--json") then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__76 = "--error-format") then (match dtb__77 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (((v_stripDiagFormatGo dtb__79) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__78)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__76) - 15))) dtb__76)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__76) - 17))) dtb__76)))) else (((v_stripDiagFormatGo dtb__77) (Core.C_List__x58__x58_ (dtb__76, mc1))) mc2)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 511 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string Core.t_List) -> (((v_stripDiagFormatGo args) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 567 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (if (dtb__80 >= 48) then (dtb__80 <= 57) else false) then ((((v_parseIntChars dtb__81) ((mc1 * 10) + (dtb__80 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | Core.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 563 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (Core.dtp_unpack s)) 0) 0) fallback))

# 575 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 586 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (if (dtb__82 = "--max-errors") then (match dtb__83 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> (((v_stripMaxErrorsGo dtb__85) mc1) ((v_parseIntOr dtb__84) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__82) then (((v_stripMaxErrorsGo dtb__83) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__82) - 13))) dtb__82)) mc2)) else (((v_stripMaxErrorsGo dtb__83) (Core.C_List__x58__x58_ (dtb__82, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 582 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string Core.t_List) -> (((v_stripMaxErrorsGo args) Core.C_List_Nil) 20))

# 623 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u334 : string) (dtb_u_u337 : int) -> (Obj.repr ((fun dtb_u_u342 -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u334) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u342) in (let dtb_u_u347 = 0 in dtb_u_u347))))))

# 623 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u347 = 0 in dtb_u_u347)))

# 630 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__88, dtb__89) -> (if (if (dtb__88 = "-h") then true else (dtb__88 = "--help")) then true else (v_anyHelp dtb__89))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 635 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u352 : string) (dtb_u_u355 : string) -> (Obj.repr ((fun dtb_u_u360 -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u352) (v_compilerUsage dtb_u_u355)) dtb_u_u360) in (let dtb_u_u365 = 0 in dtb_u_u365))))))

# 635 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u365 = 0 in dtb_u_u365)))

# 642 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u367 : string) (dtb_u_u370 : string) -> (Obj.repr ((fun dtb_u_u375 -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u367) (v_compilerUsage dtb_u_u370)) dtb_u_u375) in (let dtb_u_u380 = 2 in dtb_u_u380))))))

# 642 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u380 = 2 in dtb_u_u380)))

# 649 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u382 : string) (dtb_u_u385 : string) (dtb_u_u386 : string) -> (Obj.repr ((fun dtb_u_u391 -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u382) (String.concat "" ["error: unknown command "; dtb_u_u386; "\nrun "; dtb_u_u385; " help for the command list\n"])) dtb_u_u391) in (let dtb_u_u396 = 2 in dtb_u_u396))))))

# 649 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u396 = 2 in dtb_u_u396)))

# 655 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u398 : string) (dtb_u_u401 : string) (dtb_u_u402 : string) (dtb_u_u403 : string) -> (Obj.repr ((fun dtb_u_u408 -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u398) (String.concat "" ["error: "; dtb_u_u402; " has been removed; "; dtb_u_u403; "\n"])) dtb_u_u408) in (let dtb_u_u413 = 2 in dtb_u_u413))))))

# 655 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u413 = 2 in dtb_u_u413)))

# 662 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u415 : string) (dtb_u_u418 : string) (dtb_u_u419 : string) -> (match (Driver_dCliSupport.v_removedFlagHint dtb_u_u419) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u415) dtb_u_u418)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u420) -> (Obj.repr ((fun dtb_u_u425 -> (let dtb_u_u428 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u415) (String.concat "" ["error: "; dtb_u_u419; " has been removed; "; dtb_u_u420; "\n"])) dtb_u_u425) in (let dtb_u_u430 = 2 in dtb_u_u430)))))
  | _ -> failwith "DT: impossible branch"
))

# 662 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (Driver_dCliSupport.v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u420) -> (let dtb_u_u428 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u420; "\n"])) _u_ueffTok) in (let dtb_u_u430 = 2 in dtb_u_u430))
  | _ -> failwith "DT: impossible branch"
))

# 674 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u432 : string) (dtb_u_u435 : string) -> (Obj.repr ((fun dtb_u_u440 -> (let dtb_u_u443 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u432) dtb_u_u435) dtb_u_u440) in (let dtb_u_u445 = 1 in dtb_u_u445))))))

# 674 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u443 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u445 = 1 in dtb_u_u445)))

# 681 "app/Vunac/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 714 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (Core.C_List__x58__x58_ (d, Core.C_List_Nil))) })

# 690 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u450 : string) (dtb_u_u451 : string) (dtb_u_u455 : t_CliOpts) (dtb_u_u456 : string) (dtb_u_u457 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u455).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u459 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u457); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u455) dtb_u_u457) } in (Obj.repr ((fun dtb_u_u460 -> dtb_u_u459)))) else (if ((dtb_u_u455).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun dtb_u_u465 -> (let dtb_u_u468 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u450) (dtb_u_u455).f_CliOpts_optDiagLang) dtb_u_u457) dtb_u_u465) in (let dtb_u_u476 = (((v_printErrText_u_udirect dtb_u_u451) (dtb_u_u468 ^ "\n")) dtb_u_u465) in (let dtb_u_u478 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u457); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u455 } in dtb_u_u478)))))) else (if ((dtb_u_u455).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u481 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u457); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u455) dtb_u_u457) } in (Obj.repr ((fun dtb_u_u482 -> dtb_u_u481)))) else (if ((dtb_u_u455).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun dtb_u_u487 -> (let dtb_u_u490 = (((v_printErrText_u_udirect dtb_u_u451) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u457) ^ "\n")) dtb_u_u487) in (let dtb_u_u492 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u457); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u455 } in dtb_u_u492))))) else (Obj.repr ((fun dtb_u_u498 -> (let dtb_u_u501 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u450) dtb_u_u457) dtb_u_u498) in (let dtb_u_u509 = (((v_printErrText_u_udirect dtb_u_u451) (String.concat "" [(v_severityLabelOf dtb_u_u457); ": "; dtb_u_u456; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u457); dtb_u_u501; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u457).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u498) in (let dtb_u_u511 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u457); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u455 } in dtb_u_u511)))))))))))

# 690 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u459 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u459) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u468 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u476 = (((v_printErrText_u_udirect nConsole) (dtb_u_u468 ^ "\n")) _u_ueffTok) in (let dtb_u_u478 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u478))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u481 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u481) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u490 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u492 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u492)) else (let dtb_u_u501 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u509 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u501; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u511 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u511))))))))

# 721 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u513 : string) (dtb_u_u514 : string) (dtb_u_u518 : t_CliOpts) (dtb_u_u519 : string) (dtb_u_u520 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match dtb_u_u520 with
  | Core.C_List__x58__x58_ (dtb_u_u521, dtb_u_u522) -> (Obj.repr ((fun dtb_u_u527 -> (let dtb_u_u530 = ((((((v_emitDiag_u_udirect dtb_u_u513) dtb_u_u514) dtb_u_u518) dtb_u_u519) dtb_u_u521) dtb_u_u527) in ((((((v_emitDiagSeq_u_udirect dtb_u_u513) dtb_u_u514) (B_dData_dTuple_dOps.v_secondOf dtb_u_u530)) dtb_u_u519) dtb_u_u522) dtb_u_u527)))))
  | Core.C_List_Nil -> (let dtb_u_u532 = dtb_u_u518 in (Obj.repr ((fun dtb_u_u533 -> dtb_u_u532))))
  | _ -> failwith "DT: impossible branch"
))
# 721 "app/Vunac/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u521, dtb_u_u522) -> (let dtb_u_u530 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u521) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u530)) mc1) dtb_u_u522) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u532 = mc0 in dtb_u_u532)
  | _ -> failwith "DT: impossible branch"
))

# 718 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 718 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 728 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u542 : string) (dtb_u_u543 : string) (dtb_u_u547 : t_CliOpts) (dtb_u_u548 : string) (dtb_u_u549 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u549).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> (((((v_emitDiag dtb_u_u542) dtb_u_u543) dtb_u_u547) dtb_u_u548) dtb_u_u549)
  | _ -> (let dtb_u_u550 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u547)) (Core.C_List__x58__x58_ (dtb_u_u549, ((v_visibleDiags dtb_u_u547) (dtb_u_u549).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun dtb_u_u555 -> (let dtb_u_u558 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u542) dtb_u_u543) dtb_u_u547) dtb_u_u548) dtb_u_u550) dtb_u_u555) in (let dtb_u_u560 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u549); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u558 } in dtb_u_u560))))))
))

# 728 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u550 = ((v_takeErrorDiags (v_maxErrorsOf o)) (Core.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u558 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u550) _u_ueffTok) in (let dtb_u_u560 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u558 } in dtb_u_u560)))
))

# 740 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 740 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 744 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 744 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 748 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u573 : string) (dtb_u_u574 : string) (dtb_u_u578 : t_CliOpts) (dtb_u_u579 : string) (dtb_u_u580 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (let dtb_u_u581 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u578)) ((v_visibleDiags dtb_u_u578) dtb_u_u580)) in (Obj.repr ((fun dtb_u_u586 -> (let dtb_u_u589 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u573) dtb_u_u574) dtb_u_u578) dtb_u_u579) dtb_u_u581) dtb_u_u586) in (let dtb_u_u591 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u589 } in dtb_u_u591)))))))

# 748 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (let dtb_u_u581 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u589 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u581) _u_ueffTok) in (let dtb_u_u591 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u589 } in dtb_u_u591))))

# 756 "app/Vunac/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 763 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 763 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 778 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u599 : string) (dtb_u_u600 : string) (dtb_u_u604 : string) (dtb_u_u605 : string) -> (Obj.repr ((fun dtb_u_u610 -> (let dtb_u_u613 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u599) dtb_u_u600) dtb_u_u605) dtb_u_u610) in (match dtb_u_u613 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u614) -> (let dtb_u_u616 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u614)) in dtb_u_u616)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u618) -> (let dtb_u_u626 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u599) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u618)) dtb_u_u610) in (if dtb_u_u626 then (let dtb_u_u628 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u618)) in dtb_u_u628) else (let dtb_u_u631 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u604; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u618); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u631)))
  | _ -> failwith "DT: impossible branch"
))))))

# 778 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u613 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u613 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u614) -> (let dtb_u_u616 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u614)) in dtb_u_u616)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u618) -> (let dtb_u_u626 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u618)) _u_ueffTok) in (if dtb_u_u626 then (let dtb_u_u628 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u618)) in dtb_u_u628) else (let dtb_u_u631 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u618); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u631)))
  | _ -> failwith "DT: impossible branch"
)))

# 767 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u633 : string) (dtb_u_u634 : string) (dtb_u_u638 : string) (dtb_u_u639 : string) -> (Obj.repr ((fun dtb_u_u644 -> (let dtb_u_u647 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u633) dtb_u_u639) dtb_u_u644) in (if dtb_u_u647 then (let dtb_u_u655 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u633) dtb_u_u639) dtb_u_u644) in (if dtb_u_u655 then (((((v_executablePackageAt_u_udirect dtb_u_u633) dtb_u_u634) dtb_u_u638) dtb_u_u639) dtb_u_u644) else (let dtb_u_u657 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u638; ": expected a package directory, not a file: "; dtb_u_u639])) in dtb_u_u657))) else (let dtb_u_u660 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u639)) in dtb_u_u660)))))))

# 767 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u647 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u647 then (let dtb_u_u655 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u655 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u657 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u657))) else (let dtb_u_u660 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u660))))

# 820 "app/Vunac/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 842 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u663 : string) (dtb_u_u664 : string) (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u674 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u675 : string) (dtb_u_u676 : bool) (dtb_u_u677 : string) (dtb_u_u678 : string) -> (if (dtb_u_u678 = "ocaml") then (Obj.repr ((fun dtb_u_u683 -> (let dtb_u_u686 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u663) dtb_u_u664) dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u674) dtb_u_u675) dtb_u_u676) dtb_u_u677) dtb_u_u683) in (let dtb_u_u688 = (match dtb_u_u686 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u690) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u690))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u691) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u691) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u688))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u663) dtb_u_u666) dtb_u_u667) dtb_u_u674) dtb_u_u678) dtb_u_u675) dtb_u_u676) dtb_u_u677)))

# 842 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u686 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u688 = (match dtb_u_u686 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u690) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u690))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u691) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u691) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u688)) else (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir) _u_ueffTok)))

# 939 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csLib then (Core.C_List__x58__x58_ ("--lib", Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csApp then (Core.C_List__x58__x58_ ("--app", Core.C_List_Nil)) else Core.C_List_Nil)) (if (dtb__136).Driver_dCompile.f_CheckScopes_csTests then (Core.C_List__x58__x58_ ("--tests", Core.C_List_Nil)) else Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 946 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("--release", Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ("check", Core.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (Core.C_List__x58__x58_ ("--fix", Core.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ (dir, Core.C_List_Nil))) else ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ ("--error-format", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (Core.C_List__x58__x58_ (dir, Core.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ("--warnings", Core.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (Core.C_List__x58__x58_ ("--deny-warnings", Core.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (Core.C_List__x58__x58_ ("--lang", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, Core.C_List_Nil)))) else Core.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (Core.C_List__x58__x58_ ("--show-cascade", Core.C_List_Nil)) else Core.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (Core.C_List__x58__x58_ ("--with-sources", Core.C_List_Nil)) else Core.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (Core.C_List__x58__x58_ ("--fail-fast", Core.C_List_Nil)) else Core.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (Core.C_List__x58__x58_ ("--explain", Core.C_List_Nil)) else Core.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (Core.C_List__x58__x58_ ("--max-errors", (Core.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), Core.C_List_Nil)))) else Core.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 971 "app/Vunac/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1007 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u709 : string) (dtb_u_u712 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u717 -> (let dtb_u_u720 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u709) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u717) in (let dtb_u_u722 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u712 } in dtb_u_u722))))))

# 1007 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u720 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u722 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u722)))

# 1027 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1030 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1058 "app/Vunac/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1081 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u727 : string) (dtb_u_u730 : string Core.t_List) -> (match dtb_u_u730 with
  | Core.C_List__x58__x58_ (dtb_u_u731, dtb_u_u732) -> (Obj.repr ((fun dtb_u_u737 -> (let dtb_u_u740 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u727) (dtb_u_u731 ^ "\n")) dtb_u_u737) in (((v_printExplainLines_u_udirect dtb_u_u727) dtb_u_u732) dtb_u_u737)))))
  | Core.C_List_Nil -> (let dtb_u_u742 = 0 in (Obj.repr ((fun dtb_u_u743 -> dtb_u_u742))))
  | _ -> failwith "DT: impossible branch"
))
# 1081 "app/Vunac/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u731, dtb_u_u732) -> (let dtb_u_u740 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u731 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u732) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u742 = 0 in dtb_u_u742)
  | _ -> failwith "DT: impossible branch"
))

# 1088 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u744 : string) (dtb_u_u745 : string) (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u755 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u760 -> (let dtb_u_u763 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u744) dtb_u_u746) dtb_u_u747) dtb_u_u748) dtb_u_u755) dtb_u_u760) in (((v_printExplainLines_u_udirect dtb_u_u745) dtb_u_u763) dtb_u_u760))))))

# 1088 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u763 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u763) _u_ueffTok)))

# 1100 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), Core.C_List_Nil))))))))))

# 1118 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__145, dtb__146) -> (if (mc0 = dtb__145) then true else ((v_memCodeOf mc0) dtb__146))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1110 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1122 "app/Vunac/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> Core.C_List_Nil
))

# 1128 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else Core.C_List_Nil))

# 1131 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__147, dtb__148) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__147)) (v_collectFixableEdits dtb__148))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1139 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (if (dtb__151 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, dtb__152)) }, dtb__150)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }, (((v_addEditByFile mc0) mc1) dtb__150))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1135 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__153, dtb__154) -> (((v_addEditByFile ((dtb__153).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__153) (v_groupEditsByFile dtb__154))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1151 "app/Vunac/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1154 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__155, dtb__156) -> (if (v_isLineSpace dtb__155) then (v_allLineSpaceChars dtb__156) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1158 "app/Vunac/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (Core.dtp_unpack s)))

# 1165 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (mc1 >= mc3) then mc2 else (if (dtb__157 = 10) then ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) mc2) mc3)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1162 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (Core.dtp_unpack text)) 0) 0) off))

# 1179 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__159, dtb__160) -> (if (if (mc1 >= mc2) then (dtb__159 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__160) (mc1 + 1)) mc2))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1176 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (Core.dtp_unpack text)) 0) off))

# 1188 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__161 = 10) then ((((((v_offsetAtLineColGo dtb__162) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__162) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1185 "app/Vunac/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (Core.dtp_unpack text)) 1) 1) line) col) 0))

# 1200 "app/Vunac/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1207 "app/Vunac/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1212 "app/Vunac/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1237 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__163, dtb__164) -> (if ((mc0).f_RangeEdit_reStart > (dtb__163).f_RangeEdit_reStart) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__163, dtb__164)))) else (Core.C_List__x58__x58_ (dtb__163, ((v_insertRangeDesc mc0) dtb__164))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1233 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__165, dtb__166) -> ((v_insertRangeDesc dtb__165) (v_sortRangesDesc dtb__166))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1250 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (if (if (if ((dtb__167).f_RangeEdit_reStart < 0) then true else ((dtb__167).f_RangeEdit_reEnd < (dtb__167).f_RangeEdit_reStart)) then true else ((dtb__167).f_RangeEdit_reEnd > mc3)) then true else ((dtb__167).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__168) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__167).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__167).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__167).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__167).f_RangeEdit_reText; suffix])) dtb__168) (dtb__167).f_RangeEdit_reStart) (mc4 + 1)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1244 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1266 "app/Vunac/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1269 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u850 : string) (dtb_u_u853 : string) (dtb_u_u854 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (if (dtb_u_u853 = "") then (let dtb_u_u856 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u857 -> dtb_u_u856)))) else (Obj.repr ((fun dtb_u_u862 -> (let dtb_u_u865 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u850) dtb_u_u853) dtb_u_u862) in (let dtb_u_u866 = ((v_applyEditsText dtb_u_u865) dtb_u_u854) in (match dtb_u_u866 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u867; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u868 } -> (if (dtb_u_u867 = 0) then (let dtb_u_u870 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u870) else (match ((Frontend_dParser.v_parseSource dtb_u_u853) dtb_u_u868) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u872) -> (let dtb_u_u874 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u872)) in dtb_u_u874)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u876) -> (let dtb_u_u878 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u853; f_PreparedFix_pfText = dtb_u_u868; f_PreparedFix_pfCount = dtb_u_u867 }, Core.C_List_Nil)))) in dtb_u_u878)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1269 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u856 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u856) else (let dtb_u_u865 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u866 = ((v_applyEditsText dtb_u_u865) edits) in (match dtb_u_u866 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u867; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u868 } -> (if (dtb_u_u867 = 0) then (let dtb_u_u870 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u870) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u868) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u872) -> (let dtb_u_u874 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u872)) in dtb_u_u874)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u876) -> (let dtb_u_u878 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u868; f_PreparedFix_pfCount = dtb_u_u867 }, Core.C_List_Nil)))) in dtb_u_u878)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1283 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u880 : string) (dtb_u_u883 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u884 : t_PreparedFix Core.t_List) -> (match dtb_u_u883 with
  | Core.C_List__x58__x58_ (dtb_u_u885, dtb_u_u886) -> (match dtb_u_u885 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u887; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u888 } -> (Obj.repr ((fun dtb_u_u893 -> (let dtb_u_u896 = ((((v_prepareFileFix_u_udirect dtb_u_u880) dtb_u_u887) dtb_u_u888) dtb_u_u893) in (match dtb_u_u896 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u897) -> (let dtb_u_u899 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u897)) in dtb_u_u899)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u901) -> ((((v_prepareGroups_u_udirect dtb_u_u880) dtb_u_u886) ((B_dData_dList.v_append dtb_u_u884) dtb_u_u901)) dtb_u_u893)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u903 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u884)) in (Obj.repr ((fun dtb_u_u904 -> dtb_u_u903))))
  | _ -> failwith "DT: impossible branch"
))
# 1283 "app/Vunac/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_PreparedFix Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u885, dtb_u_u886) -> (match dtb_u_u885 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u887; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u888 } -> (let dtb_u_u896 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u887) dtb_u_u888) _u_ueffTok) in (match dtb_u_u896 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u897) -> (let dtb_u_u899 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u897)) in dtb_u_u899)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u901) -> ((((v_prepareGroups_u_udirect nFs) dtb_u_u886) ((B_dData_dList.v_append mc1) dtb_u_u901)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u903 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u903)
  | _ -> failwith "DT: impossible branch"
))

# 1292 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u905 : string) (dtb_u_u908 : t_PreparedFix Core.t_List) (dtb_u_u909 : int) -> (match dtb_u_u908 with
  | Core.C_List__x58__x58_ (dtb_u_u910, dtb_u_u911) -> (Obj.repr ((fun dtb_u_u916 -> (let dtb_u_u919 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u905) (dtb_u_u910).f_PreparedFix_pfPath) (dtb_u_u910).f_PreparedFix_pfText) dtb_u_u916) in ((((v_writePrepared_u_udirect dtb_u_u905) dtb_u_u911) (dtb_u_u909 + (dtb_u_u910).f_PreparedFix_pfCount)) dtb_u_u916)))))
  | Core.C_List_Nil -> (let dtb_u_u921 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u909)) in (Obj.repr ((fun dtb_u_u922 -> dtb_u_u921))))
  | _ -> failwith "DT: impossible branch"
))
# 1292 "app/Vunac/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix Core.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u910, dtb_u_u911) -> (let dtb_u_u919 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u910).f_PreparedFix_pfPath) (dtb_u_u910).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u911) (mc1 + (dtb_u_u910).f_PreparedFix_pfCount)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u921 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u921)
  | _ -> failwith "DT: impossible branch"
))

# 1301 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u923 : string) (dtb_u_u926 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match (v_collectFixableEdits dtb_u_u926) with
  | Core.C_List_Nil -> (let dtb_u_u928 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u929 -> dtb_u_u928))))
  | dtb_u_u930 -> (Obj.repr ((fun dtb_u_u935 -> (let dtb_u_u938 = ((((v_prepareGroups_u_udirect dtb_u_u923) (v_groupEditsByFile dtb_u_u930)) Core.C_List_Nil) dtb_u_u935) in (match dtb_u_u938 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u939) -> (let dtb_u_u941 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u939)) in dtb_u_u941)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u943) -> (let dtb_u_u951 = ((((v_writePrepared_u_udirect dtb_u_u923) dtb_u_u943) 0) dtb_u_u935) in (let dtb_u_u953 = (match dtb_u_u951 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u955) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u955))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u956) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u956; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u943) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u953))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1301 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | Core.C_List_Nil -> (let dtb_u_u928 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in dtb_u_u928)
  | dtb_u_u930 -> (let dtb_u_u938 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u930)) Core.C_List_Nil) _u_ueffTok) in (match dtb_u_u938 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u939) -> (let dtb_u_u941 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u939)) in dtb_u_u941)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u943) -> (let dtb_u_u951 = ((((v_writePrepared_u_udirect nFs) dtb_u_u943) 0) _u_ueffTok) in (let dtb_u_u953 = (match dtb_u_u951 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u955) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u955))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u956) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u956; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u943) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u953))
  | _ -> failwith "DT: impossible branch"
))
))

# 1320 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u957 : string) (dtb_u_u958 : string) (dtb_u_u962 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u963 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u964 : t_CliOpts) -> (let dtb_u_u965 = (if (if (if (dtb_u_u964).f_CliOpts_optShowWarnings then true else (dtb_u_u964).f_CliOpts_optDenyWarnings) then true else (dtb_u_u964).f_CliOpts_optFix) then dtb_u_u963 else Core.C_List_Nil) in (let dtb_u_u966 = (if (if (dtb_u_u964).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u963) > 0) else false) then 1 else 0) in (Obj.repr ((fun dtb_u_u971 -> (let dtb_u_u974 = ((((((v_printDiagList_u_udirect dtb_u_u957) dtb_u_u958) dtb_u_u964) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u962); "] "])) dtb_u_u965) dtb_u_u971) in (let dtb_u_u976 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u966; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u974) } in dtb_u_u976))))))))

# 1320 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u965 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else Core.C_List_Nil) in (let dtb_u_u966 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u974 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u965) _u_ueffTok) in (let dtb_u_u976 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u966; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u974) } in dtb_u_u976)))))

# 1331 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1357 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u978 : string) (dtb_u_u981 : string) -> (Obj.repr ((fun dtb_u_u986 -> (let dtb_u_u989 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u978) dtb_u_u981) dtb_u_u986) in (if dtb_u_u989 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u978) dtb_u_u981) dtb_u_u986) else (let dtb_u_u991 = false in dtb_u_u991)))))))

# 1357 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u989 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u989 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u991 = false in dtb_u_u991))))

# 1363 "app/Vunac/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1366 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u994 : string) (dtb_u_u997 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u998 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u997) ^ "/test") in (Obj.repr ((fun dtb_u_u1003 -> (let dtb_u_u1006 = (((v_checkDirExists_u_udirect dtb_u_u994) dtb_u_u998) dtb_u_u1003) in (if (Core.v_not dtb_u_u1006) then (let dtb_u_u1008 = Core.C_List_Nil in dtb_u_u1008) else (let dtb_u_u1017 = (((v_checkDirExists_u_udirect dtb_u_u994) (dtb_u_u998 ^ "/Typed")) dtb_u_u1003) in (if dtb_u_u1017 then (let dtb_u_u1025 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u994) (dtb_u_u998 ^ "/Typed")) dtb_u_u1003) in (let dtb_u_u1027 = ((B_dData_dList.v_map (fun (dtb_u_u1029 : string) -> (String.concat "" [dtb_u_u998; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1029))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1025)) in dtb_u_u1027)) else (let dtb_u_u1031 = Core.C_List_Nil in dtb_u_u1031))))))))))

# 1366 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u998 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1006 = (((v_checkDirExists_u_udirect nFs) dtb_u_u998) _u_ueffTok) in (if (Core.v_not dtb_u_u1006) then (let dtb_u_u1008 = Core.C_List_Nil in dtb_u_u1008) else (let dtb_u_u1017 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u998 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1017 then (let dtb_u_u1025 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u998 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1027 = ((B_dData_dList.v_map (fun (dtb_u_u1029 : string) -> (String.concat "" [dtb_u_u998; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1029))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1025)) in dtb_u_u1027)) else (let dtb_u_u1031 = Core.C_List_Nil in dtb_u_u1031)))))))

# 1406 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1033 : string) (dtb_u_u1036 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1036) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1037) -> (let dtb_u_u1039 = true in (Obj.repr ((fun dtb_u_u1040 -> dtb_u_u1039))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1033) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1036) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1406 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1037) -> (let dtb_u_u1039 = true in dtb_u_u1039)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1412 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1041 : string) (dtb_u_u1044 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1045 : t_CliOpts) -> (match (dtb_u_u1045).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1046) -> (let dtb_u_u1048 = dtb_u_u1046 in (Obj.repr ((fun dtb_u_u1049 -> dtb_u_u1048))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun dtb_u_u1054 -> (let dtb_u_u1057 = (((v_packageHasLibSurface_u_udirect dtb_u_u1041) dtb_u_u1044) dtb_u_u1054) in (let dtb_u_u1059 = (if dtb_u_u1057 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1059)))))
  | _ -> failwith "DT: impossible branch"
))

# 1412 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1046) -> (let dtb_u_u1048 = dtb_u_u1046 in dtb_u_u1048)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1057 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1059 = (if dtb_u_u1057 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1059))
  | _ -> failwith "DT: impossible branch"
))

# 1446 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__210, dtb__211) -> (if (dtb__210 = 0) then ((v_countFailures mc0) dtb__211) else ((v_countFailures 1) dtb__211))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1034 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1065 : string) (dtb_u_u1066 : string) (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1076 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u1077 : int) (dtb_u_u1078 : t_CliOpts) -> (match dtb_u_u1076 with
  | Core.C_List_Nil -> (let dtb_u_u1080 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1077; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1078 } in (Obj.repr ((fun dtb_u_u1081 -> dtb_u_u1080))))
  | _ -> (Obj.repr ((fun dtb_u_u1086 -> (let dtb_u_u1101 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1089 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1094 -> (let dtb_u_u1097 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1069) ((v_checkSpawnArgs dtb_u_u1078) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1089))) dtb_u_u1094) in (let dtb_u_u1099 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1089; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1097 } in dtb_u_u1099))))))) dtb_u_u1076) dtb_u_u1086) in (let dtb_u_u1110 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1109 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1069) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1109))))) dtb_u_u1101) dtb_u_u1086) in (let dtb_u_u1112 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1077) dtb_u_u1110); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1078 } in dtb_u_u1112))))))
))

# 1034 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u1080 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1080)
  | _ -> (let dtb_u_u1101 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1089 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1094 -> (let dtb_u_u1097 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1089))) dtb_u_u1094) in (let dtb_u_u1099 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1089; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1097 } in dtb_u_u1099))))))) mc0) _u_ueffTok) in (let dtb_u_u1110 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1109 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1109))))) dtb_u_u1101) _u_ueffTok) in (let dtb_u_u1112 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1110); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1112)))
))

# 1020 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1114 : string) (dtb_u_u1115 : string) (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1118 : string) (dtb_u_u1125 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (dtb_u_u1126 : int) (dtb_u_u1127 : t_CliOpts) -> (match dtb_u_u1125 with
  | Core.C_List__x58__x58_ (dtb_u_u1128, dtb_u_u1129) -> (Obj.repr ((fun dtb_u_u1134 -> (let dtb_u_u1137 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1114) dtb_u_u1115) dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1128) dtb_u_u1126) dtb_u_u1127) dtb_u_u1134) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1114) dtb_u_u1115) dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1129) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1137)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1137)) dtb_u_u1134)))))
  | Core.C_List_Nil -> (let dtb_u_u1139 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1126; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1127 } in (Obj.repr ((fun dtb_u_u1140 -> dtb_u_u1139))))
  | _ -> failwith "DT: impossible branch"
))
# 1020 "app/Vunac/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1128, dtb_u_u1129) -> (let dtb_u_u1137 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1128) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1129) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1137)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1137)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u1139 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1139)
  | _ -> failwith "DT: impossible branch"
))

# 1014 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__222) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__223) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__223) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1014 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1155) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1156) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1156) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1468 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1157 : string) (dtb_u_u1158 : string) (dtb_u_u1159 : string) (dtb_u_u1164 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1165 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1165) then (let dtb_u_u1167 = false in (Obj.repr ((fun dtb_u_u1168 -> dtb_u_u1167)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1157) dtb_u_u1158) dtb_u_u1159) dtb_u_u1165)))

# 1468 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1167 = false in dtb_u_u1167) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1473 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1169 : string) (dtb_u_u1170 : string) (dtb_u_u1174 : string) (dtb_u_u1175 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1176 : t_CliOpts) -> (let dtb_u_u1177 = (if (if (if (dtb_u_u1176).f_CliOpts_optShowWarnings then true else (dtb_u_u1176).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1176).f_CliOpts_optFix) then dtb_u_u1175 else Core.C_List_Nil) in (let dtb_u_u1178 = (if (if (dtb_u_u1176).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1175) > 0) else false) then 1 else 0) in (Obj.repr ((fun dtb_u_u1183 -> (let dtb_u_u1186 = ((((((v_printDiagList_u_udirect dtb_u_u1169) dtb_u_u1170) dtb_u_u1176) "") dtb_u_u1177) dtb_u_u1183) in (let dtb_u_u1188 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1178; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1186) } in dtb_u_u1188))))))))

# 1473 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1177 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else Core.C_List_Nil) in (let dtb_u_u1178 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1186 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1177) _u_ueffTok) in (let dtb_u_u1188 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1178; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1186) } in dtb_u_u1188)))))

# 1543 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1190 : string) (dtb_u_u1191 : string) (dtb_u_u1192 : string) (dtb_u_u1193 : string) (dtb_u_u1199 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1200 : string) (dtb_u_u1201 : t_CliOpts) (dtb_u_u1202 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1201).f_CliOpts_optContinueOnError then (Obj.repr ((fun dtb_u_u1207 -> (let dtb_u_u1210 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1190) dtb_u_u1192) dtb_u_u1193) dtb_u_u1199) dtb_u_u1200) dtb_u_u1207) in (match dtb_u_u1210 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1211) -> (let dtb_u_u1212 = ((v_takeDiags (dtb_u_u1201).f_CliOpts_optMaxErrors) dtb_u_u1211) in (let dtb_u_u1220 = ((((((v_printDiagList_u_udirect dtb_u_u1190) dtb_u_u1191) dtb_u_u1201) "") dtb_u_u1212) dtb_u_u1207) in (if ((B_dData_dList.v_length dtb_u_u1212) = 0) then (((((v_printDiag_u_udirect dtb_u_u1190) dtb_u_u1191) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1220)) dtb_u_u1202) dtb_u_u1207) else (let dtb_u_u1222 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1220) } in dtb_u_u1222))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224) -> (((((v_printDiag_u_udirect dtb_u_u1190) dtb_u_u1191) dtb_u_u1201) dtb_u_u1202) dtb_u_u1207)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1190) dtb_u_u1191) dtb_u_u1201) dtb_u_u1202)))

# 1543 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1210 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1210 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1211) -> (let dtb_u_u1212 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1211) in (let dtb_u_u1220 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1212) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1212) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1220)) e) _u_ueffTok) else (let dtb_u_u1222 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1220) } in dtb_u_u1222))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1631 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildEntry = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dPackages_dPkg.v_packageEntry mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 1656 "app/Vunac/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (v_isWorkspaceRoot dtb__233)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1664 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1230 : string) (dtb_u_u1233 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match dtb_u_u1233 with
  | Core.C_List__x58__x58_ (dtb_u_u1234, dtb_u_u1235) -> (match dtb_u_u1235 with
  | Core.C_List_Nil -> (Obj.repr ((fun dtb_u_u1240 -> (let dtb_u_u1243 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1230) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1234)) dtb_u_u1240) in (let dtb_u_u1245 = (Core.v_not dtb_u_u1243) in dtb_u_u1245)))))
  | _ -> (let dtb_u_u1248 = false in (Obj.repr ((fun dtb_u_u1249 -> dtb_u_u1248))))
)
  | _ -> (let dtb_u_u1251 = false in (Obj.repr ((fun dtb_u_u1252 -> dtb_u_u1251))))
))

# 1664 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1234, dtb_u_u1235) -> (match dtb_u_u1235 with
  | Core.C_List_Nil -> (let dtb_u_u1243 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1234)) _u_ueffTok) in (let dtb_u_u1245 = (Core.v_not dtb_u_u1243) in dtb_u_u1245))
  | _ -> (let dtb_u_u1248 = false in dtb_u_u1248)
)
  | _ -> (let dtb_u_u1251 = false in dtb_u_u1251)
))

# 1671 "app/Vunac/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "no package to build"
  | Core.C_List__x58__x58_ (dtb__238, dtb__239) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__238); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1683 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__240, dtb__241) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__240) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__240)) else ((v_findPackageByName mc0) dtb__241))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1676 "app/Vunac/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (match ((v_findPackageByName dtb__242) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__242))
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__243, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1704 "app/Vunac/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1718 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (if mc0 then (String.concat "" [dtb__244; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__244)
  | _ -> failwith "DT: impossible branch"
))

# 1843 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1273 : string) (dtb_u_u1274 : string) (dtb_u_u1278 : bool) (dtb_u_u1279 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1284 -> (let dtb_u_u1287 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1273) dtb_u_u1274) dtb_u_u1279) dtb_u_u1284) in (let dtb_u_u1289 = (match dtb_u_u1287 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1291) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1291))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1292) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1278) dtb_u_u1292)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1289))))))

# 1843 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1287 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1289 = (match dtb_u_u1287 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1291) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1291))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1292) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1292)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1289)))

# 1854 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1293 : string) (dtb_u_u1296 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1297 : string) -> (match dtb_u_u1296 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1298) -> (let dtb_u_u1300 = 0 in (Obj.repr ((fun dtb_u_u1301 -> dtb_u_u1300))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1293) dtb_u_u1297)
  | _ -> failwith "DT: impossible branch"
))

# 1854 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1298) -> (let dtb_u_u1300 = 0 in dtb_u_u1300)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1860 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1302 : string) (dtb_u_u1303 : string) (dtb_u_u1304 : string) (dtb_u_u1305 : string) (dtb_u_u1311 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : string) (dtb_u_u1315 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1320 -> (let dtb_u_u1323 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1302) dtb_u_u1305) (dtb_u_u1313 ^ "/bin")) dtb_u_u1320) in (let dtb_u_u1331 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1305) dtb_u_u1313) ("bin/" ^ dtb_u_u1314)) dtb_u_u1314) dtb_u_u1320) in (match dtb_u_u1331 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1332) -> (((((v_printDiag_u_udirect dtb_u_u1302) dtb_u_u1303) dtb_u_u1315) dtb_u_u1332) dtb_u_u1320)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1333) -> (let dtb_u_u1341 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1302) dtb_u_u1304) dtb_u_u1313) dtb_u_u1311) dtb_u_u1312) true) dtb_u_u1320) in (let dtb_u_u1349 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1303) (String.concat "" ["built "; dtb_u_u1313; "/bin/"; dtb_u_u1314; "\n"])) dtb_u_u1320) in (let dtb_u_u1351 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1315 } in dtb_u_u1351)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1860 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1323 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1331 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1331 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1332) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1332) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1333) -> (let dtb_u_u1341 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1349 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1351 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1351)))
  | _ -> failwith "DT: impossible branch"
))))

# 1877 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1882 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1495 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1356 : string) (dtb_u_u1357 : string) (dtb_u_u1358 : string) (dtb_u_u1359 : string) (dtb_u_u1365 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1366 : string) (dtb_u_u1367 : t_CliOpts) (dtb_u_u1368 : int) -> (Obj.repr ((fun dtb_u_u1373 -> (let dtb_u_u1376 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1356) dtb_u_u1358) dtb_u_u1359) dtb_u_u1365) dtb_u_u1366) dtb_u_u1373) in (match dtb_u_u1376 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1377) -> (((((v_printDiag_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1367) dtb_u_u1377) dtb_u_u1373)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1378) -> (let dtb_u_u1379 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1366)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1378)) in (if (dtb_u_u1368 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1366) dtb_u_u1379) dtb_u_u1367) dtb_u_u1373) else (let dtb_u_u1387 = (((v_applyFixableWarnings_u_udirect dtb_u_u1356) dtb_u_u1379) dtb_u_u1373) in (let dtb_u_u1388 = dtb_u_u1387 in (match dtb_u_u1388 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1389) -> (match dtb_u_u1389 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1390; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1391 } -> (if (dtb_u_u1390 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1366) dtb_u_u1379) dtb_u_u1367) dtb_u_u1373) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1358) dtb_u_u1359) dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) (dtb_u_u1368 - 1)) dtb_u_u1373))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1392) -> (((((v_printDiag_u_udirect dtb_u_u1356) dtb_u_u1357) dtb_u_u1367) dtb_u_u1392) dtb_u_u1373)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1495 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1376 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1376 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1377) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1377) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1378) -> (let dtb_u_u1379 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1378)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1379) o) _u_ueffTok) else (let dtb_u_u1387 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1379) _u_ueffTok) in (let dtb_u_u1388 = dtb_u_u1387 in (match dtb_u_u1388 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1389) -> (match dtb_u_u1389 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1390; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1391 } -> (if (dtb_u_u1390 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1379) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1392) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1392) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1484 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1393 : string) (dtb_u_u1394 : string) (dtb_u_u1395 : string) (dtb_u_u1396 : string) (dtb_u_u1402 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1403 : string) (dtb_u_u1404 : t_CliOpts) -> (if (dtb_u_u1404).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1393) dtb_u_u1394) dtb_u_u1395) dtb_u_u1396) dtb_u_u1402) dtb_u_u1403) dtb_u_u1404) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1409 -> (let dtb_u_u1412 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1393) dtb_u_u1395) dtb_u_u1396) dtb_u_u1402) dtb_u_u1403) dtb_u_u1409) in (match dtb_u_u1412 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1413) -> (((((v_printDiag_u_udirect dtb_u_u1393) dtb_u_u1394) dtb_u_u1404) dtb_u_u1413) dtb_u_u1409)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1414) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1393) dtb_u_u1394) dtb_u_u1403) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1403)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1414))) dtb_u_u1404) dtb_u_u1409)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1484 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1412 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1412 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1413) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1413) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1414) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1414))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1384 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1415 : string) (dtb_u_u1416 : string) (dtb_u_u1417 : string) (dtb_u_u1418 : string) (dtb_u_u1424 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1425 : string Core.t_List) (dtb_u_u1426 : int) (dtb_u_u1427 : t_CliOpts) -> (match dtb_u_u1425 with
  | Core.C_List__x58__x58_ (dtb_u_u1428, dtb_u_u1429) -> (Obj.repr ((fun dtb_u_u1434 -> (let dtb_u_u1437 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1415) dtb_u_u1416) dtb_u_u1417) dtb_u_u1418) dtb_u_u1424) dtb_u_u1428) dtb_u_u1427) dtb_u_u1434) in (let dtb_u_u1438 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1437) > dtb_u_u1426) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1437) else dtb_u_u1426) in (((((((((v_checkTestSources_u_udirect dtb_u_u1415) dtb_u_u1416) dtb_u_u1417) dtb_u_u1418) dtb_u_u1424) dtb_u_u1429) dtb_u_u1438) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1437)) dtb_u_u1434))))))
  | Core.C_List_Nil -> (let dtb_u_u1440 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1426; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1427 } in (Obj.repr ((fun dtb_u_u1441 -> dtb_u_u1440))))
  | _ -> failwith "DT: impossible branch"
))
# 1384 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string Core.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u1428, dtb_u_u1429) -> (let dtb_u_u1437 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1428) mc3) _u_ueffTok) in (let dtb_u_u1438 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1437) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1437) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1429) dtb_u_u1438) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1437)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u1440 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1440)
  | _ -> failwith "DT: impossible branch"
))

# 1392 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1442 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1445 : string) (dtb_u_u1451 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1452 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1457 -> (let dtb_u_u1460 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1442) dtb_u_u1444) dtb_u_u1451) dtb_u_u1457) in (match dtb_u_u1460 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1461) -> (((((v_printDiag_u_udirect dtb_u_u1442) dtb_u_u1443) dtb_u_u1452) dtb_u_u1461) dtb_u_u1457)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1462) -> (let dtb_u_u1470 = (((v_collectCheckTestSources_u_udirect dtb_u_u1442) dtb_u_u1451) dtb_u_u1457) in (let dtb_u_u1471 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1452).f_CliOpts_optRelease) dtb_u_u1462) in (((((((((v_checkTestSources_u_udirect dtb_u_u1442) dtb_u_u1443) dtb_u_u1444) dtb_u_u1445) dtb_u_u1471) dtb_u_u1470) 0) dtb_u_u1452) dtb_u_u1457)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1392 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1460 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1460 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1461) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1461) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1462) -> (let dtb_u_u1470 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1471 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1462) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1471) dtb_u_u1470) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1525 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1472 : string) (dtb_u_u1473 : string) (dtb_u_u1474 : string) (dtb_u_u1475 : string) (dtb_u_u1481 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1482 : string) (dtb_u_u1483 : t_CliOpts) (dtb_u_u1484 : int) -> (Obj.repr ((fun dtb_u_u1489 -> (let dtb_u_u1492 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1472) dtb_u_u1474) dtb_u_u1475) dtb_u_u1481) dtb_u_u1482) dtb_u_u1489) in (match dtb_u_u1492 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1472) dtb_u_u1473) dtb_u_u1474) dtb_u_u1475) dtb_u_u1481) dtb_u_u1482) dtb_u_u1483) dtb_u_u1493) dtb_u_u1489)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1494) -> (let dtb_u_u1495 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1482)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1494)) in (if (dtb_u_u1484 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1472) dtb_u_u1473) dtb_u_u1482) dtb_u_u1495) dtb_u_u1483) dtb_u_u1489) else (let dtb_u_u1503 = (((v_applyFixableWarnings_u_udirect dtb_u_u1472) dtb_u_u1495) dtb_u_u1489) in (let dtb_u_u1504 = dtb_u_u1503 in (match dtb_u_u1504 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1505) -> (match dtb_u_u1505 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1506; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1507 } -> (if (dtb_u_u1506 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1472) dtb_u_u1473) dtb_u_u1482) dtb_u_u1495) dtb_u_u1483) dtb_u_u1489) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1472) dtb_u_u1473) dtb_u_u1474) dtb_u_u1475) dtb_u_u1481) dtb_u_u1482) dtb_u_u1483) (dtb_u_u1484 - 1)) dtb_u_u1489))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508) -> (((((v_printDiag_u_udirect dtb_u_u1472) dtb_u_u1473) dtb_u_u1483) dtb_u_u1508) dtb_u_u1489)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1525 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1492 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1492 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1493) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1494) -> (let dtb_u_u1495 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1494)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1495) o) _u_ueffTok) else (let dtb_u_u1503 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1495) _u_ueffTok) in (let dtb_u_u1504 = dtb_u_u1503 in (match dtb_u_u1504 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1505) -> (match dtb_u_u1505 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1506; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1507 } -> (if (dtb_u_u1506 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1495) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1508) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1514 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1509 : string) (dtb_u_u1510 : string) (dtb_u_u1511 : string) (dtb_u_u1512 : string) (dtb_u_u1518 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1519 : string) (dtb_u_u1520 : t_CliOpts) -> (if (dtb_u_u1520).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1509) dtb_u_u1510) dtb_u_u1511) dtb_u_u1512) dtb_u_u1518) dtb_u_u1519) dtb_u_u1520) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1525 -> (let dtb_u_u1528 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1509) dtb_u_u1511) dtb_u_u1512) dtb_u_u1518) dtb_u_u1519) dtb_u_u1525) in (match dtb_u_u1528 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1509) dtb_u_u1510) dtb_u_u1511) dtb_u_u1512) dtb_u_u1518) dtb_u_u1519) dtb_u_u1520) dtb_u_u1529) dtb_u_u1525)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1530) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1509) dtb_u_u1510) dtb_u_u1519) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1519)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1530))) dtb_u_u1520) dtb_u_u1525)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1514 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1528 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1528 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1529) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1530) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1530))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1450 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1531 : string) (dtb_u_u1532 : string) (dtb_u_u1533 : string) (dtb_u_u1534 : string) (dtb_u_u1540 : string) (dtb_u_u1541 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1546 -> (let dtb_u_u1549 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1531) dtb_u_u1533) dtb_u_u1540) dtb_u_u1546) in (match dtb_u_u1549 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1550) -> (((((v_printDiag_u_udirect dtb_u_u1531) dtb_u_u1532) dtb_u_u1541) dtb_u_u1550) dtb_u_u1546)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1551) -> (let dtb_u_u1552 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1541).f_CliOpts_optRelease) dtb_u_u1551) in (let dtb_u_u1553 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1552)) dtb_u_u1541) in (let dtb_u_u1561 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1531) dtb_u_u1533) dtb_u_u1534) dtb_u_u1552) dtb_u_u1540) dtb_u_u1546) in (if dtb_u_u1561 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1531) dtb_u_u1532) dtb_u_u1533) dtb_u_u1534) dtb_u_u1552) dtb_u_u1540) dtb_u_u1553) dtb_u_u1546) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1531) dtb_u_u1532) dtb_u_u1533) dtb_u_u1534) dtb_u_u1552) dtb_u_u1540) dtb_u_u1553) dtb_u_u1546)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1450 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1549 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1549 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1550) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1550) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1551) -> (let dtb_u_u1552 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1551) in (let dtb_u_u1553 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1552)) o) in (let dtb_u_u1561 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1552) path) _u_ueffTok) in (if dtb_u_u1561 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1552) path) dtb_u_u1553) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1552) path) dtb_u_u1553) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1886 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1897 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1567 : string) (dtb_u_u1568 : string) (dtb_u_u1569 : string) (dtb_u_u1574 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1575 : t_CliOpts) (dtb_u_u1576 : string) (dtb_u_u1577 : int) -> (let dtb_u_u1578 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1574) in (let dtb_u_u1579 = (if (if (dtb_u_u1575).f_CliOpts_optShowWarnings then true else (dtb_u_u1575).f_CliOpts_optDenyWarnings) then dtb_u_u1578 else Core.C_List_Nil) in (Obj.repr ((fun dtb_u_u1584 -> (let dtb_u_u1587 = ((((((v_printDiagList_u_udirect dtb_u_u1567) dtb_u_u1568) dtb_u_u1575) "") dtb_u_u1579) dtb_u_u1584) in (if (if (dtb_u_u1575).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1578) > 0) else false) then (let dtb_u_u1595 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1567) dtb_u_u1576) dtb_u_u1584) in (let dtb_u_u1597 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1587) } in dtb_u_u1597)) else (let dtb_u_u1600 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1577; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1587) } in dtb_u_u1600)))))))))

# 1897 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1578 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1579 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1578 else Core.C_List_Nil) in (let dtb_u_u1587 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1579) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1578) > 0) else false) then (let dtb_u_u1595 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1597 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1587) } in dtb_u_u1597)) else (let dtb_u_u1600 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1587) } in dtb_u_u1600))))))

# 855 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1602 : string) (dtb_u_u1603 : string) (dtb_u_u1604 : string) (dtb_u_u1605 : string) (dtb_u_u1606 : string) (dtb_u_u1613 : bool) (dtb_u_u1614 : string) (dtb_u_u1615 : string) (dtb_u_u1616 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1621 -> (let dtb_u_u1624 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1602) dtb_u_u1605) dtb_u_u1614) dtb_u_u1621) in (match dtb_u_u1624 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1625) -> (((((v_printDiag_u_udirect dtb_u_u1602) dtb_u_u1603) dtb_u_u1616) dtb_u_u1625) dtb_u_u1621)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1626) -> (let dtb_u_u1627 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1616).f_CliOpts_optRelease) dtb_u_u1626) in (let dtb_u_u1628 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1627)) dtb_u_u1616) in (let dtb_u_u1636 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1602) dtb_u_u1603) dtb_u_u1604) dtb_u_u1605) dtb_u_u1606) dtb_u_u1627) dtb_u_u1614) dtb_u_u1613) dtb_u_u1615) (dtb_u_u1616).f_CliOpts_optTarget) dtb_u_u1621) in (match dtb_u_u1636 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637) -> (((((v_printDiag_u_udirect dtb_u_u1602) dtb_u_u1603) dtb_u_u1628) dtb_u_u1637) dtb_u_u1621)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1638) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1602) dtb_u_u1603) dtb_u_u1606) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1638)) dtb_u_u1628) dtb_u_u1615) 0) dtb_u_u1621)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 855 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1624 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1624 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1625) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1625) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1626) -> (let dtb_u_u1627 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1626) in (let dtb_u_u1628 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1627)) o) in (let dtb_u_u1636 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1627) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1636 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1628) dtb_u_u1637) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1638) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1638)) dtb_u_u1628) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 871 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1639 : string) (dtb_u_u1640 : string) (dtb_u_u1641 : string) (dtb_u_u1642 : string) (dtb_u_u1643 : string) (dtb_u_u1650 : bool) (dtb_u_u1651 : string) (dtb_u_u1652 : string) (dtb_u_u1653 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1658 -> (let dtb_u_u1661 = (((((v_executablePackage_u_udirect dtb_u_u1639) dtb_u_u1642) "compile") dtb_u_u1651) dtb_u_u1658) in (match dtb_u_u1661 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1662) -> (((((v_printDiag_u_udirect dtb_u_u1639) dtb_u_u1640) dtb_u_u1653) dtb_u_u1662) dtb_u_u1658)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1663) -> (let dtb_u_u1664 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1663))) dtb_u_u1653) in (let dtb_u_u1672 = (((((v_appContextEff_u_udirect dtb_u_u1639) dtb_u_u1642) (dtb_u_u1653).f_CliOpts_optRelease) dtb_u_u1663) dtb_u_u1658) in (match dtb_u_u1672 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1673) -> (((((v_printDiag_u_udirect dtb_u_u1639) dtb_u_u1640) dtb_u_u1664) dtb_u_u1673) dtb_u_u1658)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1674) -> (let dtb_u_u1682 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1639) dtb_u_u1640) dtb_u_u1641) dtb_u_u1642) dtb_u_u1643) dtb_u_u1674) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1663)) dtb_u_u1650) dtb_u_u1652) (dtb_u_u1653).f_CliOpts_optTarget) dtb_u_u1658) in (match dtb_u_u1682 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1683) -> (((((v_printDiag_u_udirect dtb_u_u1639) dtb_u_u1640) dtb_u_u1664) dtb_u_u1683) dtb_u_u1658)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1684) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1639) dtb_u_u1640) dtb_u_u1643) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1684)) dtb_u_u1664) dtb_u_u1652) 0) dtb_u_u1658)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 871 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1661 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1661 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1662) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1662) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1663) -> (let dtb_u_u1664 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1663))) o) in (let dtb_u_u1672 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1663) _u_ueffTok) in (match dtb_u_u1672 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1673) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1664) dtb_u_u1673) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1674) -> (let dtb_u_u1682 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1674) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1663)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1682 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1683) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1664) dtb_u_u1683) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1684) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1684)) dtb_u_u1664) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 830 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1685 : string) (dtb_u_u1686 : string) (dtb_u_u1687 : string) (dtb_u_u1688 : string) (dtb_u_u1689 : string) (dtb_u_u1696 : bool) (dtb_u_u1697 : string) (dtb_u_u1698 : string) (dtb_u_u1699 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1704 -> (let dtb_u_u1707 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1685) dtb_u_u1697) dtb_u_u1704) in (if dtb_u_u1707 then (let dtb_u_u1715 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1685) dtb_u_u1697) dtb_u_u1704) in (if dtb_u_u1715 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1685) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1699) dtb_u_u1704) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1685) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1699) dtb_u_u1704))) else (((v_withOpts_u_udirect dtb_u_u1699) ((v_dtPathErr dtb_u_u1686) dtb_u_u1697)) dtb_u_u1704)))))))

# 830 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1707 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1707 then (let dtb_u_u1715 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1715 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 823 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__332) dtb__333) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 823 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1732) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1733) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1732) dtb_u_u1733) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 797 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | Core.C_List__x58__x58_ (dtb__334, dtb__335) -> (if (dtb__334 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__335) o) else (if (dtb__334 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__335) (v_markRelease o)) else (if (dtb__334 = "--target") then (match dtb__335 with
  | Core.C_List__x58__x58_ (dtb__336, dtb__337) -> (if (v_isKnownTarget dtb__336) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__337) ((v_markTarget dtb__336) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__334) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__334)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__334))) outDir) dtb__335) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__334))) dtb__335) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__334) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__334)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__334))) outDir) dtb__335) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__334))) dtb__335) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 797 "app/Vunac/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1751 = args in (match dtb_u_u1751 with
  | Core.C_List__x58__x58_ (dtb_u_u1752, dtb_u_u1753) -> (if (dtb_u_u1752 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1753) o) _u_ueffTok) else (if (dtb_u_u1752 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1753) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1752 = "--target") then (match dtb_u_u1753 with
  | Core.C_List__x58__x58_ (dtb_u_u1754, dtb_u_u1755) -> (if (v_isKnownTarget dtb_u_u1754) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1755) ((v_markTarget dtb_u_u1754) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1752) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1752)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1752))) outDir) dtb_u_u1753) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1756) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1752))) dtb_u_u1753) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1757) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1752) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1752)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1752))) outDir) dtb_u_u1753) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1758) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1752))) dtb_u_u1753) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1759) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 794 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 794 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1724 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1774 : string) (dtb_u_u1775 : string) (dtb_u_u1776 : string) (dtb_u_u1777 : string) (dtb_u_u1783 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1784 : string) (dtb_u_u1785 : string) (dtb_u_u1786 : bool) (dtb_u_u1787 : bool) (dtb_u_u1788 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1789 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1790 : t_CliOpts) -> (let dtb_u_u1791 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1789) in (let dtb_u_u1792 = (dtb_u_u1784 = "native") in (let dtb_u_u1793 = (((v_buildOutDir dtb_u_u1787) dtb_u_u1788) dtb_u_u1789) in (let dtb_u_u1794 = (dtb_u_u1793 ^ "/build.sh") in (let dtb_u_u1795 = (if dtb_u_u1792 then dtb_u_u1794 else (dtb_u_u1793 ^ "/main.wat")) in (let dtb_u_u1796 = (if dtb_u_u1792 then (String.concat "" [dtb_u_u1793; "/bin/"; dtb_u_u1791]) else (dtb_u_u1793 ^ "/main.wasm")) in (Obj.repr ((fun dtb_u_u1801 -> (let dtb_u_u1804 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1774) dtb_u_u1776) dtb_u_u1777) dtb_u_u1783) dtb_u_u1784) dtb_u_u1785) true) dtb_u_u1793) dtb_u_u1801) in (match dtb_u_u1804 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1805) -> (((((v_printDiag_u_udirect dtb_u_u1774) dtb_u_u1775) dtb_u_u1790) dtb_u_u1805) dtb_u_u1801)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1806) -> (let dtb_u_u1807 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1806) in (let dtb_u_u1808 = (if dtb_u_u1792 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1791) dtb_u_u1807) else (v_wasmBuildScript (dtb_u_u1790).f_CliOpts_optWasmOpt)) in (let dtb_u_u1816 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1774) dtb_u_u1776) dtb_u_u1777) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1789)) dtb_u_u1801) in (let dtb_u_u1824 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1774) (dtb_u_u1793 ^ "/build-id")) (dtb_u_u1816 ^ "\n")) dtb_u_u1801) in (let dtb_u_u1832 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1774) dtb_u_u1794) dtb_u_u1808) dtb_u_u1801) in (let dtb_u_u1838 = Obj.obj ((if dtb_u_u1786 then (Obj.repr ((fun dtb_u_u1844 -> (let dtb_u_u1847 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1775) (String.concat "" ["wrote "; dtb_u_u1795; "\n"])) dtb_u_u1844) in (let dtb_u_u1849 = 0 in dtb_u_u1849))))) else (Obj.repr ((fun dtb_u_u1855 -> (let dtb_u_u1856 = Obj.obj ((if dtb_u_u1792 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1774) dtb_u_u1777) (dtb_u_u1793 ^ "/bin")) else (let dtb_u_u1859 = 0 in (Obj.repr ((fun dtb_u_u1860 -> dtb_u_u1859)))))) in (let dtb_u_u1861 = (dtb_u_u1856 dtb_u_u1855) in (let dtb_u_u1869 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1777) dtb_u_u1793) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u1855) in (if (dtb_u_u1869 = 0) then (let dtb_u_u1877 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1775) (String.concat "" ["wrote "; dtb_u_u1796; "\n"])) dtb_u_u1855) in (let dtb_u_u1879 = 0 in dtb_u_u1879)) else (let dtb_u_u1888 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1775) (if dtb_u_u1792 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1869); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1869); "\n"]))) dtb_u_u1855) in (let dtb_u_u1890 = 1 in dtb_u_u1890))))))))))) in (let dtb_u_u1892 = (dtb_u_u1838 dtb_u_u1801) in (if (dtb_u_u1892 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1774) dtb_u_u1775) dtb_u_u1777) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1806)) dtb_u_u1790) dtb_u_u1793) 0) dtb_u_u1801) else (let dtb_u_u1894 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1790 } in dtb_u_u1894)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1724 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1791 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1792 = (target = "native") in (let dtb_u_u1793 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1794 = (dtb_u_u1793 ^ "/build.sh") in (let dtb_u_u1795 = (if dtb_u_u1792 then dtb_u_u1794 else (dtb_u_u1793 ^ "/main.wat")) in (let dtb_u_u1796 = (if dtb_u_u1792 then (String.concat "" [dtb_u_u1793; "/bin/"; dtb_u_u1791]) else (dtb_u_u1793 ^ "/main.wasm")) in (let dtb_u_u1804 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) entry) true) dtb_u_u1793) _u_ueffTok) in (match dtb_u_u1804 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1805) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1805) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1806) -> (let dtb_u_u1807 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1806) in (let dtb_u_u1808 = (if dtb_u_u1792 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1791) dtb_u_u1807) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1816 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1824 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1793 ^ "/build-id")) (dtb_u_u1816 ^ "\n")) _u_ueffTok) in (let dtb_u_u1832 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1794) dtb_u_u1808) _u_ueffTok) in (let dtb_u_u1838 = Obj.obj ((if noCompile then (Obj.repr ((fun dtb_u_u1844 -> (let dtb_u_u1847 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1795; "\n"])) dtb_u_u1844) in (let dtb_u_u1849 = 0 in dtb_u_u1849))))) else (Obj.repr ((fun dtb_u_u1855 -> (let dtb_u_u1856 = Obj.obj ((if dtb_u_u1792 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1793 ^ "/bin")) else (let dtb_u_u1859 = 0 in (Obj.repr ((fun dtb_u_u1860 -> dtb_u_u1859)))))) in (let dtb_u_u1861 = (dtb_u_u1856 dtb_u_u1855) in (let dtb_u_u1869 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1793) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u1855) in (if (dtb_u_u1869 = 0) then (let dtb_u_u1877 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1796; "\n"])) dtb_u_u1855) in (let dtb_u_u1879 = 0 in dtb_u_u1879)) else (let dtb_u_u1888 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1792 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1869); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1869); "\n"]))) dtb_u_u1855) in (let dtb_u_u1890 = 1 in dtb_u_u1890))))))))))) in (let dtb_u_u1892 = (dtb_u_u1838 _u_ueffTok) in (if (dtb_u_u1892 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1806)) o) dtb_u_u1793) 0) _u_ueffTok) else (let dtb_u_u1894 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1894)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1765 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1896 : string) (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1900 : string) (dtb_u_u1907 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1908 : string) (dtb_u_u1909 : bool) (dtb_u_u1910 : bool) (dtb_u_u1911 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1912 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1913 : t_CliOpts) -> (let dtb_u_u1914 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1912) in (Obj.repr ((fun dtb_u_u1919 -> (let dtb_u_u1922 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1896) dtb_u_u1908) dtb_u_u1919) in (if dtb_u_u1922 then (let dtb_u_u1923 = (((v_buildOutDir dtb_u_u1910) dtb_u_u1911) dtb_u_u1912) in (if dtb_u_u1909 then (let dtb_u_u1931 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1907) dtb_u_u1908) true) dtb_u_u1923) dtb_u_u1919) in (match dtb_u_u1931 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1932) -> (((((v_printDiag_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1913) dtb_u_u1932) dtb_u_u1919)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1933) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1900) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1933)) dtb_u_u1913) dtb_u_u1923) 0) dtb_u_u1919)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1934 = (String.concat "" [dtb_u_u1923; "/bin/"; dtb_u_u1914]) in (let dtb_u_u1942 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u1896) dtb_u_u1899) dtb_u_u1923) dtb_u_u1907) dtb_u_u1908) dtb_u_u1934) dtb_u_u1919) in (if dtb_u_u1942 then (let dtb_u_u1950 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1897) (String.concat "" ["up to date: "; dtb_u_u1934; "\n"])) dtb_u_u1919) in (let dtb_u_u1952 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1913 } in dtb_u_u1952)) else (let dtb_u_u1961 = ((((v_cleanOutDir_u_udirect dtb_u_u1896) dtb_u_u1911) dtb_u_u1923) dtb_u_u1919) in (let dtb_u_u1969 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1907) dtb_u_u1908) true) dtb_u_u1923) dtb_u_u1919) in (match dtb_u_u1969 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1970) -> (((((v_printDiag_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1913) dtb_u_u1970) dtb_u_u1919)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1971) -> (let dtb_u_u1979 = ((((((((((v_buildLinked_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1899) dtb_u_u1900) dtb_u_u1907) dtb_u_u1908) dtb_u_u1923) dtb_u_u1914) dtb_u_u1913) dtb_u_u1919) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1979) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1900) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1971)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1979)) dtb_u_u1923) 0) dtb_u_u1919) else (let dtb_u_u1981 = dtb_u_u1979 in dtb_u_u1981)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1990 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1896) dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) (dtb_u_u1913).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u1912) dtb_u_u1919) in (match dtb_u_u1990 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1991) -> (((((v_printDiag_u_udirect dtb_u_u1896) dtb_u_u1897) dtb_u_u1913) dtb_u_u1991) dtb_u_u1919)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1992) -> (let dtb_u_u2000 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1897) (String.concat "" ["skipped (library): "; dtb_u_u1914; "\n"])) dtb_u_u1919) in (let dtb_u_u2002 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1913 } in dtb_u_u2002))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1765 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1914 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1922 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1922 then (let dtb_u_u1923 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1931 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1923) _u_ueffTok) in (match dtb_u_u1931 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1932) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1932) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1933) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1933)) o) dtb_u_u1923) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1934 = (String.concat "" [dtb_u_u1923; "/bin/"; dtb_u_u1914]) in (let dtb_u_u1942 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1923) ctx) entry) dtb_u_u1934) _u_ueffTok) in (if dtb_u_u1942 then (let dtb_u_u1950 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1934; "\n"])) _u_ueffTok) in (let dtb_u_u1952 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1952)) else (let dtb_u_u1961 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1923) _u_ueffTok) in (let dtb_u_u1969 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1923) _u_ueffTok) in (match dtb_u_u1969 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1970) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1970) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1971) -> (let dtb_u_u1979 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1923) dtb_u_u1914) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1979) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1971)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1979)) dtb_u_u1923) 0) _u_ueffTok) else (let dtb_u_u1981 = dtb_u_u1979 in dtb_u_u1981)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1990 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u1990 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1991) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1991) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1992) -> (let dtb_u_u2000 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1914; "\n"])) _u_ueffTok) in (let dtb_u_u2002 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2002))
  | _ -> failwith "DT: impossible branch"
))))))

# 1819 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2004 : string) (dtb_u_u2005 : string) (dtb_u_u2006 : string) (dtb_u_u2007 : string) (dtb_u_u2008 : string) (dtb_u_u2015 : bool) (dtb_u_u2016 : bool) (dtb_u_u2017 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2018 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2019 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2020 : t_CliOpts) -> (let dtb_u_u2021 = ((v_buildEntry dtb_u_u2018) dtb_u_u2019) in (Obj.repr ((fun dtb_u_u2026 -> (let dtb_u_u2027 = Obj.obj ((match dtb_u_u2018 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2030 = true in (Obj.repr ((fun dtb_u_u2031 -> dtb_u_u2030))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2032) -> ((B_dEffect_dFs.v_fsFileExists dtb_u_u2004) dtb_u_u2021)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2033 = (dtb_u_u2027 dtb_u_u2026) in (if dtb_u_u2033 then (let dtb_u_u2041 = (((((v_appContextEff_u_udirect dtb_u_u2004) dtb_u_u2007) (dtb_u_u2020).f_CliOpts_optRelease) dtb_u_u2019) dtb_u_u2026) in (match dtb_u_u2041 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2042) -> (((((v_printDiag_u_udirect dtb_u_u2004) dtb_u_u2005) dtb_u_u2020) dtb_u_u2042) dtb_u_u2026)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2043) -> (if ((dtb_u_u2020).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2004) dtb_u_u2005) dtb_u_u2007) dtb_u_u2008) dtb_u_u2043) "wasm") dtb_u_u2021) dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2019) dtb_u_u2020) dtb_u_u2026) else (if ((dtb_u_u2020).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2004) dtb_u_u2005) dtb_u_u2007) dtb_u_u2008) dtb_u_u2043) "native") dtb_u_u2021) dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2019) dtb_u_u2020) dtb_u_u2026) else (((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2004) dtb_u_u2005) dtb_u_u2006) dtb_u_u2007) dtb_u_u2008) dtb_u_u2043) dtb_u_u2021) dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2019) dtb_u_u2020) dtb_u_u2026)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect dtb_u_u2020) ((v_printErr dtb_u_u2005) ("no such entry file: " ^ dtb_u_u2021))) dtb_u_u2026)))))))))

# 1819 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2021 = ((v_buildEntry entryM) pkg) in (let dtb_u_u2027 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2030 = true in (Obj.repr ((fun dtb_u_u2031 -> dtb_u_u2030))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2032) -> ((B_dEffect_dFs.v_fsFileExists nFs) dtb_u_u2021)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2033 = (dtb_u_u2027 _u_ueffTok) in (if dtb_u_u2033 then (let dtb_u_u2041 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2041 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2042) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2042) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2043) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2043) "wasm") dtb_u_u2021) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2043) "native") dtb_u_u2021) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2043) dtb_u_u2021) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect o) ((v_printErr nConsole) ("no such entry file: " ^ dtb_u_u2021))) _u_ueffTok))))))

# 1810 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2044 : string) (dtb_u_u2045 : string) (dtb_u_u2046 : string) (dtb_u_u2047 : string) (dtb_u_u2048 : string) (dtb_u_u2055 : bool) (dtb_u_u2056 : bool) (dtb_u_u2057 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2058 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2059 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2060 : t_CliOpts) -> (if (dtb_u_u2060).f_CliOpts_optExplain then (Obj.repr ((fun dtb_u_u2065 -> (let dtb_u_u2066 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2060).f_CliOpts_optDiagFormat) then (let dtb_u_u2069 = 0 in (Obj.repr ((fun dtb_u_u2070 -> dtb_u_u2069)))) else ((((((v_printExplainEff dtb_u_u2044) dtb_u_u2045) dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2059))) in (let dtb_u_u2071 = (dtb_u_u2066 dtb_u_u2065) in ((((((((((((v_buildOneGo_u_udirect dtb_u_u2044) dtb_u_u2045) dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2060) dtb_u_u2065)))))) else (((((((((((v_buildOneGo dtb_u_u2044) dtb_u_u2045) dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2060)))

# 1810 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2066 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2069 = 0 in (Obj.repr ((fun dtb_u_u2070 -> dtb_u_u2069)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2071 = (dtb_u_u2066 _u_ueffTok) in ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok))) else ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok)))

# 1689 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2072 : string) (dtb_u_u2073 : string) (dtb_u_u2074 : string) (dtb_u_u2075 : string) (dtb_u_u2076 : string) (dtb_u_u2083 : bool) (dtb_u_u2084 : bool) (dtb_u_u2085 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2086 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2087 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2088 : int) (dtb_u_u2089 : t_CliOpts) -> (match dtb_u_u2087 with
  | Core.C_List__x58__x58_ (dtb_u_u2090, dtb_u_u2091) -> (Obj.repr ((fun dtb_u_u2096 -> (let dtb_u_u2099 = ((((((((((((v_buildOne_u_udirect dtb_u_u2072) dtb_u_u2073) dtb_u_u2074) dtb_u_u2075) dtb_u_u2076) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2086) dtb_u_u2090) dtb_u_u2089) dtb_u_u2096) in (let dtb_u_u2100 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2099) > dtb_u_u2088) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2099) else dtb_u_u2088) in (((((((((((((v_buildTargets_u_udirect dtb_u_u2072) dtb_u_u2073) dtb_u_u2074) dtb_u_u2075) dtb_u_u2076) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2086) dtb_u_u2091) dtb_u_u2100) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2099)) dtb_u_u2096))))))
  | Core.C_List_Nil -> (let dtb_u_u2102 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2088; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2089 } in (Obj.repr ((fun dtb_u_u2103 -> dtb_u_u2102))))
  | _ -> failwith "DT: impossible branch"
))
# 1689 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc5 : int) (mc6 : t_CliOpts) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u2090, dtb_u_u2091) -> (let dtb_u_u2099 = ((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2090) mc6) _u_ueffTok) in (let dtb_u_u2100 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2099) > mc5) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2099) else mc5) in (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2091) dtb_u_u2100) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2099)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u2102 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } in dtb_u_u2102)
  | _ -> failwith "DT: impossible branch"
))

# 1635 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2104 : string) (dtb_u_u2105 : string) (dtb_u_u2106 : string) (dtb_u_u2107 : string) (dtb_u_u2108 : string) (dtb_u_u2115 : bool) (dtb_u_u2116 : string) (dtb_u_u2117 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2118 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2119 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2120 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2125 -> (let dtb_u_u2128 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2104) dtb_u_u2107) dtb_u_u2116) dtb_u_u2125) in (match dtb_u_u2128 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2129) -> (((((v_printDiag_u_udirect dtb_u_u2104) dtb_u_u2105) dtb_u_u2120) dtb_u_u2129) dtb_u_u2125)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2130) -> (let dtb_u_u2136 = Obj.obj ((match dtb_u_u2119 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2138) -> (let dtb_u_u2140 = false in (Obj.repr ((fun dtb_u_u2141 -> dtb_u_u2140))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage dtb_u_u2104) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2130))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2142 = (dtb_u_u2136 dtb_u_u2125) in (if dtb_u_u2142 then (((v_withOpts_u_udirect dtb_u_u2120) ((v_printErr dtb_u_u2105) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2130)))) dtb_u_u2125) else (match ((v_selectBuildTargets dtb_u_u2118) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2130)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2143) -> (((((v_printDiag_u_udirect dtb_u_u2104) dtb_u_u2105) dtb_u_u2120) dtb_u_u2143) dtb_u_u2125)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2144) -> (((((((((((((v_buildTargets_u_udirect dtb_u_u2104) dtb_u_u2105) dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2115) (v_workspaceMultiOut dtb_u_u2130)) dtb_u_u2117) dtb_u_u2119) dtb_u_u2144) 0) dtb_u_u2120) dtb_u_u2125)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1635 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2128 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2128 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2129) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2129) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2130) -> (let dtb_u_u2136 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2138) -> (let dtb_u_u2140 = false in (Obj.repr ((fun dtb_u_u2141 -> dtb_u_u2140))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2130))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2142 = (dtb_u_u2136 _u_ueffTok) in (if dtb_u_u2142 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2130)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2130)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2143) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2143) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2144) -> (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2130)) outM) entryM) dtb_u_u2144) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1570 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut19 = args in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__410, dtb__411) -> (if (dtb__410 = "--no-compile") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb__411) o) else (if (dtb__410 = "--explain") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__411) (v_markExplain o)) else (if (dtb__410 = "--release") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__411) (v_markRelease o)) else (if (dtb__410 = "--wasm-opt") then (match dtb__411 with
  | Core.C_List__x58__x58_ (dtb__412, dtb__413) -> (if ((B_dData_dString.v_startsWith "-") dtb__412) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__412)) else (match (v_parseWasmOptLevel dtb__412) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__414) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__413) ((v_markWasmOpt dtb__414) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__410 = "--target") then (match dtb__411 with
  | Core.C_List__x58__x58_ (dtb__415, dtb__416) -> (if (v_isKnownTarget dtb__415) then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__416) ((v_markTarget dtb__415) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__410) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__410)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__410))) pkg) entry) dtb__411) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__417) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__410 = "--out") then (match dtb__411 with
  | Core.C_List__x58__x58_ (dtb__418, dtb__419) -> (if ((B_dData_dString.v_startsWith "-") dtb__418) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__418)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__418))) dir) pkg) entry) dtb__419) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__420) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__410 = "--entry") then (match dtb__411 with
  | Core.C_List__x58__x58_ (dtb__421, dtb__422) -> (if ((B_dData_dString.v_startsWith "-") dtb__421) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__421)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb__421))) dtb__422) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__423) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__410 = "--package") then (match dtb__411 with
  | Core.C_List__x58__x58_ (dtb__424, dtb__425) -> (if ((B_dData_dString.v_startsWith "-") dtb__424) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__424)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__424))) entry) dtb__425) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__426) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__410) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__410)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__410))) pkg) entry) dtb__411) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__427) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))))))))))
  | Core.C_List_Nil -> (((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1570 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2164 = args in (match dtb_u_u2164 with
  | Core.C_List__x58__x58_ (dtb_u_u2165, dtb_u_u2166) -> (if (dtb_u_u2165 = "--no-compile") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb_u_u2166) o) _u_ueffTok) else (if (dtb_u_u2165 = "--explain") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2166) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2165 = "--release") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2166) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2165 = "--wasm-opt") then (match dtb_u_u2166 with
  | Core.C_List__x58__x58_ (dtb_u_u2167, dtb_u_u2168) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2167) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2167)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2167) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2169) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2168) ((v_markWasmOpt dtb_u_u2169) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2165 = "--target") then (match dtb_u_u2166 with
  | Core.C_List__x58__x58_ (dtb_u_u2170, dtb_u_u2171) -> (if (v_isKnownTarget dtb_u_u2170) then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2171) ((v_markTarget dtb_u_u2170) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2165) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2165)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2165))) pkg) entry) dtb_u_u2166) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2172) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2165 = "--out") then (match dtb_u_u2166 with
  | Core.C_List__x58__x58_ (dtb_u_u2173, dtb_u_u2174) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2173) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2173)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2173))) dir) pkg) entry) dtb_u_u2174) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2175) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2165 = "--entry") then (match dtb_u_u2166 with
  | Core.C_List__x58__x58_ (dtb_u_u2176, dtb_u_u2177) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2176) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2176)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2176))) dtb_u_u2177) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2178) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2165 = "--package") then (match dtb_u_u2166 with
  | Core.C_List__x58__x58_ (dtb_u_u2179, dtb_u_u2180) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2179) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2179)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2179))) entry) dtb_u_u2180) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2181) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2165) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2165)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2165))) pkg) entry) dtb_u_u2166) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2182) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | Core.C_List_Nil -> ((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1567 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1567 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1917 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__428, dtb__429) -> (if (dtb__428 = "--lang") then (match dtb__429 with
  | Core.C_List__x58__x58_ (dtb__430, dtb__431) -> (((v_stripLangGo dtb__431) mc1) dtb__430)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__428) then (((v_stripLangGo dtb__429) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__428) - 7))) dtb__428)) else (((v_stripLangGo dtb__429) (Core.C_List__x58__x58_ (dtb__428, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1913 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string Core.t_List) -> (((v_stripLangGo args) Core.C_List_Nil) "en"))

# 1930 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__432, dtb__433) -> (if (if (dtb__432 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__432)) then true else (v_hasLangFlag dtb__433))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1938 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__434, dtb__435) -> (if (dtb__434 = "--continue-on-error") then (((v_stripContinueGo dtb__435) mc1) true) else (((v_stripContinueGo dtb__435) (Core.C_List__x58__x58_ (dtb__434, mc1))) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1935 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string Core.t_List) -> (((v_stripContinueGo args) Core.C_List_Nil) false))

# 1986 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2214 : string) (dtb_u_u2215 : string) (dtb_u_u2219 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2220 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2221 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u2222 : t_CliOpts) -> (let dtb_u_u2223 = ((v_takeDiags (dtb_u_u2222).f_CliOpts_optMaxErrors) dtb_u_u2221) in (Obj.repr ((fun dtb_u_u2228 -> (let dtb_u_u2231 = ((((((v_printDiagList_u_udirect dtb_u_u2214) dtb_u_u2215) dtb_u_u2222) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2219); "] "])) dtb_u_u2223) dtb_u_u2228) in (if ((B_dData_dList.v_length dtb_u_u2223) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2214) dtb_u_u2215) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2231)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2219); "] "])) dtb_u_u2220) dtb_u_u2228) else (let dtb_u_u2233 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2231) } in dtb_u_u2233))))))))

# 1986 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2223 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2231 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2223) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2223) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2231)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2233 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2231) } in dtb_u_u2233)))))

# 1959 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2235 : string) (dtb_u_u2236 : string) (dtb_u_u2237 : string) (dtb_u_u2238 : string) (dtb_u_u2244 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2245 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2246 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2251 -> (let dtb_u_u2254 = (((((v_appContextEff_u_udirect dtb_u_u2235) dtb_u_u2237) (dtb_u_u2246).f_CliOpts_optRelease) dtb_u_u2244) dtb_u_u2251) in (match dtb_u_u2254 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2255) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2235) dtb_u_u2236) dtb_u_u2246) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2244); "] "])) dtb_u_u2255) dtb_u_u2251)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2256) -> (let dtb_u_u2264 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2235) dtb_u_u2237) dtb_u_u2238) dtb_u_u2256) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2244)) dtb_u_u2251) in (match dtb_u_u2264 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2265) -> (((((((v_printRecovered_u_udirect dtb_u_u2235) dtb_u_u2236) dtb_u_u2244) dtb_u_u2245) dtb_u_u2265) dtb_u_u2246) dtb_u_u2251)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2266) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2235) dtb_u_u2236) dtb_u_u2246) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2244); "] "])) dtb_u_u2266) dtb_u_u2251)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 1959 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2254 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2254 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2255) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2255) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2256) -> (let dtb_u_u2264 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2256) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2264 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2265) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2265) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2266) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2266) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1973 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2267 : string) (dtb_u_u2268 : string) (dtb_u_u2269 : string) (dtb_u_u2270 : string) (dtb_u_u2276 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2277 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2278 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2276) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2279) -> (Obj.repr ((fun dtb_u_u2284 -> (let dtb_u_u2287 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2267) dtb_u_u2269) dtb_u_u2270) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2278).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2276))) dtb_u_u2279) dtb_u_u2284) in (match dtb_u_u2287 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2288) -> (((((((v_printRecovered_u_udirect dtb_u_u2267) dtb_u_u2268) dtb_u_u2276) dtb_u_u2277) dtb_u_u2288) dtb_u_u2278) dtb_u_u2284)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2289) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2267) dtb_u_u2268) dtb_u_u2278) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2276); "] "])) dtb_u_u2289) dtb_u_u2284)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2267) dtb_u_u2268) dtb_u_u2278) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2276); "] "])) dtb_u_u2277)
  | _ -> failwith "DT: impossible branch"
))

# 1973 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2279) -> (let dtb_u_u2287 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2279) _u_ueffTok) in (match dtb_u_u2287 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2288) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2288) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2289) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2289) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1952 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2290 : string) (dtb_u_u2291 : string) (dtb_u_u2292 : string) (dtb_u_u2293 : string) (dtb_u_u2299 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2300 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2301 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2306 -> (let dtb_u_u2309 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2290) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2299)) dtb_u_u2306) in (if dtb_u_u2309 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2290) dtb_u_u2291) dtb_u_u2292) dtb_u_u2293) dtb_u_u2299) dtb_u_u2300) dtb_u_u2301) dtb_u_u2306) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2290) dtb_u_u2291) dtb_u_u2292) dtb_u_u2293) dtb_u_u2299) dtb_u_u2300) dtb_u_u2301) dtb_u_u2306)))))))

# 1952 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2309 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2309 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 1943 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1943 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1334 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2322 : string) (dtb_u_u2323 : string) (dtb_u_u2324 : string) (dtb_u_u2325 : string) (dtb_u_u2326 : string) (dtb_u_u2333 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2334 : bool) (dtb_u_u2335 : Driver_dCompile.t_CheckScopes) (dtb_u_u2336 : t_CliOpts) (dtb_u_u2337 : int) -> (Obj.repr ((fun dtb_u_u2342 -> (let dtb_u_u2345 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2322) dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) (dtb_u_u2336).f_CliOpts_optRelease) (if dtb_u_u2334 then true else (dtb_u_u2336).f_CliOpts_optFix)) dtb_u_u2335) dtb_u_u2333) dtb_u_u2342) in (match dtb_u_u2345 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2346) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2322) dtb_u_u2323) dtb_u_u2325) dtb_u_u2326) dtb_u_u2333) dtb_u_u2346) dtb_u_u2336) dtb_u_u2342)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2347) -> (let dtb_u_u2348 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2333)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2347)) in (if (dtb_u_u2337 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2322) dtb_u_u2323) dtb_u_u2333) dtb_u_u2348) dtb_u_u2336) dtb_u_u2342) else (let dtb_u_u2356 = (((v_applyFixableWarnings_u_udirect dtb_u_u2322) dtb_u_u2348) dtb_u_u2342) in (let dtb_u_u2357 = dtb_u_u2356 in (match dtb_u_u2357 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2358) -> (match dtb_u_u2358 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2359; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2360 } -> (if (dtb_u_u2359 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2322) dtb_u_u2323) dtb_u_u2333) dtb_u_u2348) dtb_u_u2336) dtb_u_u2342) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2322) dtb_u_u2323) dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) dtb_u_u2333) dtb_u_u2334) dtb_u_u2335) dtb_u_u2336) (dtb_u_u2337 - 1)) dtb_u_u2342))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2361) -> (((((v_printDiag_u_udirect dtb_u_u2322) dtb_u_u2323) dtb_u_u2336) dtb_u_u2361) dtb_u_u2342)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1334 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2345 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2345 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2346) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2346) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2347) -> (let dtb_u_u2348 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2347)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2348) o) _u_ueffTok) else (let dtb_u_u2356 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2348) _u_ueffTok) in (let dtb_u_u2357 = dtb_u_u2356 in (match dtb_u_u2357 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2358) -> (match dtb_u_u2358 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2359; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2360 } -> (if (dtb_u_u2359 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2348) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2361) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2361) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1421 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2362 : string) (dtb_u_u2363 : string) (dtb_u_u2364 : string) (dtb_u_u2365 : string) (dtb_u_u2366 : string) (dtb_u_u2373 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2374 : bool) (dtb_u_u2375 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2380 -> (let dtb_u_u2383 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2362) dtb_u_u2373) dtb_u_u2375) dtb_u_u2380) in (let dtb_u_u2389 = Obj.obj ((if (if (dtb_u_u2375).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (dtb_u_u2375).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2362) dtb_u_u2363) dtb_u_u2364) dtb_u_u2365) dtb_u_u2366) dtb_u_u2373) else (let dtb_u_u2392 = 0 in (Obj.repr ((fun dtb_u_u2393 -> dtb_u_u2392)))))) in (let dtb_u_u2394 = (dtb_u_u2389 dtb_u_u2380) in (let dtb_u_u2400 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2383) then (if (dtb_u_u2375).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2362) dtb_u_u2363) dtb_u_u2364) dtb_u_u2365) dtb_u_u2366) dtb_u_u2373) dtb_u_u2374) dtb_u_u2383) dtb_u_u2375) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2406 -> (let dtb_u_u2409 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2362) dtb_u_u2364) dtb_u_u2365) dtb_u_u2366) (dtb_u_u2375).f_CliOpts_optRelease) dtb_u_u2374) dtb_u_u2383) dtb_u_u2373) dtb_u_u2406) in (match dtb_u_u2409 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2410) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2362) dtb_u_u2363) dtb_u_u2365) dtb_u_u2366) dtb_u_u2373) dtb_u_u2410) dtb_u_u2375) dtb_u_u2406)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2411) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2362) dtb_u_u2363) dtb_u_u2373) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2373)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2411))) dtb_u_u2375) dtb_u_u2406)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2413 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2375 } in (Obj.repr ((fun dtb_u_u2414 -> dtb_u_u2413)))))) in (let dtb_u_u2415 = (dtb_u_u2400 dtb_u_u2380) in (if (Core.v_not (dtb_u_u2383).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2417 = dtb_u_u2415 in dtb_u_u2417) else (let dtb_u_u2426 = (((((((v_checkPackageTests_u_udirect dtb_u_u2362) dtb_u_u2363) dtb_u_u2365) dtb_u_u2366) dtb_u_u2373) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2415)) dtb_u_u2380) in (let dtb_u_u2428 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2415)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2415)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2426) } in dtb_u_u2428))))))))))))

# 1421 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2383 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2389 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2392 = 0 in (Obj.repr ((fun dtb_u_u2393 -> dtb_u_u2392)))))) in (let dtb_u_u2394 = (dtb_u_u2389 _u_ueffTok) in (let dtb_u_u2400 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2383) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2383) o) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2406 -> (let dtb_u_u2409 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2383) pkg) dtb_u_u2406) in (match dtb_u_u2409 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2410) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2410) o) dtb_u_u2406)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2411) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2411))) o) dtb_u_u2406)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2413 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun dtb_u_u2414 -> dtb_u_u2413)))))) in (let dtb_u_u2415 = (dtb_u_u2400 _u_ueffTok) in (if (Core.v_not (dtb_u_u2383).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2417 = dtb_u_u2415 in dtb_u_u2417) else (let dtb_u_u2426 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2415)) _u_ueffTok) in (let dtb_u_u2428 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2415)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2415)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2426) } in dtb_u_u2428)))))))))

# 1070 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2430 : string) (dtb_u_u2431 : string) (dtb_u_u2432 : string) (dtb_u_u2433 : string) (dtb_u_u2434 : string) (dtb_u_u2441 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2442 : int) (dtb_u_u2443 : t_CliOpts) -> (let dtb_u_u2444 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2441))) dtb_u_u2443) in (let dtb_u_u2445 = (if (if (dtb_u_u2444).f_CliOpts_optShowWarnings then true else (dtb_u_u2444).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2444).f_CliOpts_optFix) in (Obj.repr ((fun dtb_u_u2450 -> (let dtb_u_u2453 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2430) dtb_u_u2431) dtb_u_u2432) dtb_u_u2433) dtb_u_u2434) dtb_u_u2441) dtb_u_u2445) dtb_u_u2444) dtb_u_u2450) in (let dtb_u_u2455 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2453) > dtb_u_u2442) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2453) else dtb_u_u2442); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2453) } in dtb_u_u2455))))))))

# 1070 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2444 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2445 = (if (if (dtb_u_u2444).f_CliOpts_optShowWarnings then true else (dtb_u_u2444).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2444).f_CliOpts_optFix) in (let dtb_u_u2453 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2445) dtb_u_u2444) _u_ueffTok) in (let dtb_u_u2455 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2453) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2453) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2453) } in dtb_u_u2455)))))

# 1049 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2457 : string) (dtb_u_u2458 : string) (dtb_u_u2459 : string) (dtb_u_u2460 : string) (dtb_u_u2461 : string) (dtb_u_u2468 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2469 : int) (dtb_u_u2470 : t_CliOpts) -> (match dtb_u_u2468 with
  | Core.C_List__x58__x58_ (dtb_u_u2471, dtb_u_u2472) -> (Obj.repr ((fun dtb_u_u2477 -> (let dtb_u_u2480 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2457) dtb_u_u2458) dtb_u_u2459) dtb_u_u2460) dtb_u_u2461) dtb_u_u2471) dtb_u_u2469) dtb_u_u2470) dtb_u_u2477) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2457) dtb_u_u2458) dtb_u_u2459) dtb_u_u2460) dtb_u_u2461) dtb_u_u2472) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2480)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2480)) dtb_u_u2477)))))
  | Core.C_List_Nil -> (let dtb_u_u2482 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2470 } in (Obj.repr ((fun dtb_u_u2483 -> dtb_u_u2482))))
  | _ -> failwith "DT: impossible branch"
))
# 1049 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2471, dtb_u_u2472) -> (let dtb_u_u2480 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2471) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2472) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2480)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2480)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u2482 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2482)
  | _ -> failwith "DT: impossible branch"
))

# 1061 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2484 : string) (dtb_u_u2485 : string) (dtb_u_u2486 : string) (dtb_u_u2487 : string) (dtb_u_u2488 : string) (dtb_u_u2495 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2496 : int) (dtb_u_u2497 : t_CliOpts) -> (match dtb_u_u2495 with
  | Core.C_List__x58__x58_ (dtb_u_u2498, dtb_u_u2499) -> (Obj.repr ((fun dtb_u_u2504 -> (let dtb_u_u2507 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2484) dtb_u_u2485) dtb_u_u2486) dtb_u_u2487) dtb_u_u2488) dtb_u_u2498) dtb_u_u2496) dtb_u_u2497) dtb_u_u2504) in (let dtb_u_u2508 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2507) in (if (if (dtb_u_u2497).f_CliOpts_optFailFast then (dtb_u_u2508 <> 0) else false) then (let dtb_u_u2510 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2508; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2507) } in dtb_u_u2510) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2484) dtb_u_u2485) dtb_u_u2486) dtb_u_u2487) dtb_u_u2488) dtb_u_u2499) dtb_u_u2508) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2507)) dtb_u_u2504)))))))
  | Core.C_List_Nil -> (let dtb_u_u2513 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2496; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2497 } in (Obj.repr ((fun dtb_u_u2514 -> dtb_u_u2513))))
  | _ -> failwith "DT: impossible branch"
))
# 1061 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2498, dtb_u_u2499) -> (let dtb_u_u2507 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2498) mc1) mc2) _u_ueffTok) in (let dtb_u_u2508 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2507) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2508 <> 0) else false) then (let dtb_u_u2510 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2508; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2507) } in dtb_u_u2510) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2499) dtb_u_u2508) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2507)) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u2513 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2513)
  | _ -> failwith "DT: impossible branch"
))

# 994 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2515 : string) (dtb_u_u2516 : string) (dtb_u_u2517 : string) (dtb_u_u2518 : string) (dtb_u_u2519 : string) (dtb_u_u2526 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2527 : int) (dtb_u_u2528 : t_CliOpts) -> (match dtb_u_u2526 with
  | Core.C_List_Nil -> (let dtb_u_u2530 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2527; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2528 } in (Obj.repr ((fun dtb_u_u2531 -> dtb_u_u2530))))
  | _ -> (let dtb_u_u2532 = ((B_dData_dList.v_filter (fun (dtb_u_u2543 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2543)))) dtb_u_u2526) in (let dtb_u_u2533 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2526) in (let dtb_u_u2534 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2532) in (Obj.repr ((fun dtb_u_u2539 -> (let dtb_u_u2542 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2515) dtb_u_u2516) dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2533) dtb_u_u2527) dtb_u_u2528) dtb_u_u2539) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2515) dtb_u_u2516) dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2532) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2542)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2542)) dtb_u_u2539))))))))
))

# 994 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u2530 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2530)
  | _ -> (let dtb_u_u2532 = ((B_dData_dList.v_filter (fun (dtb_u_u2543 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2543)))) mc0) in (let dtb_u_u2533 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2534 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2532) in (let dtb_u_u2542 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2533) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2532) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2542)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2542)) _u_ueffTok)))))
))

# 974 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2544 : string) (dtb_u_u2545 : string) (dtb_u_u2546 : string) (dtb_u_u2547 : string) (dtb_u_u2548 : string) (dtb_u_u2555 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2556 : int) (dtb_u_u2557 : t_CliOpts) -> (match dtb_u_u2555 with
  | Core.C_List__x58__x58_ (dtb_u_u2558, dtb_u_u2559) -> (match dtb_u_u2559 with
  | Core.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2558) dtb_u_u2556) dtb_u_u2557)
  | _ -> (let dtb_u_u2560 = (v_markFormatExplicit dtb_u_u2557) in (if (v_isMachineFormat (dtb_u_u2557).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2555) dtb_u_u2556) dtb_u_u2560) else ((((((((v_checkPackagesSpawn dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2555) dtb_u_u2556) dtb_u_u2557)))
)
  | Core.C_List_Nil -> (let dtb_u_u2562 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2556; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2557 } in (Obj.repr ((fun dtb_u_u2563 -> dtb_u_u2562))))
  | _ -> failwith "DT: impossible branch"
))

# 974 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2558, dtb_u_u2559) -> (match dtb_u_u2559 with
  | Core.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2558) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2560 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2560) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | Core.C_List_Nil -> (let dtb_u_u2562 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2562)
  | _ -> failwith "DT: impossible branch"
))

# 924 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2564 : string) (dtb_u_u2565 : string) (dtb_u_u2566 : string) (dtb_u_u2567 : string) (dtb_u_u2568 : string) (dtb_u_u2575 : string) (dtb_u_u2576 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2581 -> (let dtb_u_u2584 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2564) dtb_u_u2567) dtb_u_u2575) dtb_u_u2581) in (match dtb_u_u2584 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2585) -> (((((v_printDiag_u_udirect dtb_u_u2564) dtb_u_u2565) dtb_u_u2576) dtb_u_u2585) dtb_u_u2581)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2586) -> (((((((((v_checkPackages_u_udirect dtb_u_u2564) dtb_u_u2565) dtb_u_u2566) dtb_u_u2567) dtb_u_u2568) dtb_u_u2586) 0) dtb_u_u2576) dtb_u_u2581)
  | _ -> failwith "DT: impossible branch"
))))))

# 924 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2584 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2584 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2585) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2585) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2586) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2586) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 913 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2587 : string) (dtb_u_u2588 : string) (dtb_u_u2589 : string) (dtb_u_u2590 : string) (dtb_u_u2591 : string) (dtb_u_u2598 : string) (dtb_u_u2599 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2604 -> (let dtb_u_u2607 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2587) dtb_u_u2598) dtb_u_u2604) in (if dtb_u_u2607 then (let dtb_u_u2615 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2587) dtb_u_u2598) dtb_u_u2604) in (if dtb_u_u2615 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2587) dtb_u_u2588) dtb_u_u2589) dtb_u_u2590) dtb_u_u2591) dtb_u_u2598) dtb_u_u2599) dtb_u_u2604) else (((((((v_checkFileEntry_u_udirect dtb_u_u2587) dtb_u_u2588) dtb_u_u2590) dtb_u_u2591) dtb_u_u2598) dtb_u_u2599) dtb_u_u2604))) else (((v_withOpts_u_udirect dtb_u_u2599) ((v_dtPathErr dtb_u_u2588) dtb_u_u2598)) dtb_u_u2604)))))))

# 913 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2607 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2607 then (let dtb_u_u2615 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2615 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 895 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__497, dtb__498) -> (if (dtb__497 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markRelease mc2)) else (if (dtb__497 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markExplain mc2)) else (if (dtb__497 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markFix mc2)) else (if (dtb__497 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__497 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__497 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__497 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__497) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__497)) else (match dtb__498 with
  | Core.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__497) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | Core.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 895 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u2630, dtb_u_u2631) -> (if (dtb_u_u2630 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2630 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2630 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2630 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2630 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2630 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2630 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2631) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2630) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2630)) _u_ueffTok) else (match dtb_u_u2631 with
  | Core.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2630) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 602 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (match args with
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | Core.C_List__x58__x58_ (dtb__499, dtb__500) -> (if (dtb__499 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__499 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__499 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__499 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__499) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__499)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__499)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 602 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | Core.C_List__x58__x58_ (dtb_u_u2648, dtb_u_u2649) -> (if (dtb_u_u2648 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2649) o) _u_ueffTok) else (if (dtb_u_u2648 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2649) o) _u_ueffTok) else (if (dtb_u_u2648 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2649) o) _u_ueffTok) else (if (dtb_u_u2648 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2649) o) _u_ueffTok) else (if (dtb_u_u2648 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2648 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2648 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2648 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2648) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2648)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2648)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 537 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2650 : string) (dtb_u_u2651 : string) (dtb_u_u2652 : string) (dtb_u_u2653 : string) (dtb_u_u2654 : string) (dtb_u_u2655 : string) (dtb_u_u2663 : string) (dtb_u_u2664 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u2669 -> (let dtb_u_u2672 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2655) dtb_u_u2669) in (let dtb_u_u2673 = (v_stripDiagFormat dtb_u_u2664) in (let dtb_u_u2674 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2673)) in (let dtb_u_u2675 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2674)) in (let dtb_u_u2676 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2675)) in (let dtb_u_u2677 = (v_stripContinueOnError dtb_u_u2676) in (let dtb_u_u2678 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2674) in (let dtb_u_u2679 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2673) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2689) -> dtb_u_u2689
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2678 = "en") then (if dtb_u_u2672 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2680 = { f_CliOpts_optDiagFormat = dtb_u_u2679; f_CliOpts_optDiagLang = dtb_u_u2678; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2664); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2664); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2664) then true else (v_hasShowWarnings dtb_u_u2664)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2664); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2664) then true else (v_hasShowWarnings dtb_u_u2664)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2664); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2675); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2677); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2664); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2664); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2664); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2677)) then (((v_helpFor_u_udirect dtb_u_u2651) dtb_u_u2663) dtb_u_u2669) else (let dtb_u_u2688 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2650) dtb_u_u2651) dtb_u_u2652) dtb_u_u2653) dtb_u_u2654) dtb_u_u2655) dtb_u_u2663) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2677))))) dtb_u_u2680) dtb_u_u2669) in ((((((v_flushSarif_u_udirect dtb_u_u2650) dtb_u_u2651) dtb_u_u2653) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2688)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2688)) dtb_u_u2669))))))))))))))))

# 537 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) _u_ueffTok -> (let dtb_u_u2672 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2673 = (v_stripDiagFormat args) in (let dtb_u_u2674 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2673)) in (let dtb_u_u2675 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2674)) in (let dtb_u_u2676 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2675)) in (let dtb_u_u2677 = (v_stripContinueOnError dtb_u_u2676) in (let dtb_u_u2678 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2674) in (let dtb_u_u2679 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2673) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2689) -> dtb_u_u2689
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2678 = "en") then (if dtb_u_u2672 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2680 = { f_CliOpts_optDiagFormat = dtb_u_u2679; f_CliOpts_optDiagLang = dtb_u_u2678; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2675); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2677); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2677)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2688 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2677))))) dtb_u_u2680) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2688)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2688)) _u_ueffTok)))))))))))))

# 73 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 73 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 77 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__506; f_CliOpts_optDiagLang = dtb__507; f_CliOpts_optLangExplicit = dtb__508; f_CliOpts_optDenyWarnings = dtb__509; f_CliOpts_optShowWarnings = dtb__510; f_CliOpts_optFormatExplicit = dtb__511; f_CliOpts_optWarningsExplicit = dtb__512; f_CliOpts_optDenyExplicit = dtb__513; f_CliOpts_optMaxErrors = dtb__514; f_CliOpts_optContinueOnError = dtb__515; f_CliOpts_optSarifItems = dtb__516; f_CliOpts_optRelease = dtb__517; f_CliOpts_optShowCascade = dtb__518; f_CliOpts_optWithSources = dtb__519; f_CliOpts_optFailFast = dtb__520; f_CliOpts_optTarget = dtb__521; f_CliOpts_optWasmOpt = dtb__522; f_CliOpts_optExplain = dtb__523; f_CliOpts_optFix = dtb__524; f_CliOpts_optCheckScopes = dtb__525 } -> dtb__506
  | _ -> failwith "DT: impossible branch"
))

# 78 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__526; f_CliOpts_optDiagLang = dtb__527; f_CliOpts_optLangExplicit = dtb__528; f_CliOpts_optDenyWarnings = dtb__529; f_CliOpts_optShowWarnings = dtb__530; f_CliOpts_optFormatExplicit = dtb__531; f_CliOpts_optWarningsExplicit = dtb__532; f_CliOpts_optDenyExplicit = dtb__533; f_CliOpts_optMaxErrors = dtb__534; f_CliOpts_optContinueOnError = dtb__535; f_CliOpts_optSarifItems = dtb__536; f_CliOpts_optRelease = dtb__537; f_CliOpts_optShowCascade = dtb__538; f_CliOpts_optWithSources = dtb__539; f_CliOpts_optFailFast = dtb__540; f_CliOpts_optTarget = dtb__541; f_CliOpts_optWasmOpt = dtb__542; f_CliOpts_optExplain = dtb__543; f_CliOpts_optFix = dtb__544; f_CliOpts_optCheckScopes = dtb__545 } -> dtb__527
  | _ -> failwith "DT: impossible branch"
))

# 79 "app/Vunac/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__546; f_CliOpts_optDiagLang = dtb__547; f_CliOpts_optLangExplicit = dtb__548; f_CliOpts_optDenyWarnings = dtb__549; f_CliOpts_optShowWarnings = dtb__550; f_CliOpts_optFormatExplicit = dtb__551; f_CliOpts_optWarningsExplicit = dtb__552; f_CliOpts_optDenyExplicit = dtb__553; f_CliOpts_optMaxErrors = dtb__554; f_CliOpts_optContinueOnError = dtb__555; f_CliOpts_optSarifItems = dtb__556; f_CliOpts_optRelease = dtb__557; f_CliOpts_optShowCascade = dtb__558; f_CliOpts_optWithSources = dtb__559; f_CliOpts_optFailFast = dtb__560; f_CliOpts_optTarget = dtb__561; f_CliOpts_optWasmOpt = dtb__562; f_CliOpts_optExplain = dtb__563; f_CliOpts_optFix = dtb__564; f_CliOpts_optCheckScopes = dtb__565 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 80 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__566; f_CliOpts_optDiagLang = dtb__567; f_CliOpts_optLangExplicit = dtb__568; f_CliOpts_optDenyWarnings = dtb__569; f_CliOpts_optShowWarnings = dtb__570; f_CliOpts_optFormatExplicit = dtb__571; f_CliOpts_optWarningsExplicit = dtb__572; f_CliOpts_optDenyExplicit = dtb__573; f_CliOpts_optMaxErrors = dtb__574; f_CliOpts_optContinueOnError = dtb__575; f_CliOpts_optSarifItems = dtb__576; f_CliOpts_optRelease = dtb__577; f_CliOpts_optShowCascade = dtb__578; f_CliOpts_optWithSources = dtb__579; f_CliOpts_optFailFast = dtb__580; f_CliOpts_optTarget = dtb__581; f_CliOpts_optWasmOpt = dtb__582; f_CliOpts_optExplain = dtb__583; f_CliOpts_optFix = dtb__584; f_CliOpts_optCheckScopes = dtb__585 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 81 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__586; f_CliOpts_optDiagLang = dtb__587; f_CliOpts_optLangExplicit = dtb__588; f_CliOpts_optDenyWarnings = dtb__589; f_CliOpts_optShowWarnings = dtb__590; f_CliOpts_optFormatExplicit = dtb__591; f_CliOpts_optWarningsExplicit = dtb__592; f_CliOpts_optDenyExplicit = dtb__593; f_CliOpts_optMaxErrors = dtb__594; f_CliOpts_optContinueOnError = dtb__595; f_CliOpts_optSarifItems = dtb__596; f_CliOpts_optRelease = dtb__597; f_CliOpts_optShowCascade = dtb__598; f_CliOpts_optWithSources = dtb__599; f_CliOpts_optFailFast = dtb__600; f_CliOpts_optTarget = dtb__601; f_CliOpts_optWasmOpt = dtb__602; f_CliOpts_optExplain = dtb__603; f_CliOpts_optFix = dtb__604; f_CliOpts_optCheckScopes = dtb__605 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 82 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__606; f_CliOpts_optDiagLang = dtb__607; f_CliOpts_optLangExplicit = dtb__608; f_CliOpts_optDenyWarnings = dtb__609; f_CliOpts_optShowWarnings = dtb__610; f_CliOpts_optFormatExplicit = dtb__611; f_CliOpts_optWarningsExplicit = dtb__612; f_CliOpts_optDenyExplicit = dtb__613; f_CliOpts_optMaxErrors = dtb__614; f_CliOpts_optContinueOnError = dtb__615; f_CliOpts_optSarifItems = dtb__616; f_CliOpts_optRelease = dtb__617; f_CliOpts_optShowCascade = dtb__618; f_CliOpts_optWithSources = dtb__619; f_CliOpts_optFailFast = dtb__620; f_CliOpts_optTarget = dtb__621; f_CliOpts_optWasmOpt = dtb__622; f_CliOpts_optExplain = dtb__623; f_CliOpts_optFix = dtb__624; f_CliOpts_optCheckScopes = dtb__625 } -> dtb__611
  | _ -> failwith "DT: impossible branch"
))

# 83 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__626; f_CliOpts_optDiagLang = dtb__627; f_CliOpts_optLangExplicit = dtb__628; f_CliOpts_optDenyWarnings = dtb__629; f_CliOpts_optShowWarnings = dtb__630; f_CliOpts_optFormatExplicit = dtb__631; f_CliOpts_optWarningsExplicit = dtb__632; f_CliOpts_optDenyExplicit = dtb__633; f_CliOpts_optMaxErrors = dtb__634; f_CliOpts_optContinueOnError = dtb__635; f_CliOpts_optSarifItems = dtb__636; f_CliOpts_optRelease = dtb__637; f_CliOpts_optShowCascade = dtb__638; f_CliOpts_optWithSources = dtb__639; f_CliOpts_optFailFast = dtb__640; f_CliOpts_optTarget = dtb__641; f_CliOpts_optWasmOpt = dtb__642; f_CliOpts_optExplain = dtb__643; f_CliOpts_optFix = dtb__644; f_CliOpts_optCheckScopes = dtb__645 } -> dtb__632
  | _ -> failwith "DT: impossible branch"
))

# 84 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__646; f_CliOpts_optDiagLang = dtb__647; f_CliOpts_optLangExplicit = dtb__648; f_CliOpts_optDenyWarnings = dtb__649; f_CliOpts_optShowWarnings = dtb__650; f_CliOpts_optFormatExplicit = dtb__651; f_CliOpts_optWarningsExplicit = dtb__652; f_CliOpts_optDenyExplicit = dtb__653; f_CliOpts_optMaxErrors = dtb__654; f_CliOpts_optContinueOnError = dtb__655; f_CliOpts_optSarifItems = dtb__656; f_CliOpts_optRelease = dtb__657; f_CliOpts_optShowCascade = dtb__658; f_CliOpts_optWithSources = dtb__659; f_CliOpts_optFailFast = dtb__660; f_CliOpts_optTarget = dtb__661; f_CliOpts_optWasmOpt = dtb__662; f_CliOpts_optExplain = dtb__663; f_CliOpts_optFix = dtb__664; f_CliOpts_optCheckScopes = dtb__665 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 85 "app/Vunac/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__666; f_CliOpts_optDiagLang = dtb__667; f_CliOpts_optLangExplicit = dtb__668; f_CliOpts_optDenyWarnings = dtb__669; f_CliOpts_optShowWarnings = dtb__670; f_CliOpts_optFormatExplicit = dtb__671; f_CliOpts_optWarningsExplicit = dtb__672; f_CliOpts_optDenyExplicit = dtb__673; f_CliOpts_optMaxErrors = dtb__674; f_CliOpts_optContinueOnError = dtb__675; f_CliOpts_optSarifItems = dtb__676; f_CliOpts_optRelease = dtb__677; f_CliOpts_optShowCascade = dtb__678; f_CliOpts_optWithSources = dtb__679; f_CliOpts_optFailFast = dtb__680; f_CliOpts_optTarget = dtb__681; f_CliOpts_optWasmOpt = dtb__682; f_CliOpts_optExplain = dtb__683; f_CliOpts_optFix = dtb__684; f_CliOpts_optCheckScopes = dtb__685 } -> dtb__674
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vunac/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__686; f_CliOpts_optDiagLang = dtb__687; f_CliOpts_optLangExplicit = dtb__688; f_CliOpts_optDenyWarnings = dtb__689; f_CliOpts_optShowWarnings = dtb__690; f_CliOpts_optFormatExplicit = dtb__691; f_CliOpts_optWarningsExplicit = dtb__692; f_CliOpts_optDenyExplicit = dtb__693; f_CliOpts_optMaxErrors = dtb__694; f_CliOpts_optContinueOnError = dtb__695; f_CliOpts_optSarifItems = dtb__696; f_CliOpts_optRelease = dtb__697; f_CliOpts_optShowCascade = dtb__698; f_CliOpts_optWithSources = dtb__699; f_CliOpts_optFailFast = dtb__700; f_CliOpts_optTarget = dtb__701; f_CliOpts_optWasmOpt = dtb__702; f_CliOpts_optExplain = dtb__703; f_CliOpts_optFix = dtb__704; f_CliOpts_optCheckScopes = dtb__705 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 87 "app/Vunac/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__706; f_CliOpts_optDiagLang = dtb__707; f_CliOpts_optLangExplicit = dtb__708; f_CliOpts_optDenyWarnings = dtb__709; f_CliOpts_optShowWarnings = dtb__710; f_CliOpts_optFormatExplicit = dtb__711; f_CliOpts_optWarningsExplicit = dtb__712; f_CliOpts_optDenyExplicit = dtb__713; f_CliOpts_optMaxErrors = dtb__714; f_CliOpts_optContinueOnError = dtb__715; f_CliOpts_optSarifItems = dtb__716; f_CliOpts_optRelease = dtb__717; f_CliOpts_optShowCascade = dtb__718; f_CliOpts_optWithSources = dtb__719; f_CliOpts_optFailFast = dtb__720; f_CliOpts_optTarget = dtb__721; f_CliOpts_optWasmOpt = dtb__722; f_CliOpts_optExplain = dtb__723; f_CliOpts_optFix = dtb__724; f_CliOpts_optCheckScopes = dtb__725 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 88 "app/Vunac/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__726; f_CliOpts_optDiagLang = dtb__727; f_CliOpts_optLangExplicit = dtb__728; f_CliOpts_optDenyWarnings = dtb__729; f_CliOpts_optShowWarnings = dtb__730; f_CliOpts_optFormatExplicit = dtb__731; f_CliOpts_optWarningsExplicit = dtb__732; f_CliOpts_optDenyExplicit = dtb__733; f_CliOpts_optMaxErrors = dtb__734; f_CliOpts_optContinueOnError = dtb__735; f_CliOpts_optSarifItems = dtb__736; f_CliOpts_optRelease = dtb__737; f_CliOpts_optShowCascade = dtb__738; f_CliOpts_optWithSources = dtb__739; f_CliOpts_optFailFast = dtb__740; f_CliOpts_optTarget = dtb__741; f_CliOpts_optWasmOpt = dtb__742; f_CliOpts_optExplain = dtb__743; f_CliOpts_optFix = dtb__744; f_CliOpts_optCheckScopes = dtb__745 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 89 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__746; f_CliOpts_optDiagLang = dtb__747; f_CliOpts_optLangExplicit = dtb__748; f_CliOpts_optDenyWarnings = dtb__749; f_CliOpts_optShowWarnings = dtb__750; f_CliOpts_optFormatExplicit = dtb__751; f_CliOpts_optWarningsExplicit = dtb__752; f_CliOpts_optDenyExplicit = dtb__753; f_CliOpts_optMaxErrors = dtb__754; f_CliOpts_optContinueOnError = dtb__755; f_CliOpts_optSarifItems = dtb__756; f_CliOpts_optRelease = dtb__757; f_CliOpts_optShowCascade = dtb__758; f_CliOpts_optWithSources = dtb__759; f_CliOpts_optFailFast = dtb__760; f_CliOpts_optTarget = dtb__761; f_CliOpts_optWasmOpt = dtb__762; f_CliOpts_optExplain = dtb__763; f_CliOpts_optFix = dtb__764; f_CliOpts_optCheckScopes = dtb__765 } -> dtb__758
  | _ -> failwith "DT: impossible branch"
))

# 90 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__766; f_CliOpts_optDiagLang = dtb__767; f_CliOpts_optLangExplicit = dtb__768; f_CliOpts_optDenyWarnings = dtb__769; f_CliOpts_optShowWarnings = dtb__770; f_CliOpts_optFormatExplicit = dtb__771; f_CliOpts_optWarningsExplicit = dtb__772; f_CliOpts_optDenyExplicit = dtb__773; f_CliOpts_optMaxErrors = dtb__774; f_CliOpts_optContinueOnError = dtb__775; f_CliOpts_optSarifItems = dtb__776; f_CliOpts_optRelease = dtb__777; f_CliOpts_optShowCascade = dtb__778; f_CliOpts_optWithSources = dtb__779; f_CliOpts_optFailFast = dtb__780; f_CliOpts_optTarget = dtb__781; f_CliOpts_optWasmOpt = dtb__782; f_CliOpts_optExplain = dtb__783; f_CliOpts_optFix = dtb__784; f_CliOpts_optCheckScopes = dtb__785 } -> dtb__779
  | _ -> failwith "DT: impossible branch"
))

# 91 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__786; f_CliOpts_optDiagLang = dtb__787; f_CliOpts_optLangExplicit = dtb__788; f_CliOpts_optDenyWarnings = dtb__789; f_CliOpts_optShowWarnings = dtb__790; f_CliOpts_optFormatExplicit = dtb__791; f_CliOpts_optWarningsExplicit = dtb__792; f_CliOpts_optDenyExplicit = dtb__793; f_CliOpts_optMaxErrors = dtb__794; f_CliOpts_optContinueOnError = dtb__795; f_CliOpts_optSarifItems = dtb__796; f_CliOpts_optRelease = dtb__797; f_CliOpts_optShowCascade = dtb__798; f_CliOpts_optWithSources = dtb__799; f_CliOpts_optFailFast = dtb__800; f_CliOpts_optTarget = dtb__801; f_CliOpts_optWasmOpt = dtb__802; f_CliOpts_optExplain = dtb__803; f_CliOpts_optFix = dtb__804; f_CliOpts_optCheckScopes = dtb__805 } -> dtb__800
  | _ -> failwith "DT: impossible branch"
))

# 92 "app/Vunac/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__806; f_CliOpts_optDiagLang = dtb__807; f_CliOpts_optLangExplicit = dtb__808; f_CliOpts_optDenyWarnings = dtb__809; f_CliOpts_optShowWarnings = dtb__810; f_CliOpts_optFormatExplicit = dtb__811; f_CliOpts_optWarningsExplicit = dtb__812; f_CliOpts_optDenyExplicit = dtb__813; f_CliOpts_optMaxErrors = dtb__814; f_CliOpts_optContinueOnError = dtb__815; f_CliOpts_optSarifItems = dtb__816; f_CliOpts_optRelease = dtb__817; f_CliOpts_optShowCascade = dtb__818; f_CliOpts_optWithSources = dtb__819; f_CliOpts_optFailFast = dtb__820; f_CliOpts_optTarget = dtb__821; f_CliOpts_optWasmOpt = dtb__822; f_CliOpts_optExplain = dtb__823; f_CliOpts_optFix = dtb__824; f_CliOpts_optCheckScopes = dtb__825 } -> dtb__821
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__826; f_CliOpts_optDiagLang = dtb__827; f_CliOpts_optLangExplicit = dtb__828; f_CliOpts_optDenyWarnings = dtb__829; f_CliOpts_optShowWarnings = dtb__830; f_CliOpts_optFormatExplicit = dtb__831; f_CliOpts_optWarningsExplicit = dtb__832; f_CliOpts_optDenyExplicit = dtb__833; f_CliOpts_optMaxErrors = dtb__834; f_CliOpts_optContinueOnError = dtb__835; f_CliOpts_optSarifItems = dtb__836; f_CliOpts_optRelease = dtb__837; f_CliOpts_optShowCascade = dtb__838; f_CliOpts_optWithSources = dtb__839; f_CliOpts_optFailFast = dtb__840; f_CliOpts_optTarget = dtb__841; f_CliOpts_optWasmOpt = dtb__842; f_CliOpts_optExplain = dtb__843; f_CliOpts_optFix = dtb__844; f_CliOpts_optCheckScopes = dtb__845 } -> dtb__842
  | _ -> failwith "DT: impossible branch"
))

# 94 "app/Vunac/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__846; f_CliOpts_optDiagLang = dtb__847; f_CliOpts_optLangExplicit = dtb__848; f_CliOpts_optDenyWarnings = dtb__849; f_CliOpts_optShowWarnings = dtb__850; f_CliOpts_optFormatExplicit = dtb__851; f_CliOpts_optWarningsExplicit = dtb__852; f_CliOpts_optDenyExplicit = dtb__853; f_CliOpts_optMaxErrors = dtb__854; f_CliOpts_optContinueOnError = dtb__855; f_CliOpts_optSarifItems = dtb__856; f_CliOpts_optRelease = dtb__857; f_CliOpts_optShowCascade = dtb__858; f_CliOpts_optWithSources = dtb__859; f_CliOpts_optFailFast = dtb__860; f_CliOpts_optTarget = dtb__861; f_CliOpts_optWasmOpt = dtb__862; f_CliOpts_optExplain = dtb__863; f_CliOpts_optFix = dtb__864; f_CliOpts_optCheckScopes = dtb__865 } -> dtb__863
  | _ -> failwith "DT: impossible branch"
))

# 96 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__866; f_CliOpts_optDiagLang = dtb__867; f_CliOpts_optLangExplicit = dtb__868; f_CliOpts_optDenyWarnings = dtb__869; f_CliOpts_optShowWarnings = dtb__870; f_CliOpts_optFormatExplicit = dtb__871; f_CliOpts_optWarningsExplicit = dtb__872; f_CliOpts_optDenyExplicit = dtb__873; f_CliOpts_optMaxErrors = dtb__874; f_CliOpts_optContinueOnError = dtb__875; f_CliOpts_optSarifItems = dtb__876; f_CliOpts_optRelease = dtb__877; f_CliOpts_optShowCascade = dtb__878; f_CliOpts_optWithSources = dtb__879; f_CliOpts_optFailFast = dtb__880; f_CliOpts_optTarget = dtb__881; f_CliOpts_optWasmOpt = dtb__882; f_CliOpts_optExplain = dtb__883; f_CliOpts_optFix = dtb__884; f_CliOpts_optCheckScopes = dtb__885 } -> dtb__884
  | _ -> failwith "DT: impossible branch"
))

# 98 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__886; f_CliOpts_optDiagLang = dtb__887; f_CliOpts_optLangExplicit = dtb__888; f_CliOpts_optDenyWarnings = dtb__889; f_CliOpts_optShowWarnings = dtb__890; f_CliOpts_optFormatExplicit = dtb__891; f_CliOpts_optWarningsExplicit = dtb__892; f_CliOpts_optDenyExplicit = dtb__893; f_CliOpts_optMaxErrors = dtb__894; f_CliOpts_optContinueOnError = dtb__895; f_CliOpts_optSarifItems = dtb__896; f_CliOpts_optRelease = dtb__897; f_CliOpts_optShowCascade = dtb__898; f_CliOpts_optWithSources = dtb__899; f_CliOpts_optFailFast = dtb__900; f_CliOpts_optTarget = dtb__901; f_CliOpts_optWasmOpt = dtb__902; f_CliOpts_optExplain = dtb__903; f_CliOpts_optFix = dtb__904; f_CliOpts_optCheckScopes = dtb__905 } -> dtb__905
  | _ -> failwith "DT: impossible branch"
))

# 1146 "app/Vunac/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__906; f_RangeEdit_reEnd = dtb__907; f_RangeEdit_reText = dtb__908 } -> dtb__906
  | _ -> failwith "DT: impossible branch"
))

# 1147 "app/Vunac/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__909; f_RangeEdit_reEnd = dtb__910; f_RangeEdit_reText = dtb__911 } -> dtb__910
  | _ -> failwith "DT: impossible branch"
))

# 1148 "app/Vunac/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__912; f_RangeEdit_reEnd = dtb__913; f_RangeEdit_reText = dtb__914 } -> dtb__914
  | _ -> failwith "DT: impossible branch"
))

# 1261 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__915; f_PreparedFix_pfText = dtb__916; f_PreparedFix_pfCount = dtb__917 } -> dtb__915
  | _ -> failwith "DT: impossible branch"
))

# 1262 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__918; f_PreparedFix_pfText = dtb__919; f_PreparedFix_pfCount = dtb__920 } -> dtb__919
  | _ -> failwith "DT: impossible branch"
))

# 1263 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__921; f_PreparedFix_pfText = dtb__922; f_PreparedFix_pfCount = dtb__923 } -> dtb__923
  | _ -> failwith "DT: impossible branch"
))
