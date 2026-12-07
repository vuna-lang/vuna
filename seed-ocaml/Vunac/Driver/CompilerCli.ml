open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic Core.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 48 "Vunac/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--entry FILE] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 67 "Vunac/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 101 "Vunac/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 105 "Vunac/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 109 "Vunac/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 113 "Vunac/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vunac/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 124 "Vunac/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 128 "Vunac/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 154 "Vunac/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 179 "Vunac/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u16 : t_CliOpts) (dtb_u_u17 : int Core.t_Eff) -> (Obj.repr ((fun dtb_u_u22 -> (let dtb_u_u23 = Obj.obj (dtb_u_u17) in (let dtb_u_u25 = (dtb_u_u23 dtb_u_u22) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u16 } in dtb_u_u27)))))))

# 179 "Vunac/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int Core.t_Eff) _u_ueffTok -> (let dtb_u_u23 = Obj.obj (m) in (let dtb_u_u25 = (dtb_u_u23 _u_ueffTok) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u27))))

# 185 "Vunac/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
  | _ -> 0
)))

# 221 "Vunac/Driver/CompilerCli.vuna"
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

# 218 "Vunac/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 285 "Vunac/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 293 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__9, ((v_takeDiagsGo (mc0 - 1)) dtb__10))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vunac/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 310 "Vunac/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 302 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (v_isErrorDiag dtb__11) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__12) else (Core.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__12)))) else (Core.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo mc0) dtb__12))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vunac/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 317 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (if (if (if (dtb__13 = "--deny-warnings") then true else (dtb__13 = "--warnings")) then true else (dtb__13 = "-W")) then (v_stripDenyWarnings dtb__14) else (Core.C_List__x58__x58_ (dtb__13, (v_stripDenyWarnings dtb__14))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__15, dtb__16) -> (if (dtb__15 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__16))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (dtb__17 = "--show-cascade") then true else (v_hasShowCascade dtb__18))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = "--show-cascade") then (v_stripShowCascade dtb__20) else (Core.C_List__x58__x58_ (dtb__19, (v_stripShowCascade dtb__20))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (if (dtb__21 = "--with-sources") then true else (v_hasWithSources dtb__22))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (dtb__23 = "--fail-fast") then true else (v_hasFailFast dtb__24))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (dtb__25 = "--fail-fast") then (v_stripFailFast dtb__26) else (Core.C_List__x58__x58_ (dtb__25, (v_stripFailFast dtb__26))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (dtb__27 = "--with-sources") then (v_stripWithSources dtb__28) else (Core.C_List__x58__x58_ (dtb__27, (v_stripWithSources dtb__28))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 372 "Vunac/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (mc0 = dtb__29) then true else ((v_memStr mc0) dtb__30))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vunac/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_labelFiles dtb__32) (match (dtb__31).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (if (if ((dtb__33).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__33).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (Core.C_List__x58__x58_ ((dtb__33).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vunac/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_collectLabelFiles dtb__35) ((v_labelFiles (dtb__34).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 377 "Vunac/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__36, dtb__37) -> (((v_lastSlashGo dtb__37) (mc1 + 1)) (if (dtb__36 = 47) then mc1 else mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vunac/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (Core.dtp_unpack s)) 0) (0 - 1)))

# 384 "Vunac/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 390 "Vunac/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 403 "Vunac/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = 47) then (((v_splitSlashGo dtb__39) Core.C_List_Nil) (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__39) (Core.C_List__x58__x58_ (dtb__38, mc1))) mc2))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 400 "Vunac/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (Core.dtp_unpack s)) Core.C_List_Nil) Core.C_List_Nil))

# 411 "Vunac/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 425 "Vunac/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u118 : string) (dtb_u_u121 : int) (dtb_u_u122 : string) -> (if (dtb_u_u121 <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun dtb_u_u125 -> dtb_u_u124)))) else (let dtb_u_u126 = (if (dtb_u_u122 = "/") then "/vuna.toml" else (dtb_u_u122 ^ "/vuna.toml")) in (Obj.repr ((fun dtb_u_u131 -> (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dtb_u_u122 = "/") then true else (dtb_u_u122 = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect dtb_u_u118) (dtb_u_u121 - 1)) (v_dirOf dtb_u_u122)) dtb_u_u131))))))))))
# 425 "Vunac/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u124) else (let dtb_u_u126 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 448 "Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u158 : string) -> (Obj.repr ((fun dtb_u_u163 -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u154) dtb_u_u158) dtb_u_u163) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u163) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun dtb_u_u186 -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun dtb_u_u195 -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 dtb_u_u163) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect dtb_u_u153) 12) (v_dirOf dtb_u_u166)) dtb_u_u163) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then dtb_u_u158 else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u158; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209)))))))))))))

# 448 "Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u166) _u_ueffTok) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun dtb_u_u186 -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun dtb_u_u195 -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 _u_ueffTok) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u166)) _u_ueffTok) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then file else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209))))))))))

# 467 "Vunac/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u211 : string) (dtb_u_u212 : string) (dtb_u_u216 : string Core.t_List) -> (match dtb_u_u216 with
  | Core.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (Obj.repr ((fun dtb_u_u223 -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u218) dtb_u_u223) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u217) dtb_u_u223) in (let dtb_u_u236 = (Core.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236))))))
  | Core.C_List_Nil -> (let dtb_u_u239 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u240 -> dtb_u_u239))))
  | _ -> failwith "DT: impossible branch"
))
# 467 "Vunac/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u218) _u_ueffTok) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u217) _u_ueffTok) in (let dtb_u_u236 = (Core.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236)))
  | Core.C_List_Nil -> (let dtb_u_u239 = Core.C_List_Nil in dtb_u_u239)
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vunac/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u241 : string) (dtb_u_u242 : string) (dtb_u_u243 : string) (dtb_u_u248 : int) (dtb_u_u249 : t_CliOpts) -> (let dtb_u_u250 = ((v_takeErrorDiags (dtb_u_u249).f_CliOpts_optMaxErrors) (dtb_u_u249).f_CliOpts_optSarifItems) in (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun dtb_u_u255 -> (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) dtb_u_u255) in (let dtb_u_u260 = dtb_u_u248 in dtb_u_u260))))) else (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u249).f_CliOpts_optWithSources then (Obj.repr ((fun dtb_u_u266 -> (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect dtb_u_u241) dtb_u_u243) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) Core.C_List_Nil))) dtb_u_u266) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) dtb_u_u266) in (let dtb_u_u279 = dtb_u_u248 in dtb_u_u279)))))) else (Obj.repr ((fun dtb_u_u285 -> (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) dtb_u_u285) in (let dtb_u_u290 = dtb_u_u248 in dtb_u_u290)))))) else (let dtb_u_u293 = dtb_u_u248 in (Obj.repr ((fun dtb_u_u294 -> dtb_u_u293))))))))

# 195 "Vunac/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u250 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u260 = code in dtb_u_u260)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) Core.C_List_Nil))) _u_ueffTok) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) _u_ueffTok) in (let dtb_u_u279 = code in dtb_u_u279))) else (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u290 = code in dtb_u_u290))) else (let dtb_u_u293 = code in dtb_u_u293)))))

# 475 "Vunac/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__71) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vunac/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 485 "Vunac/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (Core.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (Core.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 495 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (if (if (dtb__72 = "--warnings") then true else (dtb__72 = "-W")) then true else (v_hasShowWarnings dtb__73))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (if (if (if (dtb__74 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__74)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__74)) then true else (v_hasFormatFlag dtb__75))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vunac/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (dtb__76 = "--json") then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__76 = "--error-format") then (match dtb__77 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (((v_stripDiagFormatGo dtb__79) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__78)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__76) - 15))) dtb__76)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__76) - 17))) dtb__76)))) else (((v_stripDiagFormatGo dtb__77) (Core.C_List__x58__x58_ (dtb__76, mc1))) mc2)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vunac/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string Core.t_List) -> (((v_stripDiagFormatGo args) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 566 "Vunac/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (if (dtb__80 >= 48) then (dtb__80 <= 57) else false) then ((((v_parseIntChars dtb__81) ((mc1 * 10) + (dtb__80 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | Core.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 562 "Vunac/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (Core.dtp_unpack s)) 0) 0) fallback))

# 574 "Vunac/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 585 "Vunac/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (if (dtb__82 = "--max-errors") then (match dtb__83 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> (((v_stripMaxErrorsGo dtb__85) mc1) ((v_parseIntOr dtb__84) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__82) then (((v_stripMaxErrorsGo dtb__83) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__82) - 13))) dtb__82)) mc2)) else (((v_stripMaxErrorsGo dtb__83) (Core.C_List__x58__x58_ (dtb__82, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vunac/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string Core.t_List) -> (((v_stripMaxErrorsGo args) Core.C_List_Nil) 20))

# 622 "Vunac/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u334 : string) (dtb_u_u337 : int) -> (Obj.repr ((fun dtb_u_u342 -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u334) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u342) in (let dtb_u_u347 = 0 in dtb_u_u347))))))

# 622 "Vunac/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u347 = 0 in dtb_u_u347)))

# 629 "Vunac/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__88, dtb__89) -> (if (if (dtb__88 = "-h") then true else (dtb__88 = "--help")) then true else (v_anyHelp dtb__89))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vunac/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u352 : string) (dtb_u_u355 : string) -> (Obj.repr ((fun dtb_u_u360 -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u352) (v_compilerUsage dtb_u_u355)) dtb_u_u360) in (let dtb_u_u365 = 0 in dtb_u_u365))))))

# 634 "Vunac/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u365 = 0 in dtb_u_u365)))

# 641 "Vunac/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u367 : string) (dtb_u_u370 : string) -> (Obj.repr ((fun dtb_u_u375 -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u367) (v_compilerUsage dtb_u_u370)) dtb_u_u375) in (let dtb_u_u380 = 2 in dtb_u_u380))))))

# 641 "Vunac/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u380 = 2 in dtb_u_u380)))

# 648 "Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u382 : string) (dtb_u_u385 : string) (dtb_u_u386 : string) -> (Obj.repr ((fun dtb_u_u391 -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u382) (String.concat "" ["error: unknown command "; dtb_u_u386; "\nrun "; dtb_u_u385; " help for the command list\n"])) dtb_u_u391) in (let dtb_u_u396 = 2 in dtb_u_u396))))))

# 648 "Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u396 = 2 in dtb_u_u396)))

# 654 "Vunac/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u398 : string) (dtb_u_u401 : string) (dtb_u_u402 : string) (dtb_u_u403 : string) -> (Obj.repr ((fun dtb_u_u408 -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u398) (String.concat "" ["error: "; dtb_u_u402; " has been removed; "; dtb_u_u403; "\n"])) dtb_u_u408) in (let dtb_u_u413 = 2 in dtb_u_u413))))))

# 654 "Vunac/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u413 = 2 in dtb_u_u413)))

# 662 "Vunac/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 665 "Vunac/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 684 "Vunac/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u417 : string) (dtb_u_u420 : string) (dtb_u_u421 : string) -> (match (v_removedFlagHint dtb_u_u421) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u417) dtb_u_u420)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (Obj.repr ((fun dtb_u_u427 -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u417) (String.concat "" ["error: "; dtb_u_u421; " has been removed; "; dtb_u_u422; "\n"])) dtb_u_u427) in (let dtb_u_u432 = 2 in dtb_u_u432)))))
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vunac/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u422; "\n"])) _u_ueffTok) in (let dtb_u_u432 = 2 in dtb_u_u432))
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vunac/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u434 : string) (dtb_u_u437 : string) -> (Obj.repr ((fun dtb_u_u442 -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u434) dtb_u_u437) dtb_u_u442) in (let dtb_u_u447 = 1 in dtb_u_u447))))))

# 696 "Vunac/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u447 = 1 in dtb_u_u447)))

# 703 "Vunac/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vunac/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (Core.C_List__x58__x58_ (d, Core.C_List_Nil))) })

# 712 "Vunac/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u452 : string) (dtb_u_u453 : string) (dtb_u_u457 : t_CliOpts) (dtb_u_u458 : string) (dtb_u_u459 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun dtb_u_u462 -> dtb_u_u461)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun dtb_u_u467 -> (let dtb_u_u470 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u452) (dtb_u_u457).f_CliOpts_optDiagLang) dtb_u_u459) dtb_u_u467) in (let dtb_u_u478 = (((v_printErrText_u_udirect dtb_u_u453) (dtb_u_u470 ^ "\n")) dtb_u_u467) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u480)))))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun dtb_u_u484 -> dtb_u_u483)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun dtb_u_u489 -> (let dtb_u_u492 = (((v_printErrText_u_udirect dtb_u_u453) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u459) ^ "\n")) dtb_u_u489) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u494))))) else (Obj.repr ((fun dtb_u_u500 -> (let dtb_u_u503 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u452) dtb_u_u459) dtb_u_u500) in (let dtb_u_u511 = (((v_printErrText_u_udirect dtb_u_u453) (String.concat "" [(v_severityLabelOf dtb_u_u459); ": "; dtb_u_u458; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u459); dtb_u_u503; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u459).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u500) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u513)))))))))))

# 712 "Vunac/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u461) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u470 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u478 = (((v_printErrText_u_udirect nConsole) (dtb_u_u470 ^ "\n")) _u_ueffTok) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u480))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u483) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u492 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u494)) else (let dtb_u_u503 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u511 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u503; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u513))))))))

# 743 "Vunac/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u520 : t_CliOpts) (dtb_u_u521 : string) (dtb_u_u522 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match dtb_u_u522 with
  | Core.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (Obj.repr ((fun dtb_u_u529 -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u520) dtb_u_u521) dtb_u_u523) dtb_u_u529) in ((((((v_emitDiagSeq_u_udirect dtb_u_u515) dtb_u_u516) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) dtb_u_u521) dtb_u_u524) dtb_u_u529)))))
  | Core.C_List_Nil -> (let dtb_u_u534 = dtb_u_u520 in (Obj.repr ((fun dtb_u_u535 -> dtb_u_u534))))
  | _ -> failwith "DT: impossible branch"
))
# 743 "Vunac/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u523) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) mc1) dtb_u_u524) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u534 = mc0 in dtb_u_u534)
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 740 "Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 750 "Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u544 : string) (dtb_u_u545 : string) (dtb_u_u549 : t_CliOpts) (dtb_u_u550 : string) (dtb_u_u551 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u551).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> (((((v_emitDiag dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u551)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u549)) (Core.C_List__x58__x58_ (dtb_u_u551, ((v_visibleDiags dtb_u_u549) (dtb_u_u551).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun dtb_u_u557 -> (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u551); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562))))))
))

# 750 "Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf o)) (Core.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u552) _u_ueffTok) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562)))
))

# 762 "Vunac/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 762 "Vunac/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 766 "Vunac/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 766 "Vunac/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 770 "Vunac/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u575 : string) (dtb_u_u576 : string) (dtb_u_u580 : t_CliOpts) (dtb_u_u581 : string) (dtb_u_u582 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u580)) ((v_visibleDiags dtb_u_u580) dtb_u_u582)) in (Obj.repr ((fun dtb_u_u588 -> (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u575) dtb_u_u576) dtb_u_u580) dtb_u_u581) dtb_u_u583) dtb_u_u588) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593)))))))

# 770 "Vunac/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u583) _u_ueffTok) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593))))

# 778 "Vunac/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 785 "Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 785 "Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 800 "Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u601 : string) (dtb_u_u602 : string) (dtb_u_u606 : string) (dtb_u_u607 : string) -> (Obj.repr ((fun dtb_u_u612 -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u601) dtb_u_u602) dtb_u_u607) dtb_u_u612) in (match dtb_u_u615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u601) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) dtb_u_u612) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u606; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
))))))

# 800 "Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) _u_ueffTok) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
)))

# 789 "Vunac/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u635 : string) (dtb_u_u636 : string) (dtb_u_u640 : string) (dtb_u_u641 : string) -> (Obj.repr ((fun dtb_u_u646 -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u657 then (((((v_executablePackageAt_u_udirect dtb_u_u635) dtb_u_u636) dtb_u_u640) dtb_u_u641) dtb_u_u646) else (let dtb_u_u659 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u640; ": expected a package directory, not a file: "; dtb_u_u641])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u641)) in dtb_u_u662)))))))

# 789 "Vunac/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u657 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u659 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u662))))

# 842 "Vunac/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 864 "Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u676 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u677 : string) (dtb_u_u678 : bool) (dtb_u_u679 : string) (dtb_u_u680 : string) -> (if (dtb_u_u680 = "ocaml") then (Obj.repr ((fun dtb_u_u685 -> (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u677) dtb_u_u678) dtb_u_u679) dtb_u_u685) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u692) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u692))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u693) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u665) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u680) dtb_u_u677) dtb_u_u678) dtb_u_u679)))

# 864 "Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u692) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u692))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u693) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690)) else (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir) _u_ueffTok)))

# 961 "Vunac/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csLib then (Core.C_List__x58__x58_ ("--lib", Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csApp then (Core.C_List__x58__x58_ ("--app", Core.C_List_Nil)) else Core.C_List_Nil)) (if (dtb__136).Driver_dCompile.f_CheckScopes_csTests then (Core.C_List__x58__x58_ ("--tests", Core.C_List_Nil)) else Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vunac/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("--release", Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ("check", Core.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (Core.C_List__x58__x58_ ("--fix", Core.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ (dir, Core.C_List_Nil))) else ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ ("--error-format", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (Core.C_List__x58__x58_ (dir, Core.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ("--warnings", Core.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (Core.C_List__x58__x58_ ("--deny-warnings", Core.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (Core.C_List__x58__x58_ ("--lang", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, Core.C_List_Nil)))) else Core.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (Core.C_List__x58__x58_ ("--show-cascade", Core.C_List_Nil)) else Core.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (Core.C_List__x58__x58_ ("--with-sources", Core.C_List_Nil)) else Core.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (Core.C_List__x58__x58_ ("--fail-fast", Core.C_List_Nil)) else Core.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (Core.C_List__x58__x58_ ("--explain", Core.C_List_Nil)) else Core.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (Core.C_List__x58__x58_ ("--max-errors", (Core.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), Core.C_List_Nil)))) else Core.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 993 "Vunac/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1029 "Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u711 : string) (dtb_u_u714 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u719 -> (let dtb_u_u722 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u711) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u719) in (let dtb_u_u724 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u714 } in dtb_u_u724))))))

# 1029 "Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u722 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u724 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u724)))

# 1049 "Vunac/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1052 "Vunac/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1080 "Vunac/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1103 "Vunac/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u729 : string) (dtb_u_u732 : string Core.t_List) -> (match dtb_u_u732 with
  | Core.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (Obj.repr ((fun dtb_u_u739 -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u729) (dtb_u_u733 ^ "\n")) dtb_u_u739) in (((v_printExplainLines_u_udirect dtb_u_u729) dtb_u_u734) dtb_u_u739)))))
  | Core.C_List_Nil -> (let dtb_u_u744 = 0 in (Obj.repr ((fun dtb_u_u745 -> dtb_u_u744))))
  | _ -> failwith "DT: impossible branch"
))
# 1103 "Vunac/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u733 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u734) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u744 = 0 in dtb_u_u744)
  | _ -> failwith "DT: impossible branch"
))

# 1110 "Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u757 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u762 -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u746) dtb_u_u748) dtb_u_u749) dtb_u_u750) dtb_u_u757) dtb_u_u762) in (((v_printExplainLines_u_udirect dtb_u_u747) dtb_u_u765) dtb_u_u762))))))

# 1110 "Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u765) _u_ueffTok)))

# 1122 "Vunac/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), Core.C_List_Nil))))))))))

# 1140 "Vunac/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__145, dtb__146) -> (if (mc0 = dtb__145) then true else ((v_memCodeOf mc0) dtb__146))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1132 "Vunac/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1144 "Vunac/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> Core.C_List_Nil
))

# 1150 "Vunac/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else Core.C_List_Nil))

# 1153 "Vunac/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__147, dtb__148) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__147)) (v_collectFixableEdits dtb__148))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1161 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (if (dtb__151 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, dtb__152)) }, dtb__150)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }, (((v_addEditByFile mc0) mc1) dtb__150))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1157 "Vunac/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__153, dtb__154) -> (((v_addEditByFile ((dtb__153).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__153) (v_groupEditsByFile dtb__154))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1173 "Vunac/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1176 "Vunac/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__155, dtb__156) -> (if (v_isLineSpace dtb__155) then (v_allLineSpaceChars dtb__156) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1180 "Vunac/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (Core.dtp_unpack s)))

# 1187 "Vunac/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (mc1 >= mc3) then mc2 else (if (dtb__157 = 10) then ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) mc2) mc3)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1184 "Vunac/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (Core.dtp_unpack text)) 0) 0) off))

# 1201 "Vunac/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__159, dtb__160) -> (if (if (mc1 >= mc2) then (dtb__159 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__160) (mc1 + 1)) mc2))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1198 "Vunac/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (Core.dtp_unpack text)) 0) off))

# 1210 "Vunac/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__161 = 10) then ((((((v_offsetAtLineColGo dtb__162) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__162) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1207 "Vunac/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (Core.dtp_unpack text)) 1) 1) line) col) 0))

# 1222 "Vunac/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1229 "Vunac/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1234 "Vunac/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1259 "Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__163, dtb__164) -> (if ((mc0).f_RangeEdit_reStart > (dtb__163).f_RangeEdit_reStart) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__163, dtb__164)))) else (Core.C_List__x58__x58_ (dtb__163, ((v_insertRangeDesc mc0) dtb__164))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1255 "Vunac/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__165, dtb__166) -> ((v_insertRangeDesc dtb__165) (v_sortRangesDesc dtb__166))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1272 "Vunac/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (if (if (if ((dtb__167).f_RangeEdit_reStart < 0) then true else ((dtb__167).f_RangeEdit_reEnd < (dtb__167).f_RangeEdit_reStart)) then true else ((dtb__167).f_RangeEdit_reEnd > mc3)) then true else ((dtb__167).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__168) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__167).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__167).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__167).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__167).f_RangeEdit_reText; suffix])) dtb__168) (dtb__167).f_RangeEdit_reStart) (mc4 + 1)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1266 "Vunac/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1288 "Vunac/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1291 "Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u852 : string) (dtb_u_u855 : string) (dtb_u_u856 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (if (dtb_u_u855 = "") then (let dtb_u_u858 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u859 -> dtb_u_u858)))) else (Obj.repr ((fun dtb_u_u864 -> (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u852) dtb_u_u855) dtb_u_u864) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) dtb_u_u856) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource dtb_u_u855) dtb_u_u870) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u855; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, Core.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1291 "Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u858 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u858) else (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) edits) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u870) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, Core.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1305 "Vunac/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u882 : string) (dtb_u_u885 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u886 : t_PreparedFix Core.t_List) -> (match dtb_u_u885 with
  | Core.C_List__x58__x58_ (dtb_u_u887, dtb_u_u888) -> (match dtb_u_u887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u890 } -> (Obj.repr ((fun dtb_u_u895 -> (let dtb_u_u898 = ((((v_prepareFileFix_u_udirect dtb_u_u882) dtb_u_u889) dtb_u_u890) dtb_u_u895) in (match dtb_u_u898 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u903) -> ((((v_prepareGroups_u_udirect dtb_u_u882) dtb_u_u888) ((B_dData_dList.v_append dtb_u_u886) dtb_u_u903)) dtb_u_u895)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u905 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u886)) in (Obj.repr ((fun dtb_u_u906 -> dtb_u_u905))))
  | _ -> failwith "DT: impossible branch"
))
# 1305 "Vunac/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_PreparedFix Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u887, dtb_u_u888) -> (match dtb_u_u887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u890 } -> (let dtb_u_u898 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u889) dtb_u_u890) _u_ueffTok) in (match dtb_u_u898 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u903) -> ((((v_prepareGroups_u_udirect nFs) dtb_u_u888) ((B_dData_dList.v_append mc1) dtb_u_u903)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u905 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u905)
  | _ -> failwith "DT: impossible branch"
))

# 1314 "Vunac/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u907 : string) (dtb_u_u910 : t_PreparedFix Core.t_List) (dtb_u_u911 : int) -> (match dtb_u_u910 with
  | Core.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (Obj.repr ((fun dtb_u_u918 -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u907) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) dtb_u_u918) in ((((v_writePrepared_u_udirect dtb_u_u907) dtb_u_u913) (dtb_u_u911 + (dtb_u_u912).f_PreparedFix_pfCount)) dtb_u_u918)))))
  | Core.C_List_Nil -> (let dtb_u_u923 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u911)) in (Obj.repr ((fun dtb_u_u924 -> dtb_u_u923))))
  | _ -> failwith "DT: impossible branch"
))
# 1314 "Vunac/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix Core.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u913) (mc1 + (dtb_u_u912).f_PreparedFix_pfCount)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u923 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u923)
  | _ -> failwith "DT: impossible branch"
))

# 1323 "Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u925 : string) (dtb_u_u928 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match (v_collectFixableEdits dtb_u_u928) with
  | Core.C_List_Nil -> (let dtb_u_u930 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u931 -> dtb_u_u930))))
  | dtb_u_u932 -> (Obj.repr ((fun dtb_u_u937 -> (let dtb_u_u940 = ((((v_prepareGroups_u_udirect dtb_u_u925) (v_groupEditsByFile dtb_u_u932)) Core.C_List_Nil) dtb_u_u937) in (match dtb_u_u940 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((v_writePrepared_u_udirect dtb_u_u925) dtb_u_u945) 0) dtb_u_u937) in (let dtb_u_u955 = (match dtb_u_u953 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u957) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u957))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u958) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u958; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u945) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1323 "Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | Core.C_List_Nil -> (let dtb_u_u930 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in dtb_u_u930)
  | dtb_u_u932 -> (let dtb_u_u940 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u932)) Core.C_List_Nil) _u_ueffTok) in (match dtb_u_u940 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((v_writePrepared_u_udirect nFs) dtb_u_u945) 0) _u_ueffTok) in (let dtb_u_u955 = (match dtb_u_u953 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u957) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u957))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u958) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u958; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u945) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955))
  | _ -> failwith "DT: impossible branch"
))
))

# 1342 "Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u959 : string) (dtb_u_u960 : string) (dtb_u_u964 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u965 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u966 : t_CliOpts) -> (let dtb_u_u967 = (if (if (if (dtb_u_u966).f_CliOpts_optShowWarnings then true else (dtb_u_u966).f_CliOpts_optDenyWarnings) then true else (dtb_u_u966).f_CliOpts_optFix) then dtb_u_u965 else Core.C_List_Nil) in (let dtb_u_u968 = (if (if (dtb_u_u966).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u965) > 0) else false) then 1 else 0) in (Obj.repr ((fun dtb_u_u973 -> (let dtb_u_u976 = ((((((v_printDiagList_u_udirect dtb_u_u959) dtb_u_u960) dtb_u_u966) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u964); "] "])) dtb_u_u967) dtb_u_u973) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978))))))))

# 1342 "Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u967 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else Core.C_List_Nil) in (let dtb_u_u968 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u976 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u967) _u_ueffTok) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978)))))

# 1353 "Vunac/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1379 "Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u980 : string) (dtb_u_u983 : string) -> (Obj.repr ((fun dtb_u_u988 -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) in (if dtb_u_u991 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) else (let dtb_u_u993 = false in dtb_u_u993)))))))

# 1379 "Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u991 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u993 = false in dtb_u_u993))))

# 1385 "Vunac/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1388 "Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u996 : string) (dtb_u_u999 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u999) ^ "/test") in (Obj.repr ((fun dtb_u_u1005 -> (let dtb_u_u1008 = (((v_checkDirExists_u_udirect dtb_u_u996) dtb_u_u1000) dtb_u_u1005) in (if (Core.v_not dtb_u_u1008) then (let dtb_u_u1010 = Core.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((v_checkDirExists_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (if dtb_u_u1019 then (let dtb_u_u1027 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : string) -> (String.concat "" [dtb_u_u1000; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1031))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1027)) in dtb_u_u1029)) else (let dtb_u_u1033 = Core.C_List_Nil in dtb_u_u1033))))))))))

# 1388 "Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1008 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1000) _u_ueffTok) in (if (Core.v_not dtb_u_u1008) then (let dtb_u_u1010 = Core.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1019 then (let dtb_u_u1027 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : string) -> (String.concat "" [dtb_u_u1000; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1031))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1027)) in dtb_u_u1029)) else (let dtb_u_u1033 = Core.C_List_Nil in dtb_u_u1033)))))))

# 1428 "Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1035 : string) (dtb_u_u1038 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1038) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1039) -> (let dtb_u_u1041 = true in (Obj.repr ((fun dtb_u_u1042 -> dtb_u_u1041))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1035) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1038) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1428 "Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1039) -> (let dtb_u_u1041 = true in dtb_u_u1041)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1434 "Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1043 : string) (dtb_u_u1046 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1047 : t_CliOpts) -> (match (dtb_u_u1047).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1048) -> (let dtb_u_u1050 = dtb_u_u1048 in (Obj.repr ((fun dtb_u_u1051 -> dtb_u_u1050))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun dtb_u_u1056 -> (let dtb_u_u1059 = (((v_packageHasLibSurface_u_udirect dtb_u_u1043) dtb_u_u1046) dtb_u_u1056) in (let dtb_u_u1061 = (if dtb_u_u1059 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1061)))))
  | _ -> failwith "DT: impossible branch"
))

# 1434 "Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1048) -> (let dtb_u_u1050 = dtb_u_u1048 in dtb_u_u1050)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1059 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1061 = (if dtb_u_u1059 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1061))
  | _ -> failwith "DT: impossible branch"
))

# 1468 "Vunac/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__210, dtb__211) -> (if (dtb__210 = 0) then ((v_countFailures mc0) dtb__211) else ((v_countFailures 1) dtb__211))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1056 "Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1070 : string) (dtb_u_u1071 : string) (dtb_u_u1078 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u1079 : int) (dtb_u_u1080 : t_CliOpts) -> (match dtb_u_u1078 with
  | Core.C_List_Nil -> (let dtb_u_u1082 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1079; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1080 } in (Obj.repr ((fun dtb_u_u1083 -> dtb_u_u1082))))
  | _ -> (Obj.repr ((fun dtb_u_u1088 -> (let dtb_u_u1103 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1091 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1096 -> (let dtb_u_u1099 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1071) ((v_checkSpawnArgs dtb_u_u1080) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1091))) dtb_u_u1096) in (let dtb_u_u1101 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1099 } in dtb_u_u1101))))))) dtb_u_u1078) dtb_u_u1088) in (let dtb_u_u1112 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1111 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1071) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1111))))) dtb_u_u1103) dtb_u_u1088) in (let dtb_u_u1114 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1079) dtb_u_u1112); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1080 } in dtb_u_u1114))))))
))

# 1056 "Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u1082 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1082)
  | _ -> (let dtb_u_u1103 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1091 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1096 -> (let dtb_u_u1099 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1091))) dtb_u_u1096) in (let dtb_u_u1101 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1099 } in dtb_u_u1101))))))) mc0) _u_ueffTok) in (let dtb_u_u1112 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1111 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1111))))) dtb_u_u1103) _u_ueffTok) in (let dtb_u_u1114 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1112); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1114)))
))

# 1042 "Vunac/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1118 : string) (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1127 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (dtb_u_u1128 : int) (dtb_u_u1129 : t_CliOpts) -> (match dtb_u_u1127 with
  | Core.C_List__x58__x58_ (dtb_u_u1130, dtb_u_u1131) -> (Obj.repr ((fun dtb_u_u1136 -> (let dtb_u_u1139 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1119) dtb_u_u1120) dtb_u_u1130) dtb_u_u1128) dtb_u_u1129) dtb_u_u1136) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1119) dtb_u_u1120) dtb_u_u1131) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1139)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1139)) dtb_u_u1136)))))
  | Core.C_List_Nil -> (let dtb_u_u1141 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1128; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1129 } in (Obj.repr ((fun dtb_u_u1142 -> dtb_u_u1141))))
  | _ -> failwith "DT: impossible branch"
))
# 1042 "Vunac/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1130, dtb_u_u1131) -> (let dtb_u_u1139 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1130) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1131) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1139)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1139)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u1141 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1141)
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__222) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__223) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__223) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1157) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1158) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1158) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1490 "Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1159 : string) (dtb_u_u1160 : string) (dtb_u_u1161 : string) (dtb_u_u1166 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1167 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1167) then (let dtb_u_u1169 = false in (Obj.repr ((fun dtb_u_u1170 -> dtb_u_u1169)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1159) dtb_u_u1160) dtb_u_u1161) dtb_u_u1167)))

# 1490 "Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1169 = false in dtb_u_u1169) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1495 "Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1171 : string) (dtb_u_u1172 : string) (dtb_u_u1176 : string) (dtb_u_u1177 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1178 : t_CliOpts) -> (let dtb_u_u1179 = (if (if (if (dtb_u_u1178).f_CliOpts_optShowWarnings then true else (dtb_u_u1178).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1178).f_CliOpts_optFix) then dtb_u_u1177 else Core.C_List_Nil) in (let dtb_u_u1180 = (if (if (dtb_u_u1178).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1177) > 0) else false) then 1 else 0) in (Obj.repr ((fun dtb_u_u1185 -> (let dtb_u_u1188 = ((((((v_printDiagList_u_udirect dtb_u_u1171) dtb_u_u1172) dtb_u_u1178) "") dtb_u_u1179) dtb_u_u1185) in (let dtb_u_u1190 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1180; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1188) } in dtb_u_u1190))))))))

# 1495 "Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1179 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else Core.C_List_Nil) in (let dtb_u_u1180 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1188 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1179) _u_ueffTok) in (let dtb_u_u1190 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1180; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1188) } in dtb_u_u1190)))))

# 1565 "Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1192 : string) (dtb_u_u1193 : string) (dtb_u_u1194 : string) (dtb_u_u1195 : string) (dtb_u_u1201 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1202 : string) (dtb_u_u1203 : t_CliOpts) (dtb_u_u1204 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1203).f_CliOpts_optContinueOnError then (Obj.repr ((fun dtb_u_u1209 -> (let dtb_u_u1212 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1192) dtb_u_u1194) dtb_u_u1195) dtb_u_u1201) dtb_u_u1202) dtb_u_u1209) in (match dtb_u_u1212 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1213) -> (let dtb_u_u1214 = ((v_takeDiags (dtb_u_u1203).f_CliOpts_optMaxErrors) dtb_u_u1213) in (let dtb_u_u1222 = ((((((v_printDiagList_u_udirect dtb_u_u1192) dtb_u_u1193) dtb_u_u1203) "") dtb_u_u1214) dtb_u_u1209) in (if ((B_dData_dList.v_length dtb_u_u1214) = 0) then (((((v_printDiag_u_udirect dtb_u_u1192) dtb_u_u1193) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222)) dtb_u_u1204) dtb_u_u1209) else (let dtb_u_u1224 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222) } in dtb_u_u1224))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1226) -> (((((v_printDiag_u_udirect dtb_u_u1192) dtb_u_u1193) dtb_u_u1203) dtb_u_u1204) dtb_u_u1209)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1192) dtb_u_u1193) dtb_u_u1203) dtb_u_u1204)))

# 1565 "Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1212 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1212 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1213) -> (let dtb_u_u1214 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1213) in (let dtb_u_u1222 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1214) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1214) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222)) e) _u_ueffTok) else (let dtb_u_u1224 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222) } in dtb_u_u1224))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1226) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1653 "Vunac/Driver/CompilerCli.vuna"
let v_buildEntry = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dPackages_dPkg.v_packageEntry mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 1678 "Vunac/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (v_isWorkspaceRoot dtb__233)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1686 "Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1232 : string) (dtb_u_u1235 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match dtb_u_u1235 with
  | Core.C_List__x58__x58_ (dtb_u_u1236, dtb_u_u1237) -> (match dtb_u_u1237 with
  | Core.C_List_Nil -> (Obj.repr ((fun dtb_u_u1242 -> (let dtb_u_u1245 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1232) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1236)) dtb_u_u1242) in (let dtb_u_u1247 = (Core.v_not dtb_u_u1245) in dtb_u_u1247)))))
  | _ -> (let dtb_u_u1250 = false in (Obj.repr ((fun dtb_u_u1251 -> dtb_u_u1250))))
)
  | _ -> (let dtb_u_u1253 = false in (Obj.repr ((fun dtb_u_u1254 -> dtb_u_u1253))))
))

# 1686 "Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1236, dtb_u_u1237) -> (match dtb_u_u1237 with
  | Core.C_List_Nil -> (let dtb_u_u1245 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1236)) _u_ueffTok) in (let dtb_u_u1247 = (Core.v_not dtb_u_u1245) in dtb_u_u1247))
  | _ -> (let dtb_u_u1250 = false in dtb_u_u1250)
)
  | _ -> (let dtb_u_u1253 = false in dtb_u_u1253)
))

# 1693 "Vunac/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "no package to build"
  | Core.C_List__x58__x58_ (dtb__238, dtb__239) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__238); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1705 "Vunac/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__240, dtb__241) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__240) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__240)) else ((v_findPackageByName mc0) dtb__241))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1698 "Vunac/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (match ((v_findPackageByName dtb__242) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__242))
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__243, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1726 "Vunac/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1740 "Vunac/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (if mc0 then (String.concat "" [dtb__244; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__244)
  | _ -> failwith "DT: impossible branch"
))

# 1865 "Vunac/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1280 : bool) (dtb_u_u1281 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1286 -> (let dtb_u_u1289 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1275) dtb_u_u1276) dtb_u_u1281) dtb_u_u1286) in (let dtb_u_u1291 = (match dtb_u_u1289 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1293) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1293))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1294) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1280) dtb_u_u1294)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1291))))))

# 1865 "Vunac/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1289 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1291 = (match dtb_u_u1289 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1293) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1293))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1294) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1294)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1291)))

# 1876 "Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1295 : string) (dtb_u_u1298 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1299 : string) -> (match dtb_u_u1298 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1300) -> (let dtb_u_u1302 = 0 in (Obj.repr ((fun dtb_u_u1303 -> dtb_u_u1302))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1295) dtb_u_u1299)
  | _ -> failwith "DT: impossible branch"
))

# 1876 "Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1300) -> (let dtb_u_u1302 = 0 in dtb_u_u1302)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1882 "Vunac/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1304 : string) (dtb_u_u1305 : string) (dtb_u_u1306 : string) (dtb_u_u1307 : string) (dtb_u_u1313 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1314 : string) (dtb_u_u1315 : string) (dtb_u_u1316 : string) (dtb_u_u1317 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1322 -> (let dtb_u_u1325 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1304) dtb_u_u1307) (dtb_u_u1315 ^ "/bin")) dtb_u_u1322) in (let dtb_u_u1333 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1307) dtb_u_u1315) ("bin/" ^ dtb_u_u1316)) dtb_u_u1316) dtb_u_u1322) in (match dtb_u_u1333 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1334) -> (((((v_printDiag_u_udirect dtb_u_u1304) dtb_u_u1305) dtb_u_u1317) dtb_u_u1334) dtb_u_u1322)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1335) -> (let dtb_u_u1343 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1304) dtb_u_u1306) dtb_u_u1315) dtb_u_u1313) dtb_u_u1314) true) dtb_u_u1322) in (let dtb_u_u1351 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1305) (String.concat "" ["built "; dtb_u_u1315; "/bin/"; dtb_u_u1316; "\n"])) dtb_u_u1322) in (let dtb_u_u1353 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1317 } in dtb_u_u1353)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1882 "Vunac/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1325 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1333 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1333 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1334) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1334) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1335) -> (let dtb_u_u1343 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1351 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1353 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1353)))
  | _ -> failwith "DT: impossible branch"
))))

# 1899 "Vunac/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1904 "Vunac/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1517 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1358 : string) (dtb_u_u1359 : string) (dtb_u_u1360 : string) (dtb_u_u1361 : string) (dtb_u_u1367 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1368 : string) (dtb_u_u1369 : t_CliOpts) (dtb_u_u1370 : int) -> (Obj.repr ((fun dtb_u_u1375 -> (let dtb_u_u1378 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1358) dtb_u_u1360) dtb_u_u1361) dtb_u_u1367) dtb_u_u1368) dtb_u_u1375) in (match dtb_u_u1378 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1379) -> (((((v_printDiag_u_udirect dtb_u_u1358) dtb_u_u1359) dtb_u_u1369) dtb_u_u1379) dtb_u_u1375)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1380) -> (let dtb_u_u1381 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1368)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1380)) in (if (dtb_u_u1370 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1358) dtb_u_u1359) dtb_u_u1368) dtb_u_u1381) dtb_u_u1369) dtb_u_u1375) else (let dtb_u_u1389 = (((v_applyFixableWarnings_u_udirect dtb_u_u1358) dtb_u_u1381) dtb_u_u1375) in (let dtb_u_u1390 = dtb_u_u1389 in (match dtb_u_u1390 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1391) -> (match dtb_u_u1391 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1392; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1393 } -> (if (dtb_u_u1392 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1358) dtb_u_u1359) dtb_u_u1368) dtb_u_u1381) dtb_u_u1369) dtb_u_u1375) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1358) dtb_u_u1359) dtb_u_u1360) dtb_u_u1361) dtb_u_u1367) dtb_u_u1368) dtb_u_u1369) (dtb_u_u1370 - 1)) dtb_u_u1375))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1394) -> (((((v_printDiag_u_udirect dtb_u_u1358) dtb_u_u1359) dtb_u_u1369) dtb_u_u1394) dtb_u_u1375)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1517 "Vunac/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1378 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1378 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1379) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1379) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1380) -> (let dtb_u_u1381 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1380)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1381) o) _u_ueffTok) else (let dtb_u_u1389 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1381) _u_ueffTok) in (let dtb_u_u1390 = dtb_u_u1389 in (match dtb_u_u1390 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1391) -> (match dtb_u_u1391 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1392; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1393 } -> (if (dtb_u_u1392 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1381) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1394) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1394) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1506 "Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1395 : string) (dtb_u_u1396 : string) (dtb_u_u1397 : string) (dtb_u_u1398 : string) (dtb_u_u1404 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1405 : string) (dtb_u_u1406 : t_CliOpts) -> (if (dtb_u_u1406).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1395) dtb_u_u1396) dtb_u_u1397) dtb_u_u1398) dtb_u_u1404) dtb_u_u1405) dtb_u_u1406) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1411 -> (let dtb_u_u1414 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1395) dtb_u_u1397) dtb_u_u1398) dtb_u_u1404) dtb_u_u1405) dtb_u_u1411) in (match dtb_u_u1414 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415) -> (((((v_printDiag_u_udirect dtb_u_u1395) dtb_u_u1396) dtb_u_u1406) dtb_u_u1415) dtb_u_u1411)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1416) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1395) dtb_u_u1396) dtb_u_u1405) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1405)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1416))) dtb_u_u1406) dtb_u_u1411)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1506 "Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1414 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1414 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1415) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1416) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1416))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1406 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1417 : string) (dtb_u_u1418 : string) (dtb_u_u1419 : string) (dtb_u_u1420 : string) (dtb_u_u1426 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1427 : string Core.t_List) (dtb_u_u1428 : int) (dtb_u_u1429 : t_CliOpts) -> (match dtb_u_u1427 with
  | Core.C_List__x58__x58_ (dtb_u_u1430, dtb_u_u1431) -> (Obj.repr ((fun dtb_u_u1436 -> (let dtb_u_u1439 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1417) dtb_u_u1418) dtb_u_u1419) dtb_u_u1420) dtb_u_u1426) dtb_u_u1430) dtb_u_u1429) dtb_u_u1436) in (let dtb_u_u1440 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1439) > dtb_u_u1428) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1439) else dtb_u_u1428) in (((((((((v_checkTestSources_u_udirect dtb_u_u1417) dtb_u_u1418) dtb_u_u1419) dtb_u_u1420) dtb_u_u1426) dtb_u_u1431) dtb_u_u1440) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1439)) dtb_u_u1436))))))
  | Core.C_List_Nil -> (let dtb_u_u1442 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1429 } in (Obj.repr ((fun dtb_u_u1443 -> dtb_u_u1442))))
  | _ -> failwith "DT: impossible branch"
))
# 1406 "Vunac/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string Core.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u1430, dtb_u_u1431) -> (let dtb_u_u1439 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1430) mc3) _u_ueffTok) in (let dtb_u_u1440 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1439) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1439) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1431) dtb_u_u1440) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1439)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u1442 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1442)
  | _ -> failwith "DT: impossible branch"
))

# 1414 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1444 : string) (dtb_u_u1445 : string) (dtb_u_u1446 : string) (dtb_u_u1447 : string) (dtb_u_u1453 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1454 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1459 -> (let dtb_u_u1462 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1444) dtb_u_u1446) dtb_u_u1453) dtb_u_u1459) in (match dtb_u_u1462 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1463) -> (((((v_printDiag_u_udirect dtb_u_u1444) dtb_u_u1445) dtb_u_u1454) dtb_u_u1463) dtb_u_u1459)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1464) -> (let dtb_u_u1472 = (((v_collectCheckTestSources_u_udirect dtb_u_u1444) dtb_u_u1453) dtb_u_u1459) in (let dtb_u_u1473 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1454).f_CliOpts_optRelease) dtb_u_u1464) in (((((((((v_checkTestSources_u_udirect dtb_u_u1444) dtb_u_u1445) dtb_u_u1446) dtb_u_u1447) dtb_u_u1473) dtb_u_u1472) 0) dtb_u_u1454) dtb_u_u1459)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1414 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1462 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1462 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1463) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1463) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1464) -> (let dtb_u_u1472 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1473 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1464) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1473) dtb_u_u1472) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1547 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1474 : string) (dtb_u_u1475 : string) (dtb_u_u1476 : string) (dtb_u_u1477 : string) (dtb_u_u1483 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1484 : string) (dtb_u_u1485 : t_CliOpts) (dtb_u_u1486 : int) -> (Obj.repr ((fun dtb_u_u1491 -> (let dtb_u_u1494 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1474) dtb_u_u1476) dtb_u_u1477) dtb_u_u1483) dtb_u_u1484) dtb_u_u1491) in (match dtb_u_u1494 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1495) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1474) dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1483) dtb_u_u1484) dtb_u_u1485) dtb_u_u1495) dtb_u_u1491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1496) -> (let dtb_u_u1497 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1484)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1496)) in (if (dtb_u_u1486 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1474) dtb_u_u1475) dtb_u_u1484) dtb_u_u1497) dtb_u_u1485) dtb_u_u1491) else (let dtb_u_u1505 = (((v_applyFixableWarnings_u_udirect dtb_u_u1474) dtb_u_u1497) dtb_u_u1491) in (let dtb_u_u1506 = dtb_u_u1505 in (match dtb_u_u1506 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1507) -> (match dtb_u_u1507 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1508; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1509 } -> (if (dtb_u_u1508 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1474) dtb_u_u1475) dtb_u_u1484) dtb_u_u1497) dtb_u_u1485) dtb_u_u1491) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1474) dtb_u_u1475) dtb_u_u1476) dtb_u_u1477) dtb_u_u1483) dtb_u_u1484) dtb_u_u1485) (dtb_u_u1486 - 1)) dtb_u_u1491))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1510) -> (((((v_printDiag_u_udirect dtb_u_u1474) dtb_u_u1475) dtb_u_u1485) dtb_u_u1510) dtb_u_u1491)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1547 "Vunac/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1494 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1494 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1495) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1495) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1496) -> (let dtb_u_u1497 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1496)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1497) o) _u_ueffTok) else (let dtb_u_u1505 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1497) _u_ueffTok) in (let dtb_u_u1506 = dtb_u_u1505 in (match dtb_u_u1506 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1507) -> (match dtb_u_u1507 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1508; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1509 } -> (if (dtb_u_u1508 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1497) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1510) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1510) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1536 "Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1511 : string) (dtb_u_u1512 : string) (dtb_u_u1513 : string) (dtb_u_u1514 : string) (dtb_u_u1520 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1521 : string) (dtb_u_u1522 : t_CliOpts) -> (if (dtb_u_u1522).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1511) dtb_u_u1512) dtb_u_u1513) dtb_u_u1514) dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1527 -> (let dtb_u_u1530 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1511) dtb_u_u1513) dtb_u_u1514) dtb_u_u1520) dtb_u_u1521) dtb_u_u1527) in (match dtb_u_u1530 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1531) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1511) dtb_u_u1512) dtb_u_u1513) dtb_u_u1514) dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) dtb_u_u1531) dtb_u_u1527)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1532) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1511) dtb_u_u1512) dtb_u_u1521) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1521)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1532))) dtb_u_u1522) dtb_u_u1527)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1536 "Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1530 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1530 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1531) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1531) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1532) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1532))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1472 "Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1533 : string) (dtb_u_u1534 : string) (dtb_u_u1535 : string) (dtb_u_u1536 : string) (dtb_u_u1542 : string) (dtb_u_u1543 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1548 -> (let dtb_u_u1551 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1533) dtb_u_u1535) dtb_u_u1542) dtb_u_u1548) in (match dtb_u_u1551 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1552) -> (((((v_printDiag_u_udirect dtb_u_u1533) dtb_u_u1534) dtb_u_u1543) dtb_u_u1552) dtb_u_u1548)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1553) -> (let dtb_u_u1554 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1543).f_CliOpts_optRelease) dtb_u_u1553) in (let dtb_u_u1555 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1554)) dtb_u_u1543) in (let dtb_u_u1563 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1533) dtb_u_u1535) dtb_u_u1536) dtb_u_u1554) dtb_u_u1542) dtb_u_u1548) in (if dtb_u_u1563 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1536) dtb_u_u1554) dtb_u_u1542) dtb_u_u1555) dtb_u_u1548) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1533) dtb_u_u1534) dtb_u_u1535) dtb_u_u1536) dtb_u_u1554) dtb_u_u1542) dtb_u_u1555) dtb_u_u1548)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1472 "Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1551 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1551 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1552) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1552) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1553) -> (let dtb_u_u1554 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1553) in (let dtb_u_u1555 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1554)) o) in (let dtb_u_u1563 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1554) path) _u_ueffTok) in (if dtb_u_u1563 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1554) path) dtb_u_u1555) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1554) path) dtb_u_u1555) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1908 "Vunac/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1919 "Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1569 : string) (dtb_u_u1570 : string) (dtb_u_u1571 : string) (dtb_u_u1576 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1577 : t_CliOpts) (dtb_u_u1578 : string) (dtb_u_u1579 : int) -> (let dtb_u_u1580 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1576) in (let dtb_u_u1581 = (if (if (dtb_u_u1577).f_CliOpts_optShowWarnings then true else (dtb_u_u1577).f_CliOpts_optDenyWarnings) then dtb_u_u1580 else Core.C_List_Nil) in (Obj.repr ((fun dtb_u_u1586 -> (let dtb_u_u1589 = ((((((v_printDiagList_u_udirect dtb_u_u1569) dtb_u_u1570) dtb_u_u1577) "") dtb_u_u1581) dtb_u_u1586) in (if (if (dtb_u_u1577).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1580) > 0) else false) then (let dtb_u_u1597 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1569) dtb_u_u1578) dtb_u_u1586) in (let dtb_u_u1599 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1589) } in dtb_u_u1599)) else (let dtb_u_u1602 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1579; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1589) } in dtb_u_u1602)))))))))

# 1919 "Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1580 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1581 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1580 else Core.C_List_Nil) in (let dtb_u_u1589 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1581) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1580) > 0) else false) then (let dtb_u_u1597 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1599 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1589) } in dtb_u_u1599)) else (let dtb_u_u1602 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1589) } in dtb_u_u1602))))))

# 877 "Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1604 : string) (dtb_u_u1605 : string) (dtb_u_u1606 : string) (dtb_u_u1607 : string) (dtb_u_u1608 : string) (dtb_u_u1615 : bool) (dtb_u_u1616 : string) (dtb_u_u1617 : string) (dtb_u_u1618 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1623 -> (let dtb_u_u1626 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1604) dtb_u_u1607) dtb_u_u1616) dtb_u_u1623) in (match dtb_u_u1626 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1627) -> (((((v_printDiag_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1618) dtb_u_u1627) dtb_u_u1623)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1628) -> (let dtb_u_u1629 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1618).f_CliOpts_optRelease) dtb_u_u1628) in (let dtb_u_u1630 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1629)) dtb_u_u1618) in (let dtb_u_u1638 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1606) dtb_u_u1607) dtb_u_u1608) dtb_u_u1629) dtb_u_u1616) dtb_u_u1615) dtb_u_u1617) (dtb_u_u1618).f_CliOpts_optTarget) dtb_u_u1623) in (match dtb_u_u1638 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1639) -> (((((v_printDiag_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1630) dtb_u_u1639) dtb_u_u1623)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1640) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1608) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1640)) dtb_u_u1630) dtb_u_u1617) 0) dtb_u_u1623)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 877 "Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1626 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1626 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1627) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1627) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1628) -> (let dtb_u_u1629 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1628) in (let dtb_u_u1630 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1629)) o) in (let dtb_u_u1638 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1629) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1638 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1639) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1630) dtb_u_u1639) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1640) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1640)) dtb_u_u1630) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 893 "Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1641 : string) (dtb_u_u1642 : string) (dtb_u_u1643 : string) (dtb_u_u1644 : string) (dtb_u_u1645 : string) (dtb_u_u1652 : bool) (dtb_u_u1653 : string) (dtb_u_u1654 : string) (dtb_u_u1655 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1660 -> (let dtb_u_u1663 = (((((v_executablePackage_u_udirect dtb_u_u1641) dtb_u_u1644) "compile") dtb_u_u1653) dtb_u_u1660) in (match dtb_u_u1663 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1664) -> (((((v_printDiag_u_udirect dtb_u_u1641) dtb_u_u1642) dtb_u_u1655) dtb_u_u1664) dtb_u_u1660)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1665) -> (let dtb_u_u1666 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1665))) dtb_u_u1655) in (let dtb_u_u1674 = (((((v_appContextEff_u_udirect dtb_u_u1641) dtb_u_u1644) (dtb_u_u1655).f_CliOpts_optRelease) dtb_u_u1665) dtb_u_u1660) in (match dtb_u_u1674 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1675) -> (((((v_printDiag_u_udirect dtb_u_u1641) dtb_u_u1642) dtb_u_u1666) dtb_u_u1675) dtb_u_u1660)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1676) -> (let dtb_u_u1684 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1641) dtb_u_u1642) dtb_u_u1643) dtb_u_u1644) dtb_u_u1645) dtb_u_u1676) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1665)) dtb_u_u1652) dtb_u_u1654) (dtb_u_u1655).f_CliOpts_optTarget) dtb_u_u1660) in (match dtb_u_u1684 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1685) -> (((((v_printDiag_u_udirect dtb_u_u1641) dtb_u_u1642) dtb_u_u1666) dtb_u_u1685) dtb_u_u1660)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1686) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1641) dtb_u_u1642) dtb_u_u1645) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1686)) dtb_u_u1666) dtb_u_u1654) 0) dtb_u_u1660)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 893 "Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1663 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1663 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1664) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1664) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1665) -> (let dtb_u_u1666 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1665))) o) in (let dtb_u_u1674 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1665) _u_ueffTok) in (match dtb_u_u1674 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1675) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1666) dtb_u_u1675) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1676) -> (let dtb_u_u1684 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1676) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1665)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1684 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1685) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1666) dtb_u_u1685) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1686) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1686)) dtb_u_u1666) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 852 "Vunac/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1687 : string) (dtb_u_u1688 : string) (dtb_u_u1689 : string) (dtb_u_u1690 : string) (dtb_u_u1691 : string) (dtb_u_u1698 : bool) (dtb_u_u1699 : string) (dtb_u_u1700 : string) (dtb_u_u1701 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1706 -> (let dtb_u_u1709 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1687) dtb_u_u1699) dtb_u_u1706) in (if dtb_u_u1709 then (let dtb_u_u1717 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1687) dtb_u_u1699) dtb_u_u1706) in (if dtb_u_u1717 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1690) dtb_u_u1691) dtb_u_u1698) dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1706) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1687) dtb_u_u1688) dtb_u_u1689) dtb_u_u1690) dtb_u_u1691) dtb_u_u1698) dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1706))) else (((v_withOpts_u_udirect dtb_u_u1701) ((v_dtPathErr dtb_u_u1688) dtb_u_u1699)) dtb_u_u1706)))))))

# 852 "Vunac/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1709 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1709 then (let dtb_u_u1717 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1717 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 845 "Vunac/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__332) dtb__333) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 845 "Vunac/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1734) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1735) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1734) dtb_u_u1735) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 819 "Vunac/Driver/CompilerCli.vuna"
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
# 819 "Vunac/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1753 = args in (match dtb_u_u1753 with
  | Core.C_List__x58__x58_ (dtb_u_u1754, dtb_u_u1755) -> (if (dtb_u_u1754 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1755) o) _u_ueffTok) else (if (dtb_u_u1754 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1755) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1754 = "--target") then (match dtb_u_u1755 with
  | Core.C_List__x58__x58_ (dtb_u_u1756, dtb_u_u1757) -> (if (v_isKnownTarget dtb_u_u1756) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1757) ((v_markTarget dtb_u_u1756) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1754) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1754)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1754))) outDir) dtb_u_u1755) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1758) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1754))) dtb_u_u1755) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1759) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1754) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1754)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1754))) outDir) dtb_u_u1755) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1760) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1754))) dtb_u_u1755) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1761) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 816 "Vunac/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 816 "Vunac/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1746 "Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1776 : string) (dtb_u_u1777 : string) (dtb_u_u1778 : string) (dtb_u_u1779 : string) (dtb_u_u1785 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1786 : string) (dtb_u_u1787 : string) (dtb_u_u1788 : bool) (dtb_u_u1789 : bool) (dtb_u_u1790 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1791 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1792 : t_CliOpts) -> (let dtb_u_u1793 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1791) in (let dtb_u_u1794 = (dtb_u_u1786 = "native") in (let dtb_u_u1795 = (((v_buildOutDir dtb_u_u1789) dtb_u_u1790) dtb_u_u1791) in (let dtb_u_u1796 = (dtb_u_u1795 ^ "/build.sh") in (let dtb_u_u1797 = (if dtb_u_u1794 then dtb_u_u1796 else (dtb_u_u1795 ^ "/main.wat")) in (let dtb_u_u1798 = (if dtb_u_u1794 then (String.concat "" [dtb_u_u1795; "/bin/"; dtb_u_u1793]) else (dtb_u_u1795 ^ "/main.wasm")) in (Obj.repr ((fun dtb_u_u1803 -> (let dtb_u_u1806 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1776) dtb_u_u1778) dtb_u_u1779) dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) true) dtb_u_u1795) dtb_u_u1803) in (match dtb_u_u1806 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1807) -> (((((v_printDiag_u_udirect dtb_u_u1776) dtb_u_u1777) dtb_u_u1792) dtb_u_u1807) dtb_u_u1803)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1808) -> (let dtb_u_u1809 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1808) in (let dtb_u_u1810 = (if dtb_u_u1794 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1793) dtb_u_u1809) else (v_wasmBuildScript (dtb_u_u1792).f_CliOpts_optWasmOpt)) in (let dtb_u_u1818 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1776) dtb_u_u1778) dtb_u_u1779) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1791)) dtb_u_u1803) in (let dtb_u_u1826 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1776) (dtb_u_u1795 ^ "/build-id")) (dtb_u_u1818 ^ "\n")) dtb_u_u1803) in (let dtb_u_u1834 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1776) dtb_u_u1796) dtb_u_u1810) dtb_u_u1803) in (let dtb_u_u1840 = Obj.obj ((if dtb_u_u1788 then (Obj.repr ((fun dtb_u_u1846 -> (let dtb_u_u1849 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1777) (String.concat "" ["wrote "; dtb_u_u1797; "\n"])) dtb_u_u1846) in (let dtb_u_u1851 = 0 in dtb_u_u1851))))) else (Obj.repr ((fun dtb_u_u1857 -> (let dtb_u_u1858 = Obj.obj ((if dtb_u_u1794 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1776) dtb_u_u1779) (dtb_u_u1795 ^ "/bin")) else (let dtb_u_u1861 = 0 in (Obj.repr ((fun dtb_u_u1862 -> dtb_u_u1861)))))) in (let dtb_u_u1863 = (dtb_u_u1858 dtb_u_u1857) in (let dtb_u_u1871 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1779) dtb_u_u1795) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u1857) in (if (dtb_u_u1871 = 0) then (let dtb_u_u1879 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1777) (String.concat "" ["wrote "; dtb_u_u1798; "\n"])) dtb_u_u1857) in (let dtb_u_u1881 = 0 in dtb_u_u1881)) else (let dtb_u_u1890 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1777) (if dtb_u_u1794 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1871); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1871); "\n"]))) dtb_u_u1857) in (let dtb_u_u1892 = 1 in dtb_u_u1892))))))))))) in (let dtb_u_u1894 = (dtb_u_u1840 dtb_u_u1803) in (if (dtb_u_u1894 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1776) dtb_u_u1777) dtb_u_u1779) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1808)) dtb_u_u1792) dtb_u_u1795) 0) dtb_u_u1803) else (let dtb_u_u1896 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1792 } in dtb_u_u1896)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1746 "Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1793 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1794 = (target = "native") in (let dtb_u_u1795 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1796 = (dtb_u_u1795 ^ "/build.sh") in (let dtb_u_u1797 = (if dtb_u_u1794 then dtb_u_u1796 else (dtb_u_u1795 ^ "/main.wat")) in (let dtb_u_u1798 = (if dtb_u_u1794 then (String.concat "" [dtb_u_u1795; "/bin/"; dtb_u_u1793]) else (dtb_u_u1795 ^ "/main.wasm")) in (let dtb_u_u1806 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) entry) true) dtb_u_u1795) _u_ueffTok) in (match dtb_u_u1806 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1807) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1807) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1808) -> (let dtb_u_u1809 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1808) in (let dtb_u_u1810 = (if dtb_u_u1794 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1793) dtb_u_u1809) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1818 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1826 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1795 ^ "/build-id")) (dtb_u_u1818 ^ "\n")) _u_ueffTok) in (let dtb_u_u1834 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1796) dtb_u_u1810) _u_ueffTok) in (let dtb_u_u1840 = Obj.obj ((if noCompile then (Obj.repr ((fun dtb_u_u1846 -> (let dtb_u_u1849 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1797; "\n"])) dtb_u_u1846) in (let dtb_u_u1851 = 0 in dtb_u_u1851))))) else (Obj.repr ((fun dtb_u_u1857 -> (let dtb_u_u1858 = Obj.obj ((if dtb_u_u1794 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1795 ^ "/bin")) else (let dtb_u_u1861 = 0 in (Obj.repr ((fun dtb_u_u1862 -> dtb_u_u1861)))))) in (let dtb_u_u1863 = (dtb_u_u1858 dtb_u_u1857) in (let dtb_u_u1871 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1795) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u1857) in (if (dtb_u_u1871 = 0) then (let dtb_u_u1879 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1798; "\n"])) dtb_u_u1857) in (let dtb_u_u1881 = 0 in dtb_u_u1881)) else (let dtb_u_u1890 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1794 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1871); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1871); "\n"]))) dtb_u_u1857) in (let dtb_u_u1892 = 1 in dtb_u_u1892))))))))))) in (let dtb_u_u1894 = (dtb_u_u1840 _u_ueffTok) in (if (dtb_u_u1894 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1808)) o) dtb_u_u1795) 0) _u_ueffTok) else (let dtb_u_u1896 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1896)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1787 "Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1900 : string) (dtb_u_u1901 : string) (dtb_u_u1902 : string) (dtb_u_u1909 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1910 : string) (dtb_u_u1911 : bool) (dtb_u_u1912 : bool) (dtb_u_u1913 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1914 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1915 : t_CliOpts) -> (let dtb_u_u1916 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1914) in (Obj.repr ((fun dtb_u_u1921 -> (let dtb_u_u1924 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1898) dtb_u_u1910) dtb_u_u1921) in (if dtb_u_u1924 then (let dtb_u_u1925 = (((v_buildOutDir dtb_u_u1912) dtb_u_u1913) dtb_u_u1914) in (if dtb_u_u1911 then (let dtb_u_u1933 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1902) dtb_u_u1909) dtb_u_u1910) true) dtb_u_u1925) dtb_u_u1921) in (match dtb_u_u1933 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1934) -> (((((v_printDiag_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1915) dtb_u_u1934) dtb_u_u1921)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1935) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1902) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1935)) dtb_u_u1915) dtb_u_u1925) 0) dtb_u_u1921)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1936 = (String.concat "" [dtb_u_u1925; "/bin/"; dtb_u_u1916]) in (let dtb_u_u1944 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u1898) dtb_u_u1901) dtb_u_u1925) dtb_u_u1909) dtb_u_u1910) dtb_u_u1936) dtb_u_u1921) in (if dtb_u_u1944 then (let dtb_u_u1952 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1899) (String.concat "" ["up to date: "; dtb_u_u1936; "\n"])) dtb_u_u1921) in (let dtb_u_u1954 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1915 } in dtb_u_u1954)) else (let dtb_u_u1963 = ((((v_cleanOutDir_u_udirect dtb_u_u1898) dtb_u_u1913) dtb_u_u1925) dtb_u_u1921) in (let dtb_u_u1971 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1902) dtb_u_u1909) dtb_u_u1910) true) dtb_u_u1925) dtb_u_u1921) in (match dtb_u_u1971 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1972) -> (((((v_printDiag_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1915) dtb_u_u1972) dtb_u_u1921)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1973) -> (let dtb_u_u1981 = ((((((((((v_buildLinked_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1901) dtb_u_u1902) dtb_u_u1909) dtb_u_u1910) dtb_u_u1925) dtb_u_u1916) dtb_u_u1915) dtb_u_u1921) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1981) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1902) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1973)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1981)) dtb_u_u1925) 0) dtb_u_u1921) else (let dtb_u_u1983 = dtb_u_u1981 in dtb_u_u1983)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1992 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1898) dtb_u_u1900) dtb_u_u1901) dtb_u_u1902) (dtb_u_u1915).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u1914) dtb_u_u1921) in (match dtb_u_u1992 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1993) -> (((((v_printDiag_u_udirect dtb_u_u1898) dtb_u_u1899) dtb_u_u1915) dtb_u_u1993) dtb_u_u1921)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1994) -> (let dtb_u_u2002 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1899) (String.concat "" ["skipped (library): "; dtb_u_u1916; "\n"])) dtb_u_u1921) in (let dtb_u_u2004 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1915 } in dtb_u_u2004))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1787 "Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1916 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1924 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1924 then (let dtb_u_u1925 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1933 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1925) _u_ueffTok) in (match dtb_u_u1933 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1934) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1934) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1935) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1935)) o) dtb_u_u1925) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1936 = (String.concat "" [dtb_u_u1925; "/bin/"; dtb_u_u1916]) in (let dtb_u_u1944 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1925) ctx) entry) dtb_u_u1936) _u_ueffTok) in (if dtb_u_u1944 then (let dtb_u_u1952 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1936; "\n"])) _u_ueffTok) in (let dtb_u_u1954 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1954)) else (let dtb_u_u1963 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1925) _u_ueffTok) in (let dtb_u_u1971 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1925) _u_ueffTok) in (match dtb_u_u1971 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1972) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1972) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1973) -> (let dtb_u_u1981 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1925) dtb_u_u1916) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1981) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1973)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1981)) dtb_u_u1925) 0) _u_ueffTok) else (let dtb_u_u1983 = dtb_u_u1981 in dtb_u_u1983)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1992 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u1992 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1993) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1993) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1994) -> (let dtb_u_u2002 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1916; "\n"])) _u_ueffTok) in (let dtb_u_u2004 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2004))
  | _ -> failwith "DT: impossible branch"
))))))

# 1841 "Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2006 : string) (dtb_u_u2007 : string) (dtb_u_u2008 : string) (dtb_u_u2009 : string) (dtb_u_u2010 : string) (dtb_u_u2017 : bool) (dtb_u_u2018 : bool) (dtb_u_u2019 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2020 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2021 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2022 : t_CliOpts) -> (let dtb_u_u2023 = ((v_buildEntry dtb_u_u2020) dtb_u_u2021) in (Obj.repr ((fun dtb_u_u2028 -> (let dtb_u_u2029 = Obj.obj ((match dtb_u_u2020 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2032 = true in (Obj.repr ((fun dtb_u_u2033 -> dtb_u_u2032))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2034) -> ((B_dEffect_dFs.v_fsFileExists dtb_u_u2006) dtb_u_u2023)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2035 = (dtb_u_u2029 dtb_u_u2028) in (if dtb_u_u2035 then (let dtb_u_u2043 = (((((v_appContextEff_u_udirect dtb_u_u2006) dtb_u_u2009) (dtb_u_u2022).f_CliOpts_optRelease) dtb_u_u2021) dtb_u_u2028) in (match dtb_u_u2043 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2044) -> (((((v_printDiag_u_udirect dtb_u_u2006) dtb_u_u2007) dtb_u_u2022) dtb_u_u2044) dtb_u_u2028)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2045) -> (if ((dtb_u_u2022).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2006) dtb_u_u2007) dtb_u_u2009) dtb_u_u2010) dtb_u_u2045) "wasm") dtb_u_u2023) dtb_u_u2017) dtb_u_u2018) dtb_u_u2019) dtb_u_u2021) dtb_u_u2022) dtb_u_u2028) else (if ((dtb_u_u2022).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2006) dtb_u_u2007) dtb_u_u2009) dtb_u_u2010) dtb_u_u2045) "native") dtb_u_u2023) dtb_u_u2017) dtb_u_u2018) dtb_u_u2019) dtb_u_u2021) dtb_u_u2022) dtb_u_u2028) else (((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2006) dtb_u_u2007) dtb_u_u2008) dtb_u_u2009) dtb_u_u2010) dtb_u_u2045) dtb_u_u2023) dtb_u_u2017) dtb_u_u2018) dtb_u_u2019) dtb_u_u2021) dtb_u_u2022) dtb_u_u2028)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect dtb_u_u2022) ((v_printErr dtb_u_u2007) ("no such entry file: " ^ dtb_u_u2023))) dtb_u_u2028)))))))))

# 1841 "Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2023 = ((v_buildEntry entryM) pkg) in (let dtb_u_u2029 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2032 = true in (Obj.repr ((fun dtb_u_u2033 -> dtb_u_u2032))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2034) -> ((B_dEffect_dFs.v_fsFileExists nFs) dtb_u_u2023)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2035 = (dtb_u_u2029 _u_ueffTok) in (if dtb_u_u2035 then (let dtb_u_u2043 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2043 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2044) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2044) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2045) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2045) "wasm") dtb_u_u2023) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2045) "native") dtb_u_u2023) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2045) dtb_u_u2023) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect o) ((v_printErr nConsole) ("no such entry file: " ^ dtb_u_u2023))) _u_ueffTok))))))

# 1832 "Vunac/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2046 : string) (dtb_u_u2047 : string) (dtb_u_u2048 : string) (dtb_u_u2049 : string) (dtb_u_u2050 : string) (dtb_u_u2057 : bool) (dtb_u_u2058 : bool) (dtb_u_u2059 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2060 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2061 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2062 : t_CliOpts) -> (if (dtb_u_u2062).f_CliOpts_optExplain then (Obj.repr ((fun dtb_u_u2067 -> (let dtb_u_u2068 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2062).f_CliOpts_optDiagFormat) then (let dtb_u_u2071 = 0 in (Obj.repr ((fun dtb_u_u2072 -> dtb_u_u2071)))) else ((((((v_printExplainEff dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2061))) in (let dtb_u_u2073 = (dtb_u_u2068 dtb_u_u2067) in ((((((((((((v_buildOneGo_u_udirect dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2060) dtb_u_u2061) dtb_u_u2062) dtb_u_u2067)))))) else (((((((((((v_buildOneGo dtb_u_u2046) dtb_u_u2047) dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2060) dtb_u_u2061) dtb_u_u2062)))

# 1832 "Vunac/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2068 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2071 = 0 in (Obj.repr ((fun dtb_u_u2072 -> dtb_u_u2071)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2073 = (dtb_u_u2068 _u_ueffTok) in ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok))) else ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok)))

# 1711 "Vunac/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2074 : string) (dtb_u_u2075 : string) (dtb_u_u2076 : string) (dtb_u_u2077 : string) (dtb_u_u2078 : string) (dtb_u_u2085 : bool) (dtb_u_u2086 : bool) (dtb_u_u2087 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2088 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2089 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2090 : int) (dtb_u_u2091 : t_CliOpts) -> (match dtb_u_u2089 with
  | Core.C_List__x58__x58_ (dtb_u_u2092, dtb_u_u2093) -> (Obj.repr ((fun dtb_u_u2098 -> (let dtb_u_u2101 = ((((((((((((v_buildOne_u_udirect dtb_u_u2074) dtb_u_u2075) dtb_u_u2076) dtb_u_u2077) dtb_u_u2078) dtb_u_u2085) dtb_u_u2086) dtb_u_u2087) dtb_u_u2088) dtb_u_u2092) dtb_u_u2091) dtb_u_u2098) in (let dtb_u_u2102 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2101) > dtb_u_u2090) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2101) else dtb_u_u2090) in (((((((((((((v_buildTargets_u_udirect dtb_u_u2074) dtb_u_u2075) dtb_u_u2076) dtb_u_u2077) dtb_u_u2078) dtb_u_u2085) dtb_u_u2086) dtb_u_u2087) dtb_u_u2088) dtb_u_u2093) dtb_u_u2102) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2101)) dtb_u_u2098))))))
  | Core.C_List_Nil -> (let dtb_u_u2104 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2090; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2091 } in (Obj.repr ((fun dtb_u_u2105 -> dtb_u_u2104))))
  | _ -> failwith "DT: impossible branch"
))
# 1711 "Vunac/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc5 : int) (mc6 : t_CliOpts) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u2092, dtb_u_u2093) -> (let dtb_u_u2101 = ((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2092) mc6) _u_ueffTok) in (let dtb_u_u2102 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2101) > mc5) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2101) else mc5) in (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2093) dtb_u_u2102) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2101)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u2104 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } in dtb_u_u2104)
  | _ -> failwith "DT: impossible branch"
))

# 1657 "Vunac/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2106 : string) (dtb_u_u2107 : string) (dtb_u_u2108 : string) (dtb_u_u2109 : string) (dtb_u_u2110 : string) (dtb_u_u2117 : bool) (dtb_u_u2118 : string) (dtb_u_u2119 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2120 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2121 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2122 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2127 -> (let dtb_u_u2130 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2106) dtb_u_u2109) dtb_u_u2118) dtb_u_u2127) in (match dtb_u_u2130 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2131) -> (((((v_printDiag_u_udirect dtb_u_u2106) dtb_u_u2107) dtb_u_u2122) dtb_u_u2131) dtb_u_u2127)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2132) -> (let dtb_u_u2138 = Obj.obj ((match dtb_u_u2121 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2140) -> (let dtb_u_u2142 = false in (Obj.repr ((fun dtb_u_u2143 -> dtb_u_u2142))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage dtb_u_u2106) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2132))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2144 = (dtb_u_u2138 dtb_u_u2127) in (if dtb_u_u2144 then (((v_withOpts_u_udirect dtb_u_u2122) ((v_printErr dtb_u_u2107) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2132)))) dtb_u_u2127) else (match ((v_selectBuildTargets dtb_u_u2120) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2132)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2145) -> (((((v_printDiag_u_udirect dtb_u_u2106) dtb_u_u2107) dtb_u_u2122) dtb_u_u2145) dtb_u_u2127)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2146) -> (((((((((((((v_buildTargets_u_udirect dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2109) dtb_u_u2110) dtb_u_u2117) (v_workspaceMultiOut dtb_u_u2132)) dtb_u_u2119) dtb_u_u2121) dtb_u_u2146) 0) dtb_u_u2122) dtb_u_u2127)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1657 "Vunac/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2130 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2130 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2131) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2131) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2132) -> (let dtb_u_u2138 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2140) -> (let dtb_u_u2142 = false in (Obj.repr ((fun dtb_u_u2143 -> dtb_u_u2142))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2132))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2144 = (dtb_u_u2138 _u_ueffTok) in (if dtb_u_u2144 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2132)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2132)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2145) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2145) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2146) -> (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2132)) outM) entryM) dtb_u_u2146) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1592 "Vunac/Driver/CompilerCli.vuna"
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
# 1592 "Vunac/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2166 = args in (match dtb_u_u2166 with
  | Core.C_List__x58__x58_ (dtb_u_u2167, dtb_u_u2168) -> (if (dtb_u_u2167 = "--no-compile") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb_u_u2168) o) _u_ueffTok) else (if (dtb_u_u2167 = "--explain") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2168) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2167 = "--release") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2168) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2167 = "--wasm-opt") then (match dtb_u_u2168 with
  | Core.C_List__x58__x58_ (dtb_u_u2169, dtb_u_u2170) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2169) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2169)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2169) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2171) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2170) ((v_markWasmOpt dtb_u_u2171) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2167 = "--target") then (match dtb_u_u2168 with
  | Core.C_List__x58__x58_ (dtb_u_u2172, dtb_u_u2173) -> (if (v_isKnownTarget dtb_u_u2172) then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2173) ((v_markTarget dtb_u_u2172) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2167) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2167)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2167))) pkg) entry) dtb_u_u2168) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2174) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2167 = "--out") then (match dtb_u_u2168 with
  | Core.C_List__x58__x58_ (dtb_u_u2175, dtb_u_u2176) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2175) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2175)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2175))) dir) pkg) entry) dtb_u_u2176) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2177) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2167 = "--entry") then (match dtb_u_u2168 with
  | Core.C_List__x58__x58_ (dtb_u_u2178, dtb_u_u2179) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2178) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2178)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2178))) dtb_u_u2179) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2180) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2167 = "--package") then (match dtb_u_u2168 with
  | Core.C_List__x58__x58_ (dtb_u_u2181, dtb_u_u2182) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2181) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2181)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2181))) entry) dtb_u_u2182) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2183) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2167) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2167)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2167))) pkg) entry) dtb_u_u2168) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2184) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | Core.C_List_Nil -> ((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1589 "Vunac/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1589 "Vunac/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1939 "Vunac/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__428, dtb__429) -> (if (dtb__428 = "--lang") then (match dtb__429 with
  | Core.C_List__x58__x58_ (dtb__430, dtb__431) -> (((v_stripLangGo dtb__431) mc1) dtb__430)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__428) then (((v_stripLangGo dtb__429) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__428) - 7))) dtb__428)) else (((v_stripLangGo dtb__429) (Core.C_List__x58__x58_ (dtb__428, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1935 "Vunac/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string Core.t_List) -> (((v_stripLangGo args) Core.C_List_Nil) "en"))

# 1952 "Vunac/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__432, dtb__433) -> (if (if (dtb__432 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__432)) then true else (v_hasLangFlag dtb__433))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1960 "Vunac/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__434, dtb__435) -> (if (dtb__434 = "--continue-on-error") then (((v_stripContinueGo dtb__435) mc1) true) else (((v_stripContinueGo dtb__435) (Core.C_List__x58__x58_ (dtb__434, mc1))) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1957 "Vunac/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string Core.t_List) -> (((v_stripContinueGo args) Core.C_List_Nil) false))

# 2008 "Vunac/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2216 : string) (dtb_u_u2217 : string) (dtb_u_u2221 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2222 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2223 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u2224 : t_CliOpts) -> (let dtb_u_u2225 = ((v_takeDiags (dtb_u_u2224).f_CliOpts_optMaxErrors) dtb_u_u2223) in (Obj.repr ((fun dtb_u_u2230 -> (let dtb_u_u2233 = ((((((v_printDiagList_u_udirect dtb_u_u2216) dtb_u_u2217) dtb_u_u2224) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2221); "] "])) dtb_u_u2225) dtb_u_u2230) in (if ((B_dData_dList.v_length dtb_u_u2225) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2216) dtb_u_u2217) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2233)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2221); "] "])) dtb_u_u2222) dtb_u_u2230) else (let dtb_u_u2235 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2233) } in dtb_u_u2235))))))))

# 2008 "Vunac/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2225 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2233 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2225) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2225) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2233)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2235 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2233) } in dtb_u_u2235)))))

# 1981 "Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2237 : string) (dtb_u_u2238 : string) (dtb_u_u2239 : string) (dtb_u_u2240 : string) (dtb_u_u2246 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2247 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2248 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2253 -> (let dtb_u_u2256 = (((((v_appContextEff_u_udirect dtb_u_u2237) dtb_u_u2239) (dtb_u_u2248).f_CliOpts_optRelease) dtb_u_u2246) dtb_u_u2253) in (match dtb_u_u2256 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2257) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2237) dtb_u_u2238) dtb_u_u2248) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2246); "] "])) dtb_u_u2257) dtb_u_u2253)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2258) -> (let dtb_u_u2266 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2237) dtb_u_u2239) dtb_u_u2240) dtb_u_u2258) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2246)) dtb_u_u2253) in (match dtb_u_u2266 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2267) -> (((((((v_printRecovered_u_udirect dtb_u_u2237) dtb_u_u2238) dtb_u_u2246) dtb_u_u2247) dtb_u_u2267) dtb_u_u2248) dtb_u_u2253)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2268) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2237) dtb_u_u2238) dtb_u_u2248) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2246); "] "])) dtb_u_u2268) dtb_u_u2253)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 1981 "Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2256 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2256 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2257) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2257) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2258) -> (let dtb_u_u2266 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2258) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2266 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2267) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2267) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2268) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2268) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1995 "Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2269 : string) (dtb_u_u2270 : string) (dtb_u_u2271 : string) (dtb_u_u2272 : string) (dtb_u_u2278 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2279 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2280 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2278) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2281) -> (Obj.repr ((fun dtb_u_u2286 -> (let dtb_u_u2289 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2269) dtb_u_u2271) dtb_u_u2272) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2280).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2278))) dtb_u_u2281) dtb_u_u2286) in (match dtb_u_u2289 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2290) -> (((((((v_printRecovered_u_udirect dtb_u_u2269) dtb_u_u2270) dtb_u_u2278) dtb_u_u2279) dtb_u_u2290) dtb_u_u2280) dtb_u_u2286)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2291) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2269) dtb_u_u2270) dtb_u_u2280) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2278); "] "])) dtb_u_u2291) dtb_u_u2286)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2269) dtb_u_u2270) dtb_u_u2280) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2278); "] "])) dtb_u_u2279)
  | _ -> failwith "DT: impossible branch"
))

# 1995 "Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2281) -> (let dtb_u_u2289 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2281) _u_ueffTok) in (match dtb_u_u2289 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2290) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2290) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2291) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2291) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1974 "Vunac/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2292 : string) (dtb_u_u2293 : string) (dtb_u_u2294 : string) (dtb_u_u2295 : string) (dtb_u_u2301 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2302 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2303 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2308 -> (let dtb_u_u2311 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2292) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2301)) dtb_u_u2308) in (if dtb_u_u2311 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2292) dtb_u_u2293) dtb_u_u2294) dtb_u_u2295) dtb_u_u2301) dtb_u_u2302) dtb_u_u2303) dtb_u_u2308) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2292) dtb_u_u2293) dtb_u_u2294) dtb_u_u2295) dtb_u_u2301) dtb_u_u2302) dtb_u_u2303) dtb_u_u2308)))))))

# 1974 "Vunac/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2311 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2311 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 1965 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1965 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1356 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2324 : string) (dtb_u_u2325 : string) (dtb_u_u2326 : string) (dtb_u_u2327 : string) (dtb_u_u2328 : string) (dtb_u_u2335 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2336 : bool) (dtb_u_u2337 : Driver_dCompile.t_CheckScopes) (dtb_u_u2338 : t_CliOpts) (dtb_u_u2339 : int) -> (Obj.repr ((fun dtb_u_u2344 -> (let dtb_u_u2347 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2324) dtb_u_u2326) dtb_u_u2327) dtb_u_u2328) (dtb_u_u2338).f_CliOpts_optRelease) (if dtb_u_u2336 then true else (dtb_u_u2338).f_CliOpts_optFix)) dtb_u_u2337) dtb_u_u2335) dtb_u_u2344) in (match dtb_u_u2347 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2348) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2324) dtb_u_u2325) dtb_u_u2327) dtb_u_u2328) dtb_u_u2335) dtb_u_u2348) dtb_u_u2338) dtb_u_u2344)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2349) -> (let dtb_u_u2350 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2335)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2349)) in (if (dtb_u_u2339 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2324) dtb_u_u2325) dtb_u_u2335) dtb_u_u2350) dtb_u_u2338) dtb_u_u2344) else (let dtb_u_u2358 = (((v_applyFixableWarnings_u_udirect dtb_u_u2324) dtb_u_u2350) dtb_u_u2344) in (let dtb_u_u2359 = dtb_u_u2358 in (match dtb_u_u2359 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2360) -> (match dtb_u_u2360 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2361; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2362 } -> (if (dtb_u_u2361 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2324) dtb_u_u2325) dtb_u_u2335) dtb_u_u2350) dtb_u_u2338) dtb_u_u2344) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) dtb_u_u2327) dtb_u_u2328) dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2338) (dtb_u_u2339 - 1)) dtb_u_u2344))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2363) -> (((((v_printDiag_u_udirect dtb_u_u2324) dtb_u_u2325) dtb_u_u2338) dtb_u_u2363) dtb_u_u2344)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1356 "Vunac/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2347 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2347 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2348) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2348) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2349) -> (let dtb_u_u2350 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2349)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2350) o) _u_ueffTok) else (let dtb_u_u2358 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2350) _u_ueffTok) in (let dtb_u_u2359 = dtb_u_u2358 in (match dtb_u_u2359 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2360) -> (match dtb_u_u2360 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2361; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2362 } -> (if (dtb_u_u2361 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2350) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2363) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2363) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1443 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2364 : string) (dtb_u_u2365 : string) (dtb_u_u2366 : string) (dtb_u_u2367 : string) (dtb_u_u2368 : string) (dtb_u_u2375 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2376 : bool) (dtb_u_u2377 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2382 -> (let dtb_u_u2385 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2364) dtb_u_u2375) dtb_u_u2377) dtb_u_u2382) in (let dtb_u_u2391 = Obj.obj ((if (if (dtb_u_u2377).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (dtb_u_u2377).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2364) dtb_u_u2365) dtb_u_u2366) dtb_u_u2367) dtb_u_u2368) dtb_u_u2375) else (let dtb_u_u2394 = 0 in (Obj.repr ((fun dtb_u_u2395 -> dtb_u_u2394)))))) in (let dtb_u_u2396 = (dtb_u_u2391 dtb_u_u2382) in (let dtb_u_u2402 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2385) then (if (dtb_u_u2377).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2364) dtb_u_u2365) dtb_u_u2366) dtb_u_u2367) dtb_u_u2368) dtb_u_u2375) dtb_u_u2376) dtb_u_u2385) dtb_u_u2377) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2408 -> (let dtb_u_u2411 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2364) dtb_u_u2366) dtb_u_u2367) dtb_u_u2368) (dtb_u_u2377).f_CliOpts_optRelease) dtb_u_u2376) dtb_u_u2385) dtb_u_u2375) dtb_u_u2408) in (match dtb_u_u2411 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2412) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2364) dtb_u_u2365) dtb_u_u2367) dtb_u_u2368) dtb_u_u2375) dtb_u_u2412) dtb_u_u2377) dtb_u_u2408)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2413) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2364) dtb_u_u2365) dtb_u_u2375) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2375)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2413))) dtb_u_u2377) dtb_u_u2408)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2415 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2377 } in (Obj.repr ((fun dtb_u_u2416 -> dtb_u_u2415)))))) in (let dtb_u_u2417 = (dtb_u_u2402 dtb_u_u2382) in (if (Core.v_not (dtb_u_u2385).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2419 = dtb_u_u2417 in dtb_u_u2419) else (let dtb_u_u2428 = (((((((v_checkPackageTests_u_udirect dtb_u_u2364) dtb_u_u2365) dtb_u_u2367) dtb_u_u2368) dtb_u_u2375) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2417)) dtb_u_u2382) in (let dtb_u_u2430 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2428) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2417)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2428) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2417)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2428) } in dtb_u_u2430))))))))))))

# 1443 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2385 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2391 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2394 = 0 in (Obj.repr ((fun dtb_u_u2395 -> dtb_u_u2394)))))) in (let dtb_u_u2396 = (dtb_u_u2391 _u_ueffTok) in (let dtb_u_u2402 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2385) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2385) o) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2408 -> (let dtb_u_u2411 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2385) pkg) dtb_u_u2408) in (match dtb_u_u2411 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2412) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2412) o) dtb_u_u2408)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2413) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2413))) o) dtb_u_u2408)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2415 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun dtb_u_u2416 -> dtb_u_u2415)))))) in (let dtb_u_u2417 = (dtb_u_u2402 _u_ueffTok) in (if (Core.v_not (dtb_u_u2385).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2419 = dtb_u_u2417 in dtb_u_u2419) else (let dtb_u_u2428 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2417)) _u_ueffTok) in (let dtb_u_u2430 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2428) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2417)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2428) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2417)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2428) } in dtb_u_u2430)))))))))

# 1092 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2432 : string) (dtb_u_u2433 : string) (dtb_u_u2434 : string) (dtb_u_u2435 : string) (dtb_u_u2436 : string) (dtb_u_u2443 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2444 : int) (dtb_u_u2445 : t_CliOpts) -> (let dtb_u_u2446 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2443))) dtb_u_u2445) in (let dtb_u_u2447 = (if (if (dtb_u_u2446).f_CliOpts_optShowWarnings then true else (dtb_u_u2446).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2446).f_CliOpts_optFix) in (Obj.repr ((fun dtb_u_u2452 -> (let dtb_u_u2455 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2432) dtb_u_u2433) dtb_u_u2434) dtb_u_u2435) dtb_u_u2436) dtb_u_u2443) dtb_u_u2447) dtb_u_u2446) dtb_u_u2452) in (let dtb_u_u2457 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2455) > dtb_u_u2444) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2455) else dtb_u_u2444); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2455) } in dtb_u_u2457))))))))

# 1092 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2446 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2447 = (if (if (dtb_u_u2446).f_CliOpts_optShowWarnings then true else (dtb_u_u2446).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2446).f_CliOpts_optFix) in (let dtb_u_u2455 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2447) dtb_u_u2446) _u_ueffTok) in (let dtb_u_u2457 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2455) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2455) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2455) } in dtb_u_u2457)))))

# 1071 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2459 : string) (dtb_u_u2460 : string) (dtb_u_u2461 : string) (dtb_u_u2462 : string) (dtb_u_u2463 : string) (dtb_u_u2470 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2471 : int) (dtb_u_u2472 : t_CliOpts) -> (match dtb_u_u2470 with
  | Core.C_List__x58__x58_ (dtb_u_u2473, dtb_u_u2474) -> (Obj.repr ((fun dtb_u_u2479 -> (let dtb_u_u2482 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2459) dtb_u_u2460) dtb_u_u2461) dtb_u_u2462) dtb_u_u2463) dtb_u_u2473) dtb_u_u2471) dtb_u_u2472) dtb_u_u2479) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2459) dtb_u_u2460) dtb_u_u2461) dtb_u_u2462) dtb_u_u2463) dtb_u_u2474) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2482)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2482)) dtb_u_u2479)))))
  | Core.C_List_Nil -> (let dtb_u_u2484 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2471; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2472 } in (Obj.repr ((fun dtb_u_u2485 -> dtb_u_u2484))))
  | _ -> failwith "DT: impossible branch"
))
# 1071 "Vunac/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2473, dtb_u_u2474) -> (let dtb_u_u2482 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2473) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2474) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2482)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2482)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u2484 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2484)
  | _ -> failwith "DT: impossible branch"
))

# 1083 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2486 : string) (dtb_u_u2487 : string) (dtb_u_u2488 : string) (dtb_u_u2489 : string) (dtb_u_u2490 : string) (dtb_u_u2497 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2498 : int) (dtb_u_u2499 : t_CliOpts) -> (match dtb_u_u2497 with
  | Core.C_List__x58__x58_ (dtb_u_u2500, dtb_u_u2501) -> (Obj.repr ((fun dtb_u_u2506 -> (let dtb_u_u2509 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2486) dtb_u_u2487) dtb_u_u2488) dtb_u_u2489) dtb_u_u2490) dtb_u_u2500) dtb_u_u2498) dtb_u_u2499) dtb_u_u2506) in (let dtb_u_u2510 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2509) in (if (if (dtb_u_u2499).f_CliOpts_optFailFast then (dtb_u_u2510 <> 0) else false) then (let dtb_u_u2512 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2510; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2509) } in dtb_u_u2512) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2486) dtb_u_u2487) dtb_u_u2488) dtb_u_u2489) dtb_u_u2490) dtb_u_u2501) dtb_u_u2510) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2509)) dtb_u_u2506)))))))
  | Core.C_List_Nil -> (let dtb_u_u2515 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2498; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2499 } in (Obj.repr ((fun dtb_u_u2516 -> dtb_u_u2515))))
  | _ -> failwith "DT: impossible branch"
))
# 1083 "Vunac/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2500, dtb_u_u2501) -> (let dtb_u_u2509 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2500) mc1) mc2) _u_ueffTok) in (let dtb_u_u2510 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2509) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2510 <> 0) else false) then (let dtb_u_u2512 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2510; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2509) } in dtb_u_u2512) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2501) dtb_u_u2510) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2509)) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u2515 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2515)
  | _ -> failwith "DT: impossible branch"
))

# 1016 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2517 : string) (dtb_u_u2518 : string) (dtb_u_u2519 : string) (dtb_u_u2520 : string) (dtb_u_u2521 : string) (dtb_u_u2528 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2529 : int) (dtb_u_u2530 : t_CliOpts) -> (match dtb_u_u2528 with
  | Core.C_List_Nil -> (let dtb_u_u2532 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2529; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2530 } in (Obj.repr ((fun dtb_u_u2533 -> dtb_u_u2532))))
  | _ -> (let dtb_u_u2534 = ((B_dData_dList.v_filter (fun (dtb_u_u2545 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2545)))) dtb_u_u2528) in (let dtb_u_u2535 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2528) in (let dtb_u_u2536 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2534) in (Obj.repr ((fun dtb_u_u2541 -> (let dtb_u_u2544 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2520) dtb_u_u2521) dtb_u_u2535) dtb_u_u2529) dtb_u_u2530) dtb_u_u2541) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2520) dtb_u_u2521) dtb_u_u2534) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2544)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2544)) dtb_u_u2541))))))))
))

# 1016 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u2532 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2532)
  | _ -> (let dtb_u_u2534 = ((B_dData_dList.v_filter (fun (dtb_u_u2545 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2545)))) mc0) in (let dtb_u_u2535 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2536 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2534) in (let dtb_u_u2544 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2535) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2534) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2544)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2544)) _u_ueffTok)))))
))

# 996 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2546 : string) (dtb_u_u2547 : string) (dtb_u_u2548 : string) (dtb_u_u2549 : string) (dtb_u_u2550 : string) (dtb_u_u2557 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2558 : int) (dtb_u_u2559 : t_CliOpts) -> (match dtb_u_u2557 with
  | Core.C_List__x58__x58_ (dtb_u_u2560, dtb_u_u2561) -> (match dtb_u_u2561 with
  | Core.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2549) dtb_u_u2550) dtb_u_u2560) dtb_u_u2558) dtb_u_u2559)
  | _ -> (let dtb_u_u2562 = (v_markFormatExplicit dtb_u_u2559) in (if (v_isMachineFormat (dtb_u_u2559).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2549) dtb_u_u2550) dtb_u_u2557) dtb_u_u2558) dtb_u_u2562) else ((((((((v_checkPackagesSpawn dtb_u_u2546) dtb_u_u2547) dtb_u_u2548) dtb_u_u2549) dtb_u_u2550) dtb_u_u2557) dtb_u_u2558) dtb_u_u2559)))
)
  | Core.C_List_Nil -> (let dtb_u_u2564 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2559 } in (Obj.repr ((fun dtb_u_u2565 -> dtb_u_u2564))))
  | _ -> failwith "DT: impossible branch"
))

# 996 "Vunac/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2560, dtb_u_u2561) -> (match dtb_u_u2561 with
  | Core.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2560) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2562 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2562) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | Core.C_List_Nil -> (let dtb_u_u2564 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2564)
  | _ -> failwith "DT: impossible branch"
))

# 946 "Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2566 : string) (dtb_u_u2567 : string) (dtb_u_u2568 : string) (dtb_u_u2569 : string) (dtb_u_u2570 : string) (dtb_u_u2577 : string) (dtb_u_u2578 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2583 -> (let dtb_u_u2586 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2566) dtb_u_u2569) dtb_u_u2577) dtb_u_u2583) in (match dtb_u_u2586 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2587) -> (((((v_printDiag_u_udirect dtb_u_u2566) dtb_u_u2567) dtb_u_u2578) dtb_u_u2587) dtb_u_u2583)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2588) -> (((((((((v_checkPackages_u_udirect dtb_u_u2566) dtb_u_u2567) dtb_u_u2568) dtb_u_u2569) dtb_u_u2570) dtb_u_u2588) 0) dtb_u_u2578) dtb_u_u2583)
  | _ -> failwith "DT: impossible branch"
))))))

# 946 "Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2586 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2586 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2587) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2587) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2588) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2588) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 935 "Vunac/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2589 : string) (dtb_u_u2590 : string) (dtb_u_u2591 : string) (dtb_u_u2592 : string) (dtb_u_u2593 : string) (dtb_u_u2600 : string) (dtb_u_u2601 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2606 -> (let dtb_u_u2609 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2589) dtb_u_u2600) dtb_u_u2606) in (if dtb_u_u2609 then (let dtb_u_u2617 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2589) dtb_u_u2600) dtb_u_u2606) in (if dtb_u_u2617 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2589) dtb_u_u2590) dtb_u_u2591) dtb_u_u2592) dtb_u_u2593) dtb_u_u2600) dtb_u_u2601) dtb_u_u2606) else (((((((v_checkFileEntry_u_udirect dtb_u_u2589) dtb_u_u2590) dtb_u_u2592) dtb_u_u2593) dtb_u_u2600) dtb_u_u2601) dtb_u_u2606))) else (((v_withOpts_u_udirect dtb_u_u2601) ((v_dtPathErr dtb_u_u2590) dtb_u_u2600)) dtb_u_u2606)))))))

# 935 "Vunac/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2609 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2609 then (let dtb_u_u2617 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2617 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 917 "Vunac/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__497, dtb__498) -> (if (dtb__497 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markRelease mc2)) else (if (dtb__497 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markExplain mc2)) else (if (dtb__497 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markFix mc2)) else (if (dtb__497 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__497 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__497 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__497 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__498) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__497) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__497)) else (match dtb__498 with
  | Core.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__497) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | Core.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 917 "Vunac/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u2632, dtb_u_u2633) -> (if (dtb_u_u2632 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2632 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2632 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2632 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2632 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2632 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2632 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2633) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2632) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2632)) _u_ueffTok) else (match dtb_u_u2633 with
  | Core.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2632) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (match args with
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | Core.C_List__x58__x58_ (dtb__499, dtb__500) -> (if (dtb__499 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__500) o) else (if (dtb__499 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__499 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__499 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__499 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__499) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__499)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__499)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | Core.C_List__x58__x58_ (dtb_u_u2650, dtb_u_u2651) -> (if (dtb_u_u2650 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2651) o) _u_ueffTok) else (if (dtb_u_u2650 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2651) o) _u_ueffTok) else (if (dtb_u_u2650 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2651) o) _u_ueffTok) else (if (dtb_u_u2650 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2651) o) _u_ueffTok) else (if (dtb_u_u2650 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2650 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2650 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2650 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2650) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2650)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2650)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 536 "Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2652 : string) (dtb_u_u2653 : string) (dtb_u_u2654 : string) (dtb_u_u2655 : string) (dtb_u_u2656 : string) (dtb_u_u2657 : string) (dtb_u_u2665 : string) (dtb_u_u2666 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u2671 -> (let dtb_u_u2674 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2657) dtb_u_u2671) in (let dtb_u_u2675 = (v_stripDiagFormat dtb_u_u2666) in (let dtb_u_u2676 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2675)) in (let dtb_u_u2677 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2676)) in (let dtb_u_u2678 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2677)) in (let dtb_u_u2679 = (v_stripContinueOnError dtb_u_u2678) in (let dtb_u_u2680 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2676) in (let dtb_u_u2681 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2675) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2691) -> dtb_u_u2691
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2680 = "en") then (if dtb_u_u2674 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2682 = { f_CliOpts_optDiagFormat = dtb_u_u2681; f_CliOpts_optDiagLang = dtb_u_u2680; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2666); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2666); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2666) then true else (v_hasShowWarnings dtb_u_u2666)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2666); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2666) then true else (v_hasShowWarnings dtb_u_u2666)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2666); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2677); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2679); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2666); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2666); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2666); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2679)) then (((v_helpFor_u_udirect dtb_u_u2653) dtb_u_u2665) dtb_u_u2671) else (let dtb_u_u2690 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2652) dtb_u_u2653) dtb_u_u2654) dtb_u_u2655) dtb_u_u2656) dtb_u_u2657) dtb_u_u2665) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2679))))) dtb_u_u2682) dtb_u_u2671) in ((((((v_flushSarif_u_udirect dtb_u_u2652) dtb_u_u2653) dtb_u_u2655) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2690)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2690)) dtb_u_u2671))))))))))))))))

# 536 "Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) _u_ueffTok -> (let dtb_u_u2674 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2675 = (v_stripDiagFormat args) in (let dtb_u_u2676 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2675)) in (let dtb_u_u2677 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2676)) in (let dtb_u_u2678 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2677)) in (let dtb_u_u2679 = (v_stripContinueOnError dtb_u_u2678) in (let dtb_u_u2680 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2676) in (let dtb_u_u2681 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2675) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2691) -> dtb_u_u2691
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2680 = "en") then (if dtb_u_u2674 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2682 = { f_CliOpts_optDiagFormat = dtb_u_u2681; f_CliOpts_optDiagLang = dtb_u_u2680; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2677); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2679); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2679)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2690 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2679))))) dtb_u_u2682) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2690)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2690)) _u_ueffTok)))))))))))))

# 72 "Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 72 "Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 76 "Vunac/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__506; f_CliOpts_optDiagLang = dtb__507; f_CliOpts_optLangExplicit = dtb__508; f_CliOpts_optDenyWarnings = dtb__509; f_CliOpts_optShowWarnings = dtb__510; f_CliOpts_optFormatExplicit = dtb__511; f_CliOpts_optWarningsExplicit = dtb__512; f_CliOpts_optDenyExplicit = dtb__513; f_CliOpts_optMaxErrors = dtb__514; f_CliOpts_optContinueOnError = dtb__515; f_CliOpts_optSarifItems = dtb__516; f_CliOpts_optRelease = dtb__517; f_CliOpts_optShowCascade = dtb__518; f_CliOpts_optWithSources = dtb__519; f_CliOpts_optFailFast = dtb__520; f_CliOpts_optTarget = dtb__521; f_CliOpts_optWasmOpt = dtb__522; f_CliOpts_optExplain = dtb__523; f_CliOpts_optFix = dtb__524; f_CliOpts_optCheckScopes = dtb__525 } -> dtb__506
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vunac/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__526; f_CliOpts_optDiagLang = dtb__527; f_CliOpts_optLangExplicit = dtb__528; f_CliOpts_optDenyWarnings = dtb__529; f_CliOpts_optShowWarnings = dtb__530; f_CliOpts_optFormatExplicit = dtb__531; f_CliOpts_optWarningsExplicit = dtb__532; f_CliOpts_optDenyExplicit = dtb__533; f_CliOpts_optMaxErrors = dtb__534; f_CliOpts_optContinueOnError = dtb__535; f_CliOpts_optSarifItems = dtb__536; f_CliOpts_optRelease = dtb__537; f_CliOpts_optShowCascade = dtb__538; f_CliOpts_optWithSources = dtb__539; f_CliOpts_optFailFast = dtb__540; f_CliOpts_optTarget = dtb__541; f_CliOpts_optWasmOpt = dtb__542; f_CliOpts_optExplain = dtb__543; f_CliOpts_optFix = dtb__544; f_CliOpts_optCheckScopes = dtb__545 } -> dtb__527
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__546; f_CliOpts_optDiagLang = dtb__547; f_CliOpts_optLangExplicit = dtb__548; f_CliOpts_optDenyWarnings = dtb__549; f_CliOpts_optShowWarnings = dtb__550; f_CliOpts_optFormatExplicit = dtb__551; f_CliOpts_optWarningsExplicit = dtb__552; f_CliOpts_optDenyExplicit = dtb__553; f_CliOpts_optMaxErrors = dtb__554; f_CliOpts_optContinueOnError = dtb__555; f_CliOpts_optSarifItems = dtb__556; f_CliOpts_optRelease = dtb__557; f_CliOpts_optShowCascade = dtb__558; f_CliOpts_optWithSources = dtb__559; f_CliOpts_optFailFast = dtb__560; f_CliOpts_optTarget = dtb__561; f_CliOpts_optWasmOpt = dtb__562; f_CliOpts_optExplain = dtb__563; f_CliOpts_optFix = dtb__564; f_CliOpts_optCheckScopes = dtb__565 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vunac/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__566; f_CliOpts_optDiagLang = dtb__567; f_CliOpts_optLangExplicit = dtb__568; f_CliOpts_optDenyWarnings = dtb__569; f_CliOpts_optShowWarnings = dtb__570; f_CliOpts_optFormatExplicit = dtb__571; f_CliOpts_optWarningsExplicit = dtb__572; f_CliOpts_optDenyExplicit = dtb__573; f_CliOpts_optMaxErrors = dtb__574; f_CliOpts_optContinueOnError = dtb__575; f_CliOpts_optSarifItems = dtb__576; f_CliOpts_optRelease = dtb__577; f_CliOpts_optShowCascade = dtb__578; f_CliOpts_optWithSources = dtb__579; f_CliOpts_optFailFast = dtb__580; f_CliOpts_optTarget = dtb__581; f_CliOpts_optWasmOpt = dtb__582; f_CliOpts_optExplain = dtb__583; f_CliOpts_optFix = dtb__584; f_CliOpts_optCheckScopes = dtb__585 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vunac/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__586; f_CliOpts_optDiagLang = dtb__587; f_CliOpts_optLangExplicit = dtb__588; f_CliOpts_optDenyWarnings = dtb__589; f_CliOpts_optShowWarnings = dtb__590; f_CliOpts_optFormatExplicit = dtb__591; f_CliOpts_optWarningsExplicit = dtb__592; f_CliOpts_optDenyExplicit = dtb__593; f_CliOpts_optMaxErrors = dtb__594; f_CliOpts_optContinueOnError = dtb__595; f_CliOpts_optSarifItems = dtb__596; f_CliOpts_optRelease = dtb__597; f_CliOpts_optShowCascade = dtb__598; f_CliOpts_optWithSources = dtb__599; f_CliOpts_optFailFast = dtb__600; f_CliOpts_optTarget = dtb__601; f_CliOpts_optWasmOpt = dtb__602; f_CliOpts_optExplain = dtb__603; f_CliOpts_optFix = dtb__604; f_CliOpts_optCheckScopes = dtb__605 } -> dtb__590
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__606; f_CliOpts_optDiagLang = dtb__607; f_CliOpts_optLangExplicit = dtb__608; f_CliOpts_optDenyWarnings = dtb__609; f_CliOpts_optShowWarnings = dtb__610; f_CliOpts_optFormatExplicit = dtb__611; f_CliOpts_optWarningsExplicit = dtb__612; f_CliOpts_optDenyExplicit = dtb__613; f_CliOpts_optMaxErrors = dtb__614; f_CliOpts_optContinueOnError = dtb__615; f_CliOpts_optSarifItems = dtb__616; f_CliOpts_optRelease = dtb__617; f_CliOpts_optShowCascade = dtb__618; f_CliOpts_optWithSources = dtb__619; f_CliOpts_optFailFast = dtb__620; f_CliOpts_optTarget = dtb__621; f_CliOpts_optWasmOpt = dtb__622; f_CliOpts_optExplain = dtb__623; f_CliOpts_optFix = dtb__624; f_CliOpts_optCheckScopes = dtb__625 } -> dtb__611
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vunac/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__626; f_CliOpts_optDiagLang = dtb__627; f_CliOpts_optLangExplicit = dtb__628; f_CliOpts_optDenyWarnings = dtb__629; f_CliOpts_optShowWarnings = dtb__630; f_CliOpts_optFormatExplicit = dtb__631; f_CliOpts_optWarningsExplicit = dtb__632; f_CliOpts_optDenyExplicit = dtb__633; f_CliOpts_optMaxErrors = dtb__634; f_CliOpts_optContinueOnError = dtb__635; f_CliOpts_optSarifItems = dtb__636; f_CliOpts_optRelease = dtb__637; f_CliOpts_optShowCascade = dtb__638; f_CliOpts_optWithSources = dtb__639; f_CliOpts_optFailFast = dtb__640; f_CliOpts_optTarget = dtb__641; f_CliOpts_optWasmOpt = dtb__642; f_CliOpts_optExplain = dtb__643; f_CliOpts_optFix = dtb__644; f_CliOpts_optCheckScopes = dtb__645 } -> dtb__632
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__646; f_CliOpts_optDiagLang = dtb__647; f_CliOpts_optLangExplicit = dtb__648; f_CliOpts_optDenyWarnings = dtb__649; f_CliOpts_optShowWarnings = dtb__650; f_CliOpts_optFormatExplicit = dtb__651; f_CliOpts_optWarningsExplicit = dtb__652; f_CliOpts_optDenyExplicit = dtb__653; f_CliOpts_optMaxErrors = dtb__654; f_CliOpts_optContinueOnError = dtb__655; f_CliOpts_optSarifItems = dtb__656; f_CliOpts_optRelease = dtb__657; f_CliOpts_optShowCascade = dtb__658; f_CliOpts_optWithSources = dtb__659; f_CliOpts_optFailFast = dtb__660; f_CliOpts_optTarget = dtb__661; f_CliOpts_optWasmOpt = dtb__662; f_CliOpts_optExplain = dtb__663; f_CliOpts_optFix = dtb__664; f_CliOpts_optCheckScopes = dtb__665 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vunac/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__666; f_CliOpts_optDiagLang = dtb__667; f_CliOpts_optLangExplicit = dtb__668; f_CliOpts_optDenyWarnings = dtb__669; f_CliOpts_optShowWarnings = dtb__670; f_CliOpts_optFormatExplicit = dtb__671; f_CliOpts_optWarningsExplicit = dtb__672; f_CliOpts_optDenyExplicit = dtb__673; f_CliOpts_optMaxErrors = dtb__674; f_CliOpts_optContinueOnError = dtb__675; f_CliOpts_optSarifItems = dtb__676; f_CliOpts_optRelease = dtb__677; f_CliOpts_optShowCascade = dtb__678; f_CliOpts_optWithSources = dtb__679; f_CliOpts_optFailFast = dtb__680; f_CliOpts_optTarget = dtb__681; f_CliOpts_optWasmOpt = dtb__682; f_CliOpts_optExplain = dtb__683; f_CliOpts_optFix = dtb__684; f_CliOpts_optCheckScopes = dtb__685 } -> dtb__674
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vunac/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__686; f_CliOpts_optDiagLang = dtb__687; f_CliOpts_optLangExplicit = dtb__688; f_CliOpts_optDenyWarnings = dtb__689; f_CliOpts_optShowWarnings = dtb__690; f_CliOpts_optFormatExplicit = dtb__691; f_CliOpts_optWarningsExplicit = dtb__692; f_CliOpts_optDenyExplicit = dtb__693; f_CliOpts_optMaxErrors = dtb__694; f_CliOpts_optContinueOnError = dtb__695; f_CliOpts_optSarifItems = dtb__696; f_CliOpts_optRelease = dtb__697; f_CliOpts_optShowCascade = dtb__698; f_CliOpts_optWithSources = dtb__699; f_CliOpts_optFailFast = dtb__700; f_CliOpts_optTarget = dtb__701; f_CliOpts_optWasmOpt = dtb__702; f_CliOpts_optExplain = dtb__703; f_CliOpts_optFix = dtb__704; f_CliOpts_optCheckScopes = dtb__705 } -> dtb__695
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__706; f_CliOpts_optDiagLang = dtb__707; f_CliOpts_optLangExplicit = dtb__708; f_CliOpts_optDenyWarnings = dtb__709; f_CliOpts_optShowWarnings = dtb__710; f_CliOpts_optFormatExplicit = dtb__711; f_CliOpts_optWarningsExplicit = dtb__712; f_CliOpts_optDenyExplicit = dtb__713; f_CliOpts_optMaxErrors = dtb__714; f_CliOpts_optContinueOnError = dtb__715; f_CliOpts_optSarifItems = dtb__716; f_CliOpts_optRelease = dtb__717; f_CliOpts_optShowCascade = dtb__718; f_CliOpts_optWithSources = dtb__719; f_CliOpts_optFailFast = dtb__720; f_CliOpts_optTarget = dtb__721; f_CliOpts_optWasmOpt = dtb__722; f_CliOpts_optExplain = dtb__723; f_CliOpts_optFix = dtb__724; f_CliOpts_optCheckScopes = dtb__725 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vunac/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__726; f_CliOpts_optDiagLang = dtb__727; f_CliOpts_optLangExplicit = dtb__728; f_CliOpts_optDenyWarnings = dtb__729; f_CliOpts_optShowWarnings = dtb__730; f_CliOpts_optFormatExplicit = dtb__731; f_CliOpts_optWarningsExplicit = dtb__732; f_CliOpts_optDenyExplicit = dtb__733; f_CliOpts_optMaxErrors = dtb__734; f_CliOpts_optContinueOnError = dtb__735; f_CliOpts_optSarifItems = dtb__736; f_CliOpts_optRelease = dtb__737; f_CliOpts_optShowCascade = dtb__738; f_CliOpts_optWithSources = dtb__739; f_CliOpts_optFailFast = dtb__740; f_CliOpts_optTarget = dtb__741; f_CliOpts_optWasmOpt = dtb__742; f_CliOpts_optExplain = dtb__743; f_CliOpts_optFix = dtb__744; f_CliOpts_optCheckScopes = dtb__745 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vunac/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__746; f_CliOpts_optDiagLang = dtb__747; f_CliOpts_optLangExplicit = dtb__748; f_CliOpts_optDenyWarnings = dtb__749; f_CliOpts_optShowWarnings = dtb__750; f_CliOpts_optFormatExplicit = dtb__751; f_CliOpts_optWarningsExplicit = dtb__752; f_CliOpts_optDenyExplicit = dtb__753; f_CliOpts_optMaxErrors = dtb__754; f_CliOpts_optContinueOnError = dtb__755; f_CliOpts_optSarifItems = dtb__756; f_CliOpts_optRelease = dtb__757; f_CliOpts_optShowCascade = dtb__758; f_CliOpts_optWithSources = dtb__759; f_CliOpts_optFailFast = dtb__760; f_CliOpts_optTarget = dtb__761; f_CliOpts_optWasmOpt = dtb__762; f_CliOpts_optExplain = dtb__763; f_CliOpts_optFix = dtb__764; f_CliOpts_optCheckScopes = dtb__765 } -> dtb__758
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vunac/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__766; f_CliOpts_optDiagLang = dtb__767; f_CliOpts_optLangExplicit = dtb__768; f_CliOpts_optDenyWarnings = dtb__769; f_CliOpts_optShowWarnings = dtb__770; f_CliOpts_optFormatExplicit = dtb__771; f_CliOpts_optWarningsExplicit = dtb__772; f_CliOpts_optDenyExplicit = dtb__773; f_CliOpts_optMaxErrors = dtb__774; f_CliOpts_optContinueOnError = dtb__775; f_CliOpts_optSarifItems = dtb__776; f_CliOpts_optRelease = dtb__777; f_CliOpts_optShowCascade = dtb__778; f_CliOpts_optWithSources = dtb__779; f_CliOpts_optFailFast = dtb__780; f_CliOpts_optTarget = dtb__781; f_CliOpts_optWasmOpt = dtb__782; f_CliOpts_optExplain = dtb__783; f_CliOpts_optFix = dtb__784; f_CliOpts_optCheckScopes = dtb__785 } -> dtb__779
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vunac/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__786; f_CliOpts_optDiagLang = dtb__787; f_CliOpts_optLangExplicit = dtb__788; f_CliOpts_optDenyWarnings = dtb__789; f_CliOpts_optShowWarnings = dtb__790; f_CliOpts_optFormatExplicit = dtb__791; f_CliOpts_optWarningsExplicit = dtb__792; f_CliOpts_optDenyExplicit = dtb__793; f_CliOpts_optMaxErrors = dtb__794; f_CliOpts_optContinueOnError = dtb__795; f_CliOpts_optSarifItems = dtb__796; f_CliOpts_optRelease = dtb__797; f_CliOpts_optShowCascade = dtb__798; f_CliOpts_optWithSources = dtb__799; f_CliOpts_optFailFast = dtb__800; f_CliOpts_optTarget = dtb__801; f_CliOpts_optWasmOpt = dtb__802; f_CliOpts_optExplain = dtb__803; f_CliOpts_optFix = dtb__804; f_CliOpts_optCheckScopes = dtb__805 } -> dtb__800
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vunac/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__806; f_CliOpts_optDiagLang = dtb__807; f_CliOpts_optLangExplicit = dtb__808; f_CliOpts_optDenyWarnings = dtb__809; f_CliOpts_optShowWarnings = dtb__810; f_CliOpts_optFormatExplicit = dtb__811; f_CliOpts_optWarningsExplicit = dtb__812; f_CliOpts_optDenyExplicit = dtb__813; f_CliOpts_optMaxErrors = dtb__814; f_CliOpts_optContinueOnError = dtb__815; f_CliOpts_optSarifItems = dtb__816; f_CliOpts_optRelease = dtb__817; f_CliOpts_optShowCascade = dtb__818; f_CliOpts_optWithSources = dtb__819; f_CliOpts_optFailFast = dtb__820; f_CliOpts_optTarget = dtb__821; f_CliOpts_optWasmOpt = dtb__822; f_CliOpts_optExplain = dtb__823; f_CliOpts_optFix = dtb__824; f_CliOpts_optCheckScopes = dtb__825 } -> dtb__821
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vunac/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__826; f_CliOpts_optDiagLang = dtb__827; f_CliOpts_optLangExplicit = dtb__828; f_CliOpts_optDenyWarnings = dtb__829; f_CliOpts_optShowWarnings = dtb__830; f_CliOpts_optFormatExplicit = dtb__831; f_CliOpts_optWarningsExplicit = dtb__832; f_CliOpts_optDenyExplicit = dtb__833; f_CliOpts_optMaxErrors = dtb__834; f_CliOpts_optContinueOnError = dtb__835; f_CliOpts_optSarifItems = dtb__836; f_CliOpts_optRelease = dtb__837; f_CliOpts_optShowCascade = dtb__838; f_CliOpts_optWithSources = dtb__839; f_CliOpts_optFailFast = dtb__840; f_CliOpts_optTarget = dtb__841; f_CliOpts_optWasmOpt = dtb__842; f_CliOpts_optExplain = dtb__843; f_CliOpts_optFix = dtb__844; f_CliOpts_optCheckScopes = dtb__845 } -> dtb__842
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vunac/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__846; f_CliOpts_optDiagLang = dtb__847; f_CliOpts_optLangExplicit = dtb__848; f_CliOpts_optDenyWarnings = dtb__849; f_CliOpts_optShowWarnings = dtb__850; f_CliOpts_optFormatExplicit = dtb__851; f_CliOpts_optWarningsExplicit = dtb__852; f_CliOpts_optDenyExplicit = dtb__853; f_CliOpts_optMaxErrors = dtb__854; f_CliOpts_optContinueOnError = dtb__855; f_CliOpts_optSarifItems = dtb__856; f_CliOpts_optRelease = dtb__857; f_CliOpts_optShowCascade = dtb__858; f_CliOpts_optWithSources = dtb__859; f_CliOpts_optFailFast = dtb__860; f_CliOpts_optTarget = dtb__861; f_CliOpts_optWasmOpt = dtb__862; f_CliOpts_optExplain = dtb__863; f_CliOpts_optFix = dtb__864; f_CliOpts_optCheckScopes = dtb__865 } -> dtb__863
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vunac/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__866; f_CliOpts_optDiagLang = dtb__867; f_CliOpts_optLangExplicit = dtb__868; f_CliOpts_optDenyWarnings = dtb__869; f_CliOpts_optShowWarnings = dtb__870; f_CliOpts_optFormatExplicit = dtb__871; f_CliOpts_optWarningsExplicit = dtb__872; f_CliOpts_optDenyExplicit = dtb__873; f_CliOpts_optMaxErrors = dtb__874; f_CliOpts_optContinueOnError = dtb__875; f_CliOpts_optSarifItems = dtb__876; f_CliOpts_optRelease = dtb__877; f_CliOpts_optShowCascade = dtb__878; f_CliOpts_optWithSources = dtb__879; f_CliOpts_optFailFast = dtb__880; f_CliOpts_optTarget = dtb__881; f_CliOpts_optWasmOpt = dtb__882; f_CliOpts_optExplain = dtb__883; f_CliOpts_optFix = dtb__884; f_CliOpts_optCheckScopes = dtb__885 } -> dtb__884
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vunac/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__886; f_CliOpts_optDiagLang = dtb__887; f_CliOpts_optLangExplicit = dtb__888; f_CliOpts_optDenyWarnings = dtb__889; f_CliOpts_optShowWarnings = dtb__890; f_CliOpts_optFormatExplicit = dtb__891; f_CliOpts_optWarningsExplicit = dtb__892; f_CliOpts_optDenyExplicit = dtb__893; f_CliOpts_optMaxErrors = dtb__894; f_CliOpts_optContinueOnError = dtb__895; f_CliOpts_optSarifItems = dtb__896; f_CliOpts_optRelease = dtb__897; f_CliOpts_optShowCascade = dtb__898; f_CliOpts_optWithSources = dtb__899; f_CliOpts_optFailFast = dtb__900; f_CliOpts_optTarget = dtb__901; f_CliOpts_optWasmOpt = dtb__902; f_CliOpts_optExplain = dtb__903; f_CliOpts_optFix = dtb__904; f_CliOpts_optCheckScopes = dtb__905 } -> dtb__905
  | _ -> failwith "DT: impossible branch"
))

# 1168 "Vunac/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__906; f_RangeEdit_reEnd = dtb__907; f_RangeEdit_reText = dtb__908 } -> dtb__906
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vunac/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__909; f_RangeEdit_reEnd = dtb__910; f_RangeEdit_reText = dtb__911 } -> dtb__910
  | _ -> failwith "DT: impossible branch"
))

# 1170 "Vunac/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__912; f_RangeEdit_reEnd = dtb__913; f_RangeEdit_reText = dtb__914 } -> dtb__914
  | _ -> failwith "DT: impossible branch"
))

# 1283 "Vunac/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__915; f_PreparedFix_pfText = dtb__916; f_PreparedFix_pfCount = dtb__917 } -> dtb__915
  | _ -> failwith "DT: impossible branch"
))

# 1284 "Vunac/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__918; f_PreparedFix_pfText = dtb__919; f_PreparedFix_pfCount = dtb__920 } -> dtb__919
  | _ -> failwith "DT: impossible branch"
))

# 1285 "Vunac/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__921; f_PreparedFix_pfText = dtb__922; f_PreparedFix_pfCount = dtb__923 } -> dtb__923
  | _ -> failwith "DT: impossible branch"
))
