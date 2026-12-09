open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic Core.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optOptLevel : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe; f_CliOpts_optCheckRules : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_CliOpts_optObsSample : bool }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 51 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--opt N] [--target ocaml|wasm|native|llvm] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] [--opt N] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--opt N] [--out DIR] [--package NAME] [--entry FILE] [--target ocaml|wasm|native|llvm] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --opt N                vuna \228\190\167 IR \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 2\239\188\155O2 = \230\151\162\230\156\137\233\147\190\239\188\137\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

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
let v_isKnownTarget = (fun (t : string) -> (if (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")) then true else (t = "llvm")))

# 883 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u671 : string) (dtb_u_u672 : string) (dtb_u_u679 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u680 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u681 : string) (dtb_u_u682 : bool) (dtb_u_u683 : string) (dtb_u_u684 : string) (dtb_u_u685 : bool) -> (if (dtb_u_u684 = "ocaml") then (Obj.repr ((fun dtb_u_u690 -> (let dtb_u_u693 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u668) dtb_u_u669) dtb_u_u670) dtb_u_u671) dtb_u_u672) dtb_u_u680) dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u690) in (let dtb_u_u695 = (match dtb_u_u693 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u697) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u697))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u698) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u698) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u695))))) else ((((((((((Driver_dTarget.v_compileBackendWithObs dtb_u_u668) dtb_u_u671) dtb_u_u672) dtb_u_u679) dtb_u_u680) dtb_u_u684) dtb_u_u681) dtb_u_u682) dtb_u_u683) dtb_u_u685)))

# 883 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) (forceObs : bool) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u693 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u695 = (match dtb_u_u693 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u697) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u697))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u698) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u698) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u695)) else (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) forceObs) _u_ueffTok)))

# 980 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> ((B_dData_dList.v_append (if (dtb__137).Driver_dCompile.f_CheckScopes_csLib then (Core.C_List__x58__x58_ ("--lib", Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__137).Driver_dCompile.f_CheckScopes_csApp then (Core.C_List__x58__x58_ ("--app", Core.C_List_Nil)) else Core.C_List_Nil)) (if (dtb__137).Driver_dCompile.f_CheckScopes_csTests then (Core.C_List__x58__x58_ ("--tests", Core.C_List_Nil)) else Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 987 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("--release", Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ("check", Core.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (Core.C_List__x58__x58_ ("--fix", Core.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ (dir, Core.C_List_Nil))) else ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ ("--error-format", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (Core.C_List__x58__x58_ (dir, Core.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ("--warnings", Core.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (Core.C_List__x58__x58_ ("--deny-warnings", Core.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (Core.C_List__x58__x58_ ("--lang", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, Core.C_List_Nil)))) else Core.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (Core.C_List__x58__x58_ ("--show-cascade", Core.C_List_Nil)) else Core.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (Core.C_List__x58__x58_ ("--with-sources", Core.C_List_Nil)) else Core.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (Core.C_List__x58__x58_ ("--fail-fast", Core.C_List_Nil)) else Core.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (Core.C_List__x58__x58_ ("--explain", Core.C_List_Nil)) else Core.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (Core.C_List__x58__x58_ ("--max-errors", (Core.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), Core.C_List_Nil)))) else Core.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 1012 "app/Vunac/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1048 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u716 : string) (dtb_u_u719 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u724 -> (let dtb_u_u727 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u716) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u724) in (let dtb_u_u729 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u719 } in dtb_u_u729))))))

# 1048 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u727 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u729 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u729)))

# 1068 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1071 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1099 "app/Vunac/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1123 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u734 : string) (dtb_u_u737 : string Core.t_List) -> (match dtb_u_u737 with
  | Core.C_List__x58__x58_ (dtb_u_u738, dtb_u_u739) -> (Obj.repr ((fun dtb_u_u744 -> (let dtb_u_u747 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u734) (dtb_u_u738 ^ "\n")) dtb_u_u744) in (((v_printExplainLines_u_udirect dtb_u_u734) dtb_u_u739) dtb_u_u744)))))
  | Core.C_List_Nil -> (let dtb_u_u749 = 0 in (Obj.repr ((fun dtb_u_u750 -> dtb_u_u749))))
  | _ -> failwith "DT: impossible branch"
))
# 1123 "app/Vunac/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u738, dtb_u_u739) -> (let dtb_u_u747 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u738 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u739) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u749 = 0 in dtb_u_u749)
  | _ -> failwith "DT: impossible branch"
))

# 1130 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u751 : string) (dtb_u_u752 : string) (dtb_u_u753 : string) (dtb_u_u754 : string) (dtb_u_u755 : string) (dtb_u_u762 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u767 -> (let dtb_u_u770 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u751) dtb_u_u753) dtb_u_u754) dtb_u_u755) dtb_u_u762) dtb_u_u767) in (((v_printExplainLines_u_udirect dtb_u_u752) dtb_u_u770) dtb_u_u767))))))

# 1130 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u770 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u770) _u_ueffTok)))

# 1142 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), Core.C_List_Nil))))))))))

# 1160 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__146, dtb__147) -> (if (mc0 = dtb__146) then true else ((v_memCodeOf mc0) dtb__147))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1152 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1164 "app/Vunac/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> Core.C_List_Nil
))

# 1170 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else Core.C_List_Nil))

# 1173 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__148)) (v_collectFixableEdits dtb__149))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1181 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__150 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 } -> (if (dtb__152 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, dtb__153)) }, dtb__151)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 }, (((v_addEditByFile mc0) mc1) dtb__151))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1177 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (((v_addEditByFile ((dtb__154).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__154) (v_groupEditsByFile dtb__155))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1193 "app/Vunac/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1196 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (if (v_isLineSpace dtb__156) then (v_allLineSpaceChars dtb__157) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1200 "app/Vunac/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (Core.dtp_unpack s)))

# 1207 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (if (mc1 >= mc3) then mc2 else (if (dtb__158 = 10) then ((((v_lineStartBeforeGo dtb__159) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__159) (mc1 + 1)) mc2) mc3)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1204 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (Core.dtp_unpack text)) 0) 0) off))

# 1221 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (if (mc1 >= mc2) then (dtb__160 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__161) (mc1 + 1)) mc2))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1218 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (Core.dtp_unpack text)) 0) off))

# 1230 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__162 = 10) then ((((((v_offsetAtLineColGo dtb__163) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__163) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1227 "app/Vunac/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (Core.dtp_unpack text)) 1) 1) line) col) 0))

# 1242 "app/Vunac/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1249 "app/Vunac/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1254 "app/Vunac/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1279 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__164, dtb__165) -> (if ((mc0).f_RangeEdit_reStart > (dtb__164).f_RangeEdit_reStart) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__164, dtb__165)))) else (Core.C_List__x58__x58_ (dtb__164, ((v_insertRangeDesc mc0) dtb__165))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1275 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> ((v_insertRangeDesc dtb__166) (v_sortRangesDesc dtb__167))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1292 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (if (if (if ((dtb__168).f_RangeEdit_reStart < 0) then true else ((dtb__168).f_RangeEdit_reEnd < (dtb__168).f_RangeEdit_reStart)) then true else ((dtb__168).f_RangeEdit_reEnd > mc3)) then true else ((dtb__168).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__169) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__168).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__168).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__168).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__168).f_RangeEdit_reText; suffix])) dtb__169) (dtb__168).f_RangeEdit_reStart) (mc4 + 1)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1286 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1308 "app/Vunac/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1311 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u857 : string) (dtb_u_u860 : string) (dtb_u_u861 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (if (dtb_u_u860 = "") then (let dtb_u_u863 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u864 -> dtb_u_u863)))) else (Obj.repr ((fun dtb_u_u869 -> (let dtb_u_u872 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u857) dtb_u_u860) dtb_u_u869) in (let dtb_u_u873 = ((v_applyEditsText dtb_u_u872) dtb_u_u861) in (match dtb_u_u873 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u874; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u875 } -> (if (dtb_u_u874 = 0) then (let dtb_u_u877 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u877) else (match ((Frontend_dParser.v_parseSource dtb_u_u860) dtb_u_u875) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u879) -> (let dtb_u_u881 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u879)) in dtb_u_u881)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u883) -> (let dtb_u_u885 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u860; f_PreparedFix_pfText = dtb_u_u875; f_PreparedFix_pfCount = dtb_u_u874 }, Core.C_List_Nil)))) in dtb_u_u885)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1311 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u863 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u863) else (let dtb_u_u872 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u873 = ((v_applyEditsText dtb_u_u872) edits) in (match dtb_u_u873 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u874; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u875 } -> (if (dtb_u_u874 = 0) then (let dtb_u_u877 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u877) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u875) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u879) -> (let dtb_u_u881 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u879)) in dtb_u_u881)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u883) -> (let dtb_u_u885 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u875; f_PreparedFix_pfCount = dtb_u_u874 }, Core.C_List_Nil)))) in dtb_u_u885)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1325 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u887 : string) (dtb_u_u890 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u891 : t_PreparedFix Core.t_List) -> (match dtb_u_u890 with
  | Core.C_List__x58__x58_ (dtb_u_u892, dtb_u_u893) -> (match dtb_u_u892 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u894; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u895 } -> (Obj.repr ((fun dtb_u_u900 -> (let dtb_u_u903 = ((((v_prepareFileFix_u_udirect dtb_u_u887) dtb_u_u894) dtb_u_u895) dtb_u_u900) in (match dtb_u_u903 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u904) -> (let dtb_u_u906 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u904)) in dtb_u_u906)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u908) -> ((((v_prepareGroups_u_udirect dtb_u_u887) dtb_u_u893) ((B_dData_dList.v_append dtb_u_u891) dtb_u_u908)) dtb_u_u900)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u910 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u891)) in (Obj.repr ((fun dtb_u_u911 -> dtb_u_u910))))
  | _ -> failwith "DT: impossible branch"
))
# 1325 "app/Vunac/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_PreparedFix Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u892, dtb_u_u893) -> (match dtb_u_u892 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u894; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u895 } -> (let dtb_u_u903 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u894) dtb_u_u895) _u_ueffTok) in (match dtb_u_u903 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u904) -> (let dtb_u_u906 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u904)) in dtb_u_u906)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u908) -> ((((v_prepareGroups_u_udirect nFs) dtb_u_u893) ((B_dData_dList.v_append mc1) dtb_u_u908)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u910 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u910)
  | _ -> failwith "DT: impossible branch"
))

# 1334 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u912 : string) (dtb_u_u915 : t_PreparedFix Core.t_List) (dtb_u_u916 : int) -> (match dtb_u_u915 with
  | Core.C_List__x58__x58_ (dtb_u_u917, dtb_u_u918) -> (Obj.repr ((fun dtb_u_u923 -> (let dtb_u_u926 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u912) (dtb_u_u917).f_PreparedFix_pfPath) (dtb_u_u917).f_PreparedFix_pfText) dtb_u_u923) in ((((v_writePrepared_u_udirect dtb_u_u912) dtb_u_u918) (dtb_u_u916 + (dtb_u_u917).f_PreparedFix_pfCount)) dtb_u_u923)))))
  | Core.C_List_Nil -> (let dtb_u_u928 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u916)) in (Obj.repr ((fun dtb_u_u929 -> dtb_u_u928))))
  | _ -> failwith "DT: impossible branch"
))
# 1334 "app/Vunac/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix Core.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u917, dtb_u_u918) -> (let dtb_u_u926 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u917).f_PreparedFix_pfPath) (dtb_u_u917).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u918) (mc1 + (dtb_u_u917).f_PreparedFix_pfCount)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u928 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u928)
  | _ -> failwith "DT: impossible branch"
))

# 1343 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u930 : string) (dtb_u_u933 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match (v_collectFixableEdits dtb_u_u933) with
  | Core.C_List_Nil -> (let dtb_u_u935 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u936 -> dtb_u_u935))))
  | dtb_u_u937 -> (Obj.repr ((fun dtb_u_u942 -> (let dtb_u_u945 = ((((v_prepareGroups_u_udirect dtb_u_u930) (v_groupEditsByFile dtb_u_u937)) Core.C_List_Nil) dtb_u_u942) in (match dtb_u_u945 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u946) -> (let dtb_u_u948 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u946)) in dtb_u_u948)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u950) -> (let dtb_u_u958 = ((((v_writePrepared_u_udirect dtb_u_u930) dtb_u_u950) 0) dtb_u_u942) in (let dtb_u_u960 = (match dtb_u_u958 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u962) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u962))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u963) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u963; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u950) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u960))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1343 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | Core.C_List_Nil -> (let dtb_u_u935 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in dtb_u_u935)
  | dtb_u_u937 -> (let dtb_u_u945 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u937)) Core.C_List_Nil) _u_ueffTok) in (match dtb_u_u945 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u946) -> (let dtb_u_u948 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u946)) in dtb_u_u948)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u950) -> (let dtb_u_u958 = ((((v_writePrepared_u_udirect nFs) dtb_u_u950) 0) _u_ueffTok) in (let dtb_u_u960 = (match dtb_u_u958 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u962) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u962))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u963) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u963; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u950) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u960))
  | _ -> failwith "DT: impossible branch"
))
))

# 1376 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_loadSuppressions = (fun (dtb_u_u964 : string) (dtb_u_u967 : string Core.t_List) (dtb_u_u968 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u967 with
  | Core.C_List__x58__x58_ (dtb_u_u969, dtb_u_u970) -> (Obj.repr ((fun dtb_u_u975 -> (let dtb_u_u978 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u964) dtb_u_u969) dtb_u_u975) in (if (Core.v_not dtb_u_u978) then ((((v_loadSuppressions_u_udirect dtb_u_u964) dtb_u_u970) dtb_u_u968) dtb_u_u975) else (let dtb_u_u986 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u964) dtb_u_u969) dtb_u_u975) in (match ((Frontend_dParser.v_parseSourceDetailed dtb_u_u969) dtb_u_u986) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u987) -> ((((v_loadSuppressions_u_udirect dtb_u_u964) dtb_u_u970) dtb_u_u968) dtb_u_u975)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u988) -> (match (Driver_dCheckPolicy.v_parseCheckSuppression (dtb_u_u988).Frontend_dParser.f_ParsedSource_parsedComments) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u989) -> (let dtb_u_u991 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u989)) in dtb_u_u991)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u993) -> ((((v_loadSuppressions_u_udirect dtb_u_u964) dtb_u_u970) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u969; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u993 }, dtb_u_u968))) dtb_u_u975)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | Core.C_List_Nil -> (let dtb_u_u995 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse dtb_u_u968))) in (Obj.repr ((fun dtb_u_u996 -> dtb_u_u995))))
  | _ -> failwith "DT: impossible branch"
))
# 1376 "app/Vunac/Driver/CompilerCli.vuna"
and v_loadSuppressions_u_udirect = (fun (nFs : string) (mc0 : string Core.t_List) (mc1 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u969, dtb_u_u970) -> (let dtb_u_u978 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u969) _u_ueffTok) in (if (Core.v_not dtb_u_u978) then ((((v_loadSuppressions_u_udirect nFs) dtb_u_u970) mc1) _u_ueffTok) else (let dtb_u_u986 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u969) _u_ueffTok) in (match ((Frontend_dParser.v_parseSourceDetailed dtb_u_u969) dtb_u_u986) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u987) -> ((((v_loadSuppressions_u_udirect nFs) dtb_u_u970) mc1) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u988) -> (match (Driver_dCheckPolicy.v_parseCheckSuppression (dtb_u_u988).Frontend_dParser.f_ParsedSource_parsedComments) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u989) -> (let dtb_u_u991 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u989)) in dtb_u_u991)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u993) -> ((((v_loadSuppressions_u_udirect nFs) dtb_u_u970) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u969; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u993 }, mc1))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | Core.C_List_Nil -> (let dtb_u_u995 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc1))) in dtb_u_u995)
  | _ -> failwith "DT: impossible branch"
))

# 1409 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagSpan = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagLabels with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__207, dtb__208) -> (dtb__207).Base_dDiagnostic.f_Label_labelSpan
  | _ -> failwith "DT: impossible branch"
))

# 1398 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_warningFilesGo = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__209, dtb__210) -> (if (Core.v_not (Driver_dCheckPolicy.v_isWarnCode (dtb__209).Base_dDiagnostic.f_Diagnostic_diagCode)) then ((v_warningFilesGo dtb__210) mc1) else (match (v_diagSpan dtb__209) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_warningFilesGo dtb__210) mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (if ((B_dData_dList.v_memName (dtb__211).Base_dLoc.f_Span_spanFile) mc1) then ((v_warningFilesGo dtb__210) mc1) else ((v_warningFilesGo dtb__210) (Core.C_List__x58__x58_ ((dtb__211).Base_dLoc.f_Span_spanFile, mc1))))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1394 "app/Vunac/Driver/CompilerCli.vuna"
let v_warningFiles = (fun (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> ((v_warningFilesGo ds) Core.C_List_Nil))

# 1424 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lookupSupp = (fun (mc0 : string) (mc1 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (if (dtb__214 = mc0) then dtb__215 else ((v_lookupSupp mc0) dtb__213))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Driver_dCheckPolicy.v_emptyCheckSuppression
  | _ -> failwith "DT: impossible branch"
))

# 1415 "app/Vunac/Driver/CompilerCli.vuna"
let v_keepDiagnostic = (fun (supps : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) (d : Base_dDiagnostic.t_Diagnostic) -> (if (Core.v_not (Driver_dCheckPolicy.v_isWarnCode (d).Base_dDiagnostic.f_Diagnostic_diagCode)) then true else (match (v_diagSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (Core.v_not (((Driver_dCheckPolicy.v_checkSuppressed ((v_lookupSupp (dtb__216).Base_dLoc.f_Span_spanFile) supps)) (Base_dLoc.v_spanStartLine dtb__216)) (d).Base_dDiagnostic.f_Diagnostic_diagCode))
  | _ -> failwith "DT: impossible branch"
)))

# 1362 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyCheckPolicy = (fun (dtb_u_u1015 : string) (dtb_u_u1018 : t_CliOpts) (dtb_u_u1019 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match ((Driver_dCheckPolicy.v_parseCheckRules "vuna.toml") (dtb_u_u1018).f_CliOpts_optCheckRules) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020) -> (let dtb_u_u1022 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020)) in (Obj.repr ((fun dtb_u_u1023 -> dtb_u_u1022))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1024) -> (Obj.repr ((fun dtb_u_u1029 -> (let dtb_u_u1032 = ((((v_loadSuppressions_u_udirect dtb_u_u1015) (v_warningFiles dtb_u_u1019)) Core.C_List_Nil) dtb_u_u1029) in (let dtb_u_u1034 = (match dtb_u_u1032 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1036) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1036))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1037) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_filter (v_keepDiagnostic dtb_u_u1037)) ((Driver_dCheckPolicy.v_applyCheckRules dtb_u_u1024) dtb_u_u1019))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1034)))))
  | _ -> failwith "DT: impossible branch"
))

# 1362 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyCheckPolicy_u_udirect = (fun (nFs : string) (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match ((Driver_dCheckPolicy.v_parseCheckRules "vuna.toml") (o).f_CliOpts_optCheckRules) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020) -> (let dtb_u_u1022 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1020)) in dtb_u_u1022)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1024) -> (let dtb_u_u1032 = ((((v_loadSuppressions_u_udirect nFs) (v_warningFiles ds)) Core.C_List_Nil) _u_ueffTok) in (let dtb_u_u1034 = (match dtb_u_u1032 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1036) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1036))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1037) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_filter (v_keepDiagnostic dtb_u_u1037)) ((Driver_dCheckPolicy.v_applyCheckRules dtb_u_u1024) ds))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1034))
  | _ -> failwith "DT: impossible branch"
))

# 1429 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyErrorDiag = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__223, dtb__224) -> (if (v_isErrorDiag dtb__223) then true else (v_anyErrorDiag dtb__224))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1434 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u1041 : string) (dtb_u_u1042 : string) (dtb_u_u1046 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1047 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1048 : t_CliOpts) -> (let dtb_u_u1049 = (if (if (if (dtb_u_u1048).f_CliOpts_optShowWarnings then true else (dtb_u_u1048).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1048).f_CliOpts_optFix) then dtb_u_u1047 else ((B_dData_dList.v_filter v_isErrorDiag) dtb_u_u1047)) in (let dtb_u_u1050 = (if (if (dtb_u_u1048).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1047) > 0) else false) then 1 else (if (v_anyErrorDiag dtb_u_u1047) then 1 else 0)) in (Obj.repr ((fun dtb_u_u1055 -> (let dtb_u_u1058 = ((((((v_printDiagList_u_udirect dtb_u_u1041) dtb_u_u1042) dtb_u_u1048) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1046); "] "])) dtb_u_u1049) dtb_u_u1055) in (let dtb_u_u1060 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1050; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1058) } in dtb_u_u1060))))))))

# 1434 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1049 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else ((B_dData_dList.v_filter v_isErrorDiag) ws)) in (let dtb_u_u1050 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else (if (v_anyErrorDiag ws) then 1 else 0)) in (let dtb_u_u1058 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1049) _u_ueffTok) in (let dtb_u_u1060 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1050; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1058) } in dtb_u_u1060)))))

# 1445 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1479 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u1062 : string) (dtb_u_u1065 : string) -> (Obj.repr ((fun dtb_u_u1070 -> (let dtb_u_u1073 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1062) dtb_u_u1065) dtb_u_u1070) in (if dtb_u_u1073 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1062) dtb_u_u1065) dtb_u_u1070) else (let dtb_u_u1075 = false in dtb_u_u1075)))))))

# 1479 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1073 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u1073 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u1075 = false in dtb_u_u1075))))

# 1485 "app/Vunac/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1488 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u1078 : string) (dtb_u_u1081 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1082 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1081) ^ "/test") in (Obj.repr ((fun dtb_u_u1087 -> (let dtb_u_u1090 = (((v_checkDirExists_u_udirect dtb_u_u1078) dtb_u_u1082) dtb_u_u1087) in (if (Core.v_not dtb_u_u1090) then (let dtb_u_u1092 = Core.C_List_Nil in dtb_u_u1092) else (let dtb_u_u1101 = (((v_checkDirExists_u_udirect dtb_u_u1078) (dtb_u_u1082 ^ "/Typed")) dtb_u_u1087) in (if dtb_u_u1101 then (let dtb_u_u1109 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u1078) (dtb_u_u1082 ^ "/Typed")) dtb_u_u1087) in (let dtb_u_u1111 = ((B_dData_dList.v_map (fun (dtb_u_u1113 : string) -> (String.concat "" [dtb_u_u1082; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1113))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1109)) in dtb_u_u1111)) else (let dtb_u_u1115 = Core.C_List_Nil in dtb_u_u1115))))))))))

# 1488 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1082 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1090 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1082) _u_ueffTok) in (if (Core.v_not dtb_u_u1090) then (let dtb_u_u1092 = Core.C_List_Nil in dtb_u_u1092) else (let dtb_u_u1101 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1082 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1101 then (let dtb_u_u1109 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1082 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1111 = ((B_dData_dList.v_map (fun (dtb_u_u1113 : string) -> (String.concat "" [dtb_u_u1082; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1113))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1109)) in dtb_u_u1111)) else (let dtb_u_u1115 = Core.C_List_Nil in dtb_u_u1115)))))))

# 1528 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1117 : string) (dtb_u_u1120 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1120) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1121) -> (let dtb_u_u1123 = true in (Obj.repr ((fun dtb_u_u1124 -> dtb_u_u1123))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1117) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1120) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1528 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1121) -> (let dtb_u_u1123 = true in dtb_u_u1123)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1534 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1125 : string) (dtb_u_u1128 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1129 : t_CliOpts) -> (match (dtb_u_u1129).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1130) -> (let dtb_u_u1132 = dtb_u_u1130 in (Obj.repr ((fun dtb_u_u1133 -> dtb_u_u1132))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun dtb_u_u1138 -> (let dtb_u_u1141 = (((v_packageHasLibSurface_u_udirect dtb_u_u1125) dtb_u_u1128) dtb_u_u1138) in (let dtb_u_u1143 = (if dtb_u_u1141 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1143)))))
  | _ -> failwith "DT: impossible branch"
))

# 1534 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1130) -> (let dtb_u_u1132 = dtb_u_u1130 in dtb_u_u1132)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1141 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1143 = (if dtb_u_u1141 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1143))
  | _ -> failwith "DT: impossible branch"
))

# 1576 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__239, dtb__240) -> (if (dtb__239 = 0) then ((v_countFailures mc0) dtb__240) else ((v_countFailures 1) dtb__240))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1075 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1149 : string) (dtb_u_u1150 : string) (dtb_u_u1151 : string) (dtb_u_u1152 : string) (dtb_u_u1153 : string) (dtb_u_u1160 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u1161 : int) (dtb_u_u1162 : t_CliOpts) -> (match dtb_u_u1160 with
  | Core.C_List_Nil -> (let dtb_u_u1164 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1162 } in (Obj.repr ((fun dtb_u_u1165 -> dtb_u_u1164))))
  | _ -> (Obj.repr ((fun dtb_u_u1170 -> (let dtb_u_u1185 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1173 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1178 -> (let dtb_u_u1181 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1153) ((v_checkSpawnArgs dtb_u_u1162) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1173))) dtb_u_u1178) in (let dtb_u_u1183 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1173; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1181 } in dtb_u_u1183))))))) dtb_u_u1160) dtb_u_u1170) in (let dtb_u_u1194 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1193 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1153) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1193))))) dtb_u_u1185) dtb_u_u1170) in (let dtb_u_u1196 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1161) dtb_u_u1194); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1162 } in dtb_u_u1196))))))
))

# 1075 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u1164 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1164)
  | _ -> (let dtb_u_u1185 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1173 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1178 -> (let dtb_u_u1181 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1173))) dtb_u_u1178) in (let dtb_u_u1183 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1173; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1181 } in dtb_u_u1183))))))) mc0) _u_ueffTok) in (let dtb_u_u1194 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1193 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1193))))) dtb_u_u1185) _u_ueffTok) in (let dtb_u_u1196 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1194); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1196)))
))

# 1061 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1198 : string) (dtb_u_u1199 : string) (dtb_u_u1200 : string) (dtb_u_u1201 : string) (dtb_u_u1202 : string) (dtb_u_u1209 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (dtb_u_u1210 : int) (dtb_u_u1211 : t_CliOpts) -> (match dtb_u_u1209 with
  | Core.C_List__x58__x58_ (dtb_u_u1212, dtb_u_u1213) -> (Obj.repr ((fun dtb_u_u1218 -> (let dtb_u_u1221 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1198) dtb_u_u1199) dtb_u_u1200) dtb_u_u1201) dtb_u_u1202) dtb_u_u1212) dtb_u_u1210) dtb_u_u1211) dtb_u_u1218) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1198) dtb_u_u1199) dtb_u_u1200) dtb_u_u1201) dtb_u_u1202) dtb_u_u1213) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1221)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1221)) dtb_u_u1218)))))
  | Core.C_List_Nil -> (let dtb_u_u1223 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1211 } in (Obj.repr ((fun dtb_u_u1224 -> dtb_u_u1223))))
  | _ -> failwith "DT: impossible branch"
))
# 1061 "app/Vunac/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1212, dtb_u_u1213) -> (let dtb_u_u1221 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1212) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1213) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1221)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1221)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u1223 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1223)
  | _ -> failwith "DT: impossible branch"
))

# 1055 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__251) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__252) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__252) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1055 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1239) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1240) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1240) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1598 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1241 : string) (dtb_u_u1242 : string) (dtb_u_u1243 : string) (dtb_u_u1248 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1249 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1249) then (let dtb_u_u1251 = false in (Obj.repr ((fun dtb_u_u1252 -> dtb_u_u1251)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1241) dtb_u_u1242) dtb_u_u1243) dtb_u_u1249)))

# 1598 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1251 = false in dtb_u_u1251) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1603 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1253 : string) (dtb_u_u1254 : string) (dtb_u_u1258 : string) (dtb_u_u1259 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1260 : t_CliOpts) -> (let dtb_u_u1261 = (if (if (if (dtb_u_u1260).f_CliOpts_optShowWarnings then true else (dtb_u_u1260).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1260).f_CliOpts_optFix) then dtb_u_u1259 else ((B_dData_dList.v_filter v_isErrorDiag) dtb_u_u1259)) in (let dtb_u_u1262 = (if (if (dtb_u_u1260).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1259) > 0) else false) then 1 else (if (v_anyErrorDiag dtb_u_u1259) then 1 else 0)) in (Obj.repr ((fun dtb_u_u1267 -> (let dtb_u_u1270 = ((((((v_printDiagList_u_udirect dtb_u_u1253) dtb_u_u1254) dtb_u_u1260) "") dtb_u_u1261) dtb_u_u1267) in (let dtb_u_u1272 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1262; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1270) } in dtb_u_u1272))))))))

# 1603 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1261 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else ((B_dData_dList.v_filter v_isErrorDiag) ws)) in (let dtb_u_u1262 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else (if (v_anyErrorDiag ws) then 1 else 0)) in (let dtb_u_u1270 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1261) _u_ueffTok) in (let dtb_u_u1272 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1262; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1270) } in dtb_u_u1272)))))

# 1701 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1274 : string) (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1277 : string) (dtb_u_u1283 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1284 : string) (dtb_u_u1285 : t_CliOpts) (dtb_u_u1286 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1285).f_CliOpts_optContinueOnError then (Obj.repr ((fun dtb_u_u1291 -> (let dtb_u_u1294 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1274) dtb_u_u1276) dtb_u_u1277) dtb_u_u1283) dtb_u_u1284) dtb_u_u1291) in (match dtb_u_u1294 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1295) -> (let dtb_u_u1296 = ((v_takeDiags (dtb_u_u1285).f_CliOpts_optMaxErrors) dtb_u_u1295) in (let dtb_u_u1304 = ((((((v_printDiagList_u_udirect dtb_u_u1274) dtb_u_u1275) dtb_u_u1285) "") dtb_u_u1296) dtb_u_u1291) in (if ((B_dData_dList.v_length dtb_u_u1296) = 0) then (((((v_printDiag_u_udirect dtb_u_u1274) dtb_u_u1275) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1304)) dtb_u_u1286) dtb_u_u1291) else (let dtb_u_u1306 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1304) } in dtb_u_u1306))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308) -> (((((v_printDiag_u_udirect dtb_u_u1274) dtb_u_u1275) dtb_u_u1285) dtb_u_u1286) dtb_u_u1291)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1274) dtb_u_u1275) dtb_u_u1285) dtb_u_u1286)))

# 1701 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1294 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1294 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1295) -> (let dtb_u_u1296 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1295) in (let dtb_u_u1304 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1296) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1296) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1304)) e) _u_ueffTok) else (let dtb_u_u1306 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1304) } in dtb_u_u1306))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1800 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildEntry = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dPackages_dPkg.v_packageEntry mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 1825 "app/Vunac/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (v_isWorkspaceRoot dtb__262)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1833 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1314 : string) (dtb_u_u1317 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match dtb_u_u1317 with
  | Core.C_List__x58__x58_ (dtb_u_u1318, dtb_u_u1319) -> (match dtb_u_u1319 with
  | Core.C_List_Nil -> (Obj.repr ((fun dtb_u_u1324 -> (let dtb_u_u1327 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1314) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1318)) dtb_u_u1324) in (let dtb_u_u1329 = (Core.v_not dtb_u_u1327) in dtb_u_u1329)))))
  | _ -> (let dtb_u_u1332 = false in (Obj.repr ((fun dtb_u_u1333 -> dtb_u_u1332))))
)
  | _ -> (let dtb_u_u1335 = false in (Obj.repr ((fun dtb_u_u1336 -> dtb_u_u1335))))
))

# 1833 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1318, dtb_u_u1319) -> (match dtb_u_u1319 with
  | Core.C_List_Nil -> (let dtb_u_u1327 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1318)) _u_ueffTok) in (let dtb_u_u1329 = (Core.v_not dtb_u_u1327) in dtb_u_u1329))
  | _ -> (let dtb_u_u1332 = false in dtb_u_u1332)
)
  | _ -> (let dtb_u_u1335 = false in dtb_u_u1335)
))

# 1840 "app/Vunac/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "no package to build"
  | Core.C_List__x58__x58_ (dtb__267, dtb__268) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__267); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1852 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__269, dtb__270) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__269) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__269)) else ((v_findPackageByName mc0) dtb__270))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1845 "app/Vunac/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (match ((v_findPackageByName dtb__271) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__271))
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__272, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1873 "app/Vunac/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1887 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (if mc0 then (String.concat "" [dtb__273; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__273)
  | _ -> failwith "DT: impossible branch"
))

# 1892 "app/Vunac/Driver/CompilerCli.vuna"
let v_llvmBuildScript = (fun (name : string) -> (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\nclang -Wno-override-module -O2 -o \"bin/"; name; "\" main.ll runtime.c\n"]))

# 1897 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendWrittenPath = (fun (target : string) (outDir : string) -> (if (target = "wasm") then (outDir ^ "/main.wat") else (outDir ^ "/build.sh")))

# 1901 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendArtifactPath = (fun (target : string) (outDir : string) (name : string) -> (if (target = "wasm") then (outDir ^ "/main.wasm") else (String.concat "" [outDir; "/bin/"; name])))

# 1905 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendNeedsBinDir = (fun (target : string) -> (if (target = "native") then true else (target = "llvm")))

# 1908 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendBuildScript = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) (mc3 : int) -> (if (mc0 = "native") then ((Driver_dNativeBuild.v_nativeBuildScript mc1) mc2) else (if (mc0 = "wasm") then (v_wasmBuildScript mc3) else (v_llvmBuildScript mc1))))

# 1913 "app/Vunac/Driver/CompilerCli.vuna"
let v_backendBuildFailedMsg = (fun (mc0 : string) (mc1 : int) -> (if (mc0 = "native") then (String.concat "" ["native link failed: cc exited "; (string_of_int mc1); "\n"]) else (if (mc0 = "wasm") then (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int mc1); "\n"]) else (String.concat "" ["llvm link failed: clang exited "; (string_of_int mc1); "\n"]))))

# 2039 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1370 : string) (dtb_u_u1371 : string) (dtb_u_u1375 : bool) (dtb_u_u1376 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1381 -> (let dtb_u_u1384 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1370) dtb_u_u1371) dtb_u_u1376) dtb_u_u1381) in (let dtb_u_u1386 = (match dtb_u_u1384 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1388) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1388))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1389) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1375) dtb_u_u1389)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1386))))))

# 2039 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1384 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1386 = (match dtb_u_u1384 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1388) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1388))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1389) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1389)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1386)))

# 2050 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1390 : string) (dtb_u_u1393 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1394 : string) -> (match dtb_u_u1393 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1395) -> (let dtb_u_u1397 = 0 in (Obj.repr ((fun dtb_u_u1398 -> dtb_u_u1397))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1390) dtb_u_u1394)
  | _ -> failwith "DT: impossible branch"
))

# 2050 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1395) -> (let dtb_u_u1397 = 0 in dtb_u_u1397)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2056 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1399 : string) (dtb_u_u1400 : string) (dtb_u_u1401 : string) (dtb_u_u1402 : string) (dtb_u_u1408 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1409 : string) (dtb_u_u1410 : string) (dtb_u_u1411 : string) (dtb_u_u1412 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1417 -> (let dtb_u_u1420 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1399) dtb_u_u1402) (dtb_u_u1410 ^ "/bin")) dtb_u_u1417) in (let dtb_u_u1428 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1402) dtb_u_u1410) ("bin/" ^ dtb_u_u1411)) dtb_u_u1411) dtb_u_u1417) in (match dtb_u_u1428 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1429) -> (((((v_printDiag_u_udirect dtb_u_u1399) dtb_u_u1400) dtb_u_u1412) dtb_u_u1429) dtb_u_u1417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1430) -> (let dtb_u_u1438 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1399) dtb_u_u1401) dtb_u_u1410) dtb_u_u1408) dtb_u_u1409) true) (dtb_u_u1412).f_CliOpts_optOptLevel) dtb_u_u1417) in (let dtb_u_u1446 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1400) (String.concat "" ["built "; dtb_u_u1410; "/bin/"; dtb_u_u1411; "\n"])) dtb_u_u1417) in (let dtb_u_u1448 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1412 } in dtb_u_u1448)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 2056 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1420 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1428 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1428 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1429) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1429) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1430) -> (let dtb_u_u1438 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (let dtb_u_u1446 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1448 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1448)))
  | _ -> failwith "DT: impossible branch"
))))

# 2073 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 2078 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1613 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarningsP = (fun (dtb_u_u1453 : string) (dtb_u_u1454 : string) (dtb_u_u1458 : string) (dtb_u_u1459 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1460 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1465 -> (let dtb_u_u1468 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1453) dtb_u_u1460) dtb_u_u1459) dtb_u_u1465) in (match dtb_u_u1468 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1469) -> (let dtb_u_u1477 = (((((v_printDiag_u_udirect dtb_u_u1453) dtb_u_u1454) dtb_u_u1460) dtb_u_u1469) dtb_u_u1465) in (let dtb_u_u1479 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1460 } in dtb_u_u1479))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1481) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1453) dtb_u_u1454) dtb_u_u1458) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1458)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1481))) dtb_u_u1460) dtb_u_u1465)
  | _ -> failwith "DT: impossible branch"
))))))

# 1613 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarningsP_u_udirect = (fun (nFs : string) (nConsole : string) (path : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1468 = ((((v_applyCheckPolicy_u_udirect nFs) o) ws) _u_ueffTok) in (match dtb_u_u1468 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1469) -> (let dtb_u_u1477 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1469) _u_ueffTok) in (let dtb_u_u1479 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1479))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1481) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1481))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1637 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1482 : string) (dtb_u_u1483 : string) (dtb_u_u1484 : string) (dtb_u_u1485 : string) (dtb_u_u1491 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1492 : string) (dtb_u_u1493 : t_CliOpts) (dtb_u_u1494 : int) -> (Obj.repr ((fun dtb_u_u1499 -> (let dtb_u_u1502 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1482) dtb_u_u1484) dtb_u_u1485) dtb_u_u1491) dtb_u_u1492) dtb_u_u1499) in (match dtb_u_u1502 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1503) -> (((((v_printDiag_u_udirect dtb_u_u1482) dtb_u_u1483) dtb_u_u1493) dtb_u_u1503) dtb_u_u1499)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1504) -> (let dtb_u_u1512 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1482) dtb_u_u1493) dtb_u_u1504) dtb_u_u1499) in (match dtb_u_u1512 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1513) -> (let dtb_u_u1521 = (((((v_printDiag_u_udirect dtb_u_u1482) dtb_u_u1483) dtb_u_u1493) dtb_u_u1513) dtb_u_u1499) in (let dtb_u_u1523 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1493 } in dtb_u_u1523))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1525) -> (let dtb_u_u1526 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1492)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1525)) in (if (dtb_u_u1494 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1482) dtb_u_u1483) dtb_u_u1492) dtb_u_u1526) dtb_u_u1493) dtb_u_u1499) else (let dtb_u_u1534 = (((v_applyFixableWarnings_u_udirect dtb_u_u1482) dtb_u_u1526) dtb_u_u1499) in (let dtb_u_u1535 = dtb_u_u1534 in (match dtb_u_u1535 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1536) -> (match dtb_u_u1536 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1537; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1538 } -> (if (dtb_u_u1537 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1482) dtb_u_u1483) dtb_u_u1492) dtb_u_u1526) dtb_u_u1493) dtb_u_u1499) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1482) dtb_u_u1483) dtb_u_u1484) dtb_u_u1485) dtb_u_u1491) dtb_u_u1492) dtb_u_u1493) (dtb_u_u1494 - 1)) dtb_u_u1499))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539) -> (((((v_printDiag_u_udirect dtb_u_u1482) dtb_u_u1483) dtb_u_u1493) dtb_u_u1539) dtb_u_u1499)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1637 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1502 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1502 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1503) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1503) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1504) -> (let dtb_u_u1512 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u1504) _u_ueffTok) in (match dtb_u_u1512 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1513) -> (let dtb_u_u1521 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1513) _u_ueffTok) in (let dtb_u_u1523 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1523))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1525) -> (let dtb_u_u1526 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1525)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1526) o) _u_ueffTok) else (let dtb_u_u1534 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1526) _u_ueffTok) in (let dtb_u_u1535 = dtb_u_u1534 in (match dtb_u_u1535 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1536) -> (match dtb_u_u1536 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1537; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1538 } -> (if (dtb_u_u1537 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1526) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1539) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1539) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1626 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1540 : string) (dtb_u_u1541 : string) (dtb_u_u1542 : string) (dtb_u_u1543 : string) (dtb_u_u1549 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1550 : string) (dtb_u_u1551 : t_CliOpts) -> (if (dtb_u_u1551).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1540) dtb_u_u1541) dtb_u_u1542) dtb_u_u1543) dtb_u_u1549) dtb_u_u1550) dtb_u_u1551) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1556 -> (let dtb_u_u1559 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1540) dtb_u_u1542) dtb_u_u1543) dtb_u_u1549) dtb_u_u1550) dtb_u_u1556) in (match dtb_u_u1559 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1560) -> (((((v_printDiag_u_udirect dtb_u_u1540) dtb_u_u1541) dtb_u_u1551) dtb_u_u1560) dtb_u_u1556)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1561) -> ((((((v_finishFileWarningsP_u_udirect dtb_u_u1540) dtb_u_u1541) dtb_u_u1550) dtb_u_u1561) dtb_u_u1551) dtb_u_u1556)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1626 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1559 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1559 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1560) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1560) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1561) -> ((((((v_finishFileWarningsP_u_udirect nFs) nConsole) path) dtb_u_u1561) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1506 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1562 : string) (dtb_u_u1563 : string) (dtb_u_u1564 : string) (dtb_u_u1565 : string) (dtb_u_u1571 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1572 : string Core.t_List) (dtb_u_u1573 : int) (dtb_u_u1574 : t_CliOpts) -> (match dtb_u_u1572 with
  | Core.C_List__x58__x58_ (dtb_u_u1575, dtb_u_u1576) -> (Obj.repr ((fun dtb_u_u1581 -> (let dtb_u_u1584 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1562) dtb_u_u1563) dtb_u_u1564) dtb_u_u1565) dtb_u_u1571) dtb_u_u1575) dtb_u_u1574) dtb_u_u1581) in (let dtb_u_u1585 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1584) > dtb_u_u1573) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1584) else dtb_u_u1573) in (((((((((v_checkTestSources_u_udirect dtb_u_u1562) dtb_u_u1563) dtb_u_u1564) dtb_u_u1565) dtb_u_u1571) dtb_u_u1576) dtb_u_u1585) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1584)) dtb_u_u1581))))))
  | Core.C_List_Nil -> (let dtb_u_u1587 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1573; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1574 } in (Obj.repr ((fun dtb_u_u1588 -> dtb_u_u1587))))
  | _ -> failwith "DT: impossible branch"
))
# 1506 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string Core.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u1575, dtb_u_u1576) -> (let dtb_u_u1584 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1575) mc3) _u_ueffTok) in (let dtb_u_u1585 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1584) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1584) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1576) dtb_u_u1585) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1584)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u1587 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1587)
  | _ -> failwith "DT: impossible branch"
))

# 1514 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1589 : string) (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1592 : string) (dtb_u_u1598 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1599 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1604 -> (let dtb_u_u1607 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1589) dtb_u_u1591) dtb_u_u1598) dtb_u_u1604) in (match dtb_u_u1607 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1608) -> (((((v_printDiag_u_udirect dtb_u_u1589) dtb_u_u1590) dtb_u_u1599) dtb_u_u1608) dtb_u_u1604)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1609) -> (let dtb_u_u1617 = (((v_collectCheckTestSources_u_udirect dtb_u_u1589) dtb_u_u1598) dtb_u_u1604) in (let dtb_u_u1618 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1599).f_CliOpts_optRelease) dtb_u_u1609) in (((((((((v_checkTestSources_u_udirect dtb_u_u1589) dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1618) dtb_u_u1617) 0) dtb_u_u1599) dtb_u_u1604)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1514 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1607 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1607 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1608) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1608) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1609) -> (let dtb_u_u1617 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1618 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1609) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1618) dtb_u_u1617) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1675 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1619 : string) (dtb_u_u1620 : string) (dtb_u_u1621 : string) (dtb_u_u1622 : string) (dtb_u_u1628 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1629 : string) (dtb_u_u1630 : t_CliOpts) (dtb_u_u1631 : int) -> (Obj.repr ((fun dtb_u_u1636 -> (let dtb_u_u1639 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1619) dtb_u_u1621) dtb_u_u1622) dtb_u_u1628) dtb_u_u1629) dtb_u_u1636) in (match dtb_u_u1639 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1640) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) dtb_u_u1628) dtb_u_u1629) dtb_u_u1630) dtb_u_u1640) dtb_u_u1636)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1641) -> (let dtb_u_u1649 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1619) dtb_u_u1630) dtb_u_u1641) dtb_u_u1636) in (match dtb_u_u1649 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1650) -> (let dtb_u_u1658 = (((((v_printDiag_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1630) dtb_u_u1650) dtb_u_u1636) in (let dtb_u_u1660 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1630 } in dtb_u_u1660))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1662) -> (let dtb_u_u1663 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1629)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1662)) in (if (dtb_u_u1631 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1629) dtb_u_u1663) dtb_u_u1630) dtb_u_u1636) else (let dtb_u_u1671 = (((v_applyFixableWarnings_u_udirect dtb_u_u1619) dtb_u_u1663) dtb_u_u1636) in (let dtb_u_u1672 = dtb_u_u1671 in (match dtb_u_u1672 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1673) -> (match dtb_u_u1673 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1674; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1675 } -> (if (dtb_u_u1674 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1629) dtb_u_u1663) dtb_u_u1630) dtb_u_u1636) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) dtb_u_u1628) dtb_u_u1629) dtb_u_u1630) (dtb_u_u1631 - 1)) dtb_u_u1636))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1676) -> (((((v_printDiag_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1630) dtb_u_u1676) dtb_u_u1636)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1675 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1639 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1639 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1640) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1640) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1641) -> (let dtb_u_u1649 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u1641) _u_ueffTok) in (match dtb_u_u1649 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1650) -> (let dtb_u_u1658 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1650) _u_ueffTok) in (let dtb_u_u1660 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1660))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1662) -> (let dtb_u_u1663 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1662)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1663) o) _u_ueffTok) else (let dtb_u_u1671 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1663) _u_ueffTok) in (let dtb_u_u1672 = dtb_u_u1671 in (match dtb_u_u1672 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1673) -> (match dtb_u_u1673 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1674; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1675 } -> (if (dtb_u_u1674 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1663) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1676) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1676) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1664 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1677 : string) (dtb_u_u1678 : string) (dtb_u_u1679 : string) (dtb_u_u1680 : string) (dtb_u_u1686 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1687 : string) (dtb_u_u1688 : t_CliOpts) -> (if (dtb_u_u1688).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1693 -> (let dtb_u_u1696 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1677) dtb_u_u1679) dtb_u_u1680) dtb_u_u1686) dtb_u_u1687) dtb_u_u1693) in (match dtb_u_u1696 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1697) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) dtb_u_u1697) dtb_u_u1693)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1698) -> ((((((v_finishFileWarningsP_u_udirect dtb_u_u1677) dtb_u_u1678) dtb_u_u1687) dtb_u_u1698) dtb_u_u1688) dtb_u_u1693)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1664 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1696 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1696 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1697) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1697) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1698) -> ((((((v_finishFileWarningsP_u_udirect nFs) nConsole) path) dtb_u_u1698) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1580 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1699 : string) (dtb_u_u1700 : string) (dtb_u_u1701 : string) (dtb_u_u1702 : string) (dtb_u_u1708 : string) (dtb_u_u1709 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1714 -> (let dtb_u_u1717 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1699) dtb_u_u1701) dtb_u_u1708) dtb_u_u1714) in (match dtb_u_u1717 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1718) -> (((((v_printDiag_u_udirect dtb_u_u1699) dtb_u_u1700) dtb_u_u1709) dtb_u_u1718) dtb_u_u1714)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1719) -> (let dtb_u_u1720 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1709).f_CliOpts_optRelease) dtb_u_u1719) in (let dtb_u_u1721 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1720)) dtb_u_u1709) in (let dtb_u_u1729 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1699) dtb_u_u1701) dtb_u_u1702) dtb_u_u1720) dtb_u_u1708) dtb_u_u1714) in (if dtb_u_u1729 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1720) dtb_u_u1708) dtb_u_u1721) dtb_u_u1714) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1699) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1720) dtb_u_u1708) dtb_u_u1721) dtb_u_u1714)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1580 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1717 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1717 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1718) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1718) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1719) -> (let dtb_u_u1720 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1719) in (let dtb_u_u1721 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1720)) o) in (let dtb_u_u1729 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1720) path) _u_ueffTok) in (if dtb_u_u1729 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1720) path) dtb_u_u1721) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1720) path) dtb_u_u1721) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 2082 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 2093 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1735 : string) (dtb_u_u1736 : string) (dtb_u_u1737 : string) (dtb_u_u1742 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1743 : t_CliOpts) (dtb_u_u1744 : string) (dtb_u_u1745 : int) -> (let dtb_u_u1746 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1742) in (let dtb_u_u1747 = (if (if (dtb_u_u1743).f_CliOpts_optShowWarnings then true else (dtb_u_u1743).f_CliOpts_optDenyWarnings) then dtb_u_u1746 else Core.C_List_Nil) in (Obj.repr ((fun dtb_u_u1752 -> (let dtb_u_u1755 = ((((((v_printDiagList_u_udirect dtb_u_u1735) dtb_u_u1736) dtb_u_u1743) "") dtb_u_u1747) dtb_u_u1752) in (if (if (dtb_u_u1743).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1746) > 0) else false) then (let dtb_u_u1763 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1735) dtb_u_u1744) dtb_u_u1752) in (let dtb_u_u1765 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1755) } in dtb_u_u1765)) else (let dtb_u_u1768 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1745; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1755) } in dtb_u_u1768)))))))))

# 2093 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1746 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1747 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1746 else Core.C_List_Nil) in (let dtb_u_u1755 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1747) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1746) > 0) else false) then (let dtb_u_u1763 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1765 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1755) } in dtb_u_u1765)) else (let dtb_u_u1768 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1755) } in dtb_u_u1768))))))

# 896 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1770 : string) (dtb_u_u1771 : string) (dtb_u_u1772 : string) (dtb_u_u1773 : string) (dtb_u_u1774 : string) (dtb_u_u1781 : bool) (dtb_u_u1782 : string) (dtb_u_u1783 : string) (dtb_u_u1784 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1789 -> (let dtb_u_u1792 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1770) dtb_u_u1773) dtb_u_u1782) dtb_u_u1789) in (match dtb_u_u1792 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1793) -> (((((v_printDiag_u_udirect dtb_u_u1770) dtb_u_u1771) dtb_u_u1784) dtb_u_u1793) dtb_u_u1789)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1794) -> (let dtb_u_u1795 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1784).f_CliOpts_optRelease) dtb_u_u1794) in (let dtb_u_u1796 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1795)) dtb_u_u1784) in (let dtb_u_u1804 = (((((((((((((v_compileToTarget_u_udirect dtb_u_u1770) dtb_u_u1771) dtb_u_u1772) dtb_u_u1773) dtb_u_u1774) (v_cliOptLevel dtb_u_u1784)) dtb_u_u1795) dtb_u_u1782) dtb_u_u1781) dtb_u_u1783) (dtb_u_u1784).f_CliOpts_optTarget) (dtb_u_u1784).f_CliOpts_optObsSample) dtb_u_u1789) in (match dtb_u_u1804 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1805) -> (((((v_printDiag_u_udirect dtb_u_u1770) dtb_u_u1771) dtb_u_u1796) dtb_u_u1805) dtb_u_u1789)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1806) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1770) dtb_u_u1771) dtb_u_u1774) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1806)) dtb_u_u1796) dtb_u_u1783) 0) dtb_u_u1789)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 896 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1792 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1792 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1793) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1793) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1794) -> (let dtb_u_u1795 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1794) in (let dtb_u_u1796 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1795)) o) in (let dtb_u_u1804 = (((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1795) entry) printResult) outDir) (o).f_CliOpts_optTarget) (o).f_CliOpts_optObsSample) _u_ueffTok) in (match dtb_u_u1804 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1805) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1796) dtb_u_u1805) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1806) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1806)) dtb_u_u1796) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 912 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1807 : string) (dtb_u_u1808 : string) (dtb_u_u1809 : string) (dtb_u_u1810 : string) (dtb_u_u1811 : string) (dtb_u_u1818 : bool) (dtb_u_u1819 : string) (dtb_u_u1820 : string) (dtb_u_u1821 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1826 -> (let dtb_u_u1829 = (((((v_executablePackage_u_udirect dtb_u_u1807) dtb_u_u1810) "compile") dtb_u_u1819) dtb_u_u1826) in (match dtb_u_u1829 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1830) -> (((((v_printDiag_u_udirect dtb_u_u1807) dtb_u_u1808) dtb_u_u1821) dtb_u_u1830) dtb_u_u1826)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1831) -> (let dtb_u_u1832 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1831))) dtb_u_u1821) in (let dtb_u_u1840 = (((((v_appContextEff_u_udirect dtb_u_u1807) dtb_u_u1810) (dtb_u_u1821).f_CliOpts_optRelease) dtb_u_u1831) dtb_u_u1826) in (match dtb_u_u1840 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1841) -> (((((v_printDiag_u_udirect dtb_u_u1807) dtb_u_u1808) dtb_u_u1832) dtb_u_u1841) dtb_u_u1826)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1842) -> (let dtb_u_u1850 = (((((((((((((v_compileToTarget_u_udirect dtb_u_u1807) dtb_u_u1808) dtb_u_u1809) dtb_u_u1810) dtb_u_u1811) (v_cliOptLevel dtb_u_u1821)) dtb_u_u1842) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1831)) dtb_u_u1818) dtb_u_u1820) (dtb_u_u1821).f_CliOpts_optTarget) (dtb_u_u1821).f_CliOpts_optObsSample) dtb_u_u1826) in (match dtb_u_u1850 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1851) -> (((((v_printDiag_u_udirect dtb_u_u1807) dtb_u_u1808) dtb_u_u1832) dtb_u_u1851) dtb_u_u1826)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1852) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1807) dtb_u_u1808) dtb_u_u1811) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1852)) dtb_u_u1832) dtb_u_u1820) 0) dtb_u_u1826)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 912 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1829 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1829 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1830) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1830) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1831) -> (let dtb_u_u1832 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1831))) o) in (let dtb_u_u1840 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1831) _u_ueffTok) in (match dtb_u_u1840 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1841) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1832) dtb_u_u1841) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1842) -> (let dtb_u_u1850 = (((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1842) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1831)) printResult) outDir) (o).f_CliOpts_optTarget) (o).f_CliOpts_optObsSample) _u_ueffTok) in (match dtb_u_u1850 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1851) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1832) dtb_u_u1851) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1852) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1852)) dtb_u_u1832) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 871 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1853 : string) (dtb_u_u1854 : string) (dtb_u_u1855 : string) (dtb_u_u1856 : string) (dtb_u_u1857 : string) (dtb_u_u1864 : bool) (dtb_u_u1865 : string) (dtb_u_u1866 : string) (dtb_u_u1867 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1872 -> (let dtb_u_u1875 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1853) dtb_u_u1865) dtb_u_u1872) in (if dtb_u_u1875 then (let dtb_u_u1883 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1853) dtb_u_u1865) dtb_u_u1872) in (if dtb_u_u1883 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1853) dtb_u_u1854) dtb_u_u1855) dtb_u_u1856) dtb_u_u1857) dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1872) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1853) dtb_u_u1854) dtb_u_u1855) dtb_u_u1856) dtb_u_u1857) dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1872))) else (((v_withOpts_u_udirect dtb_u_u1867) ((v_dtPathErr dtb_u_u1854) dtb_u_u1865)) dtb_u_u1872)))))))

# 871 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1875 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1875 then (let dtb_u_u1883 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1883 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 864 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__380) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__379) dtb__380) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 864 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1900) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1901) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1900) dtb_u_u1901) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 830 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | Core.C_List__x58__x58_ (dtb__381, dtb__382) -> (if (dtb__381 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__382) o) else (if (dtb__381 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__382) (v_markRelease o)) else (if (dtb__381 = "--obs-sample") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__382) (v_markObsSample o)) else (if (dtb__381 = "--opt") then (match dtb__382 with
  | Core.C_List__x58__x58_ (dtb__383, dtb__384) -> (match (v_parseWasmOptLevel dtb__383) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__385) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__384) ((v_markOptLevel dtb__385) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__381 = "--target") then (match dtb__382 with
  | Core.C_List__x58__x58_ (dtb__386, dtb__387) -> (if (v_isKnownTarget dtb__386) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__387) ((v_markTarget dtb__386) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__381) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__381)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__381))) outDir) dtb__382) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__381))) dtb__382) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__381) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__381)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__381))) outDir) dtb__382) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__390) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__381))) dtb__382) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | Core.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 830 "app/Vunac/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1919 = args in (match dtb_u_u1919 with
  | Core.C_List__x58__x58_ (dtb_u_u1920, dtb_u_u1921) -> (if (dtb_u_u1920 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1921) o) _u_ueffTok) else (if (dtb_u_u1920 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1921) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1920 = "--obs-sample") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1921) (v_markObsSample o)) _u_ueffTok) else (if (dtb_u_u1920 = "--opt") then (match dtb_u_u1921 with
  | Core.C_List__x58__x58_ (dtb_u_u1922, dtb_u_u1923) -> (match (v_parseWasmOptLevel dtb_u_u1922) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1924) -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1923) ((v_markOptLevel dtb_u_u1924) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1920 = "--target") then (match dtb_u_u1921 with
  | Core.C_List__x58__x58_ (dtb_u_u1925, dtb_u_u1926) -> (if (v_isKnownTarget dtb_u_u1925) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1926) ((v_markTarget dtb_u_u1925) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1920) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1920)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1920))) outDir) dtb_u_u1921) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1927) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1920))) dtb_u_u1921) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1928) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1920) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1920)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1920))) outDir) dtb_u_u1921) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1929) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1920))) dtb_u_u1921) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1930) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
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

# 1920 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1945 : string) (dtb_u_u1946 : string) (dtb_u_u1947 : string) (dtb_u_u1948 : string) (dtb_u_u1954 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1955 : string) (dtb_u_u1956 : string) (dtb_u_u1957 : bool) (dtb_u_u1958 : bool) (dtb_u_u1959 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1960 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1961 : t_CliOpts) -> (let dtb_u_u1962 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1960) in (let dtb_u_u1963 = (((v_buildOutDir dtb_u_u1958) dtb_u_u1959) dtb_u_u1960) in (let dtb_u_u1964 = (dtb_u_u1963 ^ "/build.sh") in (let dtb_u_u1965 = ((v_backendWrittenPath dtb_u_u1955) dtb_u_u1963) in (let dtb_u_u1966 = (((v_backendArtifactPath dtb_u_u1955) dtb_u_u1963) dtb_u_u1962) in (Obj.repr ((fun dtb_u_u1971 -> (let dtb_u_u1974 = (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect dtb_u_u1945) dtb_u_u1947) dtb_u_u1948) (v_cliOptLevel dtb_u_u1961)) dtb_u_u1954) dtb_u_u1955) dtb_u_u1956) true) dtb_u_u1963) (dtb_u_u1961).f_CliOpts_optObsSample) dtb_u_u1971) in (match dtb_u_u1974 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1975) -> (((((v_printDiag_u_udirect dtb_u_u1945) dtb_u_u1946) dtb_u_u1961) dtb_u_u1975) dtb_u_u1971)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1976) -> (let dtb_u_u1977 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1976) in (let dtb_u_u1978 = ((((v_backendBuildScript dtb_u_u1955) dtb_u_u1962) dtb_u_u1977) (dtb_u_u1961).f_CliOpts_optWasmOpt) in (let dtb_u_u1986 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1945) dtb_u_u1947) dtb_u_u1948) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1960)) dtb_u_u1971) in (let dtb_u_u1994 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1945) (dtb_u_u1963 ^ "/build-id")) (dtb_u_u1986 ^ "\n")) dtb_u_u1971) in (let dtb_u_u2002 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1945) dtb_u_u1964) dtb_u_u1978) dtb_u_u1971) in (let dtb_u_u2008 = Obj.obj ((if dtb_u_u1957 then (Obj.repr ((fun dtb_u_u2014 -> (let dtb_u_u2017 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1946) (String.concat "" ["wrote "; dtb_u_u1965; "\n"])) dtb_u_u2014) in (let dtb_u_u2019 = 0 in dtb_u_u2019))))) else (Obj.repr ((fun dtb_u_u2025 -> (let dtb_u_u2026 = Obj.obj ((if (v_backendNeedsBinDir dtb_u_u1955) then (((Driver_dCompile.v_ensureDirPath dtb_u_u1945) dtb_u_u1948) (dtb_u_u1963 ^ "/bin")) else (let dtb_u_u2029 = 0 in (Obj.repr ((fun dtb_u_u2030 -> dtb_u_u2029)))))) in (let dtb_u_u2031 = (dtb_u_u2026 dtb_u_u2025) in (let dtb_u_u2039 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1948) dtb_u_u1963) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u2025) in (if (dtb_u_u2039 = 0) then (let dtb_u_u2047 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1946) (String.concat "" ["wrote "; dtb_u_u1966; "\n"])) dtb_u_u2025) in (let dtb_u_u2049 = 0 in dtb_u_u2049)) else (let dtb_u_u2058 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1946) ((v_backendBuildFailedMsg dtb_u_u1955) dtb_u_u2039)) dtb_u_u2025) in (let dtb_u_u2060 = 1 in dtb_u_u2060))))))))))) in (let dtb_u_u2062 = (dtb_u_u2008 dtb_u_u1971) in (if (dtb_u_u2062 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1945) dtb_u_u1946) dtb_u_u1948) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1976)) dtb_u_u1961) dtb_u_u1963) 0) dtb_u_u1971) else (let dtb_u_u2064 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1961 } in dtb_u_u2064)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1920 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1962 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1963 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1964 = (dtb_u_u1963 ^ "/build.sh") in (let dtb_u_u1965 = ((v_backendWrittenPath target) dtb_u_u1963) in (let dtb_u_u1966 = (((v_backendArtifactPath target) dtb_u_u1963) dtb_u_u1962) in (let dtb_u_u1974 = (((((((((((Driver_dTarget.v_compileBackendWithObs_u_udirect nFs) nEnv) nProcess) (v_cliOptLevel o)) ctx) target) entry) true) dtb_u_u1963) (o).f_CliOpts_optObsSample) _u_ueffTok) in (match dtb_u_u1974 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1975) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1975) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1976) -> (let dtb_u_u1977 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1976) in (let dtb_u_u1978 = ((((v_backendBuildScript target) dtb_u_u1962) dtb_u_u1977) (o).f_CliOpts_optWasmOpt) in (let dtb_u_u1986 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1994 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1963 ^ "/build-id")) (dtb_u_u1986 ^ "\n")) _u_ueffTok) in (let dtb_u_u2002 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1964) dtb_u_u1978) _u_ueffTok) in (let dtb_u_u2008 = Obj.obj ((if noCompile then (Obj.repr ((fun dtb_u_u2014 -> (let dtb_u_u2017 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1965; "\n"])) dtb_u_u2014) in (let dtb_u_u2019 = 0 in dtb_u_u2019))))) else (Obj.repr ((fun dtb_u_u2025 -> (let dtb_u_u2026 = Obj.obj ((if (v_backendNeedsBinDir target) then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1963 ^ "/bin")) else (let dtb_u_u2029 = 0 in (Obj.repr ((fun dtb_u_u2030 -> dtb_u_u2029)))))) in (let dtb_u_u2031 = (dtb_u_u2026 dtb_u_u2025) in (let dtb_u_u2039 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1963) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u2025) in (if (dtb_u_u2039 = 0) then (let dtb_u_u2047 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1966; "\n"])) dtb_u_u2025) in (let dtb_u_u2049 = 0 in dtb_u_u2049)) else (let dtb_u_u2058 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((v_backendBuildFailedMsg target) dtb_u_u2039)) dtb_u_u2025) in (let dtb_u_u2060 = 1 in dtb_u_u2060))))))))))) in (let dtb_u_u2062 = (dtb_u_u2008 _u_ueffTok) in (if (dtb_u_u2062 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1976)) o) dtb_u_u1963) 0) _u_ueffTok) else (let dtb_u_u2064 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2064)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1960 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u2066 : string) (dtb_u_u2067 : string) (dtb_u_u2068 : string) (dtb_u_u2069 : string) (dtb_u_u2070 : string) (dtb_u_u2077 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2078 : string) (dtb_u_u2079 : bool) (dtb_u_u2080 : bool) (dtb_u_u2081 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2082 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2083 : t_CliOpts) -> (let dtb_u_u2084 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u2082) in (Obj.repr ((fun dtb_u_u2089 -> (let dtb_u_u2092 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2066) dtb_u_u2078) dtb_u_u2089) in (if dtb_u_u2092 then (let dtb_u_u2093 = (((v_buildOutDir dtb_u_u2080) dtb_u_u2081) dtb_u_u2082) in (if dtb_u_u2079 then (let dtb_u_u2101 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2068) dtb_u_u2069) dtb_u_u2070) dtb_u_u2077) dtb_u_u2078) true) dtb_u_u2093) dtb_u_u2089) in (match dtb_u_u2101 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2102) -> (((((v_printDiag_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2083) dtb_u_u2102) dtb_u_u2089)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2103) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2070) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2103)) dtb_u_u2083) dtb_u_u2093) 0) dtb_u_u2089)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u2104 = (String.concat "" [dtb_u_u2093; "/bin/"; dtb_u_u2084]) in (let dtb_u_u2112 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u2066) dtb_u_u2069) dtb_u_u2093) dtb_u_u2077) dtb_u_u2078) dtb_u_u2104) (dtb_u_u2083).f_CliOpts_optOptLevel) dtb_u_u2089) in (if dtb_u_u2112 then (let dtb_u_u2120 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2067) (String.concat "" ["up to date: "; dtb_u_u2104; "\n"])) dtb_u_u2089) in (let dtb_u_u2122 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2083 } in dtb_u_u2122)) else (let dtb_u_u2131 = ((((v_cleanOutDir_u_udirect dtb_u_u2066) dtb_u_u2081) dtb_u_u2093) dtb_u_u2089) in (let dtb_u_u2139 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2068) dtb_u_u2069) dtb_u_u2070) dtb_u_u2077) dtb_u_u2078) true) dtb_u_u2093) dtb_u_u2089) in (match dtb_u_u2139 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2140) -> (((((v_printDiag_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2083) dtb_u_u2140) dtb_u_u2089)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2141) -> (let dtb_u_u2149 = ((((((((((v_buildLinked_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2069) dtb_u_u2070) dtb_u_u2077) dtb_u_u2078) dtb_u_u2093) dtb_u_u2084) dtb_u_u2083) dtb_u_u2089) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2149) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2070) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2141)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2149)) dtb_u_u2093) 0) dtb_u_u2089) else (let dtb_u_u2151 = dtb_u_u2149 in dtb_u_u2151)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2160 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2066) dtb_u_u2068) dtb_u_u2069) dtb_u_u2070) (dtb_u_u2083).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u2082) dtb_u_u2089) in (match dtb_u_u2160 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2161) -> (((((v_printDiag_u_udirect dtb_u_u2066) dtb_u_u2067) dtb_u_u2083) dtb_u_u2161) dtb_u_u2089)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2162) -> (let dtb_u_u2170 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2067) (String.concat "" ["skipped (library): "; dtb_u_u2084; "\n"])) dtb_u_u2089) in (let dtb_u_u2172 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2083 } in dtb_u_u2172))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1960 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2084 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u2092 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u2092 then (let dtb_u_u2093 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u2101 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u2093) _u_ueffTok) in (match dtb_u_u2101 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2102) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2102) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2103) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2103)) o) dtb_u_u2093) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u2104 = (String.concat "" [dtb_u_u2093; "/bin/"; dtb_u_u2084]) in (let dtb_u_u2112 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u2093) ctx) entry) dtb_u_u2104) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (if dtb_u_u2112 then (let dtb_u_u2120 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u2104; "\n"])) _u_ueffTok) in (let dtb_u_u2122 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2122)) else (let dtb_u_u2131 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u2093) _u_ueffTok) in (let dtb_u_u2139 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u2093) _u_ueffTok) in (match dtb_u_u2139 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2140) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2140) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2141) -> (let dtb_u_u2149 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u2093) dtb_u_u2084) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2149) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2141)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2149)) dtb_u_u2093) 0) _u_ueffTok) else (let dtb_u_u2151 = dtb_u_u2149 in dtb_u_u2151)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2160 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u2160 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2161) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2161) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2162) -> (let dtb_u_u2170 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u2084; "\n"])) _u_ueffTok) in (let dtb_u_u2172 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2172))
  | _ -> failwith "DT: impossible branch"
))))))

# 2014 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2174 : string) (dtb_u_u2175 : string) (dtb_u_u2176 : string) (dtb_u_u2177 : string) (dtb_u_u2178 : string) (dtb_u_u2185 : bool) (dtb_u_u2186 : bool) (dtb_u_u2187 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2188 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2189 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2190 : t_CliOpts) -> (let dtb_u_u2191 = ((v_buildEntry dtb_u_u2188) dtb_u_u2189) in (Obj.repr ((fun dtb_u_u2196 -> (let dtb_u_u2197 = Obj.obj ((match dtb_u_u2188 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2200 = true in (Obj.repr ((fun dtb_u_u2201 -> dtb_u_u2200))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2202) -> ((B_dEffect_dFs.v_fsFileExists dtb_u_u2174) dtb_u_u2191)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2203 = (dtb_u_u2197 dtb_u_u2196) in (if dtb_u_u2203 then (let dtb_u_u2211 = (((((v_appContextEff_u_udirect dtb_u_u2174) dtb_u_u2177) (dtb_u_u2190).f_CliOpts_optRelease) dtb_u_u2189) dtb_u_u2196) in (match dtb_u_u2211 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2212) -> (((((v_printDiag_u_udirect dtb_u_u2174) dtb_u_u2175) dtb_u_u2190) dtb_u_u2212) dtb_u_u2196)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2213) -> (if ((dtb_u_u2190).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2174) dtb_u_u2175) dtb_u_u2177) dtb_u_u2178) dtb_u_u2213) "wasm") dtb_u_u2191) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2189) dtb_u_u2190) dtb_u_u2196) else (if ((dtb_u_u2190).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2174) dtb_u_u2175) dtb_u_u2177) dtb_u_u2178) dtb_u_u2213) "native") dtb_u_u2191) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2189) dtb_u_u2190) dtb_u_u2196) else (if ((dtb_u_u2190).f_CliOpts_optTarget = "llvm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2174) dtb_u_u2175) dtb_u_u2177) dtb_u_u2178) dtb_u_u2213) "llvm") dtb_u_u2191) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2189) dtb_u_u2190) dtb_u_u2196) else (((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2174) dtb_u_u2175) dtb_u_u2176) dtb_u_u2177) dtb_u_u2178) dtb_u_u2213) dtb_u_u2191) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2189) dtb_u_u2190) dtb_u_u2196))))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect dtb_u_u2190) ((v_printErr dtb_u_u2175) ("no such entry file: " ^ dtb_u_u2191))) dtb_u_u2196)))))))))

# 2014 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2191 = ((v_buildEntry entryM) pkg) in (let dtb_u_u2197 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2200 = true in (Obj.repr ((fun dtb_u_u2201 -> dtb_u_u2200))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2202) -> ((B_dEffect_dFs.v_fsFileExists nFs) dtb_u_u2191)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2203 = (dtb_u_u2197 _u_ueffTok) in (if dtb_u_u2203 then (let dtb_u_u2211 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2211 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2212) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2212) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2213) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2213) "wasm") dtb_u_u2191) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2213) "native") dtb_u_u2191) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "llvm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2213) "llvm") dtb_u_u2191) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2213) dtb_u_u2191) noCompile) multiOut) outM) pkg) o) _u_ueffTok))))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect o) ((v_printErr nConsole) ("no such entry file: " ^ dtb_u_u2191))) _u_ueffTok))))))

# 2005 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2214 : string) (dtb_u_u2215 : string) (dtb_u_u2216 : string) (dtb_u_u2217 : string) (dtb_u_u2218 : string) (dtb_u_u2225 : bool) (dtb_u_u2226 : bool) (dtb_u_u2227 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2228 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2229 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2230 : t_CliOpts) -> (if (dtb_u_u2230).f_CliOpts_optExplain then (Obj.repr ((fun dtb_u_u2235 -> (let dtb_u_u2236 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2230).f_CliOpts_optDiagFormat) then (let dtb_u_u2239 = 0 in (Obj.repr ((fun dtb_u_u2240 -> dtb_u_u2239)))) else ((((((v_printExplainEff dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2217) dtb_u_u2218) dtb_u_u2229))) in (let dtb_u_u2241 = (dtb_u_u2236 dtb_u_u2235) in ((((((((((((v_buildOneGo_u_udirect dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2217) dtb_u_u2218) dtb_u_u2225) dtb_u_u2226) dtb_u_u2227) dtb_u_u2228) dtb_u_u2229) dtb_u_u2230) dtb_u_u2235)))))) else (((((((((((v_buildOneGo dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2217) dtb_u_u2218) dtb_u_u2225) dtb_u_u2226) dtb_u_u2227) dtb_u_u2228) dtb_u_u2229) dtb_u_u2230)))

# 2005 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2236 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2239 = 0 in (Obj.repr ((fun dtb_u_u2240 -> dtb_u_u2239)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2241 = (dtb_u_u2236 _u_ueffTok) in ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok))) else ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok)))

# 1858 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2242 : string) (dtb_u_u2243 : string) (dtb_u_u2244 : string) (dtb_u_u2245 : string) (dtb_u_u2246 : string) (dtb_u_u2253 : bool) (dtb_u_u2254 : bool) (dtb_u_u2255 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2256 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2257 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2258 : int) (dtb_u_u2259 : t_CliOpts) -> (match dtb_u_u2257 with
  | Core.C_List__x58__x58_ (dtb_u_u2260, dtb_u_u2261) -> (Obj.repr ((fun dtb_u_u2266 -> (let dtb_u_u2269 = ((((((((((((v_buildOne_u_udirect dtb_u_u2242) dtb_u_u2243) dtb_u_u2244) dtb_u_u2245) dtb_u_u2246) dtb_u_u2253) dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2260) dtb_u_u2259) dtb_u_u2266) in (let dtb_u_u2270 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2269) > dtb_u_u2258) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2269) else dtb_u_u2258) in (((((((((((((v_buildTargets_u_udirect dtb_u_u2242) dtb_u_u2243) dtb_u_u2244) dtb_u_u2245) dtb_u_u2246) dtb_u_u2253) dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2261) dtb_u_u2270) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2269)) dtb_u_u2266))))))
  | Core.C_List_Nil -> (let dtb_u_u2272 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2258; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2259 } in (Obj.repr ((fun dtb_u_u2273 -> dtb_u_u2272))))
  | _ -> failwith "DT: impossible branch"
))
# 1858 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc5 : int) (mc6 : t_CliOpts) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u2260, dtb_u_u2261) -> (let dtb_u_u2269 = ((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2260) mc6) _u_ueffTok) in (let dtb_u_u2270 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2269) > mc5) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2269) else mc5) in (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2261) dtb_u_u2270) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2269)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u2272 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } in dtb_u_u2272)
  | _ -> failwith "DT: impossible branch"
))

# 1804 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2274 : string) (dtb_u_u2275 : string) (dtb_u_u2276 : string) (dtb_u_u2277 : string) (dtb_u_u2278 : string) (dtb_u_u2285 : bool) (dtb_u_u2286 : string) (dtb_u_u2287 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2288 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2289 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2290 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2295 -> (let dtb_u_u2298 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2274) dtb_u_u2277) dtb_u_u2286) dtb_u_u2295) in (match dtb_u_u2298 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2299) -> (((((v_printDiag_u_udirect dtb_u_u2274) dtb_u_u2275) dtb_u_u2290) dtb_u_u2299) dtb_u_u2295)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2300) -> (let dtb_u_u2306 = Obj.obj ((match dtb_u_u2289 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2308) -> (let dtb_u_u2310 = false in (Obj.repr ((fun dtb_u_u2311 -> dtb_u_u2310))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage dtb_u_u2274) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2300))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2312 = (dtb_u_u2306 dtb_u_u2295) in (if dtb_u_u2312 then (((v_withOpts_u_udirect dtb_u_u2290) ((v_printErr dtb_u_u2275) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2300)))) dtb_u_u2295) else (match ((v_selectBuildTargets dtb_u_u2288) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2300)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2313) -> (((((v_printDiag_u_udirect dtb_u_u2274) dtb_u_u2275) dtb_u_u2290) dtb_u_u2313) dtb_u_u2295)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2314) -> (((((((((((((v_buildTargets_u_udirect dtb_u_u2274) dtb_u_u2275) dtb_u_u2276) dtb_u_u2277) dtb_u_u2278) dtb_u_u2285) (v_workspaceMultiOut dtb_u_u2300)) dtb_u_u2287) dtb_u_u2289) dtb_u_u2314) 0) dtb_u_u2290) dtb_u_u2295)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1804 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2298 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2298 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2299) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2299) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2300) -> (let dtb_u_u2306 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2308) -> (let dtb_u_u2310 = false in (Obj.repr ((fun dtb_u_u2311 -> dtb_u_u2310))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2300))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2312 = (dtb_u_u2306 _u_ueffTok) in (if dtb_u_u2312 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2300)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2300)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2313) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2313) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2314) -> (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2300)) outM) entryM) dtb_u_u2314) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1728 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut19 = args in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__460, dtb__461) -> (if (dtb__460 = "--no-compile") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb__461) o) else (if (dtb__460 = "--explain") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__461) (v_markExplain o)) else (if (dtb__460 = "--release") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__461) (v_markRelease o)) else (if (dtb__460 = "--obs-sample") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__461) (v_markObsSample o)) else (if (dtb__460 = "--wasm-opt") then (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__462, dtb__463) -> (if ((B_dData_dString.v_startsWith "-") dtb__462) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__462)) else (match (v_parseWasmOptLevel dtb__462) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__464) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__463) ((v_markWasmOpt dtb__464) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__460 = "--opt") then (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__465, dtb__466) -> (if ((B_dData_dString.v_startsWith "-") dtb__465) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__465)) else (match (v_parseWasmOptLevel dtb__465) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__467) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__466) ((v_markOptLevel dtb__467) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__460 = "--target") then (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__468, dtb__469) -> (if (v_isKnownTarget dtb__468) then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__469) ((v_markTarget dtb__468) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__460) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__460)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__460))) pkg) entry) dtb__461) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__470) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__460 = "--out") then (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__471, dtb__472) -> (if ((B_dData_dString.v_startsWith "-") dtb__471) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__471)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__471))) dir) pkg) entry) dtb__472) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__473) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__460 = "--entry") then (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__474, dtb__475) -> (if ((B_dData_dString.v_startsWith "-") dtb__474) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__474)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb__474))) dtb__475) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__476) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__460 = "--package") then (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__477, dtb__478) -> (if ((B_dData_dString.v_startsWith "-") dtb__477) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__477)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__477))) entry) dtb__478) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__460) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__460)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__460))) pkg) entry) dtb__461) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | Core.C_List_Nil -> (((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1728 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2334 = args in (match dtb_u_u2334 with
  | Core.C_List__x58__x58_ (dtb_u_u2335, dtb_u_u2336) -> (if (dtb_u_u2335 = "--no-compile") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb_u_u2336) o) _u_ueffTok) else (if (dtb_u_u2335 = "--explain") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2336) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2335 = "--release") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2336) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2335 = "--obs-sample") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2336) (v_markObsSample o)) _u_ueffTok) else (if (dtb_u_u2335 = "--wasm-opt") then (match dtb_u_u2336 with
  | Core.C_List__x58__x58_ (dtb_u_u2337, dtb_u_u2338) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2337) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2337)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2337) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2339) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2338) ((v_markWasmOpt dtb_u_u2339) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2335 = "--opt") then (match dtb_u_u2336 with
  | Core.C_List__x58__x58_ (dtb_u_u2340, dtb_u_u2341) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2340) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2340)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2340) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2342) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2341) ((v_markOptLevel dtb_u_u2342) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2335 = "--target") then (match dtb_u_u2336 with
  | Core.C_List__x58__x58_ (dtb_u_u2343, dtb_u_u2344) -> (if (v_isKnownTarget dtb_u_u2343) then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2344) ((v_markTarget dtb_u_u2343) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2335) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2335)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2335))) pkg) entry) dtb_u_u2336) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2345) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2335 = "--out") then (match dtb_u_u2336 with
  | Core.C_List__x58__x58_ (dtb_u_u2346, dtb_u_u2347) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2346) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2346)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2346))) dir) pkg) entry) dtb_u_u2347) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2348) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2335 = "--entry") then (match dtb_u_u2336 with
  | Core.C_List__x58__x58_ (dtb_u_u2349, dtb_u_u2350) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2349) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2349)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2349))) dtb_u_u2350) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2351) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2335 = "--package") then (match dtb_u_u2336 with
  | Core.C_List__x58__x58_ (dtb_u_u2352, dtb_u_u2353) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2352) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2352)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2352))) entry) dtb_u_u2353) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2354) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2335) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2335)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2335))) pkg) entry) dtb_u_u2336) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2355) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | Core.C_List_Nil -> ((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1725 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1725 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 2113 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__481, dtb__482) -> (if (dtb__481 = "--lang") then (match dtb__482 with
  | Core.C_List__x58__x58_ (dtb__483, dtb__484) -> (((v_stripLangGo dtb__484) mc1) dtb__483)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__481) then (((v_stripLangGo dtb__482) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__481) - 7))) dtb__481)) else (((v_stripLangGo dtb__482) (Core.C_List__x58__x58_ (dtb__481, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 2109 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string Core.t_List) -> (((v_stripLangGo args) Core.C_List_Nil) "en"))

# 2126 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (if (if (dtb__485 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__485)) then true else (v_hasLangFlag dtb__486))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2134 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__487, dtb__488) -> (if (dtb__487 = "--continue-on-error") then (((v_stripContinueGo dtb__488) mc1) true) else (((v_stripContinueGo dtb__488) (Core.C_List__x58__x58_ (dtb__487, mc1))) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 2131 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string Core.t_List) -> (((v_stripContinueGo args) Core.C_List_Nil) false))

# 2182 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2387 : string) (dtb_u_u2388 : string) (dtb_u_u2392 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2393 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2394 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u2395 : t_CliOpts) -> (let dtb_u_u2396 = ((v_takeDiags (dtb_u_u2395).f_CliOpts_optMaxErrors) dtb_u_u2394) in (Obj.repr ((fun dtb_u_u2401 -> (let dtb_u_u2404 = ((((((v_printDiagList_u_udirect dtb_u_u2387) dtb_u_u2388) dtb_u_u2395) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2392); "] "])) dtb_u_u2396) dtb_u_u2401) in (if ((B_dData_dList.v_length dtb_u_u2396) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2387) dtb_u_u2388) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2404)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2392); "] "])) dtb_u_u2393) dtb_u_u2401) else (let dtb_u_u2406 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2404) } in dtb_u_u2406))))))))

# 2182 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2396 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2404 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2396) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2396) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2404)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2406 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2404) } in dtb_u_u2406)))))

# 2155 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2408 : string) (dtb_u_u2409 : string) (dtb_u_u2410 : string) (dtb_u_u2411 : string) (dtb_u_u2417 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2418 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2419 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2424 -> (let dtb_u_u2427 = (((((v_appContextEff_u_udirect dtb_u_u2408) dtb_u_u2410) (dtb_u_u2419).f_CliOpts_optRelease) dtb_u_u2417) dtb_u_u2424) in (match dtb_u_u2427 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2428) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2408) dtb_u_u2409) dtb_u_u2419) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2417); "] "])) dtb_u_u2428) dtb_u_u2424)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2429) -> (let dtb_u_u2437 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2408) dtb_u_u2410) dtb_u_u2411) dtb_u_u2429) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2417)) dtb_u_u2424) in (match dtb_u_u2437 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2438) -> (((((((v_printRecovered_u_udirect dtb_u_u2408) dtb_u_u2409) dtb_u_u2417) dtb_u_u2418) dtb_u_u2438) dtb_u_u2419) dtb_u_u2424)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2439) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2408) dtb_u_u2409) dtb_u_u2419) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2417); "] "])) dtb_u_u2439) dtb_u_u2424)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 2155 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2427 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2427 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2428) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2428) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2429) -> (let dtb_u_u2437 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2429) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2437 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2438) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2438) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2439) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2439) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 2169 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2440 : string) (dtb_u_u2441 : string) (dtb_u_u2442 : string) (dtb_u_u2443 : string) (dtb_u_u2449 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2450 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2451 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2449) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2452) -> (Obj.repr ((fun dtb_u_u2457 -> (let dtb_u_u2460 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2440) dtb_u_u2442) dtb_u_u2443) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2451).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2449))) dtb_u_u2452) dtb_u_u2457) in (match dtb_u_u2460 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2461) -> (((((((v_printRecovered_u_udirect dtb_u_u2440) dtb_u_u2441) dtb_u_u2449) dtb_u_u2450) dtb_u_u2461) dtb_u_u2451) dtb_u_u2457)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2462) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2440) dtb_u_u2441) dtb_u_u2451) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2449); "] "])) dtb_u_u2462) dtb_u_u2457)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2440) dtb_u_u2441) dtb_u_u2451) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2449); "] "])) dtb_u_u2450)
  | _ -> failwith "DT: impossible branch"
))

# 2169 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2452) -> (let dtb_u_u2460 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2452) _u_ueffTok) in (match dtb_u_u2460 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2461) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2461) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2462) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2462) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2148 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2463 : string) (dtb_u_u2464 : string) (dtb_u_u2465 : string) (dtb_u_u2466 : string) (dtb_u_u2472 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2473 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2474 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2479 -> (let dtb_u_u2482 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2463) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2472)) dtb_u_u2479) in (if dtb_u_u2482 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2463) dtb_u_u2464) dtb_u_u2465) dtb_u_u2466) dtb_u_u2472) dtb_u_u2473) dtb_u_u2474) dtb_u_u2479) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2463) dtb_u_u2464) dtb_u_u2465) dtb_u_u2466) dtb_u_u2472) dtb_u_u2473) dtb_u_u2474) dtb_u_u2479)))))))

# 2148 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2482 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2482 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 2139 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 2139 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1448 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2495 : string) (dtb_u_u2496 : string) (dtb_u_u2497 : string) (dtb_u_u2498 : string) (dtb_u_u2499 : string) (dtb_u_u2506 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2507 : bool) (dtb_u_u2508 : Driver_dCompile.t_CheckScopes) (dtb_u_u2509 : t_CliOpts) (dtb_u_u2510 : int) -> (Obj.repr ((fun dtb_u_u2515 -> (let dtb_u_u2518 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2495) dtb_u_u2497) dtb_u_u2498) dtb_u_u2499) (dtb_u_u2509).f_CliOpts_optRelease) (if dtb_u_u2507 then true else (dtb_u_u2509).f_CliOpts_optFix)) dtb_u_u2508) dtb_u_u2506) dtb_u_u2515) in (match dtb_u_u2518 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2519) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2498) dtb_u_u2499) dtb_u_u2506) dtb_u_u2519) dtb_u_u2509) dtb_u_u2515)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2520) -> (let dtb_u_u2528 = ((((v_applyCheckPolicy_u_udirect dtb_u_u2495) dtb_u_u2509) dtb_u_u2520) dtb_u_u2515) in (match dtb_u_u2528 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2529) -> (let dtb_u_u2537 = (((((v_printDiag_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2509) dtb_u_u2529) dtb_u_u2515) in (let dtb_u_u2539 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2509 } in dtb_u_u2539))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2541) -> (let dtb_u_u2542 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2506)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2541)) in (if (dtb_u_u2510 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2506) dtb_u_u2542) dtb_u_u2509) dtb_u_u2515) else (let dtb_u_u2550 = (((v_applyFixableWarnings_u_udirect dtb_u_u2495) dtb_u_u2542) dtb_u_u2515) in (let dtb_u_u2551 = dtb_u_u2550 in (match dtb_u_u2551 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2552) -> (match dtb_u_u2552 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2553; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2554 } -> (if (dtb_u_u2553 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2506) dtb_u_u2542) dtb_u_u2509) dtb_u_u2515) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2497) dtb_u_u2498) dtb_u_u2499) dtb_u_u2506) dtb_u_u2507) dtb_u_u2508) dtb_u_u2509) (dtb_u_u2510 - 1)) dtb_u_u2515))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2555) -> (((((v_printDiag_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2509) dtb_u_u2555) dtb_u_u2515)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1448 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2518 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2518 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2519) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2519) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2520) -> (let dtb_u_u2528 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u2520) _u_ueffTok) in (match dtb_u_u2528 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2529) -> (let dtb_u_u2537 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2529) _u_ueffTok) in (let dtb_u_u2539 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2539))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2541) -> (let dtb_u_u2542 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2541)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2542) o) _u_ueffTok) else (let dtb_u_u2550 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2542) _u_ueffTok) in (let dtb_u_u2551 = dtb_u_u2550 in (match dtb_u_u2551 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2552) -> (match dtb_u_u2552 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2553; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2554 } -> (if (dtb_u_u2553 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2542) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2555) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2555) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1543 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2556 : string) (dtb_u_u2557 : string) (dtb_u_u2558 : string) (dtb_u_u2559 : string) (dtb_u_u2560 : string) (dtb_u_u2567 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2568 : bool) (dtb_u_u2569 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2574 -> (let dtb_u_u2577 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2556) dtb_u_u2567) dtb_u_u2569) dtb_u_u2574) in (let dtb_u_u2583 = Obj.obj ((if (if (dtb_u_u2569).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (dtb_u_u2569).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2556) dtb_u_u2557) dtb_u_u2558) dtb_u_u2559) dtb_u_u2560) dtb_u_u2567) else (let dtb_u_u2586 = 0 in (Obj.repr ((fun dtb_u_u2587 -> dtb_u_u2586)))))) in (let dtb_u_u2588 = (dtb_u_u2583 dtb_u_u2574) in (let dtb_u_u2594 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2577) then (if (dtb_u_u2569).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2556) dtb_u_u2557) dtb_u_u2558) dtb_u_u2559) dtb_u_u2560) dtb_u_u2567) dtb_u_u2568) dtb_u_u2577) dtb_u_u2569) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2600 -> (let dtb_u_u2603 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2556) dtb_u_u2558) dtb_u_u2559) dtb_u_u2560) (dtb_u_u2569).f_CliOpts_optRelease) dtb_u_u2568) dtb_u_u2577) dtb_u_u2567) dtb_u_u2600) in (match dtb_u_u2603 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2604) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2556) dtb_u_u2557) dtb_u_u2559) dtb_u_u2560) dtb_u_u2567) dtb_u_u2604) dtb_u_u2569) dtb_u_u2600)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2605) -> (let dtb_u_u2613 = ((((v_applyCheckPolicy_u_udirect dtb_u_u2556) dtb_u_u2569) dtb_u_u2605) dtb_u_u2600) in (match dtb_u_u2613 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2614) -> (let dtb_u_u2622 = (((((v_printDiag_u_udirect dtb_u_u2556) dtb_u_u2557) dtb_u_u2569) dtb_u_u2614) dtb_u_u2600) in (let dtb_u_u2624 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2569 } in dtb_u_u2624))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2626) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2556) dtb_u_u2557) dtb_u_u2567) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2567)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2626))) dtb_u_u2569) dtb_u_u2600)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2628 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2569 } in (Obj.repr ((fun dtb_u_u2629 -> dtb_u_u2628)))))) in (let dtb_u_u2630 = (dtb_u_u2594 dtb_u_u2574) in (if (Core.v_not (dtb_u_u2577).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2632 = dtb_u_u2630 in dtb_u_u2632) else (let dtb_u_u2641 = (((((((v_checkPackageTests_u_udirect dtb_u_u2556) dtb_u_u2557) dtb_u_u2559) dtb_u_u2560) dtb_u_u2567) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2630)) dtb_u_u2574) in (let dtb_u_u2643 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2641) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2630)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2641) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2630)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2641) } in dtb_u_u2643))))))))))))

# 1543 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2577 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2583 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2586 = 0 in (Obj.repr ((fun dtb_u_u2587 -> dtb_u_u2586)))))) in (let dtb_u_u2588 = (dtb_u_u2583 _u_ueffTok) in (let dtb_u_u2594 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2577) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2577) o) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2600 -> (let dtb_u_u2603 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2577) pkg) dtb_u_u2600) in (match dtb_u_u2603 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2604) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2604) o) dtb_u_u2600)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2605) -> (let dtb_u_u2613 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u2605) dtb_u_u2600) in (match dtb_u_u2613 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2614) -> (let dtb_u_u2622 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2614) dtb_u_u2600) in (let dtb_u_u2624 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2624))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2626) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2626))) o) dtb_u_u2600)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2628 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun dtb_u_u2629 -> dtb_u_u2628)))))) in (let dtb_u_u2630 = (dtb_u_u2594 _u_ueffTok) in (if (Core.v_not (dtb_u_u2577).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2632 = dtb_u_u2630 in dtb_u_u2632) else (let dtb_u_u2641 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2630)) _u_ueffTok) in (let dtb_u_u2643 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2641) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2630)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2641) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2630)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2641) } in dtb_u_u2643)))))))))

# 1111 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2645 : string) (dtb_u_u2646 : string) (dtb_u_u2647 : string) (dtb_u_u2648 : string) (dtb_u_u2649 : string) (dtb_u_u2656 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2657 : int) (dtb_u_u2658 : t_CliOpts) -> (let dtb_u_u2659 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2656))) dtb_u_u2658) in (let dtb_u_u2660 = (if (if (if (dtb_u_u2659).f_CliOpts_optShowWarnings then true else (dtb_u_u2659).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2659).f_CliOpts_optFix) then true else ((B_dData_dList.v_length (dtb_u_u2659).f_CliOpts_optCheckRules) > 0)) in (Obj.repr ((fun dtb_u_u2665 -> (let dtb_u_u2668 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2645) dtb_u_u2646) dtb_u_u2647) dtb_u_u2648) dtb_u_u2649) dtb_u_u2656) dtb_u_u2660) dtb_u_u2659) dtb_u_u2665) in (let dtb_u_u2670 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2668) > dtb_u_u2657) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2668) else dtb_u_u2657); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2668) } in dtb_u_u2670))))))))

# 1111 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2659 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2660 = (if (if (if (dtb_u_u2659).f_CliOpts_optShowWarnings then true else (dtb_u_u2659).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2659).f_CliOpts_optFix) then true else ((B_dData_dList.v_length (dtb_u_u2659).f_CliOpts_optCheckRules) > 0)) in (let dtb_u_u2668 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2660) dtb_u_u2659) _u_ueffTok) in (let dtb_u_u2670 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2668) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2668) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2668) } in dtb_u_u2670)))))

# 1090 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2672 : string) (dtb_u_u2673 : string) (dtb_u_u2674 : string) (dtb_u_u2675 : string) (dtb_u_u2676 : string) (dtb_u_u2683 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2684 : int) (dtb_u_u2685 : t_CliOpts) -> (match dtb_u_u2683 with
  | Core.C_List__x58__x58_ (dtb_u_u2686, dtb_u_u2687) -> (Obj.repr ((fun dtb_u_u2692 -> (let dtb_u_u2695 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2672) dtb_u_u2673) dtb_u_u2674) dtb_u_u2675) dtb_u_u2676) dtb_u_u2686) dtb_u_u2684) dtb_u_u2685) dtb_u_u2692) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2672) dtb_u_u2673) dtb_u_u2674) dtb_u_u2675) dtb_u_u2676) dtb_u_u2687) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2695)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2695)) dtb_u_u2692)))))
  | Core.C_List_Nil -> (let dtb_u_u2697 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2684; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2685 } in (Obj.repr ((fun dtb_u_u2698 -> dtb_u_u2697))))
  | _ -> failwith "DT: impossible branch"
))
# 1090 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2686, dtb_u_u2687) -> (let dtb_u_u2695 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2686) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2687) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2695)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2695)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u2697 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2697)
  | _ -> failwith "DT: impossible branch"
))

# 1102 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2699 : string) (dtb_u_u2700 : string) (dtb_u_u2701 : string) (dtb_u_u2702 : string) (dtb_u_u2703 : string) (dtb_u_u2710 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2711 : int) (dtb_u_u2712 : t_CliOpts) -> (match dtb_u_u2710 with
  | Core.C_List__x58__x58_ (dtb_u_u2713, dtb_u_u2714) -> (Obj.repr ((fun dtb_u_u2719 -> (let dtb_u_u2722 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2699) dtb_u_u2700) dtb_u_u2701) dtb_u_u2702) dtb_u_u2703) dtb_u_u2713) dtb_u_u2711) dtb_u_u2712) dtb_u_u2719) in (let dtb_u_u2723 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2722) in (if (if (dtb_u_u2712).f_CliOpts_optFailFast then (dtb_u_u2723 <> 0) else false) then (let dtb_u_u2725 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2723; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2722) } in dtb_u_u2725) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2699) dtb_u_u2700) dtb_u_u2701) dtb_u_u2702) dtb_u_u2703) dtb_u_u2714) dtb_u_u2723) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2722)) dtb_u_u2719)))))))
  | Core.C_List_Nil -> (let dtb_u_u2728 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2711; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2712 } in (Obj.repr ((fun dtb_u_u2729 -> dtb_u_u2728))))
  | _ -> failwith "DT: impossible branch"
))
# 1102 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2713, dtb_u_u2714) -> (let dtb_u_u2722 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2713) mc1) mc2) _u_ueffTok) in (let dtb_u_u2723 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2722) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2723 <> 0) else false) then (let dtb_u_u2725 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2723; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2722) } in dtb_u_u2725) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2714) dtb_u_u2723) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2722)) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u2728 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2728)
  | _ -> failwith "DT: impossible branch"
))

# 1035 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2730 : string) (dtb_u_u2731 : string) (dtb_u_u2732 : string) (dtb_u_u2733 : string) (dtb_u_u2734 : string) (dtb_u_u2741 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2742 : int) (dtb_u_u2743 : t_CliOpts) -> (match dtb_u_u2741 with
  | Core.C_List_Nil -> (let dtb_u_u2745 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2742; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2743 } in (Obj.repr ((fun dtb_u_u2746 -> dtb_u_u2745))))
  | _ -> (let dtb_u_u2747 = ((B_dData_dList.v_filter (fun (dtb_u_u2758 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2758)))) dtb_u_u2741) in (let dtb_u_u2748 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2741) in (let dtb_u_u2749 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2747) in (Obj.repr ((fun dtb_u_u2754 -> (let dtb_u_u2757 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2730) dtb_u_u2731) dtb_u_u2732) dtb_u_u2733) dtb_u_u2734) dtb_u_u2748) dtb_u_u2742) dtb_u_u2743) dtb_u_u2754) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2730) dtb_u_u2731) dtb_u_u2732) dtb_u_u2733) dtb_u_u2734) dtb_u_u2747) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2757)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2757)) dtb_u_u2754))))))))
))

# 1035 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u2745 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2745)
  | _ -> (let dtb_u_u2747 = ((B_dData_dList.v_filter (fun (dtb_u_u2758 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2758)))) mc0) in (let dtb_u_u2748 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2749 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2747) in (let dtb_u_u2757 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2748) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2747) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2757)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2757)) _u_ueffTok)))))
))

# 1015 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2759 : string) (dtb_u_u2760 : string) (dtb_u_u2761 : string) (dtb_u_u2762 : string) (dtb_u_u2763 : string) (dtb_u_u2770 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2771 : int) (dtb_u_u2772 : t_CliOpts) -> (match dtb_u_u2770 with
  | Core.C_List__x58__x58_ (dtb_u_u2773, dtb_u_u2774) -> (match dtb_u_u2774 with
  | Core.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2759) dtb_u_u2760) dtb_u_u2761) dtb_u_u2762) dtb_u_u2763) dtb_u_u2773) dtb_u_u2771) dtb_u_u2772)
  | _ -> (let dtb_u_u2775 = (v_markFormatExplicit dtb_u_u2772) in (if (v_isMachineFormat (dtb_u_u2772).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2759) dtb_u_u2760) dtb_u_u2761) dtb_u_u2762) dtb_u_u2763) dtb_u_u2770) dtb_u_u2771) dtb_u_u2775) else ((((((((v_checkPackagesSpawn dtb_u_u2759) dtb_u_u2760) dtb_u_u2761) dtb_u_u2762) dtb_u_u2763) dtb_u_u2770) dtb_u_u2771) dtb_u_u2772)))
)
  | Core.C_List_Nil -> (let dtb_u_u2777 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2771; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2772 } in (Obj.repr ((fun dtb_u_u2778 -> dtb_u_u2777))))
  | _ -> failwith "DT: impossible branch"
))

# 1015 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2773, dtb_u_u2774) -> (match dtb_u_u2774 with
  | Core.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2773) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2775 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2775) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | Core.C_List_Nil -> (let dtb_u_u2777 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2777)
  | _ -> failwith "DT: impossible branch"
))

# 965 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2779 : string) (dtb_u_u2780 : string) (dtb_u_u2781 : string) (dtb_u_u2782 : string) (dtb_u_u2783 : string) (dtb_u_u2790 : string) (dtb_u_u2791 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2796 -> (let dtb_u_u2799 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2779) dtb_u_u2782) dtb_u_u2790) dtb_u_u2796) in (match dtb_u_u2799 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2800) -> (((((v_printDiag_u_udirect dtb_u_u2779) dtb_u_u2780) dtb_u_u2791) dtb_u_u2800) dtb_u_u2796)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2801) -> (((((((((v_checkPackages_u_udirect dtb_u_u2779) dtb_u_u2780) dtb_u_u2781) dtb_u_u2782) dtb_u_u2783) dtb_u_u2801) 0) dtb_u_u2791) dtb_u_u2796)
  | _ -> failwith "DT: impossible branch"
))))))

# 965 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2799 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2799 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2800) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2800) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2801) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2801) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 954 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2802 : string) (dtb_u_u2803 : string) (dtb_u_u2804 : string) (dtb_u_u2805 : string) (dtb_u_u2806 : string) (dtb_u_u2813 : string) (dtb_u_u2814 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2819 -> (let dtb_u_u2822 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2802) dtb_u_u2813) dtb_u_u2819) in (if dtb_u_u2822 then (let dtb_u_u2830 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2802) dtb_u_u2813) dtb_u_u2819) in (if dtb_u_u2830 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2802) dtb_u_u2803) dtb_u_u2804) dtb_u_u2805) dtb_u_u2806) dtb_u_u2813) dtb_u_u2814) dtb_u_u2819) else (((((((v_checkFileEntry_u_udirect dtb_u_u2802) dtb_u_u2803) dtb_u_u2805) dtb_u_u2806) dtb_u_u2813) dtb_u_u2814) dtb_u_u2819))) else (((v_withOpts_u_udirect dtb_u_u2814) ((v_dtPathErr dtb_u_u2803) dtb_u_u2813)) dtb_u_u2819)))))))

# 954 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2822 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2822 then (let dtb_u_u2830 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2830 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 936 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__562, dtb__563) -> (if (dtb__562 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markRelease mc2)) else (if (dtb__562 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markExplain mc2)) else (if (dtb__562 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markFix mc2)) else (if (dtb__562 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__562 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__562 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__562 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__562) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__562)) else (match dtb__563 with
  | Core.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__562) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | Core.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 936 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u2845, dtb_u_u2846) -> (if (dtb_u_u2845 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2845 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2845 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2845 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2845 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2845 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2845 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2846) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2845) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2845)) _u_ueffTok) else (match dtb_u_u2846 with
  | Core.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2845) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 635 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (match args with
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | Core.C_List__x58__x58_ (dtb__564, dtb__565) -> (if (dtb__564 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__564 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__564 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__564 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__564) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__564)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__564)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 635 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | Core.C_List__x58__x58_ (dtb_u_u2863, dtb_u_u2864) -> (if (dtb_u_u2863 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2864) o) _u_ueffTok) else (if (dtb_u_u2863 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2864) o) _u_ueffTok) else (if (dtb_u_u2863 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2864) o) _u_ueffTok) else (if (dtb_u_u2863 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2864) o) _u_ueffTok) else (if (dtb_u_u2863 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2863 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2863 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2863 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2863) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2863)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2863)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 570 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2865 : string) (dtb_u_u2866 : string) (dtb_u_u2867 : string) (dtb_u_u2868 : string) (dtb_u_u2869 : string) (dtb_u_u2870 : string) (dtb_u_u2878 : string) (dtb_u_u2879 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u2884 -> (let dtb_u_u2887 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2870) dtb_u_u2884) in (let dtb_u_u2888 = (v_stripDiagFormat dtb_u_u2879) in (let dtb_u_u2889 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2888)) in (let dtb_u_u2890 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2889)) in (let dtb_u_u2891 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2890)) in (let dtb_u_u2892 = (v_stripContinueOnError dtb_u_u2891) in (let dtb_u_u2893 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2889) in (let dtb_u_u2894 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2888) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2904) -> dtb_u_u2904
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2893 = "en") then (if dtb_u_u2887 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2895 = { f_CliOpts_optDiagFormat = dtb_u_u2894; f_CliOpts_optDiagLang = dtb_u_u2893; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2879); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2879); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2879) then true else (v_hasShowWarnings dtb_u_u2879)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2879); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2879) then true else (v_hasShowWarnings dtb_u_u2879)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2879); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2890); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2892); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2879); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2879); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2879); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing; f_CliOpts_optCheckRules = Core.C_List_Nil; f_CliOpts_optObsSample = false } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2892)) then (((v_helpFor_u_udirect dtb_u_u2866) dtb_u_u2878) dtb_u_u2884) else (let dtb_u_u2903 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2865) dtb_u_u2866) dtb_u_u2867) dtb_u_u2868) dtb_u_u2869) dtb_u_u2870) dtb_u_u2878) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2892))))) dtb_u_u2895) dtb_u_u2884) in ((((((v_flushSarif_u_udirect dtb_u_u2865) dtb_u_u2866) dtb_u_u2868) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2903)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2903)) dtb_u_u2884))))))))))))))))

# 570 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) _u_ueffTok -> (let dtb_u_u2887 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2888 = (v_stripDiagFormat args) in (let dtb_u_u2889 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2888)) in (let dtb_u_u2890 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2889)) in (let dtb_u_u2891 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2890)) in (let dtb_u_u2892 = (v_stripContinueOnError dtb_u_u2891) in (let dtb_u_u2893 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2889) in (let dtb_u_u2894 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2888) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2904) -> dtb_u_u2904
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2893 = "en") then (if dtb_u_u2887 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2895 = { f_CliOpts_optDiagFormat = dtb_u_u2894; f_CliOpts_optDiagLang = dtb_u_u2893; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2890); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2892); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing; f_CliOpts_optCheckRules = Core.C_List_Nil; f_CliOpts_optObsSample = false } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2892)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2903 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2892))))) dtb_u_u2895) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2903)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2903)) _u_ueffTok)))))))))))))

# 76 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 76 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 80 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__571; f_CliOpts_optDiagLang = dtb__572; f_CliOpts_optLangExplicit = dtb__573; f_CliOpts_optDenyWarnings = dtb__574; f_CliOpts_optShowWarnings = dtb__575; f_CliOpts_optFormatExplicit = dtb__576; f_CliOpts_optWarningsExplicit = dtb__577; f_CliOpts_optDenyExplicit = dtb__578; f_CliOpts_optMaxErrors = dtb__579; f_CliOpts_optContinueOnError = dtb__580; f_CliOpts_optSarifItems = dtb__581; f_CliOpts_optRelease = dtb__582; f_CliOpts_optShowCascade = dtb__583; f_CliOpts_optWithSources = dtb__584; f_CliOpts_optFailFast = dtb__585; f_CliOpts_optTarget = dtb__586; f_CliOpts_optWasmOpt = dtb__587; f_CliOpts_optOptLevel = dtb__588; f_CliOpts_optExplain = dtb__589; f_CliOpts_optFix = dtb__590; f_CliOpts_optCheckScopes = dtb__591; f_CliOpts_optCheckRules = dtb__592; f_CliOpts_optObsSample = dtb__593 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))

# 81 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__594; f_CliOpts_optDiagLang = dtb__595; f_CliOpts_optLangExplicit = dtb__596; f_CliOpts_optDenyWarnings = dtb__597; f_CliOpts_optShowWarnings = dtb__598; f_CliOpts_optFormatExplicit = dtb__599; f_CliOpts_optWarningsExplicit = dtb__600; f_CliOpts_optDenyExplicit = dtb__601; f_CliOpts_optMaxErrors = dtb__602; f_CliOpts_optContinueOnError = dtb__603; f_CliOpts_optSarifItems = dtb__604; f_CliOpts_optRelease = dtb__605; f_CliOpts_optShowCascade = dtb__606; f_CliOpts_optWithSources = dtb__607; f_CliOpts_optFailFast = dtb__608; f_CliOpts_optTarget = dtb__609; f_CliOpts_optWasmOpt = dtb__610; f_CliOpts_optOptLevel = dtb__611; f_CliOpts_optExplain = dtb__612; f_CliOpts_optFix = dtb__613; f_CliOpts_optCheckScopes = dtb__614; f_CliOpts_optCheckRules = dtb__615; f_CliOpts_optObsSample = dtb__616 } -> dtb__595
  | _ -> failwith "DT: impossible branch"
))

# 82 "app/Vunac/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__617; f_CliOpts_optDiagLang = dtb__618; f_CliOpts_optLangExplicit = dtb__619; f_CliOpts_optDenyWarnings = dtb__620; f_CliOpts_optShowWarnings = dtb__621; f_CliOpts_optFormatExplicit = dtb__622; f_CliOpts_optWarningsExplicit = dtb__623; f_CliOpts_optDenyExplicit = dtb__624; f_CliOpts_optMaxErrors = dtb__625; f_CliOpts_optContinueOnError = dtb__626; f_CliOpts_optSarifItems = dtb__627; f_CliOpts_optRelease = dtb__628; f_CliOpts_optShowCascade = dtb__629; f_CliOpts_optWithSources = dtb__630; f_CliOpts_optFailFast = dtb__631; f_CliOpts_optTarget = dtb__632; f_CliOpts_optWasmOpt = dtb__633; f_CliOpts_optOptLevel = dtb__634; f_CliOpts_optExplain = dtb__635; f_CliOpts_optFix = dtb__636; f_CliOpts_optCheckScopes = dtb__637; f_CliOpts_optCheckRules = dtb__638; f_CliOpts_optObsSample = dtb__639 } -> dtb__619
  | _ -> failwith "DT: impossible branch"
))

# 83 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__640; f_CliOpts_optDiagLang = dtb__641; f_CliOpts_optLangExplicit = dtb__642; f_CliOpts_optDenyWarnings = dtb__643; f_CliOpts_optShowWarnings = dtb__644; f_CliOpts_optFormatExplicit = dtb__645; f_CliOpts_optWarningsExplicit = dtb__646; f_CliOpts_optDenyExplicit = dtb__647; f_CliOpts_optMaxErrors = dtb__648; f_CliOpts_optContinueOnError = dtb__649; f_CliOpts_optSarifItems = dtb__650; f_CliOpts_optRelease = dtb__651; f_CliOpts_optShowCascade = dtb__652; f_CliOpts_optWithSources = dtb__653; f_CliOpts_optFailFast = dtb__654; f_CliOpts_optTarget = dtb__655; f_CliOpts_optWasmOpt = dtb__656; f_CliOpts_optOptLevel = dtb__657; f_CliOpts_optExplain = dtb__658; f_CliOpts_optFix = dtb__659; f_CliOpts_optCheckScopes = dtb__660; f_CliOpts_optCheckRules = dtb__661; f_CliOpts_optObsSample = dtb__662 } -> dtb__643
  | _ -> failwith "DT: impossible branch"
))

# 84 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__663; f_CliOpts_optDiagLang = dtb__664; f_CliOpts_optLangExplicit = dtb__665; f_CliOpts_optDenyWarnings = dtb__666; f_CliOpts_optShowWarnings = dtb__667; f_CliOpts_optFormatExplicit = dtb__668; f_CliOpts_optWarningsExplicit = dtb__669; f_CliOpts_optDenyExplicit = dtb__670; f_CliOpts_optMaxErrors = dtb__671; f_CliOpts_optContinueOnError = dtb__672; f_CliOpts_optSarifItems = dtb__673; f_CliOpts_optRelease = dtb__674; f_CliOpts_optShowCascade = dtb__675; f_CliOpts_optWithSources = dtb__676; f_CliOpts_optFailFast = dtb__677; f_CliOpts_optTarget = dtb__678; f_CliOpts_optWasmOpt = dtb__679; f_CliOpts_optOptLevel = dtb__680; f_CliOpts_optExplain = dtb__681; f_CliOpts_optFix = dtb__682; f_CliOpts_optCheckScopes = dtb__683; f_CliOpts_optCheckRules = dtb__684; f_CliOpts_optObsSample = dtb__685 } -> dtb__667
  | _ -> failwith "DT: impossible branch"
))

# 85 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__686; f_CliOpts_optDiagLang = dtb__687; f_CliOpts_optLangExplicit = dtb__688; f_CliOpts_optDenyWarnings = dtb__689; f_CliOpts_optShowWarnings = dtb__690; f_CliOpts_optFormatExplicit = dtb__691; f_CliOpts_optWarningsExplicit = dtb__692; f_CliOpts_optDenyExplicit = dtb__693; f_CliOpts_optMaxErrors = dtb__694; f_CliOpts_optContinueOnError = dtb__695; f_CliOpts_optSarifItems = dtb__696; f_CliOpts_optRelease = dtb__697; f_CliOpts_optShowCascade = dtb__698; f_CliOpts_optWithSources = dtb__699; f_CliOpts_optFailFast = dtb__700; f_CliOpts_optTarget = dtb__701; f_CliOpts_optWasmOpt = dtb__702; f_CliOpts_optOptLevel = dtb__703; f_CliOpts_optExplain = dtb__704; f_CliOpts_optFix = dtb__705; f_CliOpts_optCheckScopes = dtb__706; f_CliOpts_optCheckRules = dtb__707; f_CliOpts_optObsSample = dtb__708 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__709; f_CliOpts_optDiagLang = dtb__710; f_CliOpts_optLangExplicit = dtb__711; f_CliOpts_optDenyWarnings = dtb__712; f_CliOpts_optShowWarnings = dtb__713; f_CliOpts_optFormatExplicit = dtb__714; f_CliOpts_optWarningsExplicit = dtb__715; f_CliOpts_optDenyExplicit = dtb__716; f_CliOpts_optMaxErrors = dtb__717; f_CliOpts_optContinueOnError = dtb__718; f_CliOpts_optSarifItems = dtb__719; f_CliOpts_optRelease = dtb__720; f_CliOpts_optShowCascade = dtb__721; f_CliOpts_optWithSources = dtb__722; f_CliOpts_optFailFast = dtb__723; f_CliOpts_optTarget = dtb__724; f_CliOpts_optWasmOpt = dtb__725; f_CliOpts_optOptLevel = dtb__726; f_CliOpts_optExplain = dtb__727; f_CliOpts_optFix = dtb__728; f_CliOpts_optCheckScopes = dtb__729; f_CliOpts_optCheckRules = dtb__730; f_CliOpts_optObsSample = dtb__731 } -> dtb__715
  | _ -> failwith "DT: impossible branch"
))

# 87 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__732; f_CliOpts_optDiagLang = dtb__733; f_CliOpts_optLangExplicit = dtb__734; f_CliOpts_optDenyWarnings = dtb__735; f_CliOpts_optShowWarnings = dtb__736; f_CliOpts_optFormatExplicit = dtb__737; f_CliOpts_optWarningsExplicit = dtb__738; f_CliOpts_optDenyExplicit = dtb__739; f_CliOpts_optMaxErrors = dtb__740; f_CliOpts_optContinueOnError = dtb__741; f_CliOpts_optSarifItems = dtb__742; f_CliOpts_optRelease = dtb__743; f_CliOpts_optShowCascade = dtb__744; f_CliOpts_optWithSources = dtb__745; f_CliOpts_optFailFast = dtb__746; f_CliOpts_optTarget = dtb__747; f_CliOpts_optWasmOpt = dtb__748; f_CliOpts_optOptLevel = dtb__749; f_CliOpts_optExplain = dtb__750; f_CliOpts_optFix = dtb__751; f_CliOpts_optCheckScopes = dtb__752; f_CliOpts_optCheckRules = dtb__753; f_CliOpts_optObsSample = dtb__754 } -> dtb__739
  | _ -> failwith "DT: impossible branch"
))

# 88 "app/Vunac/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__755; f_CliOpts_optDiagLang = dtb__756; f_CliOpts_optLangExplicit = dtb__757; f_CliOpts_optDenyWarnings = dtb__758; f_CliOpts_optShowWarnings = dtb__759; f_CliOpts_optFormatExplicit = dtb__760; f_CliOpts_optWarningsExplicit = dtb__761; f_CliOpts_optDenyExplicit = dtb__762; f_CliOpts_optMaxErrors = dtb__763; f_CliOpts_optContinueOnError = dtb__764; f_CliOpts_optSarifItems = dtb__765; f_CliOpts_optRelease = dtb__766; f_CliOpts_optShowCascade = dtb__767; f_CliOpts_optWithSources = dtb__768; f_CliOpts_optFailFast = dtb__769; f_CliOpts_optTarget = dtb__770; f_CliOpts_optWasmOpt = dtb__771; f_CliOpts_optOptLevel = dtb__772; f_CliOpts_optExplain = dtb__773; f_CliOpts_optFix = dtb__774; f_CliOpts_optCheckScopes = dtb__775; f_CliOpts_optCheckRules = dtb__776; f_CliOpts_optObsSample = dtb__777 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))

# 89 "app/Vunac/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__778; f_CliOpts_optDiagLang = dtb__779; f_CliOpts_optLangExplicit = dtb__780; f_CliOpts_optDenyWarnings = dtb__781; f_CliOpts_optShowWarnings = dtb__782; f_CliOpts_optFormatExplicit = dtb__783; f_CliOpts_optWarningsExplicit = dtb__784; f_CliOpts_optDenyExplicit = dtb__785; f_CliOpts_optMaxErrors = dtb__786; f_CliOpts_optContinueOnError = dtb__787; f_CliOpts_optSarifItems = dtb__788; f_CliOpts_optRelease = dtb__789; f_CliOpts_optShowCascade = dtb__790; f_CliOpts_optWithSources = dtb__791; f_CliOpts_optFailFast = dtb__792; f_CliOpts_optTarget = dtb__793; f_CliOpts_optWasmOpt = dtb__794; f_CliOpts_optOptLevel = dtb__795; f_CliOpts_optExplain = dtb__796; f_CliOpts_optFix = dtb__797; f_CliOpts_optCheckScopes = dtb__798; f_CliOpts_optCheckRules = dtb__799; f_CliOpts_optObsSample = dtb__800 } -> dtb__787
  | _ -> failwith "DT: impossible branch"
))

# 90 "app/Vunac/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__801; f_CliOpts_optDiagLang = dtb__802; f_CliOpts_optLangExplicit = dtb__803; f_CliOpts_optDenyWarnings = dtb__804; f_CliOpts_optShowWarnings = dtb__805; f_CliOpts_optFormatExplicit = dtb__806; f_CliOpts_optWarningsExplicit = dtb__807; f_CliOpts_optDenyExplicit = dtb__808; f_CliOpts_optMaxErrors = dtb__809; f_CliOpts_optContinueOnError = dtb__810; f_CliOpts_optSarifItems = dtb__811; f_CliOpts_optRelease = dtb__812; f_CliOpts_optShowCascade = dtb__813; f_CliOpts_optWithSources = dtb__814; f_CliOpts_optFailFast = dtb__815; f_CliOpts_optTarget = dtb__816; f_CliOpts_optWasmOpt = dtb__817; f_CliOpts_optOptLevel = dtb__818; f_CliOpts_optExplain = dtb__819; f_CliOpts_optFix = dtb__820; f_CliOpts_optCheckScopes = dtb__821; f_CliOpts_optCheckRules = dtb__822; f_CliOpts_optObsSample = dtb__823 } -> dtb__811
  | _ -> failwith "DT: impossible branch"
))

# 91 "app/Vunac/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__824; f_CliOpts_optDiagLang = dtb__825; f_CliOpts_optLangExplicit = dtb__826; f_CliOpts_optDenyWarnings = dtb__827; f_CliOpts_optShowWarnings = dtb__828; f_CliOpts_optFormatExplicit = dtb__829; f_CliOpts_optWarningsExplicit = dtb__830; f_CliOpts_optDenyExplicit = dtb__831; f_CliOpts_optMaxErrors = dtb__832; f_CliOpts_optContinueOnError = dtb__833; f_CliOpts_optSarifItems = dtb__834; f_CliOpts_optRelease = dtb__835; f_CliOpts_optShowCascade = dtb__836; f_CliOpts_optWithSources = dtb__837; f_CliOpts_optFailFast = dtb__838; f_CliOpts_optTarget = dtb__839; f_CliOpts_optWasmOpt = dtb__840; f_CliOpts_optOptLevel = dtb__841; f_CliOpts_optExplain = dtb__842; f_CliOpts_optFix = dtb__843; f_CliOpts_optCheckScopes = dtb__844; f_CliOpts_optCheckRules = dtb__845; f_CliOpts_optObsSample = dtb__846 } -> dtb__835
  | _ -> failwith "DT: impossible branch"
))

# 92 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__847; f_CliOpts_optDiagLang = dtb__848; f_CliOpts_optLangExplicit = dtb__849; f_CliOpts_optDenyWarnings = dtb__850; f_CliOpts_optShowWarnings = dtb__851; f_CliOpts_optFormatExplicit = dtb__852; f_CliOpts_optWarningsExplicit = dtb__853; f_CliOpts_optDenyExplicit = dtb__854; f_CliOpts_optMaxErrors = dtb__855; f_CliOpts_optContinueOnError = dtb__856; f_CliOpts_optSarifItems = dtb__857; f_CliOpts_optRelease = dtb__858; f_CliOpts_optShowCascade = dtb__859; f_CliOpts_optWithSources = dtb__860; f_CliOpts_optFailFast = dtb__861; f_CliOpts_optTarget = dtb__862; f_CliOpts_optWasmOpt = dtb__863; f_CliOpts_optOptLevel = dtb__864; f_CliOpts_optExplain = dtb__865; f_CliOpts_optFix = dtb__866; f_CliOpts_optCheckScopes = dtb__867; f_CliOpts_optCheckRules = dtb__868; f_CliOpts_optObsSample = dtb__869 } -> dtb__859
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__870; f_CliOpts_optDiagLang = dtb__871; f_CliOpts_optLangExplicit = dtb__872; f_CliOpts_optDenyWarnings = dtb__873; f_CliOpts_optShowWarnings = dtb__874; f_CliOpts_optFormatExplicit = dtb__875; f_CliOpts_optWarningsExplicit = dtb__876; f_CliOpts_optDenyExplicit = dtb__877; f_CliOpts_optMaxErrors = dtb__878; f_CliOpts_optContinueOnError = dtb__879; f_CliOpts_optSarifItems = dtb__880; f_CliOpts_optRelease = dtb__881; f_CliOpts_optShowCascade = dtb__882; f_CliOpts_optWithSources = dtb__883; f_CliOpts_optFailFast = dtb__884; f_CliOpts_optTarget = dtb__885; f_CliOpts_optWasmOpt = dtb__886; f_CliOpts_optOptLevel = dtb__887; f_CliOpts_optExplain = dtb__888; f_CliOpts_optFix = dtb__889; f_CliOpts_optCheckScopes = dtb__890; f_CliOpts_optCheckRules = dtb__891; f_CliOpts_optObsSample = dtb__892 } -> dtb__883
  | _ -> failwith "DT: impossible branch"
))

# 94 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__893; f_CliOpts_optDiagLang = dtb__894; f_CliOpts_optLangExplicit = dtb__895; f_CliOpts_optDenyWarnings = dtb__896; f_CliOpts_optShowWarnings = dtb__897; f_CliOpts_optFormatExplicit = dtb__898; f_CliOpts_optWarningsExplicit = dtb__899; f_CliOpts_optDenyExplicit = dtb__900; f_CliOpts_optMaxErrors = dtb__901; f_CliOpts_optContinueOnError = dtb__902; f_CliOpts_optSarifItems = dtb__903; f_CliOpts_optRelease = dtb__904; f_CliOpts_optShowCascade = dtb__905; f_CliOpts_optWithSources = dtb__906; f_CliOpts_optFailFast = dtb__907; f_CliOpts_optTarget = dtb__908; f_CliOpts_optWasmOpt = dtb__909; f_CliOpts_optOptLevel = dtb__910; f_CliOpts_optExplain = dtb__911; f_CliOpts_optFix = dtb__912; f_CliOpts_optCheckScopes = dtb__913; f_CliOpts_optCheckRules = dtb__914; f_CliOpts_optObsSample = dtb__915 } -> dtb__907
  | _ -> failwith "DT: impossible branch"
))

# 95 "app/Vunac/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__916; f_CliOpts_optDiagLang = dtb__917; f_CliOpts_optLangExplicit = dtb__918; f_CliOpts_optDenyWarnings = dtb__919; f_CliOpts_optShowWarnings = dtb__920; f_CliOpts_optFormatExplicit = dtb__921; f_CliOpts_optWarningsExplicit = dtb__922; f_CliOpts_optDenyExplicit = dtb__923; f_CliOpts_optMaxErrors = dtb__924; f_CliOpts_optContinueOnError = dtb__925; f_CliOpts_optSarifItems = dtb__926; f_CliOpts_optRelease = dtb__927; f_CliOpts_optShowCascade = dtb__928; f_CliOpts_optWithSources = dtb__929; f_CliOpts_optFailFast = dtb__930; f_CliOpts_optTarget = dtb__931; f_CliOpts_optWasmOpt = dtb__932; f_CliOpts_optOptLevel = dtb__933; f_CliOpts_optExplain = dtb__934; f_CliOpts_optFix = dtb__935; f_CliOpts_optCheckScopes = dtb__936; f_CliOpts_optCheckRules = dtb__937; f_CliOpts_optObsSample = dtb__938 } -> dtb__931
  | _ -> failwith "DT: impossible branch"
))

# 96 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__939; f_CliOpts_optDiagLang = dtb__940; f_CliOpts_optLangExplicit = dtb__941; f_CliOpts_optDenyWarnings = dtb__942; f_CliOpts_optShowWarnings = dtb__943; f_CliOpts_optFormatExplicit = dtb__944; f_CliOpts_optWarningsExplicit = dtb__945; f_CliOpts_optDenyExplicit = dtb__946; f_CliOpts_optMaxErrors = dtb__947; f_CliOpts_optContinueOnError = dtb__948; f_CliOpts_optSarifItems = dtb__949; f_CliOpts_optRelease = dtb__950; f_CliOpts_optShowCascade = dtb__951; f_CliOpts_optWithSources = dtb__952; f_CliOpts_optFailFast = dtb__953; f_CliOpts_optTarget = dtb__954; f_CliOpts_optWasmOpt = dtb__955; f_CliOpts_optOptLevel = dtb__956; f_CliOpts_optExplain = dtb__957; f_CliOpts_optFix = dtb__958; f_CliOpts_optCheckScopes = dtb__959; f_CliOpts_optCheckRules = dtb__960; f_CliOpts_optObsSample = dtb__961 } -> dtb__955
  | _ -> failwith "DT: impossible branch"
))

# 98 "app/Vunac/Driver/CompilerCli.vuna"
let v_optOptLevel = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__962; f_CliOpts_optDiagLang = dtb__963; f_CliOpts_optLangExplicit = dtb__964; f_CliOpts_optDenyWarnings = dtb__965; f_CliOpts_optShowWarnings = dtb__966; f_CliOpts_optFormatExplicit = dtb__967; f_CliOpts_optWarningsExplicit = dtb__968; f_CliOpts_optDenyExplicit = dtb__969; f_CliOpts_optMaxErrors = dtb__970; f_CliOpts_optContinueOnError = dtb__971; f_CliOpts_optSarifItems = dtb__972; f_CliOpts_optRelease = dtb__973; f_CliOpts_optShowCascade = dtb__974; f_CliOpts_optWithSources = dtb__975; f_CliOpts_optFailFast = dtb__976; f_CliOpts_optTarget = dtb__977; f_CliOpts_optWasmOpt = dtb__978; f_CliOpts_optOptLevel = dtb__979; f_CliOpts_optExplain = dtb__980; f_CliOpts_optFix = dtb__981; f_CliOpts_optCheckScopes = dtb__982; f_CliOpts_optCheckRules = dtb__983; f_CliOpts_optObsSample = dtb__984 } -> dtb__979
  | _ -> failwith "DT: impossible branch"
))

# 99 "app/Vunac/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__985; f_CliOpts_optDiagLang = dtb__986; f_CliOpts_optLangExplicit = dtb__987; f_CliOpts_optDenyWarnings = dtb__988; f_CliOpts_optShowWarnings = dtb__989; f_CliOpts_optFormatExplicit = dtb__990; f_CliOpts_optWarningsExplicit = dtb__991; f_CliOpts_optDenyExplicit = dtb__992; f_CliOpts_optMaxErrors = dtb__993; f_CliOpts_optContinueOnError = dtb__994; f_CliOpts_optSarifItems = dtb__995; f_CliOpts_optRelease = dtb__996; f_CliOpts_optShowCascade = dtb__997; f_CliOpts_optWithSources = dtb__998; f_CliOpts_optFailFast = dtb__999; f_CliOpts_optTarget = dtb__1000; f_CliOpts_optWasmOpt = dtb__1001; f_CliOpts_optOptLevel = dtb__1002; f_CliOpts_optExplain = dtb__1003; f_CliOpts_optFix = dtb__1004; f_CliOpts_optCheckScopes = dtb__1005; f_CliOpts_optCheckRules = dtb__1006; f_CliOpts_optObsSample = dtb__1007 } -> dtb__1003
  | _ -> failwith "DT: impossible branch"
))

# 101 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1008; f_CliOpts_optDiagLang = dtb__1009; f_CliOpts_optLangExplicit = dtb__1010; f_CliOpts_optDenyWarnings = dtb__1011; f_CliOpts_optShowWarnings = dtb__1012; f_CliOpts_optFormatExplicit = dtb__1013; f_CliOpts_optWarningsExplicit = dtb__1014; f_CliOpts_optDenyExplicit = dtb__1015; f_CliOpts_optMaxErrors = dtb__1016; f_CliOpts_optContinueOnError = dtb__1017; f_CliOpts_optSarifItems = dtb__1018; f_CliOpts_optRelease = dtb__1019; f_CliOpts_optShowCascade = dtb__1020; f_CliOpts_optWithSources = dtb__1021; f_CliOpts_optFailFast = dtb__1022; f_CliOpts_optTarget = dtb__1023; f_CliOpts_optWasmOpt = dtb__1024; f_CliOpts_optOptLevel = dtb__1025; f_CliOpts_optExplain = dtb__1026; f_CliOpts_optFix = dtb__1027; f_CliOpts_optCheckScopes = dtb__1028; f_CliOpts_optCheckRules = dtb__1029; f_CliOpts_optObsSample = dtb__1030 } -> dtb__1027
  | _ -> failwith "DT: impossible branch"
))

# 103 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1031; f_CliOpts_optDiagLang = dtb__1032; f_CliOpts_optLangExplicit = dtb__1033; f_CliOpts_optDenyWarnings = dtb__1034; f_CliOpts_optShowWarnings = dtb__1035; f_CliOpts_optFormatExplicit = dtb__1036; f_CliOpts_optWarningsExplicit = dtb__1037; f_CliOpts_optDenyExplicit = dtb__1038; f_CliOpts_optMaxErrors = dtb__1039; f_CliOpts_optContinueOnError = dtb__1040; f_CliOpts_optSarifItems = dtb__1041; f_CliOpts_optRelease = dtb__1042; f_CliOpts_optShowCascade = dtb__1043; f_CliOpts_optWithSources = dtb__1044; f_CliOpts_optFailFast = dtb__1045; f_CliOpts_optTarget = dtb__1046; f_CliOpts_optWasmOpt = dtb__1047; f_CliOpts_optOptLevel = dtb__1048; f_CliOpts_optExplain = dtb__1049; f_CliOpts_optFix = dtb__1050; f_CliOpts_optCheckScopes = dtb__1051; f_CliOpts_optCheckRules = dtb__1052; f_CliOpts_optObsSample = dtb__1053 } -> dtb__1051
  | _ -> failwith "DT: impossible branch"
))

# 105 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckRules = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1054; f_CliOpts_optDiagLang = dtb__1055; f_CliOpts_optLangExplicit = dtb__1056; f_CliOpts_optDenyWarnings = dtb__1057; f_CliOpts_optShowWarnings = dtb__1058; f_CliOpts_optFormatExplicit = dtb__1059; f_CliOpts_optWarningsExplicit = dtb__1060; f_CliOpts_optDenyExplicit = dtb__1061; f_CliOpts_optMaxErrors = dtb__1062; f_CliOpts_optContinueOnError = dtb__1063; f_CliOpts_optSarifItems = dtb__1064; f_CliOpts_optRelease = dtb__1065; f_CliOpts_optShowCascade = dtb__1066; f_CliOpts_optWithSources = dtb__1067; f_CliOpts_optFailFast = dtb__1068; f_CliOpts_optTarget = dtb__1069; f_CliOpts_optWasmOpt = dtb__1070; f_CliOpts_optOptLevel = dtb__1071; f_CliOpts_optExplain = dtb__1072; f_CliOpts_optFix = dtb__1073; f_CliOpts_optCheckScopes = dtb__1074; f_CliOpts_optCheckRules = dtb__1075; f_CliOpts_optObsSample = dtb__1076 } -> dtb__1075
  | _ -> failwith "DT: impossible branch"
))

# 107 "app/Vunac/Driver/CompilerCli.vuna"
let v_optObsSample = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1077; f_CliOpts_optDiagLang = dtb__1078; f_CliOpts_optLangExplicit = dtb__1079; f_CliOpts_optDenyWarnings = dtb__1080; f_CliOpts_optShowWarnings = dtb__1081; f_CliOpts_optFormatExplicit = dtb__1082; f_CliOpts_optWarningsExplicit = dtb__1083; f_CliOpts_optDenyExplicit = dtb__1084; f_CliOpts_optMaxErrors = dtb__1085; f_CliOpts_optContinueOnError = dtb__1086; f_CliOpts_optSarifItems = dtb__1087; f_CliOpts_optRelease = dtb__1088; f_CliOpts_optShowCascade = dtb__1089; f_CliOpts_optWithSources = dtb__1090; f_CliOpts_optFailFast = dtb__1091; f_CliOpts_optTarget = dtb__1092; f_CliOpts_optWasmOpt = dtb__1093; f_CliOpts_optOptLevel = dtb__1094; f_CliOpts_optExplain = dtb__1095; f_CliOpts_optFix = dtb__1096; f_CliOpts_optCheckScopes = dtb__1097; f_CliOpts_optCheckRules = dtb__1098; f_CliOpts_optObsSample = dtb__1099 } -> dtb__1099
  | _ -> failwith "DT: impossible branch"
))

# 1188 "app/Vunac/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1100; f_RangeEdit_reEnd = dtb__1101; f_RangeEdit_reText = dtb__1102 } -> dtb__1100
  | _ -> failwith "DT: impossible branch"
))

# 1189 "app/Vunac/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1103; f_RangeEdit_reEnd = dtb__1104; f_RangeEdit_reText = dtb__1105 } -> dtb__1104
  | _ -> failwith "DT: impossible branch"
))

# 1190 "app/Vunac/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1106; f_RangeEdit_reEnd = dtb__1107; f_RangeEdit_reText = dtb__1108 } -> dtb__1108
  | _ -> failwith "DT: impossible branch"
))

# 1303 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1109; f_PreparedFix_pfText = dtb__1110; f_PreparedFix_pfCount = dtb__1111 } -> dtb__1109
  | _ -> failwith "DT: impossible branch"
))

# 1304 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1112; f_PreparedFix_pfText = dtb__1113; f_PreparedFix_pfCount = dtb__1114 } -> dtb__1113
  | _ -> failwith "DT: impossible branch"
))

# 1305 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1115; f_PreparedFix_pfText = dtb__1116; f_PreparedFix_pfCount = dtb__1117 } -> dtb__1117
  | _ -> failwith "DT: impossible branch"
))
