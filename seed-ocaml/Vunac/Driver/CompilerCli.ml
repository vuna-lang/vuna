open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic Core.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optOptLevel : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe; f_CliOpts_optCheckRules : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_CliOpts_optObsSample : bool }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 51 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--opt N] [--target native|wasm] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] [--opt N] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--opt N] [--out DIR] [--package NAME] [--entry FILE] [--target native|wasm] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --opt N                vuna \228\190\167 IR \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 2\239\188\155O2 = \230\151\162\230\156\137\233\147\190\239\188\137\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 71 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 111 "app/Vunac/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 115 "app/Vunac/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 119 "app/Vunac/Driver/CompilerCli.vuna"
let v_markObsSample = (fun (o : t_CliOpts) -> { o with f_CliOpts_optObsSample = true })

# 123 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 127 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 134 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 138 "app/Vunac/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 142 "app/Vunac/Driver/CompilerCli.vuna"
let v_markOptLevel = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optOptLevel = n })

# 146 "app/Vunac/Driver/CompilerCli.vuna"
let v_cliOptLevel = (fun (o : t_CliOpts) -> (match (Vuna_dIr_dPassTable.v_optLevelOfInt (o).f_CliOpts_optOptLevel) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> dtb__1
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dPassTable.C_OptLevel_Opt2
  | _ -> failwith "DT: impossible branch"
))

# 153 "app/Vunac/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (o).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes; f_CliOpts_optCheckRules = (o).f_CliOpts_optCheckRules; f_CliOpts_optObsSample = (o).f_CliOpts_optObsSample })

# 182 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (o).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes; f_CliOpts_optCheckRules = (o).f_CliOpts_optCheckRules; f_CliOpts_optObsSample = (o).f_CliOpts_optObsSample })

# 210 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u21 : t_CliOpts) (dtb_u_u22 : int Core.t_Eff) -> (Obj.repr ((fun dtb_u_u27 -> (let dtb_u_u28 = Obj.obj (dtb_u_u22) in (let dtb_u_u30 = (dtb_u_u28 dtb_u_u27) in (let dtb_u_u32 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u30; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u21 } in dtb_u_u32)))))))

# 210 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int Core.t_Eff) _u_ueffTok -> (let dtb_u_u28 = Obj.obj (m) in (let dtb_u_u30 = (dtb_u_u28 _u_ueffTok) in (let dtb_u_u32 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u30; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u32))))

# 216 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
  | _ -> 0
)))

# 252 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyManifestOpts = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (mc1 : t_CliOpts) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (let man = (dtb__4).Frontend_dPackages_dPkg.f_Package_packageManifest in (let fmt0 = (match (man).Frontend_dManifest.f_Manifest_manifestDiagFormat with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> dtb__9
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagFormat
  | _ -> failwith "DT: impossible branch"
) in (let lang = (if (mc1).f_CliOpts_optLangExplicit then (mc1).f_CliOpts_optDiagLang else (match (man).Frontend_dManifest.f_Manifest_manifestDiagLang with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> dtb__8
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagLang
  | _ -> failwith "DT: impossible branch"
)) in (let fmt = (if (mc1).f_CliOpts_optFormatExplicit then (mc1).f_CliOpts_optDiagFormat else (if (lang = "en") then fmt0 else (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (man).Frontend_dManifest.f_Manifest_manifestDiagFormat) B_dData_dMaybe.C_Maybe_Nothing) then "human" else fmt0))) in (let showW = (if (mc1).f_CliOpts_optWarningsExplicit then (mc1).f_CliOpts_optShowWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optShowWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let deny = (if (mc1).f_CliOpts_optDenyExplicit then (mc1).f_CliOpts_optDenyWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagDenyWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDenyWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let showW2 = (if deny then true else showW) in (let maxE = (match (man).Frontend_dManifest.f_Manifest_manifestDiagMaxErrors with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> dtb__5
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optMaxErrors
  | _ -> failwith "DT: impossible branch"
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (mc1).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain; f_CliOpts_optFix = (mc1).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (mc1).f_CliOpts_optCheckScopes; f_CliOpts_optCheckRules = (man).Frontend_dManifest.f_Manifest_manifestCheckRules; f_CliOpts_optObsSample = (mc1).f_CliOpts_optObsSample }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 249 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 319 "app/Vunac/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 327 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__10, ((v_takeDiagsGo (mc0 - 1)) dtb__11))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 323 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 344 "app/Vunac/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 336 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (v_isErrorDiag dtb__12) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__13) else (Core.C_List__x58__x58_ (dtb__12, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__13)))) else (Core.C_List__x58__x58_ (dtb__12, ((v_takeErrorDiagsGo mc0) dtb__13))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 332 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 351 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (if (if (dtb__14 = "--deny-warnings") then true else (dtb__14 = "--warnings")) then true else (dtb__14 = "-W")) then (v_stripDenyWarnings dtb__15) else (Core.C_List__x58__x58_ (dtb__14, (v_stripDenyWarnings dtb__15))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 360 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (dtb__16 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__17))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 365 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--show-cascade") then true else (v_hasShowCascade dtb__19))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 369 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--show-cascade") then (v_stripShowCascade dtb__21) else (Core.C_List__x58__x58_ (dtb__20, (v_stripShowCascade dtb__21))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 374 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--with-sources") then true else (v_hasWithSources dtb__23))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 378 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--fail-fast") then true else (v_hasFailFast dtb__25))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 382 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (dtb__26 = "--fail-fast") then (v_stripFailFast dtb__27) else (Core.C_List__x58__x58_ (dtb__26, (v_stripFailFast dtb__27))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 387 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (dtb__28 = "--with-sources") then (v_stripWithSources dtb__29) else (Core.C_List__x58__x58_ (dtb__28, (v_stripWithSources dtb__29))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 406 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (mc0 = dtb__30) then true else ((v_memStr mc0) dtb__31))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 397 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> ((v_labelFiles dtb__33) (match (dtb__32).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (if (if ((dtb__34).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__34).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (Core.C_List__x58__x58_ ((dtb__34).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 393 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> ((v_collectLabelFiles dtb__36) ((v_labelFiles (dtb__35).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 411 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (((v_lastSlashGo dtb__38) (mc1 + 1)) (if (dtb__37 = 47) then mc1 else mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 415 "app/Vunac/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (Core.dtp_unpack s)) 0) (0 - 1)))

# 418 "app/Vunac/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 424 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 437 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (if (dtb__39 = 47) then (((v_splitSlashGo dtb__40) Core.C_List_Nil) (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__40) (Core.C_List__x58__x58_ (dtb__39, mc1))) mc2))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 434 "app/Vunac/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (Core.dtp_unpack s)) Core.C_List_Nil) Core.C_List_Nil))

# 445 "app/Vunac/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 459 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u123 : string) (dtb_u_u126 : int) (dtb_u_u127 : string) -> (if (dtb_u_u126 <= 0) then (let dtb_u_u129 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun dtb_u_u130 -> dtb_u_u129)))) else (let dtb_u_u131 = (if (dtb_u_u127 = "/") then "/vuna.toml" else (dtb_u_u127 ^ "/vuna.toml")) in (Obj.repr ((fun dtb_u_u136 -> (let dtb_u_u139 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u123) dtb_u_u131) dtb_u_u136) in (if dtb_u_u139 then (let dtb_u_u147 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u123) dtb_u_u131) dtb_u_u136) in (let dtb_u_u148 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u131) dtb_u_u147) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u152) -> (match (dtb_u_u152).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u153) -> dtb_u_u153
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u154) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u150 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u127; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u148 } in dtb_u_u150))) else (if (if (dtb_u_u127 = "/") then true else (dtb_u_u127 = ".")) then (let dtb_u_u156 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u156) else ((((v_findPkgRootGo_u_udirect dtb_u_u123) (dtb_u_u126 - 1)) (v_dirOf dtb_u_u127)) dtb_u_u136))))))))))
# 459 "app/Vunac/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u129 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u129) else (let dtb_u_u131 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u139 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u131) _u_ueffTok) in (if dtb_u_u139 then (let dtb_u_u147 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u131) _u_ueffTok) in (let dtb_u_u148 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u131) dtb_u_u147) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u152) -> (match (dtb_u_u152).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u153) -> dtb_u_u153
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u154) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u150 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u148 } in dtb_u_u150))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u156 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u156) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 482 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u158 : string) (dtb_u_u159 : string) (dtb_u_u163 : string) -> (Obj.repr ((fun dtb_u_u168 -> (let dtb_u_u171 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u159) dtb_u_u163) dtb_u_u168) in (let dtb_u_u179 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u158) dtb_u_u171) dtb_u_u168) in (let dtb_u_u185 = Obj.obj ((if dtb_u_u179 then (Obj.repr ((fun dtb_u_u191 -> (let dtb_u_u194 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u158) dtb_u_u171) dtb_u_u191) in (let dtb_u_u196 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u194)) in dtb_u_u196))))) else (let dtb_u_u199 = "" in (Obj.repr ((fun dtb_u_u200 -> dtb_u_u199)))))) in (let dtb_u_u201 = (dtb_u_u185 dtb_u_u168) in (let dtb_u_u209 = ((((v_findPkgRootGo_u_udirect dtb_u_u158) 12) (v_dirOf dtb_u_u171)) dtb_u_u168) in (let dtb_u_u210 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u209) in (let dtb_u_u211 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u209) in (let dtb_u_u212 = (if (dtb_u_u210 = "") then dtb_u_u163 else ((v_stripPathPrefix dtb_u_u210) dtb_u_u171)) in (let dtb_u_u214 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u163; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u201; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u211; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u212); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u212 } in dtb_u_u214)))))))))))))

# 482 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u171 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u179 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u171) _u_ueffTok) in (let dtb_u_u185 = Obj.obj ((if dtb_u_u179 then (Obj.repr ((fun dtb_u_u191 -> (let dtb_u_u194 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u171) dtb_u_u191) in (let dtb_u_u196 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u194)) in dtb_u_u196))))) else (let dtb_u_u199 = "" in (Obj.repr ((fun dtb_u_u200 -> dtb_u_u199)))))) in (let dtb_u_u201 = (dtb_u_u185 _u_ueffTok) in (let dtb_u_u209 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u171)) _u_ueffTok) in (let dtb_u_u210 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u209) in (let dtb_u_u211 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u209) in (let dtb_u_u212 = (if (dtb_u_u210 = "") then file else ((v_stripPathPrefix dtb_u_u210) dtb_u_u171)) in (let dtb_u_u214 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u201; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u211; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u212); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u212 } in dtb_u_u214))))))))))

# 501 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u216 : string) (dtb_u_u217 : string) (dtb_u_u221 : string Core.t_List) -> (match dtb_u_u221 with
  | Core.C_List__x58__x58_ (dtb_u_u222, dtb_u_u223) -> (Obj.repr ((fun dtb_u_u228 -> (let dtb_u_u231 = ((((v_sourcePairsEff_u_udirect dtb_u_u216) dtb_u_u217) dtb_u_u223) dtb_u_u228) in (let dtb_u_u239 = ((((v_sourceRefEff_u_udirect dtb_u_u216) dtb_u_u217) dtb_u_u222) dtb_u_u228) in (let dtb_u_u241 = (Core.C_List__x58__x58_ (dtb_u_u239, dtb_u_u231)) in dtb_u_u241))))))
  | Core.C_List_Nil -> (let dtb_u_u244 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u245 -> dtb_u_u244))))
  | _ -> failwith "DT: impossible branch"
))
# 501 "app/Vunac/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u222, dtb_u_u223) -> (let dtb_u_u231 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u223) _u_ueffTok) in (let dtb_u_u239 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u222) _u_ueffTok) in (let dtb_u_u241 = (Core.C_List__x58__x58_ (dtb_u_u239, dtb_u_u231)) in dtb_u_u241)))
  | Core.C_List_Nil -> (let dtb_u_u244 = Core.C_List_Nil in dtb_u_u244)
  | _ -> failwith "DT: impossible branch"
))

# 226 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u246 : string) (dtb_u_u247 : string) (dtb_u_u248 : string) (dtb_u_u253 : int) (dtb_u_u254 : t_CliOpts) -> (let dtb_u_u255 = ((v_takeErrorDiags (dtb_u_u254).f_CliOpts_optMaxErrors) (dtb_u_u254).f_CliOpts_optSarifItems) in (if ((dtb_u_u254).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun dtb_u_u260 -> (let dtb_u_u263 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u247) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u255) ^ "\n")) dtb_u_u260) in (let dtb_u_u265 = dtb_u_u253 in dtb_u_u265))))) else (if ((dtb_u_u254).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u254).f_CliOpts_optWithSources then (Obj.repr ((fun dtb_u_u271 -> (let dtb_u_u274 = ((((v_sourcePairsEff_u_udirect dtb_u_u246) dtb_u_u248) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u255) Core.C_List_Nil))) dtb_u_u271) in (let dtb_u_u282 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u247) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u254).f_CliOpts_optDiagLang) dtb_u_u255) dtb_u_u274) ^ "\n")) dtb_u_u271) in (let dtb_u_u284 = dtb_u_u253 in dtb_u_u284)))))) else (Obj.repr ((fun dtb_u_u290 -> (let dtb_u_u293 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u247) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u254).f_CliOpts_optDiagLang) dtb_u_u255) ^ "\n")) dtb_u_u290) in (let dtb_u_u295 = dtb_u_u253 in dtb_u_u295)))))) else (let dtb_u_u298 = dtb_u_u253 in (Obj.repr ((fun dtb_u_u299 -> dtb_u_u298))))))))

# 226 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u255 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u263 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u255) ^ "\n")) _u_ueffTok) in (let dtb_u_u265 = code in dtb_u_u265)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u274 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u255) Core.C_List_Nil))) _u_ueffTok) in (let dtb_u_u282 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u255) dtb_u_u274) ^ "\n")) _u_ueffTok) in (let dtb_u_u284 = code in dtb_u_u284))) else (let dtb_u_u293 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u255) ^ "\n")) _u_ueffTok) in (let dtb_u_u295 = code in dtb_u_u295))) else (let dtb_u_u298 = code in dtb_u_u298)))))

# 509 "app/Vunac/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__72) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 516 "app/Vunac/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 519 "app/Vunac/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (Core.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (Core.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 529 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (if (dtb__73 = "--warnings") then true else (dtb__73 = "-W")) then true else (v_hasShowWarnings dtb__74))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 535 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (if (if (dtb__75 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__75)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__75)) then true else (v_hasFormatFlag dtb__76))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 548 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (dtb__77 = "--json") then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__77 = "--error-format") then (match dtb__78 with
  | Core.C_List__x58__x58_ (dtb__79, dtb__80) -> (((v_stripDiagFormatGo dtb__80) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__79)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__77) then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__77) - 15))) dtb__77)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__77) then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__77) - 17))) dtb__77)))) else (((v_stripDiagFormatGo dtb__78) (Core.C_List__x58__x58_ (dtb__77, mc1))) mc2)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 544 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string Core.t_List) -> (((v_stripDiagFormatGo args) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 600 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (if (dtb__81 >= 48) then (dtb__81 <= 57) else false) then ((((v_parseIntChars dtb__82) ((mc1 * 10) + (dtb__81 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | Core.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 596 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (Core.dtp_unpack s)) 0) 0) fallback))

# 608 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 619 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (dtb__83 = "--max-errors") then (match dtb__84 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (((v_stripMaxErrorsGo dtb__86) mc1) ((v_parseIntOr dtb__85) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__83) then (((v_stripMaxErrorsGo dtb__84) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__83) - 13))) dtb__83)) mc2)) else (((v_stripMaxErrorsGo dtb__84) (Core.C_List__x58__x58_ (dtb__83, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 615 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string Core.t_List) -> (((v_stripMaxErrorsGo args) Core.C_List_Nil) 20))

# 656 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u339 : string) (dtb_u_u342 : int) -> (Obj.repr ((fun dtb_u_u347 -> (let dtb_u_u350 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u339) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u347) in (let dtb_u_u352 = 0 in dtb_u_u352))))))

# 656 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u350 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u352 = 0 in dtb_u_u352)))

# 663 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (if (dtb__89 = "-h") then true else (dtb__89 = "--help")) then true else (v_anyHelp dtb__90))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 668 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u357 : string) (dtb_u_u360 : string) -> (Obj.repr ((fun dtb_u_u365 -> (let dtb_u_u368 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u357) (v_compilerUsage dtb_u_u360)) dtb_u_u365) in (let dtb_u_u370 = 0 in dtb_u_u370))))))

# 668 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u368 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u370 = 0 in dtb_u_u370)))

# 675 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u372 : string) (dtb_u_u375 : string) -> (Obj.repr ((fun dtb_u_u380 -> (let dtb_u_u383 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u372) (v_compilerUsage dtb_u_u375)) dtb_u_u380) in (let dtb_u_u385 = 2 in dtb_u_u385))))))

# 675 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u383 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u385 = 2 in dtb_u_u385)))

# 682 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u387 : string) (dtb_u_u390 : string) (dtb_u_u391 : string) -> (Obj.repr ((fun dtb_u_u396 -> (let dtb_u_u399 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u387) (String.concat "" ["error: unknown command "; dtb_u_u391; "\nrun "; dtb_u_u390; " help for the command list\n"])) dtb_u_u396) in (let dtb_u_u401 = 2 in dtb_u_u401))))))

# 682 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u399 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u401 = 2 in dtb_u_u401)))

# 688 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u403 : string) (dtb_u_u406 : string) (dtb_u_u407 : string) (dtb_u_u408 : string) -> (Obj.repr ((fun dtb_u_u413 -> (let dtb_u_u416 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u403) (String.concat "" ["error: "; dtb_u_u407; " has been removed; "; dtb_u_u408; "\n"])) dtb_u_u413) in (let dtb_u_u418 = 2 in dtb_u_u418))))))

# 688 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u416 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u418 = 2 in dtb_u_u418)))

# 695 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u420 : string) (dtb_u_u423 : string) (dtb_u_u424 : string) -> (match (Driver_dCliSupport.v_removedFlagHint dtb_u_u424) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u420) dtb_u_u423)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u425) -> (Obj.repr ((fun dtb_u_u430 -> (let dtb_u_u433 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u420) (String.concat "" ["error: "; dtb_u_u424; " has been removed; "; dtb_u_u425; "\n"])) dtb_u_u430) in (let dtb_u_u435 = 2 in dtb_u_u435)))))
  | _ -> failwith "DT: impossible branch"
))

# 695 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (Driver_dCliSupport.v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u425) -> (let dtb_u_u433 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u425; "\n"])) _u_ueffTok) in (let dtb_u_u435 = 2 in dtb_u_u435))
  | _ -> failwith "DT: impossible branch"
))

# 707 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u437 : string) (dtb_u_u440 : string) -> (Obj.repr ((fun dtb_u_u445 -> (let dtb_u_u448 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u437) dtb_u_u440) dtb_u_u445) in (let dtb_u_u450 = 1 in dtb_u_u450))))))

# 707 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u448 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u450 = 1 in dtb_u_u450)))

# 714 "app/Vunac/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 747 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (Core.C_List__x58__x58_ (d, Core.C_List_Nil))) })

# 723 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u455 : string) (dtb_u_u456 : string) (dtb_u_u460 : t_CliOpts) (dtb_u_u461 : string) (dtb_u_u462 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u460).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u464 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u462); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u460) dtb_u_u462) } in (Obj.repr ((fun dtb_u_u465 -> dtb_u_u464)))) else (if ((dtb_u_u460).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun dtb_u_u470 -> (let dtb_u_u473 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u455) (dtb_u_u460).f_CliOpts_optDiagLang) dtb_u_u462) dtb_u_u470) in (let dtb_u_u481 = (((v_printErrText_u_udirect dtb_u_u456) (dtb_u_u473 ^ "\n")) dtb_u_u470) in (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u462); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u460 } in dtb_u_u483)))))) else (if ((dtb_u_u460).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u486 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u462); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u460) dtb_u_u462) } in (Obj.repr ((fun dtb_u_u487 -> dtb_u_u486)))) else (if ((dtb_u_u460).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun dtb_u_u492 -> (let dtb_u_u495 = (((v_printErrText_u_udirect dtb_u_u456) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u462) ^ "\n")) dtb_u_u492) in (let dtb_u_u497 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u462); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u460 } in dtb_u_u497))))) else (Obj.repr ((fun dtb_u_u503 -> (let dtb_u_u506 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u455) dtb_u_u462) dtb_u_u503) in (let dtb_u_u514 = (((v_printErrText_u_udirect dtb_u_u456) (String.concat "" [(v_severityLabelOf dtb_u_u462); ": "; dtb_u_u461; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u462); dtb_u_u506; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u462).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u503) in (let dtb_u_u516 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u462); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u460 } in dtb_u_u516)))))))))))

# 723 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u464 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u464) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u473 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u481 = (((v_printErrText_u_udirect nConsole) (dtb_u_u473 ^ "\n")) _u_ueffTok) in (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u483))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u486 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u486) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u495 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u497 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u497)) else (let dtb_u_u506 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u514 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u506; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u516 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u516))))))))

# 754 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u518 : string) (dtb_u_u519 : string) (dtb_u_u523 : t_CliOpts) (dtb_u_u524 : string) (dtb_u_u525 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match dtb_u_u525 with
  | Core.C_List__x58__x58_ (dtb_u_u526, dtb_u_u527) -> (Obj.repr ((fun dtb_u_u532 -> (let dtb_u_u535 = ((((((v_emitDiag_u_udirect dtb_u_u518) dtb_u_u519) dtb_u_u523) dtb_u_u524) dtb_u_u526) dtb_u_u532) in ((((((v_emitDiagSeq_u_udirect dtb_u_u518) dtb_u_u519) (B_dData_dTuple_dOps.v_secondOf dtb_u_u535)) dtb_u_u524) dtb_u_u527) dtb_u_u532)))))
  | Core.C_List_Nil -> (let dtb_u_u537 = dtb_u_u523 in (Obj.repr ((fun dtb_u_u538 -> dtb_u_u537))))
  | _ -> failwith "DT: impossible branch"
))
# 754 "app/Vunac/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u526, dtb_u_u527) -> (let dtb_u_u535 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u526) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u535)) mc1) dtb_u_u527) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u537 = mc0 in dtb_u_u537)
  | _ -> failwith "DT: impossible branch"
))

# 751 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 751 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 761 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u547 : string) (dtb_u_u548 : string) (dtb_u_u552 : t_CliOpts) (dtb_u_u553 : string) (dtb_u_u554 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u554).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> (((((v_emitDiag dtb_u_u547) dtb_u_u548) dtb_u_u552) dtb_u_u553) dtb_u_u554)
  | _ -> (let dtb_u_u555 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u552)) (Core.C_List__x58__x58_ (dtb_u_u554, ((v_visibleDiags dtb_u_u552) (dtb_u_u554).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun dtb_u_u560 -> (let dtb_u_u563 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u547) dtb_u_u548) dtb_u_u552) dtb_u_u553) dtb_u_u555) dtb_u_u560) in (let dtb_u_u565 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u554); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u563 } in dtb_u_u565))))))
))

# 761 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u555 = ((v_takeErrorDiags (v_maxErrorsOf o)) (Core.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u563 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u555) _u_ueffTok) in (let dtb_u_u565 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u563 } in dtb_u_u565)))
))

# 773 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 773 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 777 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 777 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 781 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u578 : string) (dtb_u_u579 : string) (dtb_u_u583 : t_CliOpts) (dtb_u_u584 : string) (dtb_u_u585 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (let dtb_u_u586 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u583)) ((v_visibleDiags dtb_u_u583) dtb_u_u585)) in (Obj.repr ((fun dtb_u_u591 -> (let dtb_u_u594 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u578) dtb_u_u579) dtb_u_u583) dtb_u_u584) dtb_u_u586) dtb_u_u591) in (let dtb_u_u596 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u594 } in dtb_u_u596)))))))

# 781 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (let dtb_u_u586 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u594 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u586) _u_ueffTok) in (let dtb_u_u596 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u594 } in dtb_u_u596))))

# 789 "app/Vunac/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> dtb__122
  | _ -> failwith "DT: impossible branch"
))

# 796 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 796 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 811 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u604 : string) (dtb_u_u605 : string) (dtb_u_u609 : string) (dtb_u_u610 : string) -> (Obj.repr ((fun dtb_u_u615 -> (let dtb_u_u618 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u604) dtb_u_u605) dtb_u_u610) dtb_u_u615) in (match dtb_u_u618 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u619) -> (let dtb_u_u621 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u619)) in dtb_u_u621)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u623) -> (let dtb_u_u631 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u604) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u623)) dtb_u_u615) in (if dtb_u_u631 then (let dtb_u_u633 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u623)) in dtb_u_u633) else (let dtb_u_u636 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u609; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u623); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u636)))
  | _ -> failwith "DT: impossible branch"
))))))

# 811 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u618 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u618 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u619) -> (let dtb_u_u621 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u619)) in dtb_u_u621)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u623) -> (let dtb_u_u631 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u623)) _u_ueffTok) in (if dtb_u_u631 then (let dtb_u_u633 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u623)) in dtb_u_u633) else (let dtb_u_u636 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u623); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u636)))
  | _ -> failwith "DT: impossible branch"
)))

# 800 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u638 : string) (dtb_u_u639 : string) (dtb_u_u643 : string) (dtb_u_u644 : string) -> (Obj.repr ((fun dtb_u_u649 -> (let dtb_u_u652 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u638) dtb_u_u644) dtb_u_u649) in (if dtb_u_u652 then (let dtb_u_u660 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u638) dtb_u_u644) dtb_u_u649) in (if dtb_u_u660 then (((((v_executablePackageAt_u_udirect dtb_u_u638) dtb_u_u639) dtb_u_u643) dtb_u_u644) dtb_u_u649) else (let dtb_u_u662 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u643; ": expected a package directory, not a file: "; dtb_u_u644])) in dtb_u_u662))) else (let dtb_u_u665 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u644)) in dtb_u_u665)))))))

# 800 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u652 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u652 then (let dtb_u_u660 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u660 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u662 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u662))) else (let dtb_u_u665 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u665))))

# 861 "app/Vunac/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 883 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u671 : string) (dtb_u_u672 : string) (dtb_u_u679 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u680 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u681 : string) (dtb_u_u682 : bool) (dtb_u_u683 : string) (dtb_u_u684 : string) (dtb_u_u685 : bool) -> (if (dtb_u_u684 = "ocaml") then (Obj.repr ((fun dtb_u_u690 -> (let dtb_u_u693 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u668) dtb_u_u669) dtb_u_u670) dtb_u_u671) dtb_u_u672) dtb_u_u680) dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u690) in (let dtb_u_u695 = (match dtb_u_u693 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u697) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u697))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u698) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u698) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u695))))) else (Obj.repr ((fun dtb_u_u703 -> (let dtb_u_u706 = (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect dtb_u_u668) dtb_u_u671) dtb_u_u672) dtb_u_u679) dtb_u_u680) dtb_u_u684) dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u685) dtb_u_u703) in (match dtb_u_u706 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u707) -> (let dtb_u_u709 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u707)) in dtb_u_u709)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u711) -> (if (dtb_u_u684 = "native") then (let dtb_u_u719 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u668) (dtb_u_u683 ^ "/build.sh")) ((Driver_dNativeBuild.v_nativeBuildScript "prog") (B_dData_dTuple_dOps.v_firstOf dtb_u_u711))) dtb_u_u703) in (let dtb_u_u721 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u711)) in dtb_u_u721)) else (let dtb_u_u724 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u711)) in dtb_u_u724))
  | _ -> failwith "DT: impossible branch"
)))))))

# 883 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) (forceObs : bool) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u693 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u695 = (match dtb_u_u693 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u697) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u697))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u698) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u698) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u695)) else (let dtb_u_u706 = (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) forceObs) _u_ueffTok) in (match dtb_u_u706 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u707) -> (let dtb_u_u709 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u707)) in dtb_u_u709)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u711) -> (if (target = "native") then (let dtb_u_u719 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((Driver_dNativeBuild.v_nativeBuildScript "prog") (B_dData_dTuple_dOps.v_firstOf dtb_u_u711))) _u_ueffTok) in (let dtb_u_u721 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u711)) in dtb_u_u721)) else (let dtb_u_u724 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u711)) in dtb_u_u724))
  | _ -> failwith "DT: impossible branch"
))))

# 990 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> ((B_dData_dList.v_append (if (dtb__143).Driver_dCompile.f_CheckScopes_csLib then (Core.C_List__x58__x58_ ("--lib", Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__143).Driver_dCompile.f_CheckScopes_csApp then (Core.C_List__x58__x58_ ("--app", Core.C_List_Nil)) else Core.C_List_Nil)) (if (dtb__143).Driver_dCompile.f_CheckScopes_csTests then (Core.C_List__x58__x58_ ("--tests", Core.C_List_Nil)) else Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 997 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("--release", Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ("check", Core.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (Core.C_List__x58__x58_ ("--fix", Core.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ (dir, Core.C_List_Nil))) else ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ ("--error-format", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (Core.C_List__x58__x58_ (dir, Core.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ("--warnings", Core.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (Core.C_List__x58__x58_ ("--deny-warnings", Core.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (Core.C_List__x58__x58_ ("--lang", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, Core.C_List_Nil)))) else Core.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (Core.C_List__x58__x58_ ("--show-cascade", Core.C_List_Nil)) else Core.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (Core.C_List__x58__x58_ ("--with-sources", Core.C_List_Nil)) else Core.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (Core.C_List__x58__x58_ ("--fail-fast", Core.C_List_Nil)) else Core.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (Core.C_List__x58__x58_ ("--explain", Core.C_List_Nil)) else Core.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (Core.C_List__x58__x58_ ("--max-errors", (Core.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), Core.C_List_Nil)))) else Core.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 1022 "app/Vunac/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1058 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u743 : string) (dtb_u_u746 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u751 -> (let dtb_u_u754 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u743) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u751) in (let dtb_u_u756 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u746 } in dtb_u_u756))))))

# 1058 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u754 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u756 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u756)))

# 1078 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1081 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1109 "app/Vunac/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1133 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u761 : string) (dtb_u_u764 : string Core.t_List) -> (match dtb_u_u764 with
  | Core.C_List__x58__x58_ (dtb_u_u765, dtb_u_u766) -> (Obj.repr ((fun dtb_u_u771 -> (let dtb_u_u774 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u761) (dtb_u_u765 ^ "\n")) dtb_u_u771) in (((v_printExplainLines_u_udirect dtb_u_u761) dtb_u_u766) dtb_u_u771)))))
  | Core.C_List_Nil -> (let dtb_u_u776 = 0 in (Obj.repr ((fun dtb_u_u777 -> dtb_u_u776))))
  | _ -> failwith "DT: impossible branch"
))
# 1133 "app/Vunac/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u765, dtb_u_u766) -> (let dtb_u_u774 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u765 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u766) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u776 = 0 in dtb_u_u776)
  | _ -> failwith "DT: impossible branch"
))

# 1140 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u778 : string) (dtb_u_u779 : string) (dtb_u_u780 : string) (dtb_u_u781 : string) (dtb_u_u782 : string) (dtb_u_u789 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u794 -> (let dtb_u_u797 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u778) dtb_u_u780) dtb_u_u781) dtb_u_u782) dtb_u_u789) dtb_u_u794) in (((v_printExplainLines_u_udirect dtb_u_u779) dtb_u_u797) dtb_u_u794))))))

# 1140 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u797 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u797) _u_ueffTok)))

# 1152 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), Core.C_List_Nil))))))))))

# 1170 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__152, dtb__153) -> (if (mc0 = dtb__152) then true else ((v_memCodeOf mc0) dtb__153))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1162 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1174 "app/Vunac/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> Core.C_List_Nil
))

# 1180 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else Core.C_List_Nil))

# 1183 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__154)) (v_collectFixableEdits dtb__155))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1191 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (match dtb__156 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 } -> (if (dtb__158 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, dtb__159)) }, dtb__157)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 }, (((v_addEditByFile mc0) mc1) dtb__157))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1187 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (((v_addEditByFile ((dtb__160).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__160) (v_groupEditsByFile dtb__161))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1203 "app/Vunac/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1206 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (v_isLineSpace dtb__162) then (v_allLineSpaceChars dtb__163) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1210 "app/Vunac/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (Core.dtp_unpack s)))

# 1217 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__164, dtb__165) -> (if (mc1 >= mc3) then mc2 else (if (dtb__164 = 10) then ((((v_lineStartBeforeGo dtb__165) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__165) (mc1 + 1)) mc2) mc3)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1214 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (Core.dtp_unpack text)) 0) 0) off))

# 1231 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> (if (if (mc1 >= mc2) then (dtb__166 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__167) (mc1 + 1)) mc2))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1228 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (Core.dtp_unpack text)) 0) off))

# 1240 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__168 = 10) then ((((((v_offsetAtLineColGo dtb__169) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__169) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1237 "app/Vunac/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (Core.dtp_unpack text)) 1) 1) line) col) 0))

# 1252 "app/Vunac/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1259 "app/Vunac/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1264 "app/Vunac/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1289 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__170, dtb__171) -> (if ((mc0).f_RangeEdit_reStart > (dtb__170).f_RangeEdit_reStart) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__170, dtb__171)))) else (Core.C_List__x58__x58_ (dtb__170, ((v_insertRangeDesc mc0) dtb__171))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1285 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__172, dtb__173) -> ((v_insertRangeDesc dtb__172) (v_sortRangesDesc dtb__173))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1302 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__174, dtb__175) -> (if (if (if (if ((dtb__174).f_RangeEdit_reStart < 0) then true else ((dtb__174).f_RangeEdit_reEnd < (dtb__174).f_RangeEdit_reStart)) then true else ((dtb__174).f_RangeEdit_reEnd > mc3)) then true else ((dtb__174).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__175) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__174).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__174).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__174).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__174).f_RangeEdit_reText; suffix])) dtb__175) (dtb__174).f_RangeEdit_reStart) (mc4 + 1)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1296 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1318 "app/Vunac/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1321 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u884 : string) (dtb_u_u887 : string) (dtb_u_u888 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (if (dtb_u_u887 = "") then (let dtb_u_u890 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u891 -> dtb_u_u890)))) else (Obj.repr ((fun dtb_u_u896 -> (let dtb_u_u899 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u884) dtb_u_u887) dtb_u_u896) in (let dtb_u_u900 = ((v_applyEditsText dtb_u_u899) dtb_u_u888) in (match dtb_u_u900 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u901; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u902 } -> (if (dtb_u_u901 = 0) then (let dtb_u_u904 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u904) else (match ((Frontend_dParser.v_parseSource dtb_u_u887) dtb_u_u902) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u906) -> (let dtb_u_u908 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u906)) in dtb_u_u908)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u910) -> (let dtb_u_u912 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u887; f_PreparedFix_pfText = dtb_u_u902; f_PreparedFix_pfCount = dtb_u_u901 }, Core.C_List_Nil)))) in dtb_u_u912)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1321 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u890 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u890) else (let dtb_u_u899 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u900 = ((v_applyEditsText dtb_u_u899) edits) in (match dtb_u_u900 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u901; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u902 } -> (if (dtb_u_u901 = 0) then (let dtb_u_u904 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u904) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u902) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u906) -> (let dtb_u_u908 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u906)) in dtb_u_u908)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u910) -> (let dtb_u_u912 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u902; f_PreparedFix_pfCount = dtb_u_u901 }, Core.C_List_Nil)))) in dtb_u_u912)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1335 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u914 : string) (dtb_u_u917 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u918 : t_PreparedFix Core.t_List) -> (match dtb_u_u917 with
  | Core.C_List__x58__x58_ (dtb_u_u919, dtb_u_u920) -> (match dtb_u_u919 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u921; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u922 } -> (Obj.repr ((fun dtb_u_u927 -> (let dtb_u_u930 = ((((v_prepareFileFix_u_udirect dtb_u_u914) dtb_u_u921) dtb_u_u922) dtb_u_u927) in (match dtb_u_u930 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u931) -> (let dtb_u_u933 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u931)) in dtb_u_u933)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u935) -> ((((v_prepareGroups_u_udirect dtb_u_u914) dtb_u_u920) ((B_dData_dList.v_append dtb_u_u918) dtb_u_u935)) dtb_u_u927)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u937 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u918)) in (Obj.repr ((fun dtb_u_u938 -> dtb_u_u937))))
  | _ -> failwith "DT: impossible branch"
))
# 1335 "app/Vunac/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_PreparedFix Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u919, dtb_u_u920) -> (match dtb_u_u919 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u921; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u922 } -> (let dtb_u_u930 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u921) dtb_u_u922) _u_ueffTok) in (match dtb_u_u930 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u931) -> (let dtb_u_u933 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u931)) in dtb_u_u933)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u935) -> ((((v_prepareGroups_u_udirect nFs) dtb_u_u920) ((B_dData_dList.v_append mc1) dtb_u_u935)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u937 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u937)
  | _ -> failwith "DT: impossible branch"
))

# 1344 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u939 : string) (dtb_u_u942 : t_PreparedFix Core.t_List) (dtb_u_u943 : int) -> (match dtb_u_u942 with
  | Core.C_List__x58__x58_ (dtb_u_u944, dtb_u_u945) -> (Obj.repr ((fun dtb_u_u950 -> (let dtb_u_u953 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u939) (dtb_u_u944).f_PreparedFix_pfPath) (dtb_u_u944).f_PreparedFix_pfText) dtb_u_u950) in ((((v_writePrepared_u_udirect dtb_u_u939) dtb_u_u945) (dtb_u_u943 + (dtb_u_u944).f_PreparedFix_pfCount)) dtb_u_u950)))))
  | Core.C_List_Nil -> (let dtb_u_u955 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u943)) in (Obj.repr ((fun dtb_u_u956 -> dtb_u_u955))))
  | _ -> failwith "DT: impossible branch"
))
# 1344 "app/Vunac/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix Core.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u944, dtb_u_u945) -> (let dtb_u_u953 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u944).f_PreparedFix_pfPath) (dtb_u_u944).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u945) (mc1 + (dtb_u_u944).f_PreparedFix_pfCount)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u955 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u955)
  | _ -> failwith "DT: impossible branch"
))

# 1353 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u957 : string) (dtb_u_u960 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match (v_collectFixableEdits dtb_u_u960) with
  | Core.C_List_Nil -> (let dtb_u_u962 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u963 -> dtb_u_u962))))
  | dtb_u_u964 -> (Obj.repr ((fun dtb_u_u969 -> (let dtb_u_u972 = ((((v_prepareGroups_u_udirect dtb_u_u957) (v_groupEditsByFile dtb_u_u964)) Core.C_List_Nil) dtb_u_u969) in (match dtb_u_u972 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u973) -> (let dtb_u_u975 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u973)) in dtb_u_u975)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u977) -> (let dtb_u_u985 = ((((v_writePrepared_u_udirect dtb_u_u957) dtb_u_u977) 0) dtb_u_u969) in (let dtb_u_u987 = (match dtb_u_u985 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u989) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u989))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u990) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u990; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u977) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u987))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1353 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | Core.C_List_Nil -> (let dtb_u_u962 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in dtb_u_u962)
  | dtb_u_u964 -> (let dtb_u_u972 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u964)) Core.C_List_Nil) _u_ueffTok) in (match dtb_u_u972 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u973) -> (let dtb_u_u975 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u973)) in dtb_u_u975)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u977) -> (let dtb_u_u985 = ((((v_writePrepared_u_udirect nFs) dtb_u_u977) 0) _u_ueffTok) in (let dtb_u_u987 = (match dtb_u_u985 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u989) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u989))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u990) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u990; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u977) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u987))
  | _ -> failwith "DT: impossible branch"
))
))

# 1386 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_loadSuppressions = (fun (dtb_u_u991 : string) (dtb_u_u994 : string Core.t_List) (dtb_u_u995 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u994 with
  | Core.C_List__x58__x58_ (dtb_u_u996, dtb_u_u997) -> (Obj.repr ((fun dtb_u_u1002 -> (let dtb_u_u1005 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u991) dtb_u_u996) dtb_u_u1002) in (if (Core.v_not dtb_u_u1005) then ((((v_loadSuppressions_u_udirect dtb_u_u991) dtb_u_u997) dtb_u_u995) dtb_u_u1002) else (let dtb_u_u1013 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u991) dtb_u_u996) dtb_u_u1002) in (match ((Frontend_dParser.v_parseSourceDetailed dtb_u_u996) dtb_u_u1013) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1014) -> ((((v_loadSuppressions_u_udirect dtb_u_u991) dtb_u_u997) dtb_u_u995) dtb_u_u1002)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1015) -> (match (Driver_dCheckPolicy.v_parseCheckSuppression (dtb_u_u1015).Frontend_dParser.f_ParsedSource_parsedComments) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1020) -> ((((v_loadSuppressions_u_udirect dtb_u_u991) dtb_u_u997) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u996; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1020 }, dtb_u_u995))) dtb_u_u1002)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | Core.C_List_Nil -> (let dtb_u_u1022 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse dtb_u_u995))) in (Obj.repr ((fun dtb_u_u1023 -> dtb_u_u1022))))
  | _ -> failwith "DT: impossible branch"
))
# 1386 "app/Vunac/Driver/CompilerCli.vuna"
and v_loadSuppressions_u_udirect = (fun (nFs : string) (mc0 : string Core.t_List) (mc1 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u996, dtb_u_u997) -> (let dtb_u_u1005 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u996) _u_ueffTok) in (if (Core.v_not dtb_u_u1005) then ((((v_loadSuppressions_u_udirect nFs) dtb_u_u997) mc1) _u_ueffTok) else (let dtb_u_u1013 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u996) _u_ueffTok) in (match ((Frontend_dParser.v_parseSourceDetailed dtb_u_u996) dtb_u_u1013) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1014) -> ((((v_loadSuppressions_u_udirect nFs) dtb_u_u997) mc1) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1015) -> (match (Driver_dCheckPolicy.v_parseCheckSuppression (dtb_u_u1015).Frontend_dParser.f_ParsedSource_parsedComments) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1020) -> ((((v_loadSuppressions_u_udirect nFs) dtb_u_u997) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u996; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1020 }, mc1))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | Core.C_List_Nil -> (let dtb_u_u1022 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc1))) in dtb_u_u1022)
  | _ -> failwith "DT: impossible branch"
))

# 1419 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagSpan = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagLabels with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__213, dtb__214) -> (dtb__213).Base_dDiagnostic.f_Label_labelSpan
  | _ -> failwith "DT: impossible branch"
))

# 1408 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_warningFilesGo = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__215, dtb__216) -> (if (Core.v_not (Driver_dCheckPolicy.v_isWarnCode (dtb__215).Base_dDiagnostic.f_Diagnostic_diagCode)) then ((v_warningFilesGo dtb__216) mc1) else (match (v_diagSpan dtb__215) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_warningFilesGo dtb__216) mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (if ((B_dData_dList.v_memName (dtb__217).Base_dLoc.f_Span_spanFile) mc1) then ((v_warningFilesGo dtb__216) mc1) else ((v_warningFilesGo dtb__216) (Core.C_List__x58__x58_ ((dtb__217).Base_dLoc.f_Span_spanFile, mc1))))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1404 "app/Vunac/Driver/CompilerCli.vuna"
let v_warningFiles = (fun (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> ((v_warningFilesGo ds) Core.C_List_Nil))

# 1434 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lookupSupp = (fun (mc0 : string) (mc1 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__218, dtb__219) -> (match dtb__218 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__220; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__221 } -> (if (dtb__220 = mc0) then dtb__221 else ((v_lookupSupp mc0) dtb__219))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Driver_dCheckPolicy.v_emptyCheckSuppression
  | _ -> failwith "DT: impossible branch"
))

# 1425 "app/Vunac/Driver/CompilerCli.vuna"
let v_keepDiagnostic = (fun (supps : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) (d : Base_dDiagnostic.t_Diagnostic) -> (if (Core.v_not (Driver_dCheckPolicy.v_isWarnCode (d).Base_dDiagnostic.f_Diagnostic_diagCode)) then true else (match (v_diagSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (Core.v_not (((Driver_dCheckPolicy.v_checkSuppressed ((v_lookupSupp (dtb__222).Base_dLoc.f_Span_spanFile) supps)) (Base_dLoc.v_spanStartLine dtb__222)) (d).Base_dDiagnostic.f_Diagnostic_diagCode))
  | _ -> failwith "DT: impossible branch"
)))

# 1372 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyCheckPolicy = (fun (dtb_u_u1042 : string) (dtb_u_u1045 : t_CliOpts) (dtb_u_u1046 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match ((Driver_dCheckPolicy.v_parseCheckRules "vuna.toml") (dtb_u_u1045).f_CliOpts_optCheckRules) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1047) -> (let dtb_u_u1049 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1047)) in (Obj.repr ((fun dtb_u_u1050 -> dtb_u_u1049))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1051) -> (Obj.repr ((fun dtb_u_u1056 -> (let dtb_u_u1059 = ((((v_loadSuppressions_u_udirect dtb_u_u1042) (v_warningFiles dtb_u_u1046)) Core.C_List_Nil) dtb_u_u1056) in (let dtb_u_u1061 = (match dtb_u_u1059 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1064) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_filter (v_keepDiagnostic dtb_u_u1064)) ((Driver_dCheckPolicy.v_applyCheckRules dtb_u_u1051) dtb_u_u1046))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1061)))))
  | _ -> failwith "DT: impossible branch"
))

# 1372 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyCheckPolicy_u_udirect = (fun (nFs : string) (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match ((Driver_dCheckPolicy.v_parseCheckRules "vuna.toml") (o).f_CliOpts_optCheckRules) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1047) -> (let dtb_u_u1049 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1047)) in dtb_u_u1049)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1051) -> (let dtb_u_u1059 = ((((v_loadSuppressions_u_udirect nFs) (v_warningFiles ds)) Core.C_List_Nil) _u_ueffTok) in (let dtb_u_u1061 = (match dtb_u_u1059 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1063) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1063))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1064) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_filter (v_keepDiagnostic dtb_u_u1064)) ((Driver_dCheckPolicy.v_applyCheckRules dtb_u_u1051) ds))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1061))
  | _ -> failwith "DT: impossible branch"
))

# 1439 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyErrorDiag = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__229, dtb__230) -> (if (v_isErrorDiag dtb__229) then true else (v_anyErrorDiag dtb__230))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1444 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1073 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1074 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1075 : t_CliOpts) -> (let dtb_u_u1076 = (if (if (if (dtb_u_u1075).f_CliOpts_optShowWarnings then true else (dtb_u_u1075).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1075).f_CliOpts_optFix) then dtb_u_u1074 else ((B_dData_dList.v_filter v_isErrorDiag) dtb_u_u1074)) in (let dtb_u_u1077 = (if (if (dtb_u_u1075).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1074) > 0) else false) then 1 else (if (v_anyErrorDiag dtb_u_u1074) then 1 else 0)) in (Obj.repr ((fun dtb_u_u1082 -> (let dtb_u_u1085 = ((((((v_printDiagList_u_udirect dtb_u_u1068) dtb_u_u1069) dtb_u_u1075) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1073); "] "])) dtb_u_u1076) dtb_u_u1082) in (let dtb_u_u1087 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1077; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1085) } in dtb_u_u1087))))))))

# 1444 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1076 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else ((B_dData_dList.v_filter v_isErrorDiag) ws)) in (let dtb_u_u1077 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else (if (v_anyErrorDiag ws) then 1 else 0)) in (let dtb_u_u1085 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1076) _u_ueffTok) in (let dtb_u_u1087 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1077; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1085) } in dtb_u_u1087)))))

# 1455 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1489 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u1089 : string) (dtb_u_u1092 : string) -> (Obj.repr ((fun dtb_u_u1097 -> (let dtb_u_u1100 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1089) dtb_u_u1092) dtb_u_u1097) in (if dtb_u_u1100 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1089) dtb_u_u1092) dtb_u_u1097) else (let dtb_u_u1102 = false in dtb_u_u1102)))))))

# 1489 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1100 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u1100 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u1102 = false in dtb_u_u1102))))

# 1495 "app/Vunac/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1498 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u1105 : string) (dtb_u_u1108 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1109 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1108) ^ "/test") in (Obj.repr ((fun dtb_u_u1114 -> (let dtb_u_u1117 = (((v_checkDirExists_u_udirect dtb_u_u1105) dtb_u_u1109) dtb_u_u1114) in (if (Core.v_not dtb_u_u1117) then (let dtb_u_u1119 = Core.C_List_Nil in dtb_u_u1119) else (let dtb_u_u1128 = (((v_checkDirExists_u_udirect dtb_u_u1105) (dtb_u_u1109 ^ "/Typed")) dtb_u_u1114) in (if dtb_u_u1128 then (let dtb_u_u1136 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u1105) (dtb_u_u1109 ^ "/Typed")) dtb_u_u1114) in (let dtb_u_u1138 = ((B_dData_dList.v_map (fun (dtb_u_u1140 : string) -> (String.concat "" [dtb_u_u1109; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1140))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1136)) in dtb_u_u1138)) else (let dtb_u_u1142 = Core.C_List_Nil in dtb_u_u1142))))))))))

# 1498 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1109 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1117 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1109) _u_ueffTok) in (if (Core.v_not dtb_u_u1117) then (let dtb_u_u1119 = Core.C_List_Nil in dtb_u_u1119) else (let dtb_u_u1128 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1109 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1128 then (let dtb_u_u1136 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1109 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1138 = ((B_dData_dList.v_map (fun (dtb_u_u1140 : string) -> (String.concat "" [dtb_u_u1109; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1140))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1136)) in dtb_u_u1138)) else (let dtb_u_u1142 = Core.C_List_Nil in dtb_u_u1142)))))))

# 1538 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1144 : string) (dtb_u_u1147 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1147) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1148) -> (let dtb_u_u1150 = true in (Obj.repr ((fun dtb_u_u1151 -> dtb_u_u1150))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1144) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1147) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1538 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1148) -> (let dtb_u_u1150 = true in dtb_u_u1150)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1544 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1152 : string) (dtb_u_u1155 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1156 : t_CliOpts) -> (match (dtb_u_u1156).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1157) -> (let dtb_u_u1159 = dtb_u_u1157 in (Obj.repr ((fun dtb_u_u1160 -> dtb_u_u1159))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun dtb_u_u1165 -> (let dtb_u_u1168 = (((v_packageHasLibSurface_u_udirect dtb_u_u1152) dtb_u_u1155) dtb_u_u1165) in (let dtb_u_u1170 = (if dtb_u_u1168 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1170)))))
  | _ -> failwith "DT: impossible branch"
))

# 1544 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1157) -> (let dtb_u_u1159 = dtb_u_u1157 in dtb_u_u1159)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1168 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1170 = (if dtb_u_u1168 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1170))
  | _ -> failwith "DT: impossible branch"
))

# 1586 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__245, dtb__246) -> (if (dtb__245 = 0) then ((v_countFailures mc0) dtb__246) else ((v_countFailures 1) dtb__246))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1085 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1176 : string) (dtb_u_u1177 : string) (dtb_u_u1178 : string) (dtb_u_u1179 : string) (dtb_u_u1180 : string) (dtb_u_u1187 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u1188 : int) (dtb_u_u1189 : t_CliOpts) -> (match dtb_u_u1187 with
  | Core.C_List_Nil -> (let dtb_u_u1191 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1189 } in (Obj.repr ((fun dtb_u_u1192 -> dtb_u_u1191))))
  | _ -> (Obj.repr ((fun dtb_u_u1197 -> (let dtb_u_u1212 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1200 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1205 -> (let dtb_u_u1208 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1180) ((v_checkSpawnArgs dtb_u_u1189) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1200))) dtb_u_u1205) in (let dtb_u_u1210 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1208 } in dtb_u_u1210))))))) dtb_u_u1187) dtb_u_u1197) in (let dtb_u_u1221 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1220 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1180) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1220))))) dtb_u_u1212) dtb_u_u1197) in (let dtb_u_u1223 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1188) dtb_u_u1221); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1189 } in dtb_u_u1223))))))
))

# 1085 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u1191 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1191)
  | _ -> (let dtb_u_u1212 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1200 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1205 -> (let dtb_u_u1208 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1200))) dtb_u_u1205) in (let dtb_u_u1210 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1208 } in dtb_u_u1210))))))) mc0) _u_ueffTok) in (let dtb_u_u1221 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1220 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1220))))) dtb_u_u1212) _u_ueffTok) in (let dtb_u_u1223 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1221); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1223)))
))

# 1071 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1225 : string) (dtb_u_u1226 : string) (dtb_u_u1227 : string) (dtb_u_u1228 : string) (dtb_u_u1229 : string) (dtb_u_u1236 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (dtb_u_u1237 : int) (dtb_u_u1238 : t_CliOpts) -> (match dtb_u_u1236 with
  | Core.C_List__x58__x58_ (dtb_u_u1239, dtb_u_u1240) -> (Obj.repr ((fun dtb_u_u1245 -> (let dtb_u_u1248 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1225) dtb_u_u1226) dtb_u_u1227) dtb_u_u1228) dtb_u_u1229) dtb_u_u1239) dtb_u_u1237) dtb_u_u1238) dtb_u_u1245) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1225) dtb_u_u1226) dtb_u_u1227) dtb_u_u1228) dtb_u_u1229) dtb_u_u1240) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1248)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1248)) dtb_u_u1245)))))
  | Core.C_List_Nil -> (let dtb_u_u1250 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1237; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1238 } in (Obj.repr ((fun dtb_u_u1251 -> dtb_u_u1250))))
  | _ -> failwith "DT: impossible branch"
))
# 1071 "app/Vunac/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1239, dtb_u_u1240) -> (let dtb_u_u1248 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1239) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1240) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1248)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1248)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u1250 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1250)
  | _ -> failwith "DT: impossible branch"
))

# 1065 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__257) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__258) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__258) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1065 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1266) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1267) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1608 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1268 : string) (dtb_u_u1269 : string) (dtb_u_u1270 : string) (dtb_u_u1275 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1276 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1276) then (let dtb_u_u1278 = false in (Obj.repr ((fun dtb_u_u1279 -> dtb_u_u1278)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1268) dtb_u_u1269) dtb_u_u1270) dtb_u_u1276)))

# 1608 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1278 = false in dtb_u_u1278) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1613 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1280 : string) (dtb_u_u1281 : string) (dtb_u_u1285 : string) (dtb_u_u1286 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1287 : t_CliOpts) -> (let dtb_u_u1288 = (if (if (if (dtb_u_u1287).f_CliOpts_optShowWarnings then true else (dtb_u_u1287).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1287).f_CliOpts_optFix) then dtb_u_u1286 else ((B_dData_dList.v_filter v_isErrorDiag) dtb_u_u1286)) in (let dtb_u_u1289 = (if (if (dtb_u_u1287).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1286) > 0) else false) then 1 else (if (v_anyErrorDiag dtb_u_u1286) then 1 else 0)) in (Obj.repr ((fun dtb_u_u1294 -> (let dtb_u_u1297 = ((((((v_printDiagList_u_udirect dtb_u_u1280) dtb_u_u1281) dtb_u_u1287) "") dtb_u_u1288) dtb_u_u1294) in (let dtb_u_u1299 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1297) } in dtb_u_u1299))))))))

# 1613 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1288 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else ((B_dData_dList.v_filter v_isErrorDiag) ws)) in (let dtb_u_u1289 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else (if (v_anyErrorDiag ws) then 1 else 0)) in (let dtb_u_u1297 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1288) _u_ueffTok) in (let dtb_u_u1299 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1289; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1297) } in dtb_u_u1299)))))

# 1711 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1301 : string) (dtb_u_u1302 : string) (dtb_u_u1303 : string) (dtb_u_u1304 : string) (dtb_u_u1310 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1311 : string) (dtb_u_u1312 : t_CliOpts) (dtb_u_u1313 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1312).f_CliOpts_optContinueOnError then (Obj.repr ((fun dtb_u_u1318 -> (let dtb_u_u1321 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1301) dtb_u_u1303) dtb_u_u1304) dtb_u_u1310) dtb_u_u1311) dtb_u_u1318) in (match dtb_u_u1321 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1322) -> (let dtb_u_u1323 = ((v_takeDiags (dtb_u_u1312).f_CliOpts_optMaxErrors) dtb_u_u1322) in (let dtb_u_u1331 = ((((((v_printDiagList_u_udirect dtb_u_u1301) dtb_u_u1302) dtb_u_u1312) "") dtb_u_u1323) dtb_u_u1318) in (if ((B_dData_dList.v_length dtb_u_u1323) = 0) then (((((v_printDiag_u_udirect dtb_u_u1301) dtb_u_u1302) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1331)) dtb_u_u1313) dtb_u_u1318) else (let dtb_u_u1333 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1331) } in dtb_u_u1333))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1335) -> (((((v_printDiag_u_udirect dtb_u_u1301) dtb_u_u1302) dtb_u_u1312) dtb_u_u1313) dtb_u_u1318)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1301) dtb_u_u1302) dtb_u_u1312) dtb_u_u1313)))

# 1711 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1321 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1321 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1322) -> (let dtb_u_u1323 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1322) in (let dtb_u_u1331 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1323) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1323) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1331)) e) _u_ueffTok) else (let dtb_u_u1333 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1331) } in dtb_u_u1333))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1335) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1810 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildEntry = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dPackages_dPkg.v_packageEntry mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__267) -> dtb__267
  | _ -> failwith "DT: impossible branch"
))

# 1835 "app/Vunac/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (v_isWorkspaceRoot dtb__268)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1843 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1341 : string) (dtb_u_u1344 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match dtb_u_u1344 with
  | Core.C_List__x58__x58_ (dtb_u_u1345, dtb_u_u1346) -> (match dtb_u_u1346 with
  | Core.C_List_Nil -> (Obj.repr ((fun dtb_u_u1351 -> (let dtb_u_u1354 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1341) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1345)) dtb_u_u1351) in (let dtb_u_u1356 = (Core.v_not dtb_u_u1354) in dtb_u_u1356)))))
  | _ -> (let dtb_u_u1359 = false in (Obj.repr ((fun dtb_u_u1360 -> dtb_u_u1359))))
)
  | _ -> (let dtb_u_u1362 = false in (Obj.repr ((fun dtb_u_u1363 -> dtb_u_u1362))))
))

# 1843 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1345, dtb_u_u1346) -> (match dtb_u_u1346 with
  | Core.C_List_Nil -> (let dtb_u_u1354 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1345)) _u_ueffTok) in (let dtb_u_u1356 = (Core.v_not dtb_u_u1354) in dtb_u_u1356))
  | _ -> (let dtb_u_u1359 = false in dtb_u_u1359)
)
  | _ -> (let dtb_u_u1362 = false in dtb_u_u1362)
))

# 1850 "app/Vunac/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "no package to build"
  | Core.C_List__x58__x58_ (dtb__273, dtb__274) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__273); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1862 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__275, dtb__276) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__275) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__275)) else ((v_findPackageByName mc0) dtb__276))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1855 "app/Vunac/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (match ((v_findPackageByName dtb__277) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__277))
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__278, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1883 "app/Vunac/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1897 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (if mc0 then (String.concat "" [dtb__279; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__279)
  | _ -> failwith "DT: impossible branch"
))

# 1902 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendWrittenPath = (fun (target : string) (outDir : string) -> (if (target = "wasm") then (outDir ^ "/main.wat") else (outDir ^ "/build.sh")))

# 1906 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendArtifactPath = (fun (target : string) (outDir : string) (name : string) -> (if (target = "wasm") then (outDir ^ "/main.wasm") else (String.concat "" [outDir; "/bin/"; name])))

# 1910 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendNeedsBinDir = (fun (target : string) -> (target = "native"))

# 1913 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendBuildScript = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) (mc3 : int) -> (if (mc0 = "native") then ((Driver_dNativeBuild.v_nativeBuildScript mc1) mc2) else (v_wasmBuildScript mc3)))

# 1917 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendBuildFailedMsg = (fun (mc0 : string) (mc1 : int) -> (if (mc0 = "native") then (String.concat "" ["native link failed: cc exited "; (string_of_int mc1); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int mc1); "\n"])))

# 2079 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1396 : string) (dtb_u_u1397 : string) (dtb_u_u1401 : bool) (dtb_u_u1402 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1407 -> (let dtb_u_u1410 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1396) dtb_u_u1397) dtb_u_u1402) dtb_u_u1407) in (let dtb_u_u1412 = (match dtb_u_u1410 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1414) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1414))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1415) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1401) dtb_u_u1415)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1412))))))

# 2079 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1410 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1412 = (match dtb_u_u1410 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1414) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1414))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1415) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1415)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1412)))

# 2090 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1416 : string) (dtb_u_u1419 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1420 : string) -> (match dtb_u_u1419 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1421) -> (let dtb_u_u1423 = 0 in (Obj.repr ((fun dtb_u_u1424 -> dtb_u_u1423))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1416) dtb_u_u1420)
  | _ -> failwith "DT: impossible branch"
))

# 2090 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1421) -> (let dtb_u_u1423 = 0 in dtb_u_u1423)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2096 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1425 : string) (dtb_u_u1426 : string) (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1434 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1435 : string) (dtb_u_u1436 : string) (dtb_u_u1437 : string) (dtb_u_u1438 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1443 -> (let dtb_u_u1446 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1425) dtb_u_u1428) (dtb_u_u1436 ^ "/bin")) dtb_u_u1443) in (let dtb_u_u1454 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1428) dtb_u_u1436) ("bin/" ^ dtb_u_u1437)) dtb_u_u1437) dtb_u_u1443) in (match dtb_u_u1454 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1455) -> (((((v_printDiag_u_udirect dtb_u_u1425) dtb_u_u1426) dtb_u_u1438) dtb_u_u1455) dtb_u_u1443)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1456) -> (let dtb_u_u1464 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1425) dtb_u_u1427) dtb_u_u1436) dtb_u_u1434) dtb_u_u1435) true) (dtb_u_u1438).f_CliOpts_optOptLevel) dtb_u_u1443) in (let dtb_u_u1472 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1426) (String.concat "" ["built "; dtb_u_u1436; "/bin/"; dtb_u_u1437; "\n"])) dtb_u_u1443) in (let dtb_u_u1474 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1438 } in dtb_u_u1474)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 2096 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1446 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1454 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1454 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1455) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1455) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1456) -> (let dtb_u_u1464 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (let dtb_u_u1472 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1474 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1474)))
  | _ -> failwith "DT: impossible branch"
))))

# 2113 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 2118 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1623 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarningsP = (fun (dtb_u_u1479 : string) (dtb_u_u1480 : string) (dtb_u_u1484 : string) (dtb_u_u1485 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1486 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1491 -> (let dtb_u_u1494 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1479) dtb_u_u1486) dtb_u_u1485) dtb_u_u1491) in (match dtb_u_u1494 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1495) -> (let dtb_u_u1503 = (((((v_printDiag_u_udirect dtb_u_u1479) dtb_u_u1480) dtb_u_u1486) dtb_u_u1495) dtb_u_u1491) in (let dtb_u_u1505 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1486 } in dtb_u_u1505))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1507) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1479) dtb_u_u1480) dtb_u_u1484) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1484)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1507))) dtb_u_u1486) dtb_u_u1491)
  | _ -> failwith "DT: impossible branch"
))))))

# 1623 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarningsP_u_udirect = (fun (nFs : string) (nConsole : string) (path : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1494 = ((((v_applyCheckPolicy_u_udirect nFs) o) ws) _u_ueffTok) in (match dtb_u_u1494 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1495) -> (let dtb_u_u1503 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1495) _u_ueffTok) in (let dtb_u_u1505 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1505))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1507) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1507))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1647 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1508 : string) (dtb_u_u1509 : string) (dtb_u_u1510 : string) (dtb_u_u1511 : string) (dtb_u_u1517 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1518 : string) (dtb_u_u1519 : t_CliOpts) (dtb_u_u1520 : int) -> (Obj.repr ((fun dtb_u_u1525 -> (let dtb_u_u1528 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1508) dtb_u_u1510) dtb_u_u1511) dtb_u_u1517) dtb_u_u1518) dtb_u_u1525) in (match dtb_u_u1528 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529) -> (((((v_printDiag_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1519) dtb_u_u1529) dtb_u_u1525)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1530) -> (let dtb_u_u1538 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1508) dtb_u_u1519) dtb_u_u1530) dtb_u_u1525) in (match dtb_u_u1538 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539) -> (let dtb_u_u1547 = (((((v_printDiag_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1519) dtb_u_u1539) dtb_u_u1525) in (let dtb_u_u1549 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1519 } in dtb_u_u1549))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1551) -> (let dtb_u_u1552 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1518)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1551)) in (if (dtb_u_u1520 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1518) dtb_u_u1552) dtb_u_u1519) dtb_u_u1525) else (let dtb_u_u1560 = (((v_applyFixableWarnings_u_udirect dtb_u_u1508) dtb_u_u1552) dtb_u_u1525) in (let dtb_u_u1561 = dtb_u_u1560 in (match dtb_u_u1561 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1562) -> (match dtb_u_u1562 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1563; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1564 } -> (if (dtb_u_u1563 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1518) dtb_u_u1552) dtb_u_u1519) dtb_u_u1525) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1510) dtb_u_u1511) dtb_u_u1517) dtb_u_u1518) dtb_u_u1519) (dtb_u_u1520 - 1)) dtb_u_u1525))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1565) -> (((((v_printDiag_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1519) dtb_u_u1565) dtb_u_u1525)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1647 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1528 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1528 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1529) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1530) -> (let dtb_u_u1538 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u1530) _u_ueffTok) in (match dtb_u_u1538 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539) -> (let dtb_u_u1547 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1539) _u_ueffTok) in (let dtb_u_u1549 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1549))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1551) -> (let dtb_u_u1552 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1551)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1552) o) _u_ueffTok) else (let dtb_u_u1560 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1552) _u_ueffTok) in (let dtb_u_u1561 = dtb_u_u1560 in (match dtb_u_u1561 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1562) -> (match dtb_u_u1562 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1563; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1564 } -> (if (dtb_u_u1563 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1552) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1565) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1565) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1636 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1566 : string) (dtb_u_u1567 : string) (dtb_u_u1568 : string) (dtb_u_u1569 : string) (dtb_u_u1575 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1576 : string) (dtb_u_u1577 : t_CliOpts) -> (if (dtb_u_u1577).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1566) dtb_u_u1567) dtb_u_u1568) dtb_u_u1569) dtb_u_u1575) dtb_u_u1576) dtb_u_u1577) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1582 -> (let dtb_u_u1585 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1566) dtb_u_u1568) dtb_u_u1569) dtb_u_u1575) dtb_u_u1576) dtb_u_u1582) in (match dtb_u_u1585 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1586) -> (((((v_printDiag_u_udirect dtb_u_u1566) dtb_u_u1567) dtb_u_u1577) dtb_u_u1586) dtb_u_u1582)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1587) -> ((((((v_finishFileWarningsP_u_udirect dtb_u_u1566) dtb_u_u1567) dtb_u_u1576) dtb_u_u1587) dtb_u_u1577) dtb_u_u1582)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1636 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1585 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1585 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1586) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1586) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1587) -> ((((((v_finishFileWarningsP_u_udirect nFs) nConsole) path) dtb_u_u1587) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1516 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1588 : string) (dtb_u_u1589 : string) (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1597 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1598 : string Core.t_List) (dtb_u_u1599 : int) (dtb_u_u1600 : t_CliOpts) -> (match dtb_u_u1598 with
  | Core.C_List__x58__x58_ (dtb_u_u1601, dtb_u_u1602) -> (Obj.repr ((fun dtb_u_u1607 -> (let dtb_u_u1610 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1588) dtb_u_u1589) dtb_u_u1590) dtb_u_u1591) dtb_u_u1597) dtb_u_u1601) dtb_u_u1600) dtb_u_u1607) in (let dtb_u_u1611 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1610) > dtb_u_u1599) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1610) else dtb_u_u1599) in (((((((((v_checkTestSources_u_udirect dtb_u_u1588) dtb_u_u1589) dtb_u_u1590) dtb_u_u1591) dtb_u_u1597) dtb_u_u1602) dtb_u_u1611) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1610)) dtb_u_u1607))))))
  | Core.C_List_Nil -> (let dtb_u_u1613 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1599; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1600 } in (Obj.repr ((fun dtb_u_u1614 -> dtb_u_u1613))))
  | _ -> failwith "DT: impossible branch"
))
# 1516 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string Core.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u1601, dtb_u_u1602) -> (let dtb_u_u1610 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1601) mc3) _u_ueffTok) in (let dtb_u_u1611 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1610) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1610) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1602) dtb_u_u1611) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1610)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u1613 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1613)
  | _ -> failwith "DT: impossible branch"
))

# 1524 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1615 : string) (dtb_u_u1616 : string) (dtb_u_u1617 : string) (dtb_u_u1618 : string) (dtb_u_u1624 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1625 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1630 -> (let dtb_u_u1633 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1615) dtb_u_u1617) dtb_u_u1624) dtb_u_u1630) in (match dtb_u_u1633 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1634) -> (((((v_printDiag_u_udirect dtb_u_u1615) dtb_u_u1616) dtb_u_u1625) dtb_u_u1634) dtb_u_u1630)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1635) -> (let dtb_u_u1643 = (((v_collectCheckTestSources_u_udirect dtb_u_u1615) dtb_u_u1624) dtb_u_u1630) in (let dtb_u_u1644 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1625).f_CliOpts_optRelease) dtb_u_u1635) in (((((((((v_checkTestSources_u_udirect dtb_u_u1615) dtb_u_u1616) dtb_u_u1617) dtb_u_u1618) dtb_u_u1644) dtb_u_u1643) 0) dtb_u_u1625) dtb_u_u1630)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1524 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1633 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1633 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1634) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1634) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1635) -> (let dtb_u_u1643 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1644 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1635) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1644) dtb_u_u1643) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1685 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1645 : string) (dtb_u_u1646 : string) (dtb_u_u1647 : string) (dtb_u_u1648 : string) (dtb_u_u1654 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1655 : string) (dtb_u_u1656 : t_CliOpts) (dtb_u_u1657 : int) -> (Obj.repr ((fun dtb_u_u1662 -> (let dtb_u_u1665 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1645) dtb_u_u1647) dtb_u_u1648) dtb_u_u1654) dtb_u_u1655) dtb_u_u1662) in (match dtb_u_u1665 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1666) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1647) dtb_u_u1648) dtb_u_u1654) dtb_u_u1655) dtb_u_u1656) dtb_u_u1666) dtb_u_u1662)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1667) -> (let dtb_u_u1675 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1645) dtb_u_u1656) dtb_u_u1667) dtb_u_u1662) in (match dtb_u_u1675 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1676) -> (let dtb_u_u1684 = (((((v_printDiag_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1656) dtb_u_u1676) dtb_u_u1662) in (let dtb_u_u1686 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1656 } in dtb_u_u1686))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1688) -> (let dtb_u_u1689 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1655)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1688)) in (if (dtb_u_u1657 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1655) dtb_u_u1689) dtb_u_u1656) dtb_u_u1662) else (let dtb_u_u1697 = (((v_applyFixableWarnings_u_udirect dtb_u_u1645) dtb_u_u1689) dtb_u_u1662) in (let dtb_u_u1698 = dtb_u_u1697 in (match dtb_u_u1698 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1699) -> (match dtb_u_u1699 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1700; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1701 } -> (if (dtb_u_u1700 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1655) dtb_u_u1689) dtb_u_u1656) dtb_u_u1662) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1647) dtb_u_u1648) dtb_u_u1654) dtb_u_u1655) dtb_u_u1656) (dtb_u_u1657 - 1)) dtb_u_u1662))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1702) -> (((((v_printDiag_u_udirect dtb_u_u1645) dtb_u_u1646) dtb_u_u1656) dtb_u_u1702) dtb_u_u1662)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1685 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1665 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1665 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1666) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1666) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1667) -> (let dtb_u_u1675 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u1667) _u_ueffTok) in (match dtb_u_u1675 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1676) -> (let dtb_u_u1684 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1676) _u_ueffTok) in (let dtb_u_u1686 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1686))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1688) -> (let dtb_u_u1689 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1688)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1689) o) _u_ueffTok) else (let dtb_u_u1697 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1689) _u_ueffTok) in (let dtb_u_u1698 = dtb_u_u1697 in (match dtb_u_u1698 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1699) -> (match dtb_u_u1699 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1700; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1701 } -> (if (dtb_u_u1700 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1689) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1702) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1702) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1674 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1703 : string) (dtb_u_u1704 : string) (dtb_u_u1705 : string) (dtb_u_u1706 : string) (dtb_u_u1712 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1713 : string) (dtb_u_u1714 : t_CliOpts) -> (if (dtb_u_u1714).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1706) dtb_u_u1712) dtb_u_u1713) dtb_u_u1714) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1719 -> (let dtb_u_u1722 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1703) dtb_u_u1705) dtb_u_u1706) dtb_u_u1712) dtb_u_u1713) dtb_u_u1719) in (match dtb_u_u1722 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1723) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1703) dtb_u_u1704) dtb_u_u1705) dtb_u_u1706) dtb_u_u1712) dtb_u_u1713) dtb_u_u1714) dtb_u_u1723) dtb_u_u1719)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1724) -> ((((((v_finishFileWarningsP_u_udirect dtb_u_u1703) dtb_u_u1704) dtb_u_u1713) dtb_u_u1724) dtb_u_u1714) dtb_u_u1719)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1674 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1722 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1722 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1723) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1723) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1724) -> ((((((v_finishFileWarningsP_u_udirect nFs) nConsole) path) dtb_u_u1724) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1590 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1725 : string) (dtb_u_u1726 : string) (dtb_u_u1727 : string) (dtb_u_u1728 : string) (dtb_u_u1734 : string) (dtb_u_u1735 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1740 -> (let dtb_u_u1743 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1725) dtb_u_u1727) dtb_u_u1734) dtb_u_u1740) in (match dtb_u_u1743 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1744) -> (((((v_printDiag_u_udirect dtb_u_u1725) dtb_u_u1726) dtb_u_u1735) dtb_u_u1744) dtb_u_u1740)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1745) -> (let dtb_u_u1746 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1735).f_CliOpts_optRelease) dtb_u_u1745) in (let dtb_u_u1747 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1746)) dtb_u_u1735) in (let dtb_u_u1755 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1725) dtb_u_u1727) dtb_u_u1728) dtb_u_u1746) dtb_u_u1734) dtb_u_u1740) in (if dtb_u_u1755 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1725) dtb_u_u1726) dtb_u_u1727) dtb_u_u1728) dtb_u_u1746) dtb_u_u1734) dtb_u_u1747) dtb_u_u1740) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1725) dtb_u_u1726) dtb_u_u1727) dtb_u_u1728) dtb_u_u1746) dtb_u_u1734) dtb_u_u1747) dtb_u_u1740)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1590 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1743 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1743 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1744) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1744) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1745) -> (let dtb_u_u1746 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1745) in (let dtb_u_u1747 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1746)) o) in (let dtb_u_u1755 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1746) path) _u_ueffTok) in (if dtb_u_u1755 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1746) path) dtb_u_u1747) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1746) path) dtb_u_u1747) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 2122 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 2133 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1761 : string) (dtb_u_u1762 : string) (dtb_u_u1763 : string) (dtb_u_u1768 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1769 : t_CliOpts) (dtb_u_u1770 : string) (dtb_u_u1771 : int) -> (let dtb_u_u1772 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1768) in (let dtb_u_u1773 = (if (if (dtb_u_u1769).f_CliOpts_optShowWarnings then true else (dtb_u_u1769).f_CliOpts_optDenyWarnings) then dtb_u_u1772 else Core.C_List_Nil) in (Obj.repr ((fun dtb_u_u1778 -> (let dtb_u_u1781 = ((((((v_printDiagList_u_udirect dtb_u_u1761) dtb_u_u1762) dtb_u_u1769) "") dtb_u_u1773) dtb_u_u1778) in (if (if (dtb_u_u1769).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1772) > 0) else false) then (let dtb_u_u1789 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1761) dtb_u_u1770) dtb_u_u1778) in (let dtb_u_u1791 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1781) } in dtb_u_u1791)) else (let dtb_u_u1794 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1771; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1781) } in dtb_u_u1794)))))))))

# 2133 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1772 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1773 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1772 else Core.C_List_Nil) in (let dtb_u_u1781 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1773) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1772) > 0) else false) then (let dtb_u_u1789 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1791 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1781) } in dtb_u_u1791)) else (let dtb_u_u1794 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1781) } in dtb_u_u1794))))))

# 906 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1796 : string) (dtb_u_u1797 : string) (dtb_u_u1798 : string) (dtb_u_u1799 : string) (dtb_u_u1800 : string) (dtb_u_u1807 : bool) (dtb_u_u1808 : string) (dtb_u_u1809 : string) (dtb_u_u1810 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1815 -> (let dtb_u_u1818 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1796) dtb_u_u1799) dtb_u_u1808) dtb_u_u1815) in (match dtb_u_u1818 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1819) -> (((((v_printDiag_u_udirect dtb_u_u1796) dtb_u_u1797) dtb_u_u1810) dtb_u_u1819) dtb_u_u1815)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1820) -> (let dtb_u_u1821 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1810).f_CliOpts_optRelease) dtb_u_u1820) in (let dtb_u_u1822 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1821)) dtb_u_u1810) in (let dtb_u_u1830 = (((((((((((((v_compileToTarget_u_udirect dtb_u_u1796) dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) dtb_u_u1800) (v_cliOptLevel dtb_u_u1810)) dtb_u_u1821) dtb_u_u1808) dtb_u_u1807) dtb_u_u1809) (dtb_u_u1810).f_CliOpts_optTarget) (dtb_u_u1810).f_CliOpts_optObsSample) dtb_u_u1815) in (match dtb_u_u1830 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1831) -> (((((v_printDiag_u_udirect dtb_u_u1796) dtb_u_u1797) dtb_u_u1822) dtb_u_u1831) dtb_u_u1815)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1832) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1796) dtb_u_u1797) dtb_u_u1800) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1832)) dtb_u_u1822) dtb_u_u1809) 0) dtb_u_u1815)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 906 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1818 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1818 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1819) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1819) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1820) -> (let dtb_u_u1821 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1820) in (let dtb_u_u1822 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1821)) o) in (let dtb_u_u1830 = (((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1821) entry) printResult) outDir) (o).f_CliOpts_optTarget) (o).f_CliOpts_optObsSample) _u_ueffTok) in (match dtb_u_u1830 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1831) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1822) dtb_u_u1831) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1832) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1832)) dtb_u_u1822) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 922 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1833 : string) (dtb_u_u1834 : string) (dtb_u_u1835 : string) (dtb_u_u1836 : string) (dtb_u_u1837 : string) (dtb_u_u1844 : bool) (dtb_u_u1845 : string) (dtb_u_u1846 : string) (dtb_u_u1847 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1852 -> (let dtb_u_u1855 = (((((v_executablePackage_u_udirect dtb_u_u1833) dtb_u_u1836) "compile") dtb_u_u1845) dtb_u_u1852) in (match dtb_u_u1855 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1856) -> (((((v_printDiag_u_udirect dtb_u_u1833) dtb_u_u1834) dtb_u_u1847) dtb_u_u1856) dtb_u_u1852)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1857) -> (let dtb_u_u1858 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1857))) dtb_u_u1847) in (let dtb_u_u1866 = (((((v_appContextEff_u_udirect dtb_u_u1833) dtb_u_u1836) (dtb_u_u1847).f_CliOpts_optRelease) dtb_u_u1857) dtb_u_u1852) in (match dtb_u_u1866 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1867) -> (((((v_printDiag_u_udirect dtb_u_u1833) dtb_u_u1834) dtb_u_u1858) dtb_u_u1867) dtb_u_u1852)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1868) -> (let dtb_u_u1876 = (((((((((((((v_compileToTarget_u_udirect dtb_u_u1833) dtb_u_u1834) dtb_u_u1835) dtb_u_u1836) dtb_u_u1837) (v_cliOptLevel dtb_u_u1847)) dtb_u_u1868) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1857)) dtb_u_u1844) dtb_u_u1846) (dtb_u_u1847).f_CliOpts_optTarget) (dtb_u_u1847).f_CliOpts_optObsSample) dtb_u_u1852) in (match dtb_u_u1876 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1877) -> (((((v_printDiag_u_udirect dtb_u_u1833) dtb_u_u1834) dtb_u_u1858) dtb_u_u1877) dtb_u_u1852)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1878) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1833) dtb_u_u1834) dtb_u_u1837) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1878)) dtb_u_u1858) dtb_u_u1846) 0) dtb_u_u1852)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 922 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1855 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1855 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1856) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1856) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1857) -> (let dtb_u_u1858 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1857))) o) in (let dtb_u_u1866 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1857) _u_ueffTok) in (match dtb_u_u1866 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1867) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1858) dtb_u_u1867) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1868) -> (let dtb_u_u1876 = (((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1868) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1857)) printResult) outDir) (o).f_CliOpts_optTarget) (o).f_CliOpts_optObsSample) _u_ueffTok) in (match dtb_u_u1876 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1877) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1858) dtb_u_u1877) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1878) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1878)) dtb_u_u1858) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 871 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1879 : string) (dtb_u_u1880 : string) (dtb_u_u1881 : string) (dtb_u_u1882 : string) (dtb_u_u1883 : string) (dtb_u_u1890 : bool) (dtb_u_u1891 : string) (dtb_u_u1892 : string) (dtb_u_u1893 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1898 -> (let dtb_u_u1901 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1879) dtb_u_u1891) dtb_u_u1898) in (if dtb_u_u1901 then (let dtb_u_u1909 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1879) dtb_u_u1891) dtb_u_u1898) in (if dtb_u_u1909 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883) dtb_u_u1890) dtb_u_u1891) dtb_u_u1892) dtb_u_u1893) dtb_u_u1898) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883) dtb_u_u1890) dtb_u_u1891) dtb_u_u1892) dtb_u_u1893) dtb_u_u1898))) else (((v_withOpts_u_udirect dtb_u_u1893) ((v_dtPathErr dtb_u_u1880) dtb_u_u1891)) dtb_u_u1898)))))))

# 871 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1901 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1901 then (let dtb_u_u1909 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1909 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 864 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__385) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__385) dtb__386) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 864 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1926) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1927) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1926) dtb_u_u1927) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 830 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | Core.C_List__x58__x58_ (dtb__387, dtb__388) -> (if (dtb__387 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__388) o) else (if (dtb__387 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__388) (v_markRelease o)) else (if (dtb__387 = "--obs-sample") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__388) (v_markObsSample o)) else (if (dtb__387 = "--opt") then (match dtb__388 with
  | Core.C_List__x58__x58_ (dtb__389, dtb__390) -> (match (v_parseWasmOptLevel dtb__389) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__390) ((v_markOptLevel dtb__391) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__387 = "--target") then (match dtb__388 with
  | Core.C_List__x58__x58_ (dtb__392, dtb__393) -> (if (v_isKnownTarget dtb__392) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__393) ((v_markTarget dtb__392) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__387) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__387)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__387))) outDir) dtb__388) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__387))) dtb__388) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__387) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__387)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__387))) outDir) dtb__388) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__387))) dtb__388) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | Core.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 830 "app/Vunac/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1945 = args in (match dtb_u_u1945 with
  | Core.C_List__x58__x58_ (dtb_u_u1946, dtb_u_u1947) -> (if (dtb_u_u1946 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1947) o) _u_ueffTok) else (if (dtb_u_u1946 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1947) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1946 = "--obs-sample") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1947) (v_markObsSample o)) _u_ueffTok) else (if (dtb_u_u1946 = "--opt") then (match dtb_u_u1947 with
  | Core.C_List__x58__x58_ (dtb_u_u1948, dtb_u_u1949) -> (match (v_parseWasmOptLevel dtb_u_u1948) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1950) -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1949) ((v_markOptLevel dtb_u_u1950) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1946 = "--target") then (match dtb_u_u1947 with
  | Core.C_List__x58__x58_ (dtb_u_u1951, dtb_u_u1952) -> (if (v_isKnownTarget dtb_u_u1951) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1952) ((v_markTarget dtb_u_u1951) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1946) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1946)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1946))) outDir) dtb_u_u1947) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1953) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1946))) dtb_u_u1947) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1954) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1946) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1946)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1946))) outDir) dtb_u_u1947) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1955) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1946))) dtb_u_u1947) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1956) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | Core.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 827 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 827 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1923 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1971 : string) (dtb_u_u1972 : string) (dtb_u_u1973 : string) (dtb_u_u1974 : string) (dtb_u_u1980 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1981 : string) (dtb_u_u1982 : string) (dtb_u_u1983 : bool) (dtb_u_u1984 : bool) (dtb_u_u1985 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1986 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1987 : t_CliOpts) -> (let dtb_u_u1988 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1986) in (let dtb_u_u1989 = (((v_buildOutDir dtb_u_u1984) dtb_u_u1985) dtb_u_u1986) in (let dtb_u_u1990 = (dtb_u_u1989 ^ "/build.sh") in (let dtb_u_u1991 = ((v_backendWrittenPath dtb_u_u1981) dtb_u_u1989) in (let dtb_u_u1992 = (((v_backendArtifactPath dtb_u_u1981) dtb_u_u1989) dtb_u_u1988) in (Obj.repr ((fun dtb_u_u1997 -> (let dtb_u_u1998 = Obj.obj ((if dtb_u_u1983 then (let dtb_u_u2001 = false in (Obj.repr ((fun dtb_u_u2002 -> dtb_u_u2001)))) else (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate dtb_u_u1971) dtb_u_u1973) dtb_u_u1989) dtb_u_u1980) dtb_u_u1982) dtb_u_u1992) (dtb_u_u1987).f_CliOpts_optOptLevel))) in (let dtb_u_u2003 = (dtb_u_u1998 dtb_u_u1997) in (if dtb_u_u2003 then (let dtb_u_u2011 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1972) (String.concat "" ["up to date: "; dtb_u_u1992; "\n"])) dtb_u_u1997) in (let dtb_u_u2013 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1987 } in dtb_u_u2013)) else (let dtb_u_u2022 = (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1974) (v_cliOptLevel dtb_u_u1987)) dtb_u_u1980) dtb_u_u1981) dtb_u_u1982) true) dtb_u_u1989) (dtb_u_u1987).f_CliOpts_optObsSample) dtb_u_u1997) in (match dtb_u_u2022 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2023) -> (let dtb_u_u2031 = ((((v_cleanOutDir_u_udirect dtb_u_u1971) dtb_u_u1985) dtb_u_u1989) dtb_u_u1997) in (((((v_printDiag_u_udirect dtb_u_u1971) dtb_u_u1972) dtb_u_u1987) dtb_u_u2023) dtb_u_u1997))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2032) -> (let dtb_u_u2033 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2032) in (let dtb_u_u2034 = ((((v_backendBuildScript dtb_u_u1981) dtb_u_u1988) dtb_u_u2033) (dtb_u_u1987).f_CliOpts_optWasmOpt) in (let dtb_u_u2042 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1974) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1986)) dtb_u_u1997) in (let dtb_u_u2050 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1971) (dtb_u_u1989 ^ "/build-id")) (dtb_u_u2042 ^ "\n")) dtb_u_u1997) in (let dtb_u_u2058 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1971) dtb_u_u1990) dtb_u_u2034) dtb_u_u1997) in (let dtb_u_u2064 = Obj.obj ((if dtb_u_u1983 then (Obj.repr ((fun dtb_u_u2070 -> (let dtb_u_u2073 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1972) (String.concat "" ["wrote "; dtb_u_u1991; "\n"])) dtb_u_u2070) in (let dtb_u_u2075 = 0 in dtb_u_u2075))))) else (Obj.repr ((fun dtb_u_u2081 -> (let dtb_u_u2082 = Obj.obj ((if (v_backendNeedsBinDir dtb_u_u1981) then (((Driver_dCompile.v_ensureDirPath dtb_u_u1971) dtb_u_u1974) (dtb_u_u1989 ^ "/bin")) else (let dtb_u_u2085 = 0 in (Obj.repr ((fun dtb_u_u2086 -> dtb_u_u2085)))))) in (let dtb_u_u2087 = (dtb_u_u2082 dtb_u_u2081) in (let dtb_u_u2095 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1974) dtb_u_u1989) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u2081) in (if (dtb_u_u2095 = 0) then (let dtb_u_u2103 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1971) dtb_u_u1973) dtb_u_u1989) dtb_u_u1980) dtb_u_u1982) true) (dtb_u_u1987).f_CliOpts_optOptLevel) dtb_u_u2081) in (let dtb_u_u2111 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1972) (String.concat "" ["wrote "; dtb_u_u1992; "\n"])) dtb_u_u2081) in (let dtb_u_u2113 = 0 in dtb_u_u2113))) else (let dtb_u_u2122 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1972) ((v_backendBuildFailedMsg dtb_u_u1981) dtb_u_u2095)) dtb_u_u2081) in (let dtb_u_u2124 = 1 in dtb_u_u2124))))))))))) in (let dtb_u_u2126 = (dtb_u_u2064 dtb_u_u1997) in (if (dtb_u_u2126 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1971) dtb_u_u1972) dtb_u_u1974) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2032)) dtb_u_u1987) dtb_u_u1989) 0) dtb_u_u1997) else (let dtb_u_u2134 = ((((v_cleanOutDir_u_udirect dtb_u_u1971) dtb_u_u1985) dtb_u_u1989) dtb_u_u1997) in (let dtb_u_u2136 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1987 } in dtb_u_u2136))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 1923 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1988 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1989 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1990 = (dtb_u_u1989 ^ "/build.sh") in (let dtb_u_u1991 = ((v_backendWrittenPath target) dtb_u_u1989) in (let dtb_u_u1992 = (((v_backendArtifactPath target) dtb_u_u1989) dtb_u_u1988) in (let dtb_u_u1998 = Obj.obj ((if noCompile then (let dtb_u_u2001 = false in (Obj.repr ((fun dtb_u_u2002 -> dtb_u_u2001)))) else (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate nFs) nEnv) dtb_u_u1989) ctx) entry) dtb_u_u1992) (o).f_CliOpts_optOptLevel))) in (let dtb_u_u2003 = (dtb_u_u1998 _u_ueffTok) in (if dtb_u_u2003 then (let dtb_u_u2011 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1992; "\n"])) _u_ueffTok) in (let dtb_u_u2013 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2013)) else (let dtb_u_u2022 = (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) (v_cliOptLevel o)) ctx) target) entry) true) dtb_u_u1989) (o).f_CliOpts_optObsSample) _u_ueffTok) in (match dtb_u_u2022 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2023) -> (let dtb_u_u2031 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1989) _u_ueffTok) in (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2023) _u_ueffTok))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2032) -> (let dtb_u_u2033 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2032) in (let dtb_u_u2034 = ((((v_backendBuildScript target) dtb_u_u1988) dtb_u_u2033) (o).f_CliOpts_optWasmOpt) in (let dtb_u_u2042 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u2050 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1989 ^ "/build-id")) (dtb_u_u2042 ^ "\n")) _u_ueffTok) in (let dtb_u_u2058 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1990) dtb_u_u2034) _u_ueffTok) in (let dtb_u_u2064 = Obj.obj ((if noCompile then (Obj.repr ((fun dtb_u_u2070 -> (let dtb_u_u2073 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1991; "\n"])) dtb_u_u2070) in (let dtb_u_u2075 = 0 in dtb_u_u2075))))) else (Obj.repr ((fun dtb_u_u2081 -> (let dtb_u_u2082 = Obj.obj ((if (v_backendNeedsBinDir target) then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1989 ^ "/bin")) else (let dtb_u_u2085 = 0 in (Obj.repr ((fun dtb_u_u2086 -> dtb_u_u2085)))))) in (let dtb_u_u2087 = (dtb_u_u2082 dtb_u_u2081) in (let dtb_u_u2095 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1989) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u2081) in (if (dtb_u_u2095 = 0) then (let dtb_u_u2103 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) dtb_u_u1989) ctx) entry) true) (o).f_CliOpts_optOptLevel) dtb_u_u2081) in (let dtb_u_u2111 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1992; "\n"])) dtb_u_u2081) in (let dtb_u_u2113 = 0 in dtb_u_u2113))) else (let dtb_u_u2122 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((v_backendBuildFailedMsg target) dtb_u_u2095)) dtb_u_u2081) in (let dtb_u_u2124 = 1 in dtb_u_u2124))))))))))) in (let dtb_u_u2126 = (dtb_u_u2064 _u_ueffTok) in (if (dtb_u_u2126 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2032)) o) dtb_u_u1989) 0) _u_ueffTok) else (let dtb_u_u2134 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1989) _u_ueffTok) in (let dtb_u_u2136 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2136))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1980 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u2138 : string) (dtb_u_u2139 : string) (dtb_u_u2140 : string) (dtb_u_u2141 : string) (dtb_u_u2142 : string) (dtb_u_u2149 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2150 : string) (dtb_u_u2151 : bool) (dtb_u_u2152 : bool) (dtb_u_u2153 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2154 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2155 : t_CliOpts) -> (let dtb_u_u2156 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u2154) in (Obj.repr ((fun dtb_u_u2161 -> (let dtb_u_u2164 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2138) dtb_u_u2150) dtb_u_u2161) in (if dtb_u_u2164 then (let dtb_u_u2165 = (((v_buildOutDir dtb_u_u2152) dtb_u_u2153) dtb_u_u2154) in (if dtb_u_u2151 then (let dtb_u_u2173 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2140) dtb_u_u2141) dtb_u_u2142) dtb_u_u2149) dtb_u_u2150) true) dtb_u_u2165) dtb_u_u2161) in (match dtb_u_u2173 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2174) -> (((((v_printDiag_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2155) dtb_u_u2174) dtb_u_u2161)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2175) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2142) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2175)) dtb_u_u2155) dtb_u_u2165) 0) dtb_u_u2161)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u2176 = (String.concat "" [dtb_u_u2165; "/bin/"; dtb_u_u2156]) in (let dtb_u_u2184 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u2138) dtb_u_u2141) dtb_u_u2165) dtb_u_u2149) dtb_u_u2150) dtb_u_u2176) (dtb_u_u2155).f_CliOpts_optOptLevel) dtb_u_u2161) in (if dtb_u_u2184 then (let dtb_u_u2192 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2139) (String.concat "" ["up to date: "; dtb_u_u2176; "\n"])) dtb_u_u2161) in (let dtb_u_u2194 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2155 } in dtb_u_u2194)) else (let dtb_u_u2203 = ((((v_cleanOutDir_u_udirect dtb_u_u2138) dtb_u_u2153) dtb_u_u2165) dtb_u_u2161) in (let dtb_u_u2211 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2140) dtb_u_u2141) dtb_u_u2142) dtb_u_u2149) dtb_u_u2150) true) dtb_u_u2165) dtb_u_u2161) in (match dtb_u_u2211 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2212) -> (((((v_printDiag_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2155) dtb_u_u2212) dtb_u_u2161)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2213) -> (let dtb_u_u2221 = ((((((((((v_buildLinked_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2141) dtb_u_u2142) dtb_u_u2149) dtb_u_u2150) dtb_u_u2165) dtb_u_u2156) dtb_u_u2155) dtb_u_u2161) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2221) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2142) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2213)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2221)) dtb_u_u2165) 0) dtb_u_u2161) else (let dtb_u_u2223 = dtb_u_u2221 in dtb_u_u2223)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2232 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2138) dtb_u_u2140) dtb_u_u2141) dtb_u_u2142) (dtb_u_u2155).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u2154) dtb_u_u2161) in (match dtb_u_u2232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2233) -> (((((v_printDiag_u_udirect dtb_u_u2138) dtb_u_u2139) dtb_u_u2155) dtb_u_u2233) dtb_u_u2161)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2234) -> (let dtb_u_u2242 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2139) (String.concat "" ["skipped (library): "; dtb_u_u2156; "\n"])) dtb_u_u2161) in (let dtb_u_u2244 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2155 } in dtb_u_u2244))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1980 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2156 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u2164 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u2164 then (let dtb_u_u2165 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u2173 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u2165) _u_ueffTok) in (match dtb_u_u2173 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2174) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2174) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2175) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2175)) o) dtb_u_u2165) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u2176 = (String.concat "" [dtb_u_u2165; "/bin/"; dtb_u_u2156]) in (let dtb_u_u2184 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u2165) ctx) entry) dtb_u_u2176) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (if dtb_u_u2184 then (let dtb_u_u2192 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u2176; "\n"])) _u_ueffTok) in (let dtb_u_u2194 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2194)) else (let dtb_u_u2203 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u2165) _u_ueffTok) in (let dtb_u_u2211 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u2165) _u_ueffTok) in (match dtb_u_u2211 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2212) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2212) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2213) -> (let dtb_u_u2221 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u2165) dtb_u_u2156) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2221) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2213)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2221)) dtb_u_u2165) 0) _u_ueffTok) else (let dtb_u_u2223 = dtb_u_u2221 in dtb_u_u2223)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2232 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u2232 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2233) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2233) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2234) -> (let dtb_u_u2242 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u2156; "\n"])) _u_ueffTok) in (let dtb_u_u2244 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2244))
  | _ -> failwith "DT: impossible branch"
))))))

# 2066 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneTarget = (fun (dtb_u_u2246 : string) (dtb_u_u2247 : string) (dtb_u_u2248 : string) (dtb_u_u2249 : string) (dtb_u_u2250 : string) (dtb_u_u2257 : string) (dtb_u_u2258 : bool) (dtb_u_u2259 : bool) (dtb_u_u2260 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2261 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2262 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2267 -> (let dtb_u_u2270 = (((((v_appContextEff_u_udirect dtb_u_u2246) dtb_u_u2249) (dtb_u_u2262).f_CliOpts_optRelease) dtb_u_u2261) dtb_u_u2267) in (match dtb_u_u2270 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2271) -> (((((v_printDiag_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2262) dtb_u_u2271) dtb_u_u2267)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2272) -> (if ((dtb_u_u2262).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2249) dtb_u_u2250) dtb_u_u2272) "wasm") dtb_u_u2257) dtb_u_u2258) dtb_u_u2259) dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2267) else (if ((dtb_u_u2262).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2249) dtb_u_u2250) dtb_u_u2272) "native") dtb_u_u2257) dtb_u_u2258) dtb_u_u2259) dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2267) else (((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2248) dtb_u_u2249) dtb_u_u2250) dtb_u_u2272) dtb_u_u2257) dtb_u_u2258) dtb_u_u2259) dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2267)))
  | _ -> failwith "DT: impossible branch"
))))))

# 2066 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2270 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2270 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2271) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2271) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2272) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2272) "wasm") entry) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2272) "native") entry) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2272) entry) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 2034 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2273 : string) (dtb_u_u2274 : string) (dtb_u_u2275 : string) (dtb_u_u2276 : string) (dtb_u_u2277 : string) (dtb_u_u2284 : bool) (dtb_u_u2285 : bool) (dtb_u_u2286 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2287 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2288 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2289 : t_CliOpts) -> (let dtb_u_u2290 = ((v_buildEntry dtb_u_u2287) dtb_u_u2288) in (Obj.repr ((fun dtb_u_u2295 -> (let dtb_u_u2296 = Obj.obj ((match dtb_u_u2287 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2299 = true in (Obj.repr ((fun dtb_u_u2300 -> dtb_u_u2299))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2301) -> ((B_dEffect_dFs.v_fsFileExists dtb_u_u2273) dtb_u_u2290)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2302 = (dtb_u_u2296 dtb_u_u2295) in (if dtb_u_u2302 then (let dtb_u_u2310 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2273) dtb_u_u2290) dtb_u_u2295) in (match dtb_u_u2287 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if dtb_u_u2310 then ((((((((((((v_buildOneTarget_u_udirect dtb_u_u2273) dtb_u_u2274) dtb_u_u2275) dtb_u_u2276) dtb_u_u2277) dtb_u_u2290) dtb_u_u2284) dtb_u_u2285) dtb_u_u2286) dtb_u_u2288) dtb_u_u2289) dtb_u_u2295) else (let dtb_u_u2318 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2273) dtb_u_u2275) dtb_u_u2276) dtb_u_u2277) (dtb_u_u2289).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u2288) dtb_u_u2295) in (match dtb_u_u2318 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2319) -> (((((v_printDiag_u_udirect dtb_u_u2273) dtb_u_u2274) dtb_u_u2289) dtb_u_u2319) dtb_u_u2295)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2320) -> (let dtb_u_u2328 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2274) (String.concat "" ["skipped (library): "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2288); "\n"])) dtb_u_u2295) in (let dtb_u_u2330 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2289 } in dtb_u_u2330))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2332) -> ((((((((((((v_buildOneTarget_u_udirect dtb_u_u2273) dtb_u_u2274) dtb_u_u2275) dtb_u_u2276) dtb_u_u2277) dtb_u_u2290) dtb_u_u2284) dtb_u_u2285) dtb_u_u2286) dtb_u_u2288) dtb_u_u2289) dtb_u_u2295)
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect dtb_u_u2289) ((v_printErr dtb_u_u2274) ("no such entry file: " ^ dtb_u_u2290))) dtb_u_u2295)))))))))

# 2034 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2290 = ((v_buildEntry entryM) pkg) in (let dtb_u_u2296 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2299 = true in (Obj.repr ((fun dtb_u_u2300 -> dtb_u_u2299))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2301) -> ((B_dEffect_dFs.v_fsFileExists nFs) dtb_u_u2290)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2302 = (dtb_u_u2296 _u_ueffTok) in (if dtb_u_u2302 then (let dtb_u_u2310 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u2290) _u_ueffTok) in (match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if dtb_u_u2310 then ((((((((((((v_buildOneTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2290) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (let dtb_u_u2318 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u2318 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2319) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2319) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2320) -> (let dtb_u_u2328 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; (Frontend_dPackages_dPkg.v_packageName pkg); "\n"])) _u_ueffTok) in (let dtb_u_u2330 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2330))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2332) -> ((((((((((((v_buildOneTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2290) noCompile) multiOut) outM) pkg) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect o) ((v_printErr nConsole) ("no such entry file: " ^ dtb_u_u2290))) _u_ueffTok))))))

# 2025 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2333 : string) (dtb_u_u2334 : string) (dtb_u_u2335 : string) (dtb_u_u2336 : string) (dtb_u_u2337 : string) (dtb_u_u2344 : bool) (dtb_u_u2345 : bool) (dtb_u_u2346 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2347 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2348 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2349 : t_CliOpts) -> (if (dtb_u_u2349).f_CliOpts_optExplain then (Obj.repr ((fun dtb_u_u2354 -> (let dtb_u_u2355 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2349).f_CliOpts_optDiagFormat) then (let dtb_u_u2358 = 0 in (Obj.repr ((fun dtb_u_u2359 -> dtb_u_u2358)))) else ((((((v_printExplainEff dtb_u_u2333) dtb_u_u2334) dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2348))) in (let dtb_u_u2360 = (dtb_u_u2355 dtb_u_u2354) in ((((((((((((v_buildOneGo_u_udirect dtb_u_u2333) dtb_u_u2334) dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2344) dtb_u_u2345) dtb_u_u2346) dtb_u_u2347) dtb_u_u2348) dtb_u_u2349) dtb_u_u2354)))))) else (((((((((((v_buildOneGo dtb_u_u2333) dtb_u_u2334) dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2344) dtb_u_u2345) dtb_u_u2346) dtb_u_u2347) dtb_u_u2348) dtb_u_u2349)))

# 2025 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2355 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2358 = 0 in (Obj.repr ((fun dtb_u_u2359 -> dtb_u_u2358)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2360 = (dtb_u_u2355 _u_ueffTok) in ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok))) else ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok)))

# 1868 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2361 : string) (dtb_u_u2362 : string) (dtb_u_u2363 : string) (dtb_u_u2364 : string) (dtb_u_u2365 : string) (dtb_u_u2372 : bool) (dtb_u_u2373 : bool) (dtb_u_u2374 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2375 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2376 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2377 : int) (dtb_u_u2378 : t_CliOpts) -> (match dtb_u_u2376 with
  | Core.C_List__x58__x58_ (dtb_u_u2379, dtb_u_u2380) -> (Obj.repr ((fun dtb_u_u2385 -> (let dtb_u_u2388 = ((((((((((((v_buildOne_u_udirect dtb_u_u2361) dtb_u_u2362) dtb_u_u2363) dtb_u_u2364) dtb_u_u2365) dtb_u_u2372) dtb_u_u2373) dtb_u_u2374) dtb_u_u2375) dtb_u_u2379) dtb_u_u2378) dtb_u_u2385) in (let dtb_u_u2389 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2388) > dtb_u_u2377) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2388) else dtb_u_u2377) in (((((((((((((v_buildTargets_u_udirect dtb_u_u2361) dtb_u_u2362) dtb_u_u2363) dtb_u_u2364) dtb_u_u2365) dtb_u_u2372) dtb_u_u2373) dtb_u_u2374) dtb_u_u2375) dtb_u_u2380) dtb_u_u2389) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2388)) dtb_u_u2385))))))
  | Core.C_List_Nil -> (let dtb_u_u2391 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2377; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2378 } in (Obj.repr ((fun dtb_u_u2392 -> dtb_u_u2391))))
  | _ -> failwith "DT: impossible branch"
))
# 1868 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc5 : int) (mc6 : t_CliOpts) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u2379, dtb_u_u2380) -> (let dtb_u_u2388 = ((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2379) mc6) _u_ueffTok) in (let dtb_u_u2389 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2388) > mc5) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2388) else mc5) in (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2380) dtb_u_u2389) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2388)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u2391 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } in dtb_u_u2391)
  | _ -> failwith "DT: impossible branch"
))

# 1814 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2393 : string) (dtb_u_u2394 : string) (dtb_u_u2395 : string) (dtb_u_u2396 : string) (dtb_u_u2397 : string) (dtb_u_u2404 : bool) (dtb_u_u2405 : string) (dtb_u_u2406 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2407 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2408 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2409 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2414 -> (let dtb_u_u2417 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2393) dtb_u_u2396) dtb_u_u2405) dtb_u_u2414) in (match dtb_u_u2417 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2418) -> (((((v_printDiag_u_udirect dtb_u_u2393) dtb_u_u2394) dtb_u_u2409) dtb_u_u2418) dtb_u_u2414)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2419) -> (let dtb_u_u2425 = Obj.obj ((match dtb_u_u2408 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2427) -> (let dtb_u_u2429 = false in (Obj.repr ((fun dtb_u_u2430 -> dtb_u_u2429))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage dtb_u_u2393) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2419))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2431 = (dtb_u_u2425 dtb_u_u2414) in (if dtb_u_u2431 then (((v_withOpts_u_udirect dtb_u_u2409) ((v_printErr dtb_u_u2394) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2419)))) dtb_u_u2414) else (match ((v_selectBuildTargets dtb_u_u2407) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2419)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2432) -> (((((v_printDiag_u_udirect dtb_u_u2393) dtb_u_u2394) dtb_u_u2409) dtb_u_u2432) dtb_u_u2414)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2433) -> (((((((((((((v_buildTargets_u_udirect dtb_u_u2393) dtb_u_u2394) dtb_u_u2395) dtb_u_u2396) dtb_u_u2397) dtb_u_u2404) (v_workspaceMultiOut dtb_u_u2419)) dtb_u_u2406) dtb_u_u2408) dtb_u_u2433) 0) dtb_u_u2409) dtb_u_u2414)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1814 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2417 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2417 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2418) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2418) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2419) -> (let dtb_u_u2425 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2427) -> (let dtb_u_u2429 = false in (Obj.repr ((fun dtb_u_u2430 -> dtb_u_u2429))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2419))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2431 = (dtb_u_u2425 _u_ueffTok) in (if dtb_u_u2431 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2419)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2419)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2432) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2432) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2433) -> (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2419)) outM) entryM) dtb_u_u2433) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1738 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut19 = args in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (if (dtb__485 = "--no-compile") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb__486) o) else (if (dtb__485 = "--explain") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__486) (v_markExplain o)) else (if (dtb__485 = "--release") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__486) (v_markRelease o)) else (if (dtb__485 = "--obs-sample") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__486) (v_markObsSample o)) else (if (dtb__485 = "--wasm-opt") then (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__487, dtb__488) -> (if ((B_dData_dString.v_startsWith "-") dtb__487) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__487)) else (match (v_parseWasmOptLevel dtb__487) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__488) ((v_markWasmOpt dtb__489) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__485 = "--opt") then (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__490, dtb__491) -> (if ((B_dData_dString.v_startsWith "-") dtb__490) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__490)) else (match (v_parseWasmOptLevel dtb__490) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__491) ((v_markOptLevel dtb__492) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__485 = "--target") then (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__493, dtb__494) -> (if (v_isKnownTarget dtb__493) then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__494) ((v_markTarget dtb__493) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__485) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__485)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__485))) pkg) entry) dtb__486) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__495) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__485 = "--out") then (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__496, dtb__497) -> (if ((B_dData_dString.v_startsWith "-") dtb__496) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__496)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__496))) dir) pkg) entry) dtb__497) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__498) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__485 = "--entry") then (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__499, dtb__500) -> (if ((B_dData_dString.v_startsWith "-") dtb__499) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__499)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb__499))) dtb__500) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__501) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__485 = "--package") then (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__502, dtb__503) -> (if ((B_dData_dString.v_startsWith "-") dtb__502) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__502)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__502))) entry) dtb__503) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__504) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__485) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__485)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__485))) pkg) entry) dtb__486) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | Core.C_List_Nil -> (((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1738 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2453 = args in (match dtb_u_u2453 with
  | Core.C_List__x58__x58_ (dtb_u_u2454, dtb_u_u2455) -> (if (dtb_u_u2454 = "--no-compile") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb_u_u2455) o) _u_ueffTok) else (if (dtb_u_u2454 = "--explain") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2455) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2454 = "--release") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2455) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2454 = "--obs-sample") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2455) (v_markObsSample o)) _u_ueffTok) else (if (dtb_u_u2454 = "--wasm-opt") then (match dtb_u_u2455 with
  | Core.C_List__x58__x58_ (dtb_u_u2456, dtb_u_u2457) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2456) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2456)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2456) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2458) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2457) ((v_markWasmOpt dtb_u_u2458) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2454 = "--opt") then (match dtb_u_u2455 with
  | Core.C_List__x58__x58_ (dtb_u_u2459, dtb_u_u2460) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2459) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2459)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2459) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2461) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2460) ((v_markOptLevel dtb_u_u2461) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2454 = "--target") then (match dtb_u_u2455 with
  | Core.C_List__x58__x58_ (dtb_u_u2462, dtb_u_u2463) -> (if (v_isKnownTarget dtb_u_u2462) then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2463) ((v_markTarget dtb_u_u2462) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2454) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2454)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2454))) pkg) entry) dtb_u_u2455) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2464) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2454 = "--out") then (match dtb_u_u2455 with
  | Core.C_List__x58__x58_ (dtb_u_u2465, dtb_u_u2466) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2465) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2465)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2465))) dir) pkg) entry) dtb_u_u2466) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2467) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2454 = "--entry") then (match dtb_u_u2455 with
  | Core.C_List__x58__x58_ (dtb_u_u2468, dtb_u_u2469) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2468) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2468)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2468))) dtb_u_u2469) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2470) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2454 = "--package") then (match dtb_u_u2455 with
  | Core.C_List__x58__x58_ (dtb_u_u2471, dtb_u_u2472) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2471) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2471)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2471))) entry) dtb_u_u2472) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2473) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2454) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2454)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2454))) pkg) entry) dtb_u_u2455) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2474) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | Core.C_List_Nil -> ((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1735 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1735 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 2153 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__506, dtb__507) -> (if (dtb__506 = "--lang") then (match dtb__507 with
  | Core.C_List__x58__x58_ (dtb__508, dtb__509) -> (((v_stripLangGo dtb__509) mc1) dtb__508)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__506) then (((v_stripLangGo dtb__507) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__506) - 7))) dtb__506)) else (((v_stripLangGo dtb__507) (Core.C_List__x58__x58_ (dtb__506, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 2149 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string Core.t_List) -> (((v_stripLangGo args) Core.C_List_Nil) "en"))

# 2166 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__510, dtb__511) -> (if (if (dtb__510 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__510)) then true else (v_hasLangFlag dtb__511))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2174 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__512, dtb__513) -> (if (dtb__512 = "--continue-on-error") then (((v_stripContinueGo dtb__513) mc1) true) else (((v_stripContinueGo dtb__513) (Core.C_List__x58__x58_ (dtb__512, mc1))) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 2171 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string Core.t_List) -> (((v_stripContinueGo args) Core.C_List_Nil) false))

# 2222 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2506 : string) (dtb_u_u2507 : string) (dtb_u_u2511 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2512 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2513 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u2514 : t_CliOpts) -> (let dtb_u_u2515 = ((v_takeDiags (dtb_u_u2514).f_CliOpts_optMaxErrors) dtb_u_u2513) in (Obj.repr ((fun dtb_u_u2520 -> (let dtb_u_u2523 = ((((((v_printDiagList_u_udirect dtb_u_u2506) dtb_u_u2507) dtb_u_u2514) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2511); "] "])) dtb_u_u2515) dtb_u_u2520) in (if ((B_dData_dList.v_length dtb_u_u2515) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2506) dtb_u_u2507) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2523)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2511); "] "])) dtb_u_u2512) dtb_u_u2520) else (let dtb_u_u2525 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2523) } in dtb_u_u2525))))))))

# 2222 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2515 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2523 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2515) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2515) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2523)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2525 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2523) } in dtb_u_u2525)))))

# 2195 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2527 : string) (dtb_u_u2528 : string) (dtb_u_u2529 : string) (dtb_u_u2530 : string) (dtb_u_u2536 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2537 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2538 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2543 -> (let dtb_u_u2546 = (((((v_appContextEff_u_udirect dtb_u_u2527) dtb_u_u2529) (dtb_u_u2538).f_CliOpts_optRelease) dtb_u_u2536) dtb_u_u2543) in (match dtb_u_u2546 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2547) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2527) dtb_u_u2528) dtb_u_u2538) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2536); "] "])) dtb_u_u2547) dtb_u_u2543)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2548) -> (let dtb_u_u2556 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2527) dtb_u_u2529) dtb_u_u2530) dtb_u_u2548) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2536)) dtb_u_u2543) in (match dtb_u_u2556 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2557) -> (((((((v_printRecovered_u_udirect dtb_u_u2527) dtb_u_u2528) dtb_u_u2536) dtb_u_u2537) dtb_u_u2557) dtb_u_u2538) dtb_u_u2543)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2558) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2527) dtb_u_u2528) dtb_u_u2538) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2536); "] "])) dtb_u_u2558) dtb_u_u2543)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 2195 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2546 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2546 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2547) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2547) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2548) -> (let dtb_u_u2556 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2548) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2556 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2557) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2557) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2558) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2558) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 2209 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2559 : string) (dtb_u_u2560 : string) (dtb_u_u2561 : string) (dtb_u_u2562 : string) (dtb_u_u2568 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2569 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2570 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2568) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2571) -> (Obj.repr ((fun dtb_u_u2576 -> (let dtb_u_u2579 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2559) dtb_u_u2561) dtb_u_u2562) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2570).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2568))) dtb_u_u2571) dtb_u_u2576) in (match dtb_u_u2579 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2580) -> (((((((v_printRecovered_u_udirect dtb_u_u2559) dtb_u_u2560) dtb_u_u2568) dtb_u_u2569) dtb_u_u2580) dtb_u_u2570) dtb_u_u2576)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2581) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2559) dtb_u_u2560) dtb_u_u2570) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2568); "] "])) dtb_u_u2581) dtb_u_u2576)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2559) dtb_u_u2560) dtb_u_u2570) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2568); "] "])) dtb_u_u2569)
  | _ -> failwith "DT: impossible branch"
))

# 2209 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2571) -> (let dtb_u_u2579 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2571) _u_ueffTok) in (match dtb_u_u2579 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2580) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2580) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2581) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2581) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2188 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2582 : string) (dtb_u_u2583 : string) (dtb_u_u2584 : string) (dtb_u_u2585 : string) (dtb_u_u2591 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2592 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2593 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2598 -> (let dtb_u_u2601 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2582) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2591)) dtb_u_u2598) in (if dtb_u_u2601 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2585) dtb_u_u2591) dtb_u_u2592) dtb_u_u2593) dtb_u_u2598) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2585) dtb_u_u2591) dtb_u_u2592) dtb_u_u2593) dtb_u_u2598)))))))

# 2188 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2601 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2601 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 2179 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 2179 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1458 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2614 : string) (dtb_u_u2615 : string) (dtb_u_u2616 : string) (dtb_u_u2617 : string) (dtb_u_u2618 : string) (dtb_u_u2625 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2626 : bool) (dtb_u_u2627 : Driver_dCompile.t_CheckScopes) (dtb_u_u2628 : t_CliOpts) (dtb_u_u2629 : int) -> (Obj.repr ((fun dtb_u_u2634 -> (let dtb_u_u2637 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2614) dtb_u_u2616) dtb_u_u2617) dtb_u_u2618) (dtb_u_u2628).f_CliOpts_optRelease) (if dtb_u_u2626 then true else (dtb_u_u2628).f_CliOpts_optFix)) dtb_u_u2627) dtb_u_u2625) dtb_u_u2634) in (match dtb_u_u2637 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2638) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2614) dtb_u_u2615) dtb_u_u2617) dtb_u_u2618) dtb_u_u2625) dtb_u_u2638) dtb_u_u2628) dtb_u_u2634)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2639) -> (let dtb_u_u2647 = ((((v_applyCheckPolicy_u_udirect dtb_u_u2614) dtb_u_u2628) dtb_u_u2639) dtb_u_u2634) in (match dtb_u_u2647 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2648) -> (let dtb_u_u2656 = (((((v_printDiag_u_udirect dtb_u_u2614) dtb_u_u2615) dtb_u_u2628) dtb_u_u2648) dtb_u_u2634) in (let dtb_u_u2658 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2628 } in dtb_u_u2658))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2660) -> (let dtb_u_u2661 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2625)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2660)) in (if (dtb_u_u2629 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2614) dtb_u_u2615) dtb_u_u2625) dtb_u_u2661) dtb_u_u2628) dtb_u_u2634) else (let dtb_u_u2669 = (((v_applyFixableWarnings_u_udirect dtb_u_u2614) dtb_u_u2661) dtb_u_u2634) in (let dtb_u_u2670 = dtb_u_u2669 in (match dtb_u_u2670 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2671) -> (match dtb_u_u2671 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2672; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2673 } -> (if (dtb_u_u2672 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2614) dtb_u_u2615) dtb_u_u2625) dtb_u_u2661) dtb_u_u2628) dtb_u_u2634) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2614) dtb_u_u2615) dtb_u_u2616) dtb_u_u2617) dtb_u_u2618) dtb_u_u2625) dtb_u_u2626) dtb_u_u2627) dtb_u_u2628) (dtb_u_u2629 - 1)) dtb_u_u2634))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2674) -> (((((v_printDiag_u_udirect dtb_u_u2614) dtb_u_u2615) dtb_u_u2628) dtb_u_u2674) dtb_u_u2634)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1458 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2637 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2637 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2638) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2638) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2639) -> (let dtb_u_u2647 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u2639) _u_ueffTok) in (match dtb_u_u2647 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2648) -> (let dtb_u_u2656 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2648) _u_ueffTok) in (let dtb_u_u2658 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2658))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2660) -> (let dtb_u_u2661 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2660)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2661) o) _u_ueffTok) else (let dtb_u_u2669 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2661) _u_ueffTok) in (let dtb_u_u2670 = dtb_u_u2669 in (match dtb_u_u2670 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2671) -> (match dtb_u_u2671 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2672; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2673 } -> (if (dtb_u_u2672 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2661) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2674) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2674) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1553 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2675 : string) (dtb_u_u2676 : string) (dtb_u_u2677 : string) (dtb_u_u2678 : string) (dtb_u_u2679 : string) (dtb_u_u2686 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2687 : bool) (dtb_u_u2688 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2693 -> (let dtb_u_u2696 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2675) dtb_u_u2686) dtb_u_u2688) dtb_u_u2693) in (let dtb_u_u2702 = Obj.obj ((if (if (dtb_u_u2688).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (dtb_u_u2688).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2675) dtb_u_u2676) dtb_u_u2677) dtb_u_u2678) dtb_u_u2679) dtb_u_u2686) else (let dtb_u_u2705 = 0 in (Obj.repr ((fun dtb_u_u2706 -> dtb_u_u2705)))))) in (let dtb_u_u2707 = (dtb_u_u2702 dtb_u_u2693) in (let dtb_u_u2713 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2696) then (if (dtb_u_u2688).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2675) dtb_u_u2676) dtb_u_u2677) dtb_u_u2678) dtb_u_u2679) dtb_u_u2686) dtb_u_u2687) dtb_u_u2696) dtb_u_u2688) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2719 -> (let dtb_u_u2722 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2675) dtb_u_u2677) dtb_u_u2678) dtb_u_u2679) (dtb_u_u2688).f_CliOpts_optRelease) dtb_u_u2687) dtb_u_u2696) dtb_u_u2686) dtb_u_u2719) in (match dtb_u_u2722 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2723) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2675) dtb_u_u2676) dtb_u_u2678) dtb_u_u2679) dtb_u_u2686) dtb_u_u2723) dtb_u_u2688) dtb_u_u2719)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2724) -> (let dtb_u_u2732 = ((((v_applyCheckPolicy_u_udirect dtb_u_u2675) dtb_u_u2688) dtb_u_u2724) dtb_u_u2719) in (match dtb_u_u2732 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2733) -> (let dtb_u_u2741 = (((((v_printDiag_u_udirect dtb_u_u2675) dtb_u_u2676) dtb_u_u2688) dtb_u_u2733) dtb_u_u2719) in (let dtb_u_u2743 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2688 } in dtb_u_u2743))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2745) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2675) dtb_u_u2676) dtb_u_u2686) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2686)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2745))) dtb_u_u2688) dtb_u_u2719)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2747 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2688 } in (Obj.repr ((fun dtb_u_u2748 -> dtb_u_u2747)))))) in (let dtb_u_u2749 = (dtb_u_u2713 dtb_u_u2693) in (if (Core.v_not (dtb_u_u2696).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2751 = dtb_u_u2749 in dtb_u_u2751) else (let dtb_u_u2760 = (((((((v_checkPackageTests_u_udirect dtb_u_u2675) dtb_u_u2676) dtb_u_u2678) dtb_u_u2679) dtb_u_u2686) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2749)) dtb_u_u2693) in (let dtb_u_u2762 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2760) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2749)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2760) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2749)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2760) } in dtb_u_u2762))))))))))))

# 1553 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2696 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2702 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2705 = 0 in (Obj.repr ((fun dtb_u_u2706 -> dtb_u_u2705)))))) in (let dtb_u_u2707 = (dtb_u_u2702 _u_ueffTok) in (let dtb_u_u2713 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2696) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2696) o) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2719 -> (let dtb_u_u2722 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2696) pkg) dtb_u_u2719) in (match dtb_u_u2722 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2723) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2723) o) dtb_u_u2719)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2724) -> (let dtb_u_u2732 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u2724) dtb_u_u2719) in (match dtb_u_u2732 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2733) -> (let dtb_u_u2741 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2733) dtb_u_u2719) in (let dtb_u_u2743 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2743))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2745) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2745))) o) dtb_u_u2719)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2747 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun dtb_u_u2748 -> dtb_u_u2747)))))) in (let dtb_u_u2749 = (dtb_u_u2713 _u_ueffTok) in (if (Core.v_not (dtb_u_u2696).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2751 = dtb_u_u2749 in dtb_u_u2751) else (let dtb_u_u2760 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2749)) _u_ueffTok) in (let dtb_u_u2762 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2760) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2749)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2760) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2749)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2760) } in dtb_u_u2762)))))))))

# 1121 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2764 : string) (dtb_u_u2765 : string) (dtb_u_u2766 : string) (dtb_u_u2767 : string) (dtb_u_u2768 : string) (dtb_u_u2775 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2776 : int) (dtb_u_u2777 : t_CliOpts) -> (let dtb_u_u2778 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2775))) dtb_u_u2777) in (let dtb_u_u2779 = (if (if (if (dtb_u_u2778).f_CliOpts_optShowWarnings then true else (dtb_u_u2778).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2778).f_CliOpts_optFix) then true else ((B_dData_dList.v_length (dtb_u_u2778).f_CliOpts_optCheckRules) > 0)) in (Obj.repr ((fun dtb_u_u2784 -> (let dtb_u_u2787 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2764) dtb_u_u2765) dtb_u_u2766) dtb_u_u2767) dtb_u_u2768) dtb_u_u2775) dtb_u_u2779) dtb_u_u2778) dtb_u_u2784) in (let dtb_u_u2789 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2787) > dtb_u_u2776) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2787) else dtb_u_u2776); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2787) } in dtb_u_u2789))))))))

# 1121 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2778 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2779 = (if (if (if (dtb_u_u2778).f_CliOpts_optShowWarnings then true else (dtb_u_u2778).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2778).f_CliOpts_optFix) then true else ((B_dData_dList.v_length (dtb_u_u2778).f_CliOpts_optCheckRules) > 0)) in (let dtb_u_u2787 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2779) dtb_u_u2778) _u_ueffTok) in (let dtb_u_u2789 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2787) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2787) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2787) } in dtb_u_u2789)))))

# 1100 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2791 : string) (dtb_u_u2792 : string) (dtb_u_u2793 : string) (dtb_u_u2794 : string) (dtb_u_u2795 : string) (dtb_u_u2802 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2803 : int) (dtb_u_u2804 : t_CliOpts) -> (match dtb_u_u2802 with
  | Core.C_List__x58__x58_ (dtb_u_u2805, dtb_u_u2806) -> (Obj.repr ((fun dtb_u_u2811 -> (let dtb_u_u2814 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2791) dtb_u_u2792) dtb_u_u2793) dtb_u_u2794) dtb_u_u2795) dtb_u_u2805) dtb_u_u2803) dtb_u_u2804) dtb_u_u2811) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2791) dtb_u_u2792) dtb_u_u2793) dtb_u_u2794) dtb_u_u2795) dtb_u_u2806) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2814)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2814)) dtb_u_u2811)))))
  | Core.C_List_Nil -> (let dtb_u_u2816 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2803; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2804 } in (Obj.repr ((fun dtb_u_u2817 -> dtb_u_u2816))))
  | _ -> failwith "DT: impossible branch"
))
# 1100 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2805, dtb_u_u2806) -> (let dtb_u_u2814 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2805) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2806) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2814)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2814)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u2816 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2816)
  | _ -> failwith "DT: impossible branch"
))

# 1112 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2818 : string) (dtb_u_u2819 : string) (dtb_u_u2820 : string) (dtb_u_u2821 : string) (dtb_u_u2822 : string) (dtb_u_u2829 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2830 : int) (dtb_u_u2831 : t_CliOpts) -> (match dtb_u_u2829 with
  | Core.C_List__x58__x58_ (dtb_u_u2832, dtb_u_u2833) -> (Obj.repr ((fun dtb_u_u2838 -> (let dtb_u_u2841 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2818) dtb_u_u2819) dtb_u_u2820) dtb_u_u2821) dtb_u_u2822) dtb_u_u2832) dtb_u_u2830) dtb_u_u2831) dtb_u_u2838) in (let dtb_u_u2842 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2841) in (if (if (dtb_u_u2831).f_CliOpts_optFailFast then (dtb_u_u2842 <> 0) else false) then (let dtb_u_u2844 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2842; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2841) } in dtb_u_u2844) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2818) dtb_u_u2819) dtb_u_u2820) dtb_u_u2821) dtb_u_u2822) dtb_u_u2833) dtb_u_u2842) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2841)) dtb_u_u2838)))))))
  | Core.C_List_Nil -> (let dtb_u_u2847 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2830; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2831 } in (Obj.repr ((fun dtb_u_u2848 -> dtb_u_u2847))))
  | _ -> failwith "DT: impossible branch"
))
# 1112 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2832, dtb_u_u2833) -> (let dtb_u_u2841 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2832) mc1) mc2) _u_ueffTok) in (let dtb_u_u2842 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2841) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2842 <> 0) else false) then (let dtb_u_u2844 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2842; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2841) } in dtb_u_u2844) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2833) dtb_u_u2842) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2841)) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u2847 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2847)
  | _ -> failwith "DT: impossible branch"
))

# 1045 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2849 : string) (dtb_u_u2850 : string) (dtb_u_u2851 : string) (dtb_u_u2852 : string) (dtb_u_u2853 : string) (dtb_u_u2860 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2861 : int) (dtb_u_u2862 : t_CliOpts) -> (match dtb_u_u2860 with
  | Core.C_List_Nil -> (let dtb_u_u2864 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2861; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2862 } in (Obj.repr ((fun dtb_u_u2865 -> dtb_u_u2864))))
  | _ -> (let dtb_u_u2866 = ((B_dData_dList.v_filter (fun (dtb_u_u2877 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2877)))) dtb_u_u2860) in (let dtb_u_u2867 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2860) in (let dtb_u_u2868 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2866) in (Obj.repr ((fun dtb_u_u2873 -> (let dtb_u_u2876 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2849) dtb_u_u2850) dtb_u_u2851) dtb_u_u2852) dtb_u_u2853) dtb_u_u2867) dtb_u_u2861) dtb_u_u2862) dtb_u_u2873) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2849) dtb_u_u2850) dtb_u_u2851) dtb_u_u2852) dtb_u_u2853) dtb_u_u2866) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2876)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2876)) dtb_u_u2873))))))))
))

# 1045 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u2864 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2864)
  | _ -> (let dtb_u_u2866 = ((B_dData_dList.v_filter (fun (dtb_u_u2877 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2877)))) mc0) in (let dtb_u_u2867 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2868 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2866) in (let dtb_u_u2876 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2867) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2866) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2876)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2876)) _u_ueffTok)))))
))

# 1025 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2878 : string) (dtb_u_u2879 : string) (dtb_u_u2880 : string) (dtb_u_u2881 : string) (dtb_u_u2882 : string) (dtb_u_u2889 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2890 : int) (dtb_u_u2891 : t_CliOpts) -> (match dtb_u_u2889 with
  | Core.C_List__x58__x58_ (dtb_u_u2892, dtb_u_u2893) -> (match dtb_u_u2893 with
  | Core.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2878) dtb_u_u2879) dtb_u_u2880) dtb_u_u2881) dtb_u_u2882) dtb_u_u2892) dtb_u_u2890) dtb_u_u2891)
  | _ -> (let dtb_u_u2894 = (v_markFormatExplicit dtb_u_u2891) in (if (v_isMachineFormat (dtb_u_u2891).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2878) dtb_u_u2879) dtb_u_u2880) dtb_u_u2881) dtb_u_u2882) dtb_u_u2889) dtb_u_u2890) dtb_u_u2894) else ((((((((v_checkPackagesSpawn dtb_u_u2878) dtb_u_u2879) dtb_u_u2880) dtb_u_u2881) dtb_u_u2882) dtb_u_u2889) dtb_u_u2890) dtb_u_u2891)))
)
  | Core.C_List_Nil -> (let dtb_u_u2896 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2890; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2891 } in (Obj.repr ((fun dtb_u_u2897 -> dtb_u_u2896))))
  | _ -> failwith "DT: impossible branch"
))

# 1025 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2892, dtb_u_u2893) -> (match dtb_u_u2893 with
  | Core.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2892) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2894 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2894) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | Core.C_List_Nil -> (let dtb_u_u2896 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2896)
  | _ -> failwith "DT: impossible branch"
))

# 975 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2898 : string) (dtb_u_u2899 : string) (dtb_u_u2900 : string) (dtb_u_u2901 : string) (dtb_u_u2902 : string) (dtb_u_u2909 : string) (dtb_u_u2910 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2915 -> (let dtb_u_u2918 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2898) dtb_u_u2901) dtb_u_u2909) dtb_u_u2915) in (match dtb_u_u2918 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2919) -> (((((v_printDiag_u_udirect dtb_u_u2898) dtb_u_u2899) dtb_u_u2910) dtb_u_u2919) dtb_u_u2915)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2920) -> (((((((((v_checkPackages_u_udirect dtb_u_u2898) dtb_u_u2899) dtb_u_u2900) dtb_u_u2901) dtb_u_u2902) dtb_u_u2920) 0) dtb_u_u2910) dtb_u_u2915)
  | _ -> failwith "DT: impossible branch"
))))))

# 975 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2918 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2918 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2919) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2919) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2920) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2920) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 964 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2921 : string) (dtb_u_u2922 : string) (dtb_u_u2923 : string) (dtb_u_u2924 : string) (dtb_u_u2925 : string) (dtb_u_u2932 : string) (dtb_u_u2933 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2938 -> (let dtb_u_u2941 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2921) dtb_u_u2932) dtb_u_u2938) in (if dtb_u_u2941 then (let dtb_u_u2949 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2921) dtb_u_u2932) dtb_u_u2938) in (if dtb_u_u2949 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2921) dtb_u_u2922) dtb_u_u2923) dtb_u_u2924) dtb_u_u2925) dtb_u_u2932) dtb_u_u2933) dtb_u_u2938) else (((((((v_checkFileEntry_u_udirect dtb_u_u2921) dtb_u_u2922) dtb_u_u2924) dtb_u_u2925) dtb_u_u2932) dtb_u_u2933) dtb_u_u2938))) else (((v_withOpts_u_udirect dtb_u_u2933) ((v_dtPathErr dtb_u_u2922) dtb_u_u2932)) dtb_u_u2938)))))))

# 964 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2941 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2941 then (let dtb_u_u2949 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2949 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 946 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__587, dtb__588) -> (if (dtb__587 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) (v_markRelease mc2)) else (if (dtb__587 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) (v_markExplain mc2)) else (if (dtb__587 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) (v_markFix mc2)) else (if (dtb__587 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__587 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__587 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__587 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__588) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__587) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__587)) else (match dtb__588 with
  | Core.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__587) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | Core.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 946 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u2964, dtb_u_u2965) -> (if (dtb_u_u2964 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2964 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2964 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2964 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2964 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2964 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2964 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2965) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2964) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2964)) _u_ueffTok) else (match dtb_u_u2965 with
  | Core.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2964) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 635 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (match args with
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | Core.C_List__x58__x58_ (dtb__589, dtb__590) -> (if (dtb__589 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__590) o) else (if (dtb__589 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__590) o) else (if (dtb__589 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__590) o) else (if (dtb__589 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__590) o) else (if (dtb__589 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__589 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__589 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__589 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__589) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__589)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__589)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 635 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | Core.C_List__x58__x58_ (dtb_u_u2982, dtb_u_u2983) -> (if (dtb_u_u2982 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2983) o) _u_ueffTok) else (if (dtb_u_u2982 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2983) o) _u_ueffTok) else (if (dtb_u_u2982 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2983) o) _u_ueffTok) else (if (dtb_u_u2982 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2983) o) _u_ueffTok) else (if (dtb_u_u2982 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2982 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2982 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2982 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2982) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2982)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2982)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 570 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2984 : string) (dtb_u_u2985 : string) (dtb_u_u2986 : string) (dtb_u_u2987 : string) (dtb_u_u2988 : string) (dtb_u_u2989 : string) (dtb_u_u2997 : string) (dtb_u_u2998 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u3003 -> (let dtb_u_u3006 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2989) dtb_u_u3003) in (let dtb_u_u3007 = (v_stripDiagFormat dtb_u_u2998) in (let dtb_u_u3008 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u3007)) in (let dtb_u_u3009 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u3008)) in (let dtb_u_u3010 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u3009)) in (let dtb_u_u3011 = (v_stripContinueOnError dtb_u_u3010) in (let dtb_u_u3012 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u3008) in (let dtb_u_u3013 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u3007) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3023) -> dtb_u_u3023
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u3012 = "en") then (if dtb_u_u3006 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u3014 = { f_CliOpts_optDiagFormat = dtb_u_u3013; f_CliOpts_optDiagLang = dtb_u_u3012; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2998); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2998); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2998) then true else (v_hasShowWarnings dtb_u_u2998)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2998); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2998) then true else (v_hasShowWarnings dtb_u_u2998)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2998); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u3009); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u3011); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2998); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2998); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2998); f_CliOpts_optTarget = "native"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing; f_CliOpts_optCheckRules = Core.C_List_Nil; f_CliOpts_optObsSample = false } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u3011)) then (((v_helpFor_u_udirect dtb_u_u2985) dtb_u_u2997) dtb_u_u3003) else (let dtb_u_u3022 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2984) dtb_u_u2985) dtb_u_u2986) dtb_u_u2987) dtb_u_u2988) dtb_u_u2989) dtb_u_u2997) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u3011))))) dtb_u_u3014) dtb_u_u3003) in ((((((v_flushSarif_u_udirect dtb_u_u2984) dtb_u_u2985) dtb_u_u2987) (B_dData_dTuple_dOps.v_firstOf dtb_u_u3022)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u3022)) dtb_u_u3003))))))))))))))))

# 570 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) _u_ueffTok -> (let dtb_u_u3006 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u3007 = (v_stripDiagFormat args) in (let dtb_u_u3008 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u3007)) in (let dtb_u_u3009 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u3008)) in (let dtb_u_u3010 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u3009)) in (let dtb_u_u3011 = (v_stripContinueOnError dtb_u_u3010) in (let dtb_u_u3012 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u3008) in (let dtb_u_u3013 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u3007) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u3023) -> dtb_u_u3023
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u3012 = "en") then (if dtb_u_u3006 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u3014 = { f_CliOpts_optDiagFormat = dtb_u_u3013; f_CliOpts_optDiagLang = dtb_u_u3012; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u3009); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u3011); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "native"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing; f_CliOpts_optCheckRules = Core.C_List_Nil; f_CliOpts_optObsSample = false } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u3011)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u3022 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u3011))))) dtb_u_u3014) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u3022)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u3022)) _u_ueffTok)))))))))))))

# 76 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 76 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 80 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__596; f_CliOpts_optDiagLang = dtb__597; f_CliOpts_optLangExplicit = dtb__598; f_CliOpts_optDenyWarnings = dtb__599; f_CliOpts_optShowWarnings = dtb__600; f_CliOpts_optFormatExplicit = dtb__601; f_CliOpts_optWarningsExplicit = dtb__602; f_CliOpts_optDenyExplicit = dtb__603; f_CliOpts_optMaxErrors = dtb__604; f_CliOpts_optContinueOnError = dtb__605; f_CliOpts_optSarifItems = dtb__606; f_CliOpts_optRelease = dtb__607; f_CliOpts_optShowCascade = dtb__608; f_CliOpts_optWithSources = dtb__609; f_CliOpts_optFailFast = dtb__610; f_CliOpts_optTarget = dtb__611; f_CliOpts_optWasmOpt = dtb__612; f_CliOpts_optOptLevel = dtb__613; f_CliOpts_optExplain = dtb__614; f_CliOpts_optFix = dtb__615; f_CliOpts_optCheckScopes = dtb__616; f_CliOpts_optCheckRules = dtb__617; f_CliOpts_optObsSample = dtb__618 } -> dtb__596
  | _ -> failwith "DT: impossible branch"
))

# 81 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__619; f_CliOpts_optDiagLang = dtb__620; f_CliOpts_optLangExplicit = dtb__621; f_CliOpts_optDenyWarnings = dtb__622; f_CliOpts_optShowWarnings = dtb__623; f_CliOpts_optFormatExplicit = dtb__624; f_CliOpts_optWarningsExplicit = dtb__625; f_CliOpts_optDenyExplicit = dtb__626; f_CliOpts_optMaxErrors = dtb__627; f_CliOpts_optContinueOnError = dtb__628; f_CliOpts_optSarifItems = dtb__629; f_CliOpts_optRelease = dtb__630; f_CliOpts_optShowCascade = dtb__631; f_CliOpts_optWithSources = dtb__632; f_CliOpts_optFailFast = dtb__633; f_CliOpts_optTarget = dtb__634; f_CliOpts_optWasmOpt = dtb__635; f_CliOpts_optOptLevel = dtb__636; f_CliOpts_optExplain = dtb__637; f_CliOpts_optFix = dtb__638; f_CliOpts_optCheckScopes = dtb__639; f_CliOpts_optCheckRules = dtb__640; f_CliOpts_optObsSample = dtb__641 } -> dtb__620
  | _ -> failwith "DT: impossible branch"
))

# 82 "app/Vunac/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__642; f_CliOpts_optDiagLang = dtb__643; f_CliOpts_optLangExplicit = dtb__644; f_CliOpts_optDenyWarnings = dtb__645; f_CliOpts_optShowWarnings = dtb__646; f_CliOpts_optFormatExplicit = dtb__647; f_CliOpts_optWarningsExplicit = dtb__648; f_CliOpts_optDenyExplicit = dtb__649; f_CliOpts_optMaxErrors = dtb__650; f_CliOpts_optContinueOnError = dtb__651; f_CliOpts_optSarifItems = dtb__652; f_CliOpts_optRelease = dtb__653; f_CliOpts_optShowCascade = dtb__654; f_CliOpts_optWithSources = dtb__655; f_CliOpts_optFailFast = dtb__656; f_CliOpts_optTarget = dtb__657; f_CliOpts_optWasmOpt = dtb__658; f_CliOpts_optOptLevel = dtb__659; f_CliOpts_optExplain = dtb__660; f_CliOpts_optFix = dtb__661; f_CliOpts_optCheckScopes = dtb__662; f_CliOpts_optCheckRules = dtb__663; f_CliOpts_optObsSample = dtb__664 } -> dtb__644
  | _ -> failwith "DT: impossible branch"
))

# 83 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__665; f_CliOpts_optDiagLang = dtb__666; f_CliOpts_optLangExplicit = dtb__667; f_CliOpts_optDenyWarnings = dtb__668; f_CliOpts_optShowWarnings = dtb__669; f_CliOpts_optFormatExplicit = dtb__670; f_CliOpts_optWarningsExplicit = dtb__671; f_CliOpts_optDenyExplicit = dtb__672; f_CliOpts_optMaxErrors = dtb__673; f_CliOpts_optContinueOnError = dtb__674; f_CliOpts_optSarifItems = dtb__675; f_CliOpts_optRelease = dtb__676; f_CliOpts_optShowCascade = dtb__677; f_CliOpts_optWithSources = dtb__678; f_CliOpts_optFailFast = dtb__679; f_CliOpts_optTarget = dtb__680; f_CliOpts_optWasmOpt = dtb__681; f_CliOpts_optOptLevel = dtb__682; f_CliOpts_optExplain = dtb__683; f_CliOpts_optFix = dtb__684; f_CliOpts_optCheckScopes = dtb__685; f_CliOpts_optCheckRules = dtb__686; f_CliOpts_optObsSample = dtb__687 } -> dtb__668
  | _ -> failwith "DT: impossible branch"
))

# 84 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__688; f_CliOpts_optDiagLang = dtb__689; f_CliOpts_optLangExplicit = dtb__690; f_CliOpts_optDenyWarnings = dtb__691; f_CliOpts_optShowWarnings = dtb__692; f_CliOpts_optFormatExplicit = dtb__693; f_CliOpts_optWarningsExplicit = dtb__694; f_CliOpts_optDenyExplicit = dtb__695; f_CliOpts_optMaxErrors = dtb__696; f_CliOpts_optContinueOnError = dtb__697; f_CliOpts_optSarifItems = dtb__698; f_CliOpts_optRelease = dtb__699; f_CliOpts_optShowCascade = dtb__700; f_CliOpts_optWithSources = dtb__701; f_CliOpts_optFailFast = dtb__702; f_CliOpts_optTarget = dtb__703; f_CliOpts_optWasmOpt = dtb__704; f_CliOpts_optOptLevel = dtb__705; f_CliOpts_optExplain = dtb__706; f_CliOpts_optFix = dtb__707; f_CliOpts_optCheckScopes = dtb__708; f_CliOpts_optCheckRules = dtb__709; f_CliOpts_optObsSample = dtb__710 } -> dtb__692
  | _ -> failwith "DT: impossible branch"
))

# 85 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__711; f_CliOpts_optDiagLang = dtb__712; f_CliOpts_optLangExplicit = dtb__713; f_CliOpts_optDenyWarnings = dtb__714; f_CliOpts_optShowWarnings = dtb__715; f_CliOpts_optFormatExplicit = dtb__716; f_CliOpts_optWarningsExplicit = dtb__717; f_CliOpts_optDenyExplicit = dtb__718; f_CliOpts_optMaxErrors = dtb__719; f_CliOpts_optContinueOnError = dtb__720; f_CliOpts_optSarifItems = dtb__721; f_CliOpts_optRelease = dtb__722; f_CliOpts_optShowCascade = dtb__723; f_CliOpts_optWithSources = dtb__724; f_CliOpts_optFailFast = dtb__725; f_CliOpts_optTarget = dtb__726; f_CliOpts_optWasmOpt = dtb__727; f_CliOpts_optOptLevel = dtb__728; f_CliOpts_optExplain = dtb__729; f_CliOpts_optFix = dtb__730; f_CliOpts_optCheckScopes = dtb__731; f_CliOpts_optCheckRules = dtb__732; f_CliOpts_optObsSample = dtb__733 } -> dtb__716
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__734; f_CliOpts_optDiagLang = dtb__735; f_CliOpts_optLangExplicit = dtb__736; f_CliOpts_optDenyWarnings = dtb__737; f_CliOpts_optShowWarnings = dtb__738; f_CliOpts_optFormatExplicit = dtb__739; f_CliOpts_optWarningsExplicit = dtb__740; f_CliOpts_optDenyExplicit = dtb__741; f_CliOpts_optMaxErrors = dtb__742; f_CliOpts_optContinueOnError = dtb__743; f_CliOpts_optSarifItems = dtb__744; f_CliOpts_optRelease = dtb__745; f_CliOpts_optShowCascade = dtb__746; f_CliOpts_optWithSources = dtb__747; f_CliOpts_optFailFast = dtb__748; f_CliOpts_optTarget = dtb__749; f_CliOpts_optWasmOpt = dtb__750; f_CliOpts_optOptLevel = dtb__751; f_CliOpts_optExplain = dtb__752; f_CliOpts_optFix = dtb__753; f_CliOpts_optCheckScopes = dtb__754; f_CliOpts_optCheckRules = dtb__755; f_CliOpts_optObsSample = dtb__756 } -> dtb__740
  | _ -> failwith "DT: impossible branch"
))

# 87 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__757; f_CliOpts_optDiagLang = dtb__758; f_CliOpts_optLangExplicit = dtb__759; f_CliOpts_optDenyWarnings = dtb__760; f_CliOpts_optShowWarnings = dtb__761; f_CliOpts_optFormatExplicit = dtb__762; f_CliOpts_optWarningsExplicit = dtb__763; f_CliOpts_optDenyExplicit = dtb__764; f_CliOpts_optMaxErrors = dtb__765; f_CliOpts_optContinueOnError = dtb__766; f_CliOpts_optSarifItems = dtb__767; f_CliOpts_optRelease = dtb__768; f_CliOpts_optShowCascade = dtb__769; f_CliOpts_optWithSources = dtb__770; f_CliOpts_optFailFast = dtb__771; f_CliOpts_optTarget = dtb__772; f_CliOpts_optWasmOpt = dtb__773; f_CliOpts_optOptLevel = dtb__774; f_CliOpts_optExplain = dtb__775; f_CliOpts_optFix = dtb__776; f_CliOpts_optCheckScopes = dtb__777; f_CliOpts_optCheckRules = dtb__778; f_CliOpts_optObsSample = dtb__779 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 88 "app/Vunac/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__780; f_CliOpts_optDiagLang = dtb__781; f_CliOpts_optLangExplicit = dtb__782; f_CliOpts_optDenyWarnings = dtb__783; f_CliOpts_optShowWarnings = dtb__784; f_CliOpts_optFormatExplicit = dtb__785; f_CliOpts_optWarningsExplicit = dtb__786; f_CliOpts_optDenyExplicit = dtb__787; f_CliOpts_optMaxErrors = dtb__788; f_CliOpts_optContinueOnError = dtb__789; f_CliOpts_optSarifItems = dtb__790; f_CliOpts_optRelease = dtb__791; f_CliOpts_optShowCascade = dtb__792; f_CliOpts_optWithSources = dtb__793; f_CliOpts_optFailFast = dtb__794; f_CliOpts_optTarget = dtb__795; f_CliOpts_optWasmOpt = dtb__796; f_CliOpts_optOptLevel = dtb__797; f_CliOpts_optExplain = dtb__798; f_CliOpts_optFix = dtb__799; f_CliOpts_optCheckScopes = dtb__800; f_CliOpts_optCheckRules = dtb__801; f_CliOpts_optObsSample = dtb__802 } -> dtb__788
  | _ -> failwith "DT: impossible branch"
))

# 89 "app/Vunac/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__803; f_CliOpts_optDiagLang = dtb__804; f_CliOpts_optLangExplicit = dtb__805; f_CliOpts_optDenyWarnings = dtb__806; f_CliOpts_optShowWarnings = dtb__807; f_CliOpts_optFormatExplicit = dtb__808; f_CliOpts_optWarningsExplicit = dtb__809; f_CliOpts_optDenyExplicit = dtb__810; f_CliOpts_optMaxErrors = dtb__811; f_CliOpts_optContinueOnError = dtb__812; f_CliOpts_optSarifItems = dtb__813; f_CliOpts_optRelease = dtb__814; f_CliOpts_optShowCascade = dtb__815; f_CliOpts_optWithSources = dtb__816; f_CliOpts_optFailFast = dtb__817; f_CliOpts_optTarget = dtb__818; f_CliOpts_optWasmOpt = dtb__819; f_CliOpts_optOptLevel = dtb__820; f_CliOpts_optExplain = dtb__821; f_CliOpts_optFix = dtb__822; f_CliOpts_optCheckScopes = dtb__823; f_CliOpts_optCheckRules = dtb__824; f_CliOpts_optObsSample = dtb__825 } -> dtb__812
  | _ -> failwith "DT: impossible branch"
))

# 90 "app/Vunac/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__826; f_CliOpts_optDiagLang = dtb__827; f_CliOpts_optLangExplicit = dtb__828; f_CliOpts_optDenyWarnings = dtb__829; f_CliOpts_optShowWarnings = dtb__830; f_CliOpts_optFormatExplicit = dtb__831; f_CliOpts_optWarningsExplicit = dtb__832; f_CliOpts_optDenyExplicit = dtb__833; f_CliOpts_optMaxErrors = dtb__834; f_CliOpts_optContinueOnError = dtb__835; f_CliOpts_optSarifItems = dtb__836; f_CliOpts_optRelease = dtb__837; f_CliOpts_optShowCascade = dtb__838; f_CliOpts_optWithSources = dtb__839; f_CliOpts_optFailFast = dtb__840; f_CliOpts_optTarget = dtb__841; f_CliOpts_optWasmOpt = dtb__842; f_CliOpts_optOptLevel = dtb__843; f_CliOpts_optExplain = dtb__844; f_CliOpts_optFix = dtb__845; f_CliOpts_optCheckScopes = dtb__846; f_CliOpts_optCheckRules = dtb__847; f_CliOpts_optObsSample = dtb__848 } -> dtb__836
  | _ -> failwith "DT: impossible branch"
))

# 91 "app/Vunac/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__849; f_CliOpts_optDiagLang = dtb__850; f_CliOpts_optLangExplicit = dtb__851; f_CliOpts_optDenyWarnings = dtb__852; f_CliOpts_optShowWarnings = dtb__853; f_CliOpts_optFormatExplicit = dtb__854; f_CliOpts_optWarningsExplicit = dtb__855; f_CliOpts_optDenyExplicit = dtb__856; f_CliOpts_optMaxErrors = dtb__857; f_CliOpts_optContinueOnError = dtb__858; f_CliOpts_optSarifItems = dtb__859; f_CliOpts_optRelease = dtb__860; f_CliOpts_optShowCascade = dtb__861; f_CliOpts_optWithSources = dtb__862; f_CliOpts_optFailFast = dtb__863; f_CliOpts_optTarget = dtb__864; f_CliOpts_optWasmOpt = dtb__865; f_CliOpts_optOptLevel = dtb__866; f_CliOpts_optExplain = dtb__867; f_CliOpts_optFix = dtb__868; f_CliOpts_optCheckScopes = dtb__869; f_CliOpts_optCheckRules = dtb__870; f_CliOpts_optObsSample = dtb__871 } -> dtb__860
  | _ -> failwith "DT: impossible branch"
))

# 92 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__872; f_CliOpts_optDiagLang = dtb__873; f_CliOpts_optLangExplicit = dtb__874; f_CliOpts_optDenyWarnings = dtb__875; f_CliOpts_optShowWarnings = dtb__876; f_CliOpts_optFormatExplicit = dtb__877; f_CliOpts_optWarningsExplicit = dtb__878; f_CliOpts_optDenyExplicit = dtb__879; f_CliOpts_optMaxErrors = dtb__880; f_CliOpts_optContinueOnError = dtb__881; f_CliOpts_optSarifItems = dtb__882; f_CliOpts_optRelease = dtb__883; f_CliOpts_optShowCascade = dtb__884; f_CliOpts_optWithSources = dtb__885; f_CliOpts_optFailFast = dtb__886; f_CliOpts_optTarget = dtb__887; f_CliOpts_optWasmOpt = dtb__888; f_CliOpts_optOptLevel = dtb__889; f_CliOpts_optExplain = dtb__890; f_CliOpts_optFix = dtb__891; f_CliOpts_optCheckScopes = dtb__892; f_CliOpts_optCheckRules = dtb__893; f_CliOpts_optObsSample = dtb__894 } -> dtb__884
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__895; f_CliOpts_optDiagLang = dtb__896; f_CliOpts_optLangExplicit = dtb__897; f_CliOpts_optDenyWarnings = dtb__898; f_CliOpts_optShowWarnings = dtb__899; f_CliOpts_optFormatExplicit = dtb__900; f_CliOpts_optWarningsExplicit = dtb__901; f_CliOpts_optDenyExplicit = dtb__902; f_CliOpts_optMaxErrors = dtb__903; f_CliOpts_optContinueOnError = dtb__904; f_CliOpts_optSarifItems = dtb__905; f_CliOpts_optRelease = dtb__906; f_CliOpts_optShowCascade = dtb__907; f_CliOpts_optWithSources = dtb__908; f_CliOpts_optFailFast = dtb__909; f_CliOpts_optTarget = dtb__910; f_CliOpts_optWasmOpt = dtb__911; f_CliOpts_optOptLevel = dtb__912; f_CliOpts_optExplain = dtb__913; f_CliOpts_optFix = dtb__914; f_CliOpts_optCheckScopes = dtb__915; f_CliOpts_optCheckRules = dtb__916; f_CliOpts_optObsSample = dtb__917 } -> dtb__908
  | _ -> failwith "DT: impossible branch"
))

# 94 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__918; f_CliOpts_optDiagLang = dtb__919; f_CliOpts_optLangExplicit = dtb__920; f_CliOpts_optDenyWarnings = dtb__921; f_CliOpts_optShowWarnings = dtb__922; f_CliOpts_optFormatExplicit = dtb__923; f_CliOpts_optWarningsExplicit = dtb__924; f_CliOpts_optDenyExplicit = dtb__925; f_CliOpts_optMaxErrors = dtb__926; f_CliOpts_optContinueOnError = dtb__927; f_CliOpts_optSarifItems = dtb__928; f_CliOpts_optRelease = dtb__929; f_CliOpts_optShowCascade = dtb__930; f_CliOpts_optWithSources = dtb__931; f_CliOpts_optFailFast = dtb__932; f_CliOpts_optTarget = dtb__933; f_CliOpts_optWasmOpt = dtb__934; f_CliOpts_optOptLevel = dtb__935; f_CliOpts_optExplain = dtb__936; f_CliOpts_optFix = dtb__937; f_CliOpts_optCheckScopes = dtb__938; f_CliOpts_optCheckRules = dtb__939; f_CliOpts_optObsSample = dtb__940 } -> dtb__932
  | _ -> failwith "DT: impossible branch"
))

# 95 "app/Vunac/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__941; f_CliOpts_optDiagLang = dtb__942; f_CliOpts_optLangExplicit = dtb__943; f_CliOpts_optDenyWarnings = dtb__944; f_CliOpts_optShowWarnings = dtb__945; f_CliOpts_optFormatExplicit = dtb__946; f_CliOpts_optWarningsExplicit = dtb__947; f_CliOpts_optDenyExplicit = dtb__948; f_CliOpts_optMaxErrors = dtb__949; f_CliOpts_optContinueOnError = dtb__950; f_CliOpts_optSarifItems = dtb__951; f_CliOpts_optRelease = dtb__952; f_CliOpts_optShowCascade = dtb__953; f_CliOpts_optWithSources = dtb__954; f_CliOpts_optFailFast = dtb__955; f_CliOpts_optTarget = dtb__956; f_CliOpts_optWasmOpt = dtb__957; f_CliOpts_optOptLevel = dtb__958; f_CliOpts_optExplain = dtb__959; f_CliOpts_optFix = dtb__960; f_CliOpts_optCheckScopes = dtb__961; f_CliOpts_optCheckRules = dtb__962; f_CliOpts_optObsSample = dtb__963 } -> dtb__956
  | _ -> failwith "DT: impossible branch"
))

# 96 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__964; f_CliOpts_optDiagLang = dtb__965; f_CliOpts_optLangExplicit = dtb__966; f_CliOpts_optDenyWarnings = dtb__967; f_CliOpts_optShowWarnings = dtb__968; f_CliOpts_optFormatExplicit = dtb__969; f_CliOpts_optWarningsExplicit = dtb__970; f_CliOpts_optDenyExplicit = dtb__971; f_CliOpts_optMaxErrors = dtb__972; f_CliOpts_optContinueOnError = dtb__973; f_CliOpts_optSarifItems = dtb__974; f_CliOpts_optRelease = dtb__975; f_CliOpts_optShowCascade = dtb__976; f_CliOpts_optWithSources = dtb__977; f_CliOpts_optFailFast = dtb__978; f_CliOpts_optTarget = dtb__979; f_CliOpts_optWasmOpt = dtb__980; f_CliOpts_optOptLevel = dtb__981; f_CliOpts_optExplain = dtb__982; f_CliOpts_optFix = dtb__983; f_CliOpts_optCheckScopes = dtb__984; f_CliOpts_optCheckRules = dtb__985; f_CliOpts_optObsSample = dtb__986 } -> dtb__980
  | _ -> failwith "DT: impossible branch"
))

# 98 "app/Vunac/Driver/CompilerCli.vuna"
let v_optOptLevel = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__987; f_CliOpts_optDiagLang = dtb__988; f_CliOpts_optLangExplicit = dtb__989; f_CliOpts_optDenyWarnings = dtb__990; f_CliOpts_optShowWarnings = dtb__991; f_CliOpts_optFormatExplicit = dtb__992; f_CliOpts_optWarningsExplicit = dtb__993; f_CliOpts_optDenyExplicit = dtb__994; f_CliOpts_optMaxErrors = dtb__995; f_CliOpts_optContinueOnError = dtb__996; f_CliOpts_optSarifItems = dtb__997; f_CliOpts_optRelease = dtb__998; f_CliOpts_optShowCascade = dtb__999; f_CliOpts_optWithSources = dtb__1000; f_CliOpts_optFailFast = dtb__1001; f_CliOpts_optTarget = dtb__1002; f_CliOpts_optWasmOpt = dtb__1003; f_CliOpts_optOptLevel = dtb__1004; f_CliOpts_optExplain = dtb__1005; f_CliOpts_optFix = dtb__1006; f_CliOpts_optCheckScopes = dtb__1007; f_CliOpts_optCheckRules = dtb__1008; f_CliOpts_optObsSample = dtb__1009 } -> dtb__1004
  | _ -> failwith "DT: impossible branch"
))

# 99 "app/Vunac/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1010; f_CliOpts_optDiagLang = dtb__1011; f_CliOpts_optLangExplicit = dtb__1012; f_CliOpts_optDenyWarnings = dtb__1013; f_CliOpts_optShowWarnings = dtb__1014; f_CliOpts_optFormatExplicit = dtb__1015; f_CliOpts_optWarningsExplicit = dtb__1016; f_CliOpts_optDenyExplicit = dtb__1017; f_CliOpts_optMaxErrors = dtb__1018; f_CliOpts_optContinueOnError = dtb__1019; f_CliOpts_optSarifItems = dtb__1020; f_CliOpts_optRelease = dtb__1021; f_CliOpts_optShowCascade = dtb__1022; f_CliOpts_optWithSources = dtb__1023; f_CliOpts_optFailFast = dtb__1024; f_CliOpts_optTarget = dtb__1025; f_CliOpts_optWasmOpt = dtb__1026; f_CliOpts_optOptLevel = dtb__1027; f_CliOpts_optExplain = dtb__1028; f_CliOpts_optFix = dtb__1029; f_CliOpts_optCheckScopes = dtb__1030; f_CliOpts_optCheckRules = dtb__1031; f_CliOpts_optObsSample = dtb__1032 } -> dtb__1028
  | _ -> failwith "DT: impossible branch"
))

# 101 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1033; f_CliOpts_optDiagLang = dtb__1034; f_CliOpts_optLangExplicit = dtb__1035; f_CliOpts_optDenyWarnings = dtb__1036; f_CliOpts_optShowWarnings = dtb__1037; f_CliOpts_optFormatExplicit = dtb__1038; f_CliOpts_optWarningsExplicit = dtb__1039; f_CliOpts_optDenyExplicit = dtb__1040; f_CliOpts_optMaxErrors = dtb__1041; f_CliOpts_optContinueOnError = dtb__1042; f_CliOpts_optSarifItems = dtb__1043; f_CliOpts_optRelease = dtb__1044; f_CliOpts_optShowCascade = dtb__1045; f_CliOpts_optWithSources = dtb__1046; f_CliOpts_optFailFast = dtb__1047; f_CliOpts_optTarget = dtb__1048; f_CliOpts_optWasmOpt = dtb__1049; f_CliOpts_optOptLevel = dtb__1050; f_CliOpts_optExplain = dtb__1051; f_CliOpts_optFix = dtb__1052; f_CliOpts_optCheckScopes = dtb__1053; f_CliOpts_optCheckRules = dtb__1054; f_CliOpts_optObsSample = dtb__1055 } -> dtb__1052
  | _ -> failwith "DT: impossible branch"
))

# 103 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1056; f_CliOpts_optDiagLang = dtb__1057; f_CliOpts_optLangExplicit = dtb__1058; f_CliOpts_optDenyWarnings = dtb__1059; f_CliOpts_optShowWarnings = dtb__1060; f_CliOpts_optFormatExplicit = dtb__1061; f_CliOpts_optWarningsExplicit = dtb__1062; f_CliOpts_optDenyExplicit = dtb__1063; f_CliOpts_optMaxErrors = dtb__1064; f_CliOpts_optContinueOnError = dtb__1065; f_CliOpts_optSarifItems = dtb__1066; f_CliOpts_optRelease = dtb__1067; f_CliOpts_optShowCascade = dtb__1068; f_CliOpts_optWithSources = dtb__1069; f_CliOpts_optFailFast = dtb__1070; f_CliOpts_optTarget = dtb__1071; f_CliOpts_optWasmOpt = dtb__1072; f_CliOpts_optOptLevel = dtb__1073; f_CliOpts_optExplain = dtb__1074; f_CliOpts_optFix = dtb__1075; f_CliOpts_optCheckScopes = dtb__1076; f_CliOpts_optCheckRules = dtb__1077; f_CliOpts_optObsSample = dtb__1078 } -> dtb__1076
  | _ -> failwith "DT: impossible branch"
))

# 105 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckRules = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1079; f_CliOpts_optDiagLang = dtb__1080; f_CliOpts_optLangExplicit = dtb__1081; f_CliOpts_optDenyWarnings = dtb__1082; f_CliOpts_optShowWarnings = dtb__1083; f_CliOpts_optFormatExplicit = dtb__1084; f_CliOpts_optWarningsExplicit = dtb__1085; f_CliOpts_optDenyExplicit = dtb__1086; f_CliOpts_optMaxErrors = dtb__1087; f_CliOpts_optContinueOnError = dtb__1088; f_CliOpts_optSarifItems = dtb__1089; f_CliOpts_optRelease = dtb__1090; f_CliOpts_optShowCascade = dtb__1091; f_CliOpts_optWithSources = dtb__1092; f_CliOpts_optFailFast = dtb__1093; f_CliOpts_optTarget = dtb__1094; f_CliOpts_optWasmOpt = dtb__1095; f_CliOpts_optOptLevel = dtb__1096; f_CliOpts_optExplain = dtb__1097; f_CliOpts_optFix = dtb__1098; f_CliOpts_optCheckScopes = dtb__1099; f_CliOpts_optCheckRules = dtb__1100; f_CliOpts_optObsSample = dtb__1101 } -> dtb__1100
  | _ -> failwith "DT: impossible branch"
))

# 107 "app/Vunac/Driver/CompilerCli.vuna"
let v_optObsSample = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1102; f_CliOpts_optDiagLang = dtb__1103; f_CliOpts_optLangExplicit = dtb__1104; f_CliOpts_optDenyWarnings = dtb__1105; f_CliOpts_optShowWarnings = dtb__1106; f_CliOpts_optFormatExplicit = dtb__1107; f_CliOpts_optWarningsExplicit = dtb__1108; f_CliOpts_optDenyExplicit = dtb__1109; f_CliOpts_optMaxErrors = dtb__1110; f_CliOpts_optContinueOnError = dtb__1111; f_CliOpts_optSarifItems = dtb__1112; f_CliOpts_optRelease = dtb__1113; f_CliOpts_optShowCascade = dtb__1114; f_CliOpts_optWithSources = dtb__1115; f_CliOpts_optFailFast = dtb__1116; f_CliOpts_optTarget = dtb__1117; f_CliOpts_optWasmOpt = dtb__1118; f_CliOpts_optOptLevel = dtb__1119; f_CliOpts_optExplain = dtb__1120; f_CliOpts_optFix = dtb__1121; f_CliOpts_optCheckScopes = dtb__1122; f_CliOpts_optCheckRules = dtb__1123; f_CliOpts_optObsSample = dtb__1124 } -> dtb__1124
  | _ -> failwith "DT: impossible branch"
))

# 1198 "app/Vunac/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1125; f_RangeEdit_reEnd = dtb__1126; f_RangeEdit_reText = dtb__1127 } -> dtb__1125
  | _ -> failwith "DT: impossible branch"
))

# 1199 "app/Vunac/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1128; f_RangeEdit_reEnd = dtb__1129; f_RangeEdit_reText = dtb__1130 } -> dtb__1129
  | _ -> failwith "DT: impossible branch"
))

# 1200 "app/Vunac/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1131; f_RangeEdit_reEnd = dtb__1132; f_RangeEdit_reText = dtb__1133 } -> dtb__1133
  | _ -> failwith "DT: impossible branch"
))

# 1313 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1134; f_PreparedFix_pfText = dtb__1135; f_PreparedFix_pfCount = dtb__1136 } -> dtb__1134
  | _ -> failwith "DT: impossible branch"
))

# 1314 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1137; f_PreparedFix_pfText = dtb__1138; f_PreparedFix_pfCount = dtb__1139 } -> dtb__1138
  | _ -> failwith "DT: impossible branch"
))

# 1315 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1140; f_PreparedFix_pfText = dtb__1141; f_PreparedFix_pfCount = dtb__1142 } -> dtb__1142
  | _ -> failwith "DT: impossible branch"
))
