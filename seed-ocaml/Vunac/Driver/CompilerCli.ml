open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic Core.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optOptLevel : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe; f_CliOpts_optCheckRules : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 51 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--opt N] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] [--opt N] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--opt N] [--out DIR] [--package NAME] [--entry FILE] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --opt N                vuna \228\190\167 IR \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 2\239\188\155O2 = \230\151\162\230\156\137\233\147\190\239\188\137\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 71 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 109 "app/Vunac/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 113 "app/Vunac/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 117 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 121 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 128 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 132 "app/Vunac/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 136 "app/Vunac/Driver/CompilerCli.vuna"
let v_markOptLevel = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optOptLevel = n })

# 140 "app/Vunac/Driver/CompilerCli.vuna"
let v_cliOptLevel = (fun (o : t_CliOpts) -> (match (Vuna_dIr_dPassTable.v_optLevelOfInt (o).f_CliOpts_optOptLevel) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> dtb__1
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dPassTable.C_OptLevel_Opt2
  | _ -> failwith "DT: impossible branch"
))

# 147 "app/Vunac/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (o).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes; f_CliOpts_optCheckRules = (o).f_CliOpts_optCheckRules })

# 175 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (o).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes; f_CliOpts_optCheckRules = (o).f_CliOpts_optCheckRules })

# 202 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u20 : t_CliOpts) (dtb_u_u21 : int Core.t_Eff) -> (Obj.repr ((fun dtb_u_u26 -> (let dtb_u_u27 = Obj.obj (dtb_u_u21) in (let dtb_u_u29 = (dtb_u_u27 dtb_u_u26) in (let dtb_u_u31 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u20 } in dtb_u_u31)))))))

# 202 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int Core.t_Eff) _u_ueffTok -> (let dtb_u_u27 = Obj.obj (m) in (let dtb_u_u29 = (dtb_u_u27 _u_ueffTok) in (let dtb_u_u31 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u29; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u31))))

# 208 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
  | _ -> 0
)))

# 244 "app/Vunac/Driver/CompilerCli.vuna"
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
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (mc1).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain; f_CliOpts_optFix = (mc1).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (mc1).f_CliOpts_optCheckScopes; f_CliOpts_optCheckRules = (man).Frontend_dManifest.f_Manifest_manifestCheckRules }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 241 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 310 "app/Vunac/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 318 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__10, ((v_takeDiagsGo (mc0 - 1)) dtb__11))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 314 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 335 "app/Vunac/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 327 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (v_isErrorDiag dtb__12) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__13) else (Core.C_List__x58__x58_ (dtb__12, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__13)))) else (Core.C_List__x58__x58_ (dtb__12, ((v_takeErrorDiagsGo mc0) dtb__13))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 323 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 342 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (if (if (dtb__14 = "--deny-warnings") then true else (dtb__14 = "--warnings")) then true else (dtb__14 = "-W")) then (v_stripDenyWarnings dtb__15) else (Core.C_List__x58__x58_ (dtb__14, (v_stripDenyWarnings dtb__15))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 351 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (dtb__16 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__17))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 356 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--show-cascade") then true else (v_hasShowCascade dtb__19))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 360 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--show-cascade") then (v_stripShowCascade dtb__21) else (Core.C_List__x58__x58_ (dtb__20, (v_stripShowCascade dtb__21))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 365 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--with-sources") then true else (v_hasWithSources dtb__23))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 369 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--fail-fast") then true else (v_hasFailFast dtb__25))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 373 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (dtb__26 = "--fail-fast") then (v_stripFailFast dtb__27) else (Core.C_List__x58__x58_ (dtb__26, (v_stripFailFast dtb__27))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 378 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (dtb__28 = "--with-sources") then (v_stripWithSources dtb__29) else (Core.C_List__x58__x58_ (dtb__28, (v_stripWithSources dtb__29))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 397 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (mc0 = dtb__30) then true else ((v_memStr mc0) dtb__31))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 388 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> ((v_labelFiles dtb__33) (match (dtb__32).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (if (if ((dtb__34).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__34).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (Core.C_List__x58__x58_ ((dtb__34).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 384 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> ((v_collectLabelFiles dtb__36) ((v_labelFiles (dtb__35).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 402 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (((v_lastSlashGo dtb__38) (mc1 + 1)) (if (dtb__37 = 47) then mc1 else mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 406 "app/Vunac/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (Core.dtp_unpack s)) 0) (0 - 1)))

# 409 "app/Vunac/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 415 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 428 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (if (dtb__39 = 47) then (((v_splitSlashGo dtb__40) Core.C_List_Nil) (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__40) (Core.C_List__x58__x58_ (dtb__39, mc1))) mc2))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 425 "app/Vunac/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (Core.dtp_unpack s)) Core.C_List_Nil) Core.C_List_Nil))

# 436 "app/Vunac/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 450 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u122 : string) (dtb_u_u125 : int) (dtb_u_u126 : string) -> (if (dtb_u_u125 <= 0) then (let dtb_u_u128 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun dtb_u_u129 -> dtb_u_u128)))) else (let dtb_u_u130 = (if (dtb_u_u126 = "/") then "/vuna.toml" else (dtb_u_u126 ^ "/vuna.toml")) in (Obj.repr ((fun dtb_u_u135 -> (let dtb_u_u138 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u122) dtb_u_u130) dtb_u_u135) in (if dtb_u_u138 then (let dtb_u_u146 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u122) dtb_u_u130) dtb_u_u135) in (let dtb_u_u147 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u130) dtb_u_u146) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u151) -> (match (dtb_u_u151).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u152) -> dtb_u_u152
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u153) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u149 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u126; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u147 } in dtb_u_u149))) else (if (if (dtb_u_u126 = "/") then true else (dtb_u_u126 = ".")) then (let dtb_u_u155 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u155) else ((((v_findPkgRootGo_u_udirect dtb_u_u122) (dtb_u_u125 - 1)) (v_dirOf dtb_u_u126)) dtb_u_u135))))))))))
# 450 "app/Vunac/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u128 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u128) else (let dtb_u_u130 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u138 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u130) _u_ueffTok) in (if dtb_u_u138 then (let dtb_u_u146 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u130) _u_ueffTok) in (let dtb_u_u147 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u130) dtb_u_u146) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u151) -> (match (dtb_u_u151).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u152) -> dtb_u_u152
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u153) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u149 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u147 } in dtb_u_u149))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u155 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u155) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 473 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u157 : string) (dtb_u_u158 : string) (dtb_u_u162 : string) -> (Obj.repr ((fun dtb_u_u167 -> (let dtb_u_u170 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u158) dtb_u_u162) dtb_u_u167) in (let dtb_u_u178 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u157) dtb_u_u170) dtb_u_u167) in (let dtb_u_u184 = Obj.obj ((if dtb_u_u178 then (Obj.repr ((fun dtb_u_u190 -> (let dtb_u_u193 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u157) dtb_u_u170) dtb_u_u190) in (let dtb_u_u195 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u193)) in dtb_u_u195))))) else (let dtb_u_u198 = "" in (Obj.repr ((fun dtb_u_u199 -> dtb_u_u198)))))) in (let dtb_u_u200 = (dtb_u_u184 dtb_u_u167) in (let dtb_u_u208 = ((((v_findPkgRootGo_u_udirect dtb_u_u157) 12) (v_dirOf dtb_u_u170)) dtb_u_u167) in (let dtb_u_u209 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u208) in (let dtb_u_u210 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u208) in (let dtb_u_u211 = (if (dtb_u_u209 = "") then dtb_u_u162 else ((v_stripPathPrefix dtb_u_u209) dtb_u_u170)) in (let dtb_u_u213 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u162; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u200; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u210; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u211); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u211 } in dtb_u_u213)))))))))))))

# 473 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u170 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u178 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u170) _u_ueffTok) in (let dtb_u_u184 = Obj.obj ((if dtb_u_u178 then (Obj.repr ((fun dtb_u_u190 -> (let dtb_u_u193 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u170) dtb_u_u190) in (let dtb_u_u195 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u193)) in dtb_u_u195))))) else (let dtb_u_u198 = "" in (Obj.repr ((fun dtb_u_u199 -> dtb_u_u198)))))) in (let dtb_u_u200 = (dtb_u_u184 _u_ueffTok) in (let dtb_u_u208 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u170)) _u_ueffTok) in (let dtb_u_u209 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u208) in (let dtb_u_u210 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u208) in (let dtb_u_u211 = (if (dtb_u_u209 = "") then file else ((v_stripPathPrefix dtb_u_u209) dtb_u_u170)) in (let dtb_u_u213 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u200; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u210; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u211); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u211 } in dtb_u_u213))))))))))

# 492 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u215 : string) (dtb_u_u216 : string) (dtb_u_u220 : string Core.t_List) -> (match dtb_u_u220 with
  | Core.C_List__x58__x58_ (dtb_u_u221, dtb_u_u222) -> (Obj.repr ((fun dtb_u_u227 -> (let dtb_u_u230 = ((((v_sourcePairsEff_u_udirect dtb_u_u215) dtb_u_u216) dtb_u_u222) dtb_u_u227) in (let dtb_u_u238 = ((((v_sourceRefEff_u_udirect dtb_u_u215) dtb_u_u216) dtb_u_u221) dtb_u_u227) in (let dtb_u_u240 = (Core.C_List__x58__x58_ (dtb_u_u238, dtb_u_u230)) in dtb_u_u240))))))
  | Core.C_List_Nil -> (let dtb_u_u243 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u244 -> dtb_u_u243))))
  | _ -> failwith "DT: impossible branch"
))
# 492 "app/Vunac/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u221, dtb_u_u222) -> (let dtb_u_u230 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u222) _u_ueffTok) in (let dtb_u_u238 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u221) _u_ueffTok) in (let dtb_u_u240 = (Core.C_List__x58__x58_ (dtb_u_u238, dtb_u_u230)) in dtb_u_u240)))
  | Core.C_List_Nil -> (let dtb_u_u243 = Core.C_List_Nil in dtb_u_u243)
  | _ -> failwith "DT: impossible branch"
))

# 218 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u245 : string) (dtb_u_u246 : string) (dtb_u_u247 : string) (dtb_u_u252 : int) (dtb_u_u253 : t_CliOpts) -> (let dtb_u_u254 = ((v_takeErrorDiags (dtb_u_u253).f_CliOpts_optMaxErrors) (dtb_u_u253).f_CliOpts_optSarifItems) in (if ((dtb_u_u253).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun dtb_u_u259 -> (let dtb_u_u262 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u246) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u254) ^ "\n")) dtb_u_u259) in (let dtb_u_u264 = dtb_u_u252 in dtb_u_u264))))) else (if ((dtb_u_u253).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u253).f_CliOpts_optWithSources then (Obj.repr ((fun dtb_u_u270 -> (let dtb_u_u273 = ((((v_sourcePairsEff_u_udirect dtb_u_u245) dtb_u_u247) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u254) Core.C_List_Nil))) dtb_u_u270) in (let dtb_u_u281 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u246) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u253).f_CliOpts_optDiagLang) dtb_u_u254) dtb_u_u273) ^ "\n")) dtb_u_u270) in (let dtb_u_u283 = dtb_u_u252 in dtb_u_u283)))))) else (Obj.repr ((fun dtb_u_u289 -> (let dtb_u_u292 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u246) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u253).f_CliOpts_optDiagLang) dtb_u_u254) ^ "\n")) dtb_u_u289) in (let dtb_u_u294 = dtb_u_u252 in dtb_u_u294)))))) else (let dtb_u_u297 = dtb_u_u252 in (Obj.repr ((fun dtb_u_u298 -> dtb_u_u297))))))))

# 218 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u254 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u262 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u254) ^ "\n")) _u_ueffTok) in (let dtb_u_u264 = code in dtb_u_u264)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u273 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u254) Core.C_List_Nil))) _u_ueffTok) in (let dtb_u_u281 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u254) dtb_u_u273) ^ "\n")) _u_ueffTok) in (let dtb_u_u283 = code in dtb_u_u283))) else (let dtb_u_u292 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u254) ^ "\n")) _u_ueffTok) in (let dtb_u_u294 = code in dtb_u_u294))) else (let dtb_u_u297 = code in dtb_u_u297)))))

# 500 "app/Vunac/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__72) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 507 "app/Vunac/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 510 "app/Vunac/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (Core.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (Core.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 520 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (if (dtb__73 = "--warnings") then true else (dtb__73 = "-W")) then true else (v_hasShowWarnings dtb__74))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 526 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (if (if (dtb__75 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__75)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__75)) then true else (v_hasFormatFlag dtb__76))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 539 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (dtb__77 = "--json") then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__77 = "--error-format") then (match dtb__78 with
  | Core.C_List__x58__x58_ (dtb__79, dtb__80) -> (((v_stripDiagFormatGo dtb__80) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__79)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__77) then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__77) - 15))) dtb__77)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__77) then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__77) - 17))) dtb__77)))) else (((v_stripDiagFormatGo dtb__78) (Core.C_List__x58__x58_ (dtb__77, mc1))) mc2)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 535 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string Core.t_List) -> (((v_stripDiagFormatGo args) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 591 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (if (dtb__81 >= 48) then (dtb__81 <= 57) else false) then ((((v_parseIntChars dtb__82) ((mc1 * 10) + (dtb__81 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | Core.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 587 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (Core.dtp_unpack s)) 0) 0) fallback))

# 599 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 610 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (dtb__83 = "--max-errors") then (match dtb__84 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (((v_stripMaxErrorsGo dtb__86) mc1) ((v_parseIntOr dtb__85) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__83) then (((v_stripMaxErrorsGo dtb__84) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__83) - 13))) dtb__83)) mc2)) else (((v_stripMaxErrorsGo dtb__84) (Core.C_List__x58__x58_ (dtb__83, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 606 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string Core.t_List) -> (((v_stripMaxErrorsGo args) Core.C_List_Nil) 20))

# 647 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u338 : string) (dtb_u_u341 : int) -> (Obj.repr ((fun dtb_u_u346 -> (let dtb_u_u349 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u338) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u346) in (let dtb_u_u351 = 0 in dtb_u_u351))))))

# 647 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u349 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u351 = 0 in dtb_u_u351)))

# 654 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (if (dtb__89 = "-h") then true else (dtb__89 = "--help")) then true else (v_anyHelp dtb__90))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 659 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u356 : string) (dtb_u_u359 : string) -> (Obj.repr ((fun dtb_u_u364 -> (let dtb_u_u367 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u356) (v_compilerUsage dtb_u_u359)) dtb_u_u364) in (let dtb_u_u369 = 0 in dtb_u_u369))))))

# 659 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u367 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u369 = 0 in dtb_u_u369)))

# 666 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u371 : string) (dtb_u_u374 : string) -> (Obj.repr ((fun dtb_u_u379 -> (let dtb_u_u382 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u371) (v_compilerUsage dtb_u_u374)) dtb_u_u379) in (let dtb_u_u384 = 2 in dtb_u_u384))))))

# 666 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u382 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u384 = 2 in dtb_u_u384)))

# 673 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u386 : string) (dtb_u_u389 : string) (dtb_u_u390 : string) -> (Obj.repr ((fun dtb_u_u395 -> (let dtb_u_u398 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u386) (String.concat "" ["error: unknown command "; dtb_u_u390; "\nrun "; dtb_u_u389; " help for the command list\n"])) dtb_u_u395) in (let dtb_u_u400 = 2 in dtb_u_u400))))))

# 673 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u398 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u400 = 2 in dtb_u_u400)))

# 679 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u402 : string) (dtb_u_u405 : string) (dtb_u_u406 : string) (dtb_u_u407 : string) -> (Obj.repr ((fun dtb_u_u412 -> (let dtb_u_u415 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u402) (String.concat "" ["error: "; dtb_u_u406; " has been removed; "; dtb_u_u407; "\n"])) dtb_u_u412) in (let dtb_u_u417 = 2 in dtb_u_u417))))))

# 679 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u415 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u417 = 2 in dtb_u_u417)))

# 686 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u419 : string) (dtb_u_u422 : string) (dtb_u_u423 : string) -> (match (Driver_dCliSupport.v_removedFlagHint dtb_u_u423) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u419) dtb_u_u422)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u424) -> (Obj.repr ((fun dtb_u_u429 -> (let dtb_u_u432 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u419) (String.concat "" ["error: "; dtb_u_u423; " has been removed; "; dtb_u_u424; "\n"])) dtb_u_u429) in (let dtb_u_u434 = 2 in dtb_u_u434)))))
  | _ -> failwith "DT: impossible branch"
))

# 686 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (Driver_dCliSupport.v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u424) -> (let dtb_u_u432 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u424; "\n"])) _u_ueffTok) in (let dtb_u_u434 = 2 in dtb_u_u434))
  | _ -> failwith "DT: impossible branch"
))

# 698 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u436 : string) (dtb_u_u439 : string) -> (Obj.repr ((fun dtb_u_u444 -> (let dtb_u_u447 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u436) dtb_u_u439) dtb_u_u444) in (let dtb_u_u449 = 1 in dtb_u_u449))))))

# 698 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u447 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u449 = 1 in dtb_u_u449)))

# 705 "app/Vunac/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 738 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (Core.C_List__x58__x58_ (d, Core.C_List_Nil))) })

# 714 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u454 : string) (dtb_u_u455 : string) (dtb_u_u459 : t_CliOpts) (dtb_u_u460 : string) (dtb_u_u461 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u463 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u459) dtb_u_u461) } in (Obj.repr ((fun dtb_u_u464 -> dtb_u_u463)))) else (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun dtb_u_u469 -> (let dtb_u_u472 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u454) (dtb_u_u459).f_CliOpts_optDiagLang) dtb_u_u461) dtb_u_u469) in (let dtb_u_u480 = (((v_printErrText_u_udirect dtb_u_u455) (dtb_u_u472 ^ "\n")) dtb_u_u469) in (let dtb_u_u482 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } in dtb_u_u482)))))) else (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u485 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u459) dtb_u_u461) } in (Obj.repr ((fun dtb_u_u486 -> dtb_u_u485)))) else (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun dtb_u_u491 -> (let dtb_u_u494 = (((v_printErrText_u_udirect dtb_u_u455) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u461) ^ "\n")) dtb_u_u491) in (let dtb_u_u496 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } in dtb_u_u496))))) else (Obj.repr ((fun dtb_u_u502 -> (let dtb_u_u505 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u454) dtb_u_u461) dtb_u_u502) in (let dtb_u_u513 = (((v_printErrText_u_udirect dtb_u_u455) (String.concat "" [(v_severityLabelOf dtb_u_u461); ": "; dtb_u_u460; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u461); dtb_u_u505; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u461).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u502) in (let dtb_u_u515 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } in dtb_u_u515)))))))))))

# 714 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u463 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u463) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u472 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u480 = (((v_printErrText_u_udirect nConsole) (dtb_u_u472 ^ "\n")) _u_ueffTok) in (let dtb_u_u482 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u482))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u485 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u485) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u494 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u496 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u496)) else (let dtb_u_u505 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u513 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u505; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u515 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u515))))))))

# 745 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u517 : string) (dtb_u_u518 : string) (dtb_u_u522 : t_CliOpts) (dtb_u_u523 : string) (dtb_u_u524 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match dtb_u_u524 with
  | Core.C_List__x58__x58_ (dtb_u_u525, dtb_u_u526) -> (Obj.repr ((fun dtb_u_u531 -> (let dtb_u_u534 = ((((((v_emitDiag_u_udirect dtb_u_u517) dtb_u_u518) dtb_u_u522) dtb_u_u523) dtb_u_u525) dtb_u_u531) in ((((((v_emitDiagSeq_u_udirect dtb_u_u517) dtb_u_u518) (B_dData_dTuple_dOps.v_secondOf dtb_u_u534)) dtb_u_u523) dtb_u_u526) dtb_u_u531)))))
  | Core.C_List_Nil -> (let dtb_u_u536 = dtb_u_u522 in (Obj.repr ((fun dtb_u_u537 -> dtb_u_u536))))
  | _ -> failwith "DT: impossible branch"
))
# 745 "app/Vunac/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u525, dtb_u_u526) -> (let dtb_u_u534 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u525) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u534)) mc1) dtb_u_u526) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u536 = mc0 in dtb_u_u536)
  | _ -> failwith "DT: impossible branch"
))

# 742 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 742 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 752 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u546 : string) (dtb_u_u547 : string) (dtb_u_u551 : t_CliOpts) (dtb_u_u552 : string) (dtb_u_u553 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u553).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> (((((v_emitDiag dtb_u_u546) dtb_u_u547) dtb_u_u551) dtb_u_u552) dtb_u_u553)
  | _ -> (let dtb_u_u554 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u551)) (Core.C_List__x58__x58_ (dtb_u_u553, ((v_visibleDiags dtb_u_u551) (dtb_u_u553).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun dtb_u_u559 -> (let dtb_u_u562 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u546) dtb_u_u547) dtb_u_u551) dtb_u_u552) dtb_u_u554) dtb_u_u559) in (let dtb_u_u564 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u553); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u562 } in dtb_u_u564))))))
))

# 752 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u554 = ((v_takeErrorDiags (v_maxErrorsOf o)) (Core.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u562 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u554) _u_ueffTok) in (let dtb_u_u564 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u562 } in dtb_u_u564)))
))

# 764 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 764 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 768 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 768 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 772 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u577 : string) (dtb_u_u578 : string) (dtb_u_u582 : t_CliOpts) (dtb_u_u583 : string) (dtb_u_u584 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (let dtb_u_u585 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u582)) ((v_visibleDiags dtb_u_u582) dtb_u_u584)) in (Obj.repr ((fun dtb_u_u590 -> (let dtb_u_u593 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u577) dtb_u_u578) dtb_u_u582) dtb_u_u583) dtb_u_u585) dtb_u_u590) in (let dtb_u_u595 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u593 } in dtb_u_u595)))))))

# 772 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (let dtb_u_u585 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u593 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u585) _u_ueffTok) in (let dtb_u_u595 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u593 } in dtb_u_u595))))

# 780 "app/Vunac/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> dtb__122
  | _ -> failwith "DT: impossible branch"
))

# 787 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 787 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 802 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u603 : string) (dtb_u_u604 : string) (dtb_u_u608 : string) (dtb_u_u609 : string) -> (Obj.repr ((fun dtb_u_u614 -> (let dtb_u_u617 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u603) dtb_u_u604) dtb_u_u609) dtb_u_u614) in (match dtb_u_u617 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u618) -> (let dtb_u_u620 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u618)) in dtb_u_u620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u622) -> (let dtb_u_u630 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u603) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u622)) dtb_u_u614) in (if dtb_u_u630 then (let dtb_u_u632 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u622)) in dtb_u_u632) else (let dtb_u_u635 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u608; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u622); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u635)))
  | _ -> failwith "DT: impossible branch"
))))))

# 802 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u617 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u617 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u618) -> (let dtb_u_u620 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u618)) in dtb_u_u620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u622) -> (let dtb_u_u630 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u622)) _u_ueffTok) in (if dtb_u_u630 then (let dtb_u_u632 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u622)) in dtb_u_u632) else (let dtb_u_u635 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u622); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u635)))
  | _ -> failwith "DT: impossible branch"
)))

# 791 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u637 : string) (dtb_u_u638 : string) (dtb_u_u642 : string) (dtb_u_u643 : string) -> (Obj.repr ((fun dtb_u_u648 -> (let dtb_u_u651 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u637) dtb_u_u643) dtb_u_u648) in (if dtb_u_u651 then (let dtb_u_u659 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u637) dtb_u_u643) dtb_u_u648) in (if dtb_u_u659 then (((((v_executablePackageAt_u_udirect dtb_u_u637) dtb_u_u638) dtb_u_u642) dtb_u_u643) dtb_u_u648) else (let dtb_u_u661 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u642; ": expected a package directory, not a file: "; dtb_u_u643])) in dtb_u_u661))) else (let dtb_u_u664 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u643)) in dtb_u_u664)))))))

# 791 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u651 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u651 then (let dtb_u_u659 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u659 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u661 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u661))) else (let dtb_u_u664 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u664))))

# 851 "app/Vunac/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 873 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u671 : string) (dtb_u_u678 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u679 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u680 : string) (dtb_u_u681 : bool) (dtb_u_u682 : string) (dtb_u_u683 : string) -> (if (dtb_u_u683 = "ocaml") then (Obj.repr ((fun dtb_u_u688 -> (let dtb_u_u691 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u670) dtb_u_u671) dtb_u_u679) dtb_u_u680) dtb_u_u681) dtb_u_u682) dtb_u_u688) in (let dtb_u_u693 = (match dtb_u_u691 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u695) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u695))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u696) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u696) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u693))))) else (((((((((Driver_dTarget.v_compileBackendWith dtb_u_u667) dtb_u_u670) dtb_u_u671) dtb_u_u678) dtb_u_u679) dtb_u_u683) dtb_u_u680) dtb_u_u681) dtb_u_u682)))

# 873 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u691 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u693 = (match dtb_u_u691 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u695) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u695))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u696) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u696) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u693)) else ((((((((((Driver_dTarget.v_compileBackendWith_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) _u_ueffTok)))

# 970 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> ((B_dData_dList.v_append (if (dtb__137).Driver_dCompile.f_CheckScopes_csLib then (Core.C_List__x58__x58_ ("--lib", Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__137).Driver_dCompile.f_CheckScopes_csApp then (Core.C_List__x58__x58_ ("--app", Core.C_List_Nil)) else Core.C_List_Nil)) (if (dtb__137).Driver_dCompile.f_CheckScopes_csTests then (Core.C_List__x58__x58_ ("--tests", Core.C_List_Nil)) else Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 977 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("--release", Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ("check", Core.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (Core.C_List__x58__x58_ ("--fix", Core.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ (dir, Core.C_List_Nil))) else ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ ("--error-format", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (Core.C_List__x58__x58_ (dir, Core.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ("--warnings", Core.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (Core.C_List__x58__x58_ ("--deny-warnings", Core.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (Core.C_List__x58__x58_ ("--lang", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, Core.C_List_Nil)))) else Core.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (Core.C_List__x58__x58_ ("--show-cascade", Core.C_List_Nil)) else Core.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (Core.C_List__x58__x58_ ("--with-sources", Core.C_List_Nil)) else Core.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (Core.C_List__x58__x58_ ("--fail-fast", Core.C_List_Nil)) else Core.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (Core.C_List__x58__x58_ ("--explain", Core.C_List_Nil)) else Core.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (Core.C_List__x58__x58_ ("--max-errors", (Core.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), Core.C_List_Nil)))) else Core.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 1002 "app/Vunac/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1038 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u714 : string) (dtb_u_u717 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u722 -> (let dtb_u_u725 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u714) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u722) in (let dtb_u_u727 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u717 } in dtb_u_u727))))))

# 1038 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u725 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u727 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u727)))

# 1058 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1061 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1089 "app/Vunac/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1113 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u732 : string) (dtb_u_u735 : string Core.t_List) -> (match dtb_u_u735 with
  | Core.C_List__x58__x58_ (dtb_u_u736, dtb_u_u737) -> (Obj.repr ((fun dtb_u_u742 -> (let dtb_u_u745 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u732) (dtb_u_u736 ^ "\n")) dtb_u_u742) in (((v_printExplainLines_u_udirect dtb_u_u732) dtb_u_u737) dtb_u_u742)))))
  | Core.C_List_Nil -> (let dtb_u_u747 = 0 in (Obj.repr ((fun dtb_u_u748 -> dtb_u_u747))))
  | _ -> failwith "DT: impossible branch"
))
# 1113 "app/Vunac/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u736, dtb_u_u737) -> (let dtb_u_u745 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u736 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u737) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u747 = 0 in dtb_u_u747)
  | _ -> failwith "DT: impossible branch"
))

# 1120 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u751 : string) (dtb_u_u752 : string) (dtb_u_u753 : string) (dtb_u_u760 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u765 -> (let dtb_u_u768 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u749) dtb_u_u751) dtb_u_u752) dtb_u_u753) dtb_u_u760) dtb_u_u765) in (((v_printExplainLines_u_udirect dtb_u_u750) dtb_u_u768) dtb_u_u765))))))

# 1120 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u768 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u768) _u_ueffTok)))

# 1132 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), Core.C_List_Nil))))))))))

# 1150 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__146, dtb__147) -> (if (mc0 = dtb__146) then true else ((v_memCodeOf mc0) dtb__147))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1142 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1154 "app/Vunac/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> Core.C_List_Nil
))

# 1160 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else Core.C_List_Nil))

# 1163 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__148)) (v_collectFixableEdits dtb__149))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1171 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__150 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 } -> (if (dtb__152 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, dtb__153)) }, dtb__151)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 }, (((v_addEditByFile mc0) mc1) dtb__151))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1167 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (((v_addEditByFile ((dtb__154).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__154) (v_groupEditsByFile dtb__155))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1183 "app/Vunac/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1186 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (if (v_isLineSpace dtb__156) then (v_allLineSpaceChars dtb__157) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1190 "app/Vunac/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (Core.dtp_unpack s)))

# 1197 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (if (mc1 >= mc3) then mc2 else (if (dtb__158 = 10) then ((((v_lineStartBeforeGo dtb__159) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__159) (mc1 + 1)) mc2) mc3)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1194 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (Core.dtp_unpack text)) 0) 0) off))

# 1211 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (if (mc1 >= mc2) then (dtb__160 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__161) (mc1 + 1)) mc2))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1208 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (Core.dtp_unpack text)) 0) off))

# 1220 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__162 = 10) then ((((((v_offsetAtLineColGo dtb__163) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__163) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1217 "app/Vunac/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (Core.dtp_unpack text)) 1) 1) line) col) 0))

# 1232 "app/Vunac/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1239 "app/Vunac/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1244 "app/Vunac/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1269 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__164, dtb__165) -> (if ((mc0).f_RangeEdit_reStart > (dtb__164).f_RangeEdit_reStart) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__164, dtb__165)))) else (Core.C_List__x58__x58_ (dtb__164, ((v_insertRangeDesc mc0) dtb__165))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1265 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> ((v_insertRangeDesc dtb__166) (v_sortRangesDesc dtb__167))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1282 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (if (if (if ((dtb__168).f_RangeEdit_reStart < 0) then true else ((dtb__168).f_RangeEdit_reEnd < (dtb__168).f_RangeEdit_reStart)) then true else ((dtb__168).f_RangeEdit_reEnd > mc3)) then true else ((dtb__168).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__169) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__168).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__168).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__168).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__168).f_RangeEdit_reText; suffix])) dtb__169) (dtb__168).f_RangeEdit_reStart) (mc4 + 1)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1276 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1298 "app/Vunac/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1301 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u855 : string) (dtb_u_u858 : string) (dtb_u_u859 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (if (dtb_u_u858 = "") then (let dtb_u_u861 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u862 -> dtb_u_u861)))) else (Obj.repr ((fun dtb_u_u867 -> (let dtb_u_u870 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u855) dtb_u_u858) dtb_u_u867) in (let dtb_u_u871 = ((v_applyEditsText dtb_u_u870) dtb_u_u859) in (match dtb_u_u871 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u873 } -> (if (dtb_u_u872 = 0) then (let dtb_u_u875 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u875) else (match ((Frontend_dParser.v_parseSource dtb_u_u858) dtb_u_u873) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u877) -> (let dtb_u_u879 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u877)) in dtb_u_u879)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u881) -> (let dtb_u_u883 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u858; f_PreparedFix_pfText = dtb_u_u873; f_PreparedFix_pfCount = dtb_u_u872 }, Core.C_List_Nil)))) in dtb_u_u883)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1301 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u861 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u861) else (let dtb_u_u870 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u871 = ((v_applyEditsText dtb_u_u870) edits) in (match dtb_u_u871 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u873 } -> (if (dtb_u_u872 = 0) then (let dtb_u_u875 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u875) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u873) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u877) -> (let dtb_u_u879 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u877)) in dtb_u_u879)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u881) -> (let dtb_u_u883 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u873; f_PreparedFix_pfCount = dtb_u_u872 }, Core.C_List_Nil)))) in dtb_u_u883)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1315 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u885 : string) (dtb_u_u888 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (dtb_u_u889 : t_PreparedFix Core.t_List) -> (match dtb_u_u888 with
  | Core.C_List__x58__x58_ (dtb_u_u890, dtb_u_u891) -> (match dtb_u_u890 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u892; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u893 } -> (Obj.repr ((fun dtb_u_u898 -> (let dtb_u_u901 = ((((v_prepareFileFix_u_udirect dtb_u_u885) dtb_u_u892) dtb_u_u893) dtb_u_u898) in (match dtb_u_u901 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u902) -> (let dtb_u_u904 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u902)) in dtb_u_u904)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u906) -> ((((v_prepareGroups_u_udirect dtb_u_u885) dtb_u_u891) ((B_dData_dList.v_append dtb_u_u889) dtb_u_u906)) dtb_u_u898)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u908 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u889)) in (Obj.repr ((fun dtb_u_u909 -> dtb_u_u908))))
  | _ -> failwith "DT: impossible branch"
))
# 1315 "app/Vunac/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : t_PreparedFix Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u890, dtb_u_u891) -> (match dtb_u_u890 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u892; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u893 } -> (let dtb_u_u901 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u892) dtb_u_u893) _u_ueffTok) in (match dtb_u_u901 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u902) -> (let dtb_u_u904 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u902)) in dtb_u_u904)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u906) -> ((((v_prepareGroups_u_udirect nFs) dtb_u_u891) ((B_dData_dList.v_append mc1) dtb_u_u906)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (let dtb_u_u908 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u908)
  | _ -> failwith "DT: impossible branch"
))

# 1324 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u910 : string) (dtb_u_u913 : t_PreparedFix Core.t_List) (dtb_u_u914 : int) -> (match dtb_u_u913 with
  | Core.C_List__x58__x58_ (dtb_u_u915, dtb_u_u916) -> (Obj.repr ((fun dtb_u_u921 -> (let dtb_u_u924 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u910) (dtb_u_u915).f_PreparedFix_pfPath) (dtb_u_u915).f_PreparedFix_pfText) dtb_u_u921) in ((((v_writePrepared_u_udirect dtb_u_u910) dtb_u_u916) (dtb_u_u914 + (dtb_u_u915).f_PreparedFix_pfCount)) dtb_u_u921)))))
  | Core.C_List_Nil -> (let dtb_u_u926 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u914)) in (Obj.repr ((fun dtb_u_u927 -> dtb_u_u926))))
  | _ -> failwith "DT: impossible branch"
))
# 1324 "app/Vunac/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix Core.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u915, dtb_u_u916) -> (let dtb_u_u924 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u915).f_PreparedFix_pfPath) (dtb_u_u915).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u916) (mc1 + (dtb_u_u915).f_PreparedFix_pfCount)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u926 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u926)
  | _ -> failwith "DT: impossible branch"
))

# 1333 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u928 : string) (dtb_u_u931 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match (v_collectFixableEdits dtb_u_u931) with
  | Core.C_List_Nil -> (let dtb_u_u933 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in (Obj.repr ((fun dtb_u_u934 -> dtb_u_u933))))
  | dtb_u_u935 -> (Obj.repr ((fun dtb_u_u940 -> (let dtb_u_u943 = ((((v_prepareGroups_u_udirect dtb_u_u928) (v_groupEditsByFile dtb_u_u935)) Core.C_List_Nil) dtb_u_u940) in (match dtb_u_u943 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u944) -> (let dtb_u_u946 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u944)) in dtb_u_u946)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u948) -> (let dtb_u_u956 = ((((v_writePrepared_u_udirect dtb_u_u928) dtb_u_u948) 0) dtb_u_u940) in (let dtb_u_u958 = (match dtb_u_u956 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u960) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u960))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u961) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u961; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u948) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u958))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1333 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | Core.C_List_Nil -> (let dtb_u_u933 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) in dtb_u_u933)
  | dtb_u_u935 -> (let dtb_u_u943 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u935)) Core.C_List_Nil) _u_ueffTok) in (match dtb_u_u943 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u944) -> (let dtb_u_u946 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u944)) in dtb_u_u946)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u948) -> (let dtb_u_u956 = ((((v_writePrepared_u_udirect nFs) dtb_u_u948) 0) _u_ueffTok) in (let dtb_u_u958 = (match dtb_u_u956 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u960) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u960))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u961) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u961; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u948) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u958))
  | _ -> failwith "DT: impossible branch"
))
))

# 1366 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_loadSuppressions = (fun (dtb_u_u962 : string) (dtb_u_u965 : string Core.t_List) (dtb_u_u966 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match dtb_u_u965 with
  | Core.C_List__x58__x58_ (dtb_u_u967, dtb_u_u968) -> (Obj.repr ((fun dtb_u_u973 -> (let dtb_u_u976 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u962) dtb_u_u967) dtb_u_u973) in (if (Core.v_not dtb_u_u976) then ((((v_loadSuppressions_u_udirect dtb_u_u962) dtb_u_u968) dtb_u_u966) dtb_u_u973) else (let dtb_u_u984 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u962) dtb_u_u967) dtb_u_u973) in (match ((Frontend_dParser.v_parseSourceDetailed dtb_u_u967) dtb_u_u984) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u985) -> ((((v_loadSuppressions_u_udirect dtb_u_u962) dtb_u_u968) dtb_u_u966) dtb_u_u973)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u986) -> (match (Driver_dCheckPolicy.v_parseCheckSuppression (dtb_u_u986).Frontend_dParser.f_ParsedSource_parsedComments) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u987) -> (let dtb_u_u989 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u987)) in dtb_u_u989)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u991) -> ((((v_loadSuppressions_u_udirect dtb_u_u962) dtb_u_u968) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u967; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u991 }, dtb_u_u966))) dtb_u_u973)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
  | Core.C_List_Nil -> (let dtb_u_u993 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse dtb_u_u966))) in (Obj.repr ((fun dtb_u_u994 -> dtb_u_u993))))
  | _ -> failwith "DT: impossible branch"
))
# 1366 "app/Vunac/Driver/CompilerCli.vuna"
and v_loadSuppressions_u_udirect = (fun (nFs : string) (mc0 : string Core.t_List) (mc1 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u967, dtb_u_u968) -> (let dtb_u_u976 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u967) _u_ueffTok) in (if (Core.v_not dtb_u_u976) then ((((v_loadSuppressions_u_udirect nFs) dtb_u_u968) mc1) _u_ueffTok) else (let dtb_u_u984 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u967) _u_ueffTok) in (match ((Frontend_dParser.v_parseSourceDetailed dtb_u_u967) dtb_u_u984) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u985) -> ((((v_loadSuppressions_u_udirect nFs) dtb_u_u968) mc1) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u986) -> (match (Driver_dCheckPolicy.v_parseCheckSuppression (dtb_u_u986).Frontend_dParser.f_ParsedSource_parsedComments) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u987) -> (let dtb_u_u989 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u987)) in dtb_u_u989)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u991) -> ((((v_loadSuppressions_u_udirect nFs) dtb_u_u968) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u967; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u991 }, mc1))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | Core.C_List_Nil -> (let dtb_u_u993 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc1))) in dtb_u_u993)
  | _ -> failwith "DT: impossible branch"
))

# 1399 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagSpan = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagLabels with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__207, dtb__208) -> (dtb__207).Base_dDiagnostic.f_Label_labelSpan
  | _ -> failwith "DT: impossible branch"
))

# 1388 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_warningFilesGo = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__209, dtb__210) -> (if (Core.v_not (Driver_dCheckPolicy.v_isWarnCode (dtb__209).Base_dDiagnostic.f_Diagnostic_diagCode)) then ((v_warningFilesGo dtb__210) mc1) else (match (v_diagSpan dtb__209) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_warningFilesGo dtb__210) mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (if ((B_dData_dList.v_memName (dtb__211).Base_dLoc.f_Span_spanFile) mc1) then ((v_warningFilesGo dtb__210) mc1) else ((v_warningFilesGo dtb__210) (Core.C_List__x58__x58_ ((dtb__211).Base_dLoc.f_Span_spanFile, mc1))))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1384 "app/Vunac/Driver/CompilerCli.vuna"
let v_warningFiles = (fun (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> ((v_warningFilesGo ds) Core.C_List_Nil))

# 1414 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lookupSupp = (fun (mc0 : string) (mc1 : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (if (dtb__214 = mc0) then dtb__215 else ((v_lookupSupp mc0) dtb__213))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Driver_dCheckPolicy.v_emptyCheckSuppression
  | _ -> failwith "DT: impossible branch"
))

# 1405 "app/Vunac/Driver/CompilerCli.vuna"
let v_keepDiagnostic = (fun (supps : (string, Driver_dCheckPolicy.t_CheckSuppression) B_dData_dTuple.t_Tuple2 Core.t_List) (d : Base_dDiagnostic.t_Diagnostic) -> (if (Core.v_not (Driver_dCheckPolicy.v_isWarnCode (d).Base_dDiagnostic.f_Diagnostic_diagCode)) then true else (match (v_diagSpan d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (Core.v_not (((Driver_dCheckPolicy.v_checkSuppressed ((v_lookupSupp (dtb__216).Base_dLoc.f_Span_spanFile) supps)) (Base_dLoc.v_spanStartLine dtb__216)) (d).Base_dDiagnostic.f_Diagnostic_diagCode))
  | _ -> failwith "DT: impossible branch"
)))

# 1352 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyCheckPolicy = (fun (dtb_u_u1013 : string) (dtb_u_u1016 : t_CliOpts) (dtb_u_u1017 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match ((Driver_dCheckPolicy.v_parseCheckRules "vuna.toml") (dtb_u_u1016).f_CliOpts_optCheckRules) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1018) -> (let dtb_u_u1020 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1018)) in (Obj.repr ((fun dtb_u_u1021 -> dtb_u_u1020))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1022) -> (Obj.repr ((fun dtb_u_u1027 -> (let dtb_u_u1030 = ((((v_loadSuppressions_u_udirect dtb_u_u1013) (v_warningFiles dtb_u_u1017)) Core.C_List_Nil) dtb_u_u1027) in (let dtb_u_u1032 = (match dtb_u_u1030 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1034) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1034))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1035) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_filter (v_keepDiagnostic dtb_u_u1035)) ((Driver_dCheckPolicy.v_applyCheckRules dtb_u_u1022) dtb_u_u1017))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1032)))))
  | _ -> failwith "DT: impossible branch"
))

# 1352 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyCheckPolicy_u_udirect = (fun (nFs : string) (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match ((Driver_dCheckPolicy.v_parseCheckRules "vuna.toml") (o).f_CliOpts_optCheckRules) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1018) -> (let dtb_u_u1020 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1018)) in dtb_u_u1020)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1022) -> (let dtb_u_u1030 = ((((v_loadSuppressions_u_udirect nFs) (v_warningFiles ds)) Core.C_List_Nil) _u_ueffTok) in (let dtb_u_u1032 = (match dtb_u_u1030 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1034) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1034))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1035) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_filter (v_keepDiagnostic dtb_u_u1035)) ((Driver_dCheckPolicy.v_applyCheckRules dtb_u_u1022) ds))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1032))
  | _ -> failwith "DT: impossible branch"
))

# 1419 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyErrorDiag = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__223, dtb__224) -> (if (v_isErrorDiag dtb__223) then true else (v_anyErrorDiag dtb__224))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1424 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u1039 : string) (dtb_u_u1040 : string) (dtb_u_u1044 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1045 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1046 : t_CliOpts) -> (let dtb_u_u1047 = (if (if (if (dtb_u_u1046).f_CliOpts_optShowWarnings then true else (dtb_u_u1046).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1046).f_CliOpts_optFix) then dtb_u_u1045 else ((B_dData_dList.v_filter v_isErrorDiag) dtb_u_u1045)) in (let dtb_u_u1048 = (if (if (dtb_u_u1046).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1045) > 0) else false) then 1 else (if (v_anyErrorDiag dtb_u_u1045) then 1 else 0)) in (Obj.repr ((fun dtb_u_u1053 -> (let dtb_u_u1056 = ((((((v_printDiagList_u_udirect dtb_u_u1039) dtb_u_u1040) dtb_u_u1046) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1044); "] "])) dtb_u_u1047) dtb_u_u1053) in (let dtb_u_u1058 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1048; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1056) } in dtb_u_u1058))))))))

# 1424 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1047 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else ((B_dData_dList.v_filter v_isErrorDiag) ws)) in (let dtb_u_u1048 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else (if (v_anyErrorDiag ws) then 1 else 0)) in (let dtb_u_u1056 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1047) _u_ueffTok) in (let dtb_u_u1058 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1048; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1056) } in dtb_u_u1058)))))

# 1435 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1469 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u1060 : string) (dtb_u_u1063 : string) -> (Obj.repr ((fun dtb_u_u1068 -> (let dtb_u_u1071 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1060) dtb_u_u1063) dtb_u_u1068) in (if dtb_u_u1071 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1060) dtb_u_u1063) dtb_u_u1068) else (let dtb_u_u1073 = false in dtb_u_u1073)))))))

# 1469 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u1071 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u1071 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u1073 = false in dtb_u_u1073))))

# 1475 "app/Vunac/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1478 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u1076 : string) (dtb_u_u1079 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1080 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1079) ^ "/test") in (Obj.repr ((fun dtb_u_u1085 -> (let dtb_u_u1088 = (((v_checkDirExists_u_udirect dtb_u_u1076) dtb_u_u1080) dtb_u_u1085) in (if (Core.v_not dtb_u_u1088) then (let dtb_u_u1090 = Core.C_List_Nil in dtb_u_u1090) else (let dtb_u_u1099 = (((v_checkDirExists_u_udirect dtb_u_u1076) (dtb_u_u1080 ^ "/Typed")) dtb_u_u1085) in (if dtb_u_u1099 then (let dtb_u_u1107 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u1076) (dtb_u_u1080 ^ "/Typed")) dtb_u_u1085) in (let dtb_u_u1109 = ((B_dData_dList.v_map (fun (dtb_u_u1111 : string) -> (String.concat "" [dtb_u_u1080; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1111))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1107)) in dtb_u_u1109)) else (let dtb_u_u1113 = Core.C_List_Nil in dtb_u_u1113))))))))))

# 1478 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1080 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1088 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1080) _u_ueffTok) in (if (Core.v_not dtb_u_u1088) then (let dtb_u_u1090 = Core.C_List_Nil in dtb_u_u1090) else (let dtb_u_u1099 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1080 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1099 then (let dtb_u_u1107 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1080 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1109 = ((B_dData_dList.v_map (fun (dtb_u_u1111 : string) -> (String.concat "" [dtb_u_u1080; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1111))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1107)) in dtb_u_u1109)) else (let dtb_u_u1113 = Core.C_List_Nil in dtb_u_u1113)))))))

# 1518 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1115 : string) (dtb_u_u1118 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1118) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1119) -> (let dtb_u_u1121 = true in (Obj.repr ((fun dtb_u_u1122 -> dtb_u_u1121))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1115) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1118) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1518 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1119) -> (let dtb_u_u1121 = true in dtb_u_u1121)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1524 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1123 : string) (dtb_u_u1126 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1127 : t_CliOpts) -> (match (dtb_u_u1127).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1128) -> (let dtb_u_u1130 = dtb_u_u1128 in (Obj.repr ((fun dtb_u_u1131 -> dtb_u_u1130))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun dtb_u_u1136 -> (let dtb_u_u1139 = (((v_packageHasLibSurface_u_udirect dtb_u_u1123) dtb_u_u1126) dtb_u_u1136) in (let dtb_u_u1141 = (if dtb_u_u1139 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1141)))))
  | _ -> failwith "DT: impossible branch"
))

# 1524 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1128) -> (let dtb_u_u1130 = dtb_u_u1128 in dtb_u_u1130)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1139 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1141 = (if dtb_u_u1139 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1141))
  | _ -> failwith "DT: impossible branch"
))

# 1566 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__239, dtb__240) -> (if (dtb__239 = 0) then ((v_countFailures mc0) dtb__240) else ((v_countFailures 1) dtb__240))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1065 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1147 : string) (dtb_u_u1148 : string) (dtb_u_u1149 : string) (dtb_u_u1150 : string) (dtb_u_u1151 : string) (dtb_u_u1158 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u1159 : int) (dtb_u_u1160 : t_CliOpts) -> (match dtb_u_u1158 with
  | Core.C_List_Nil -> (let dtb_u_u1162 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1160 } in (Obj.repr ((fun dtb_u_u1163 -> dtb_u_u1162))))
  | _ -> (Obj.repr ((fun dtb_u_u1168 -> (let dtb_u_u1183 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1171 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1176 -> (let dtb_u_u1179 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1151) ((v_checkSpawnArgs dtb_u_u1160) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1171))) dtb_u_u1176) in (let dtb_u_u1181 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1179 } in dtb_u_u1181))))))) dtb_u_u1158) dtb_u_u1168) in (let dtb_u_u1192 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1191 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1151) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1191))))) dtb_u_u1183) dtb_u_u1168) in (let dtb_u_u1194 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1159) dtb_u_u1192); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1160 } in dtb_u_u1194))))))
))

# 1065 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u1162 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1162)
  | _ -> (let dtb_u_u1183 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1171 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1176 -> (let dtb_u_u1179 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1171))) dtb_u_u1176) in (let dtb_u_u1181 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1179 } in dtb_u_u1181))))))) mc0) _u_ueffTok) in (let dtb_u_u1192 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1191 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1191))))) dtb_u_u1183) _u_ueffTok) in (let dtb_u_u1194 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1192); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1194)))
))

# 1051 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1196 : string) (dtb_u_u1197 : string) (dtb_u_u1198 : string) (dtb_u_u1199 : string) (dtb_u_u1200 : string) (dtb_u_u1207 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (dtb_u_u1208 : int) (dtb_u_u1209 : t_CliOpts) -> (match dtb_u_u1207 with
  | Core.C_List__x58__x58_ (dtb_u_u1210, dtb_u_u1211) -> (Obj.repr ((fun dtb_u_u1216 -> (let dtb_u_u1219 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1196) dtb_u_u1197) dtb_u_u1198) dtb_u_u1199) dtb_u_u1200) dtb_u_u1210) dtb_u_u1208) dtb_u_u1209) dtb_u_u1216) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1196) dtb_u_u1197) dtb_u_u1198) dtb_u_u1199) dtb_u_u1200) dtb_u_u1211) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1219)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1219)) dtb_u_u1216)))))
  | Core.C_List_Nil -> (let dtb_u_u1221 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1209 } in (Obj.repr ((fun dtb_u_u1222 -> dtb_u_u1221))))
  | _ -> failwith "DT: impossible branch"
))
# 1051 "app/Vunac/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1210, dtb_u_u1211) -> (let dtb_u_u1219 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1210) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1211) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1219)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1219)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u1221 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1221)
  | _ -> failwith "DT: impossible branch"
))

# 1045 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__251) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__252) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__252) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1045 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1237) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1238) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1238) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1588 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1239 : string) (dtb_u_u1240 : string) (dtb_u_u1241 : string) (dtb_u_u1246 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1247 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1247) then (let dtb_u_u1249 = false in (Obj.repr ((fun dtb_u_u1250 -> dtb_u_u1249)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1239) dtb_u_u1240) dtb_u_u1241) dtb_u_u1247)))

# 1588 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1249 = false in dtb_u_u1249) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1593 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1251 : string) (dtb_u_u1252 : string) (dtb_u_u1256 : string) (dtb_u_u1257 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1258 : t_CliOpts) -> (let dtb_u_u1259 = (if (if (if (dtb_u_u1258).f_CliOpts_optShowWarnings then true else (dtb_u_u1258).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1258).f_CliOpts_optFix) then dtb_u_u1257 else ((B_dData_dList.v_filter v_isErrorDiag) dtb_u_u1257)) in (let dtb_u_u1260 = (if (if (dtb_u_u1258).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1257) > 0) else false) then 1 else (if (v_anyErrorDiag dtb_u_u1257) then 1 else 0)) in (Obj.repr ((fun dtb_u_u1265 -> (let dtb_u_u1268 = ((((((v_printDiagList_u_udirect dtb_u_u1251) dtb_u_u1252) dtb_u_u1258) "") dtb_u_u1259) dtb_u_u1265) in (let dtb_u_u1270 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1260; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1268) } in dtb_u_u1270))))))))

# 1593 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1259 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else ((B_dData_dList.v_filter v_isErrorDiag) ws)) in (let dtb_u_u1260 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else (if (v_anyErrorDiag ws) then 1 else 0)) in (let dtb_u_u1268 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1259) _u_ueffTok) in (let dtb_u_u1270 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1260; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1268) } in dtb_u_u1270)))))

# 1691 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1274 : string) (dtb_u_u1275 : string) (dtb_u_u1281 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1282 : string) (dtb_u_u1283 : t_CliOpts) (dtb_u_u1284 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1283).f_CliOpts_optContinueOnError then (Obj.repr ((fun dtb_u_u1289 -> (let dtb_u_u1292 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1272) dtb_u_u1274) dtb_u_u1275) dtb_u_u1281) dtb_u_u1282) dtb_u_u1289) in (match dtb_u_u1292 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1293) -> (let dtb_u_u1294 = ((v_takeDiags (dtb_u_u1283).f_CliOpts_optMaxErrors) dtb_u_u1293) in (let dtb_u_u1302 = ((((((v_printDiagList_u_udirect dtb_u_u1272) dtb_u_u1273) dtb_u_u1283) "") dtb_u_u1294) dtb_u_u1289) in (if ((B_dData_dList.v_length dtb_u_u1294) = 0) then (((((v_printDiag_u_udirect dtb_u_u1272) dtb_u_u1273) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1302)) dtb_u_u1284) dtb_u_u1289) else (let dtb_u_u1304 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1302) } in dtb_u_u1304))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1306) -> (((((v_printDiag_u_udirect dtb_u_u1272) dtb_u_u1273) dtb_u_u1283) dtb_u_u1284) dtb_u_u1289)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1272) dtb_u_u1273) dtb_u_u1283) dtb_u_u1284)))

# 1691 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1292 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1292 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1293) -> (let dtb_u_u1294 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1293) in (let dtb_u_u1302 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1294) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1294) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1302)) e) _u_ueffTok) else (let dtb_u_u1304 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1302) } in dtb_u_u1304))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1306) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1789 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildEntry = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dPackages_dPkg.v_packageEntry mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 1814 "app/Vunac/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (v_isWorkspaceRoot dtb__262)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1822 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1312 : string) (dtb_u_u1315 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match dtb_u_u1315 with
  | Core.C_List__x58__x58_ (dtb_u_u1316, dtb_u_u1317) -> (match dtb_u_u1317 with
  | Core.C_List_Nil -> (Obj.repr ((fun dtb_u_u1322 -> (let dtb_u_u1325 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1312) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1316)) dtb_u_u1322) in (let dtb_u_u1327 = (Core.v_not dtb_u_u1325) in dtb_u_u1327)))))
  | _ -> (let dtb_u_u1330 = false in (Obj.repr ((fun dtb_u_u1331 -> dtb_u_u1330))))
)
  | _ -> (let dtb_u_u1333 = false in (Obj.repr ((fun dtb_u_u1334 -> dtb_u_u1333))))
))

# 1822 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1316, dtb_u_u1317) -> (match dtb_u_u1317 with
  | Core.C_List_Nil -> (let dtb_u_u1325 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1316)) _u_ueffTok) in (let dtb_u_u1327 = (Core.v_not dtb_u_u1325) in dtb_u_u1327))
  | _ -> (let dtb_u_u1330 = false in dtb_u_u1330)
)
  | _ -> (let dtb_u_u1333 = false in dtb_u_u1333)
))

# 1829 "app/Vunac/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "no package to build"
  | Core.C_List__x58__x58_ (dtb__267, dtb__268) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__267); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1841 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__269, dtb__270) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__269) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__269)) else ((v_findPackageByName mc0) dtb__270))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1834 "app/Vunac/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (match ((v_findPackageByName dtb__271) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__271))
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__272, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1862 "app/Vunac/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1876 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (if mc0 then (String.concat "" [dtb__273; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__273)
  | _ -> failwith "DT: impossible branch"
))

# 2001 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1355 : string) (dtb_u_u1356 : string) (dtb_u_u1360 : bool) (dtb_u_u1361 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1366 -> (let dtb_u_u1369 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1355) dtb_u_u1356) dtb_u_u1361) dtb_u_u1366) in (let dtb_u_u1371 = (match dtb_u_u1369 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1373) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1373))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1374) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1360) dtb_u_u1374)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1371))))))

# 2001 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1369 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1371 = (match dtb_u_u1369 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1373) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1373))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1374) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1374)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1371)))

# 2012 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1375 : string) (dtb_u_u1378 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1379 : string) -> (match dtb_u_u1378 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1380) -> (let dtb_u_u1382 = 0 in (Obj.repr ((fun dtb_u_u1383 -> dtb_u_u1382))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1375) dtb_u_u1379)
  | _ -> failwith "DT: impossible branch"
))

# 2012 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1380) -> (let dtb_u_u1382 = 0 in dtb_u_u1382)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2018 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1384 : string) (dtb_u_u1385 : string) (dtb_u_u1386 : string) (dtb_u_u1387 : string) (dtb_u_u1393 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1394 : string) (dtb_u_u1395 : string) (dtb_u_u1396 : string) (dtb_u_u1397 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1402 -> (let dtb_u_u1405 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1384) dtb_u_u1387) (dtb_u_u1395 ^ "/bin")) dtb_u_u1402) in (let dtb_u_u1413 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1387) dtb_u_u1395) ("bin/" ^ dtb_u_u1396)) dtb_u_u1396) dtb_u_u1402) in (match dtb_u_u1413 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1414) -> (((((v_printDiag_u_udirect dtb_u_u1384) dtb_u_u1385) dtb_u_u1397) dtb_u_u1414) dtb_u_u1402)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1415) -> (let dtb_u_u1423 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1384) dtb_u_u1386) dtb_u_u1395) dtb_u_u1393) dtb_u_u1394) true) (dtb_u_u1397).f_CliOpts_optOptLevel) dtb_u_u1402) in (let dtb_u_u1431 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1385) (String.concat "" ["built "; dtb_u_u1395; "/bin/"; dtb_u_u1396; "\n"])) dtb_u_u1402) in (let dtb_u_u1433 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1397 } in dtb_u_u1433)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 2018 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1405 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1413 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1413 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1414) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1414) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1415) -> (let dtb_u_u1423 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (let dtb_u_u1431 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1433 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1433)))
  | _ -> failwith "DT: impossible branch"
))))

# 2035 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 2040 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1603 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarningsP = (fun (dtb_u_u1438 : string) (dtb_u_u1439 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1445 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1450 -> (let dtb_u_u1453 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1438) dtb_u_u1445) dtb_u_u1444) dtb_u_u1450) in (match dtb_u_u1453 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1454) -> (let dtb_u_u1462 = (((((v_printDiag_u_udirect dtb_u_u1438) dtb_u_u1439) dtb_u_u1445) dtb_u_u1454) dtb_u_u1450) in (let dtb_u_u1464 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1445 } in dtb_u_u1464))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1466) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1438) dtb_u_u1439) dtb_u_u1443) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1443)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1466))) dtb_u_u1445) dtb_u_u1450)
  | _ -> failwith "DT: impossible branch"
))))))

# 1603 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarningsP_u_udirect = (fun (nFs : string) (nConsole : string) (path : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1453 = ((((v_applyCheckPolicy_u_udirect nFs) o) ws) _u_ueffTok) in (match dtb_u_u1453 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1454) -> (let dtb_u_u1462 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1454) _u_ueffTok) in (let dtb_u_u1464 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1464))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1466) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1466))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1627 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1467 : string) (dtb_u_u1468 : string) (dtb_u_u1469 : string) (dtb_u_u1470 : string) (dtb_u_u1476 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1477 : string) (dtb_u_u1478 : t_CliOpts) (dtb_u_u1479 : int) -> (Obj.repr ((fun dtb_u_u1484 -> (let dtb_u_u1487 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1467) dtb_u_u1469) dtb_u_u1470) dtb_u_u1476) dtb_u_u1477) dtb_u_u1484) in (match dtb_u_u1487 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1488) -> (((((v_printDiag_u_udirect dtb_u_u1467) dtb_u_u1468) dtb_u_u1478) dtb_u_u1488) dtb_u_u1484)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1489) -> (let dtb_u_u1497 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1467) dtb_u_u1478) dtb_u_u1489) dtb_u_u1484) in (match dtb_u_u1497 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1498) -> (let dtb_u_u1506 = (((((v_printDiag_u_udirect dtb_u_u1467) dtb_u_u1468) dtb_u_u1478) dtb_u_u1498) dtb_u_u1484) in (let dtb_u_u1508 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1478 } in dtb_u_u1508))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1510) -> (let dtb_u_u1511 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1477)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1510)) in (if (dtb_u_u1479 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1467) dtb_u_u1468) dtb_u_u1477) dtb_u_u1511) dtb_u_u1478) dtb_u_u1484) else (let dtb_u_u1519 = (((v_applyFixableWarnings_u_udirect dtb_u_u1467) dtb_u_u1511) dtb_u_u1484) in (let dtb_u_u1520 = dtb_u_u1519 in (match dtb_u_u1520 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1521) -> (match dtb_u_u1521 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1522; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1523 } -> (if (dtb_u_u1522 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1467) dtb_u_u1468) dtb_u_u1477) dtb_u_u1511) dtb_u_u1478) dtb_u_u1484) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1467) dtb_u_u1468) dtb_u_u1469) dtb_u_u1470) dtb_u_u1476) dtb_u_u1477) dtb_u_u1478) (dtb_u_u1479 - 1)) dtb_u_u1484))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1524) -> (((((v_printDiag_u_udirect dtb_u_u1467) dtb_u_u1468) dtb_u_u1478) dtb_u_u1524) dtb_u_u1484)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1627 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1487 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1487 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1488) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1488) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1489) -> (let dtb_u_u1497 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u1489) _u_ueffTok) in (match dtb_u_u1497 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1498) -> (let dtb_u_u1506 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1498) _u_ueffTok) in (let dtb_u_u1508 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1508))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1510) -> (let dtb_u_u1511 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1510)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1511) o) _u_ueffTok) else (let dtb_u_u1519 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1511) _u_ueffTok) in (let dtb_u_u1520 = dtb_u_u1519 in (match dtb_u_u1520 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1521) -> (match dtb_u_u1521 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1522; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1523 } -> (if (dtb_u_u1522 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1511) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1524) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1524) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1616 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1525 : string) (dtb_u_u1526 : string) (dtb_u_u1527 : string) (dtb_u_u1528 : string) (dtb_u_u1534 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1535 : string) (dtb_u_u1536 : t_CliOpts) -> (if (dtb_u_u1536).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1525) dtb_u_u1526) dtb_u_u1527) dtb_u_u1528) dtb_u_u1534) dtb_u_u1535) dtb_u_u1536) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1541 -> (let dtb_u_u1544 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1525) dtb_u_u1527) dtb_u_u1528) dtb_u_u1534) dtb_u_u1535) dtb_u_u1541) in (match dtb_u_u1544 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1545) -> (((((v_printDiag_u_udirect dtb_u_u1525) dtb_u_u1526) dtb_u_u1536) dtb_u_u1545) dtb_u_u1541)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1546) -> ((((((v_finishFileWarningsP_u_udirect dtb_u_u1525) dtb_u_u1526) dtb_u_u1535) dtb_u_u1546) dtb_u_u1536) dtb_u_u1541)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1616 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1544 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1544 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1545) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1545) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1546) -> ((((((v_finishFileWarningsP_u_udirect nFs) nConsole) path) dtb_u_u1546) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1496 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1547 : string) (dtb_u_u1548 : string) (dtb_u_u1549 : string) (dtb_u_u1550 : string) (dtb_u_u1556 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1557 : string Core.t_List) (dtb_u_u1558 : int) (dtb_u_u1559 : t_CliOpts) -> (match dtb_u_u1557 with
  | Core.C_List__x58__x58_ (dtb_u_u1560, dtb_u_u1561) -> (Obj.repr ((fun dtb_u_u1566 -> (let dtb_u_u1569 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1547) dtb_u_u1548) dtb_u_u1549) dtb_u_u1550) dtb_u_u1556) dtb_u_u1560) dtb_u_u1559) dtb_u_u1566) in (let dtb_u_u1570 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1569) > dtb_u_u1558) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1569) else dtb_u_u1558) in (((((((((v_checkTestSources_u_udirect dtb_u_u1547) dtb_u_u1548) dtb_u_u1549) dtb_u_u1550) dtb_u_u1556) dtb_u_u1561) dtb_u_u1570) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1569)) dtb_u_u1566))))))
  | Core.C_List_Nil -> (let dtb_u_u1572 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1558; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1559 } in (Obj.repr ((fun dtb_u_u1573 -> dtb_u_u1572))))
  | _ -> failwith "DT: impossible branch"
))
# 1496 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string Core.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u1560, dtb_u_u1561) -> (let dtb_u_u1569 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1560) mc3) _u_ueffTok) in (let dtb_u_u1570 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1569) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1569) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1561) dtb_u_u1570) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1569)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u1572 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1572)
  | _ -> failwith "DT: impossible branch"
))

# 1504 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1574 : string) (dtb_u_u1575 : string) (dtb_u_u1576 : string) (dtb_u_u1577 : string) (dtb_u_u1583 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1584 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1589 -> (let dtb_u_u1592 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1574) dtb_u_u1576) dtb_u_u1583) dtb_u_u1589) in (match dtb_u_u1592 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1593) -> (((((v_printDiag_u_udirect dtb_u_u1574) dtb_u_u1575) dtb_u_u1584) dtb_u_u1593) dtb_u_u1589)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1594) -> (let dtb_u_u1602 = (((v_collectCheckTestSources_u_udirect dtb_u_u1574) dtb_u_u1583) dtb_u_u1589) in (let dtb_u_u1603 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1584).f_CliOpts_optRelease) dtb_u_u1594) in (((((((((v_checkTestSources_u_udirect dtb_u_u1574) dtb_u_u1575) dtb_u_u1576) dtb_u_u1577) dtb_u_u1603) dtb_u_u1602) 0) dtb_u_u1584) dtb_u_u1589)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1504 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1592 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1592 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1593) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1593) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1594) -> (let dtb_u_u1602 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1603 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1594) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1603) dtb_u_u1602) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1665 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1604 : string) (dtb_u_u1605 : string) (dtb_u_u1606 : string) (dtb_u_u1607 : string) (dtb_u_u1613 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1614 : string) (dtb_u_u1615 : t_CliOpts) (dtb_u_u1616 : int) -> (Obj.repr ((fun dtb_u_u1621 -> (let dtb_u_u1624 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1604) dtb_u_u1606) dtb_u_u1607) dtb_u_u1613) dtb_u_u1614) dtb_u_u1621) in (match dtb_u_u1624 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1625) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1606) dtb_u_u1607) dtb_u_u1613) dtb_u_u1614) dtb_u_u1615) dtb_u_u1625) dtb_u_u1621)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1626) -> (let dtb_u_u1634 = ((((v_applyCheckPolicy_u_udirect dtb_u_u1604) dtb_u_u1615) dtb_u_u1626) dtb_u_u1621) in (match dtb_u_u1634 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1635) -> (let dtb_u_u1643 = (((((v_printDiag_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1615) dtb_u_u1635) dtb_u_u1621) in (let dtb_u_u1645 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1615 } in dtb_u_u1645))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1647) -> (let dtb_u_u1648 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1614)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1647)) in (if (dtb_u_u1616 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1614) dtb_u_u1648) dtb_u_u1615) dtb_u_u1621) else (let dtb_u_u1656 = (((v_applyFixableWarnings_u_udirect dtb_u_u1604) dtb_u_u1648) dtb_u_u1621) in (let dtb_u_u1657 = dtb_u_u1656 in (match dtb_u_u1657 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1658) -> (match dtb_u_u1658 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1659; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1660 } -> (if (dtb_u_u1659 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1614) dtb_u_u1648) dtb_u_u1615) dtb_u_u1621) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1606) dtb_u_u1607) dtb_u_u1613) dtb_u_u1614) dtb_u_u1615) (dtb_u_u1616 - 1)) dtb_u_u1621))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661) -> (((((v_printDiag_u_udirect dtb_u_u1604) dtb_u_u1605) dtb_u_u1615) dtb_u_u1661) dtb_u_u1621)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1665 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1624 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1624 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1625) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1625) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1626) -> (let dtb_u_u1634 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u1626) _u_ueffTok) in (match dtb_u_u1634 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1635) -> (let dtb_u_u1643 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1635) _u_ueffTok) in (let dtb_u_u1645 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1645))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1647) -> (let dtb_u_u1648 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1647)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1648) o) _u_ueffTok) else (let dtb_u_u1656 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1648) _u_ueffTok) in (let dtb_u_u1657 = dtb_u_u1656 in (match dtb_u_u1657 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1658) -> (match dtb_u_u1658 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1659; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1660 } -> (if (dtb_u_u1659 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1648) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1661) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1654 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1662 : string) (dtb_u_u1663 : string) (dtb_u_u1664 : string) (dtb_u_u1665 : string) (dtb_u_u1671 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1672 : string) (dtb_u_u1673 : t_CliOpts) -> (if (dtb_u_u1673).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1662) dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1671) dtb_u_u1672) dtb_u_u1673) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1678 -> (let dtb_u_u1681 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1662) dtb_u_u1664) dtb_u_u1665) dtb_u_u1671) dtb_u_u1672) dtb_u_u1678) in (match dtb_u_u1681 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1682) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1662) dtb_u_u1663) dtb_u_u1664) dtb_u_u1665) dtb_u_u1671) dtb_u_u1672) dtb_u_u1673) dtb_u_u1682) dtb_u_u1678)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1683) -> ((((((v_finishFileWarningsP_u_udirect dtb_u_u1662) dtb_u_u1663) dtb_u_u1672) dtb_u_u1683) dtb_u_u1673) dtb_u_u1678)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1654 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1681 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1681 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1682) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1682) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1683) -> ((((((v_finishFileWarningsP_u_udirect nFs) nConsole) path) dtb_u_u1683) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1570 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1684 : string) (dtb_u_u1685 : string) (dtb_u_u1686 : string) (dtb_u_u1687 : string) (dtb_u_u1693 : string) (dtb_u_u1694 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1699 -> (let dtb_u_u1702 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1684) dtb_u_u1686) dtb_u_u1693) dtb_u_u1699) in (match dtb_u_u1702 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1703) -> (((((v_printDiag_u_udirect dtb_u_u1684) dtb_u_u1685) dtb_u_u1694) dtb_u_u1703) dtb_u_u1699)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1704) -> (let dtb_u_u1705 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1694).f_CliOpts_optRelease) dtb_u_u1704) in (let dtb_u_u1706 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1705)) dtb_u_u1694) in (let dtb_u_u1714 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1684) dtb_u_u1686) dtb_u_u1687) dtb_u_u1705) dtb_u_u1693) dtb_u_u1699) in (if dtb_u_u1714 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1684) dtb_u_u1685) dtb_u_u1686) dtb_u_u1687) dtb_u_u1705) dtb_u_u1693) dtb_u_u1706) dtb_u_u1699) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1684) dtb_u_u1685) dtb_u_u1686) dtb_u_u1687) dtb_u_u1705) dtb_u_u1693) dtb_u_u1706) dtb_u_u1699)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1570 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1702 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1702 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1703) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1703) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1704) -> (let dtb_u_u1705 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1704) in (let dtb_u_u1706 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1705)) o) in (let dtb_u_u1714 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1705) path) _u_ueffTok) in (if dtb_u_u1714 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1705) path) dtb_u_u1706) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1705) path) dtb_u_u1706) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 2044 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 2055 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1720 : string) (dtb_u_u1721 : string) (dtb_u_u1722 : string) (dtb_u_u1727 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1728 : t_CliOpts) (dtb_u_u1729 : string) (dtb_u_u1730 : int) -> (let dtb_u_u1731 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1727) in (let dtb_u_u1732 = (if (if (dtb_u_u1728).f_CliOpts_optShowWarnings then true else (dtb_u_u1728).f_CliOpts_optDenyWarnings) then dtb_u_u1731 else Core.C_List_Nil) in (Obj.repr ((fun dtb_u_u1737 -> (let dtb_u_u1740 = ((((((v_printDiagList_u_udirect dtb_u_u1720) dtb_u_u1721) dtb_u_u1728) "") dtb_u_u1732) dtb_u_u1737) in (if (if (dtb_u_u1728).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1731) > 0) else false) then (let dtb_u_u1748 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1720) dtb_u_u1729) dtb_u_u1737) in (let dtb_u_u1750 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1740) } in dtb_u_u1750)) else (let dtb_u_u1753 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1730; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1740) } in dtb_u_u1753)))))))))

# 2055 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1731 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1732 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1731 else Core.C_List_Nil) in (let dtb_u_u1740 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1732) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1731) > 0) else false) then (let dtb_u_u1748 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1750 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1740) } in dtb_u_u1750)) else (let dtb_u_u1753 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1740) } in dtb_u_u1753))))))

# 886 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1755 : string) (dtb_u_u1756 : string) (dtb_u_u1757 : string) (dtb_u_u1758 : string) (dtb_u_u1759 : string) (dtb_u_u1766 : bool) (dtb_u_u1767 : string) (dtb_u_u1768 : string) (dtb_u_u1769 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1774 -> (let dtb_u_u1777 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1755) dtb_u_u1758) dtb_u_u1767) dtb_u_u1774) in (match dtb_u_u1777 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1778) -> (((((v_printDiag_u_udirect dtb_u_u1755) dtb_u_u1756) dtb_u_u1769) dtb_u_u1778) dtb_u_u1774)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1779) -> (let dtb_u_u1780 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1769).f_CliOpts_optRelease) dtb_u_u1779) in (let dtb_u_u1781 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1780)) dtb_u_u1769) in (let dtb_u_u1789 = ((((((((((((v_compileToTarget_u_udirect dtb_u_u1755) dtb_u_u1756) dtb_u_u1757) dtb_u_u1758) dtb_u_u1759) (v_cliOptLevel dtb_u_u1769)) dtb_u_u1780) dtb_u_u1767) dtb_u_u1766) dtb_u_u1768) (dtb_u_u1769).f_CliOpts_optTarget) dtb_u_u1774) in (match dtb_u_u1789 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1790) -> (((((v_printDiag_u_udirect dtb_u_u1755) dtb_u_u1756) dtb_u_u1781) dtb_u_u1790) dtb_u_u1774)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1791) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1755) dtb_u_u1756) dtb_u_u1759) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1791)) dtb_u_u1781) dtb_u_u1768) 0) dtb_u_u1774)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 886 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1777 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1777 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1778) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1778) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1779) -> (let dtb_u_u1780 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1779) in (let dtb_u_u1781 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1780)) o) in (let dtb_u_u1789 = ((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1780) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1789 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1790) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1781) dtb_u_u1790) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1791) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1791)) dtb_u_u1781) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 902 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1792 : string) (dtb_u_u1793 : string) (dtb_u_u1794 : string) (dtb_u_u1795 : string) (dtb_u_u1796 : string) (dtb_u_u1803 : bool) (dtb_u_u1804 : string) (dtb_u_u1805 : string) (dtb_u_u1806 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1811 -> (let dtb_u_u1814 = (((((v_executablePackage_u_udirect dtb_u_u1792) dtb_u_u1795) "compile") dtb_u_u1804) dtb_u_u1811) in (match dtb_u_u1814 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1815) -> (((((v_printDiag_u_udirect dtb_u_u1792) dtb_u_u1793) dtb_u_u1806) dtb_u_u1815) dtb_u_u1811)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1816) -> (let dtb_u_u1817 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1816))) dtb_u_u1806) in (let dtb_u_u1825 = (((((v_appContextEff_u_udirect dtb_u_u1792) dtb_u_u1795) (dtb_u_u1806).f_CliOpts_optRelease) dtb_u_u1816) dtb_u_u1811) in (match dtb_u_u1825 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1826) -> (((((v_printDiag_u_udirect dtb_u_u1792) dtb_u_u1793) dtb_u_u1817) dtb_u_u1826) dtb_u_u1811)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1827) -> (let dtb_u_u1835 = ((((((((((((v_compileToTarget_u_udirect dtb_u_u1792) dtb_u_u1793) dtb_u_u1794) dtb_u_u1795) dtb_u_u1796) (v_cliOptLevel dtb_u_u1806)) dtb_u_u1827) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1816)) dtb_u_u1803) dtb_u_u1805) (dtb_u_u1806).f_CliOpts_optTarget) dtb_u_u1811) in (match dtb_u_u1835 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1836) -> (((((v_printDiag_u_udirect dtb_u_u1792) dtb_u_u1793) dtb_u_u1817) dtb_u_u1836) dtb_u_u1811)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1837) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1792) dtb_u_u1793) dtb_u_u1796) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1837)) dtb_u_u1817) dtb_u_u1805) 0) dtb_u_u1811)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 902 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1814 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1814 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1815) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1815) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1816) -> (let dtb_u_u1817 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1816))) o) in (let dtb_u_u1825 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1816) _u_ueffTok) in (match dtb_u_u1825 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1826) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1817) dtb_u_u1826) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1827) -> (let dtb_u_u1835 = ((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1827) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1816)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1835 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1836) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1817) dtb_u_u1836) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1837) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1837)) dtb_u_u1817) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 861 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1838 : string) (dtb_u_u1839 : string) (dtb_u_u1840 : string) (dtb_u_u1841 : string) (dtb_u_u1842 : string) (dtb_u_u1849 : bool) (dtb_u_u1850 : string) (dtb_u_u1851 : string) (dtb_u_u1852 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1857 -> (let dtb_u_u1860 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1838) dtb_u_u1850) dtb_u_u1857) in (if dtb_u_u1860 then (let dtb_u_u1868 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1838) dtb_u_u1850) dtb_u_u1857) in (if dtb_u_u1868 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1838) dtb_u_u1839) dtb_u_u1840) dtb_u_u1841) dtb_u_u1842) dtb_u_u1849) dtb_u_u1850) dtb_u_u1851) dtb_u_u1852) dtb_u_u1857) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1838) dtb_u_u1839) dtb_u_u1840) dtb_u_u1841) dtb_u_u1842) dtb_u_u1849) dtb_u_u1850) dtb_u_u1851) dtb_u_u1852) dtb_u_u1857))) else (((v_withOpts_u_udirect dtb_u_u1852) ((v_dtPathErr dtb_u_u1839) dtb_u_u1850)) dtb_u_u1857)))))))

# 861 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1860 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1860 then (let dtb_u_u1868 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1868 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 854 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__380) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__379) dtb__380) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 854 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1885) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1886) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1885) dtb_u_u1886) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 821 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | Core.C_List__x58__x58_ (dtb__381, dtb__382) -> (if (dtb__381 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__382) o) else (if (dtb__381 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__382) (v_markRelease o)) else (if (dtb__381 = "--opt") then (match dtb__382 with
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
))))))
  | Core.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 821 "app/Vunac/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1904 = args in (match dtb_u_u1904 with
  | Core.C_List__x58__x58_ (dtb_u_u1905, dtb_u_u1906) -> (if (dtb_u_u1905 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1906) o) _u_ueffTok) else (if (dtb_u_u1905 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1906) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1905 = "--opt") then (match dtb_u_u1906 with
  | Core.C_List__x58__x58_ (dtb_u_u1907, dtb_u_u1908) -> (match (v_parseWasmOptLevel dtb_u_u1907) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1909) -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1908) ((v_markOptLevel dtb_u_u1909) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1905 = "--target") then (match dtb_u_u1906 with
  | Core.C_List__x58__x58_ (dtb_u_u1910, dtb_u_u1911) -> (if (v_isKnownTarget dtb_u_u1910) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1911) ((v_markTarget dtb_u_u1910) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1905) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1905)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1905))) outDir) dtb_u_u1906) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1912) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1905))) dtb_u_u1906) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1913) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1905) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1905)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1905))) outDir) dtb_u_u1906) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1914) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1905))) dtb_u_u1906) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1915) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 818 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 818 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1882 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1932 : string) (dtb_u_u1933 : string) (dtb_u_u1939 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1940 : string) (dtb_u_u1941 : string) (dtb_u_u1942 : bool) (dtb_u_u1943 : bool) (dtb_u_u1944 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1945 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1946 : t_CliOpts) -> (let dtb_u_u1947 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1945) in (let dtb_u_u1948 = (dtb_u_u1940 = "native") in (let dtb_u_u1949 = (((v_buildOutDir dtb_u_u1943) dtb_u_u1944) dtb_u_u1945) in (let dtb_u_u1950 = (dtb_u_u1949 ^ "/build.sh") in (let dtb_u_u1951 = (if dtb_u_u1948 then dtb_u_u1950 else (dtb_u_u1949 ^ "/main.wat")) in (let dtb_u_u1952 = (if dtb_u_u1948 then (String.concat "" [dtb_u_u1949; "/bin/"; dtb_u_u1947]) else (dtb_u_u1949 ^ "/main.wasm")) in (Obj.repr ((fun dtb_u_u1957 -> (let dtb_u_u1960 = ((((((((((Driver_dTarget.v_compileBackendWith_u_udirect dtb_u_u1930) dtb_u_u1932) dtb_u_u1933) (v_cliOptLevel dtb_u_u1946)) dtb_u_u1939) dtb_u_u1940) dtb_u_u1941) true) dtb_u_u1949) dtb_u_u1957) in (match dtb_u_u1960 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1961) -> (((((v_printDiag_u_udirect dtb_u_u1930) dtb_u_u1931) dtb_u_u1946) dtb_u_u1961) dtb_u_u1957)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1962) -> (let dtb_u_u1963 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1962) in (let dtb_u_u1964 = (if dtb_u_u1948 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1947) dtb_u_u1963) else (v_wasmBuildScript (dtb_u_u1946).f_CliOpts_optWasmOpt)) in (let dtb_u_u1972 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1930) dtb_u_u1932) dtb_u_u1933) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1945)) dtb_u_u1957) in (let dtb_u_u1980 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1930) (dtb_u_u1949 ^ "/build-id")) (dtb_u_u1972 ^ "\n")) dtb_u_u1957) in (let dtb_u_u1988 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1930) dtb_u_u1950) dtb_u_u1964) dtb_u_u1957) in (let dtb_u_u1994 = Obj.obj ((if dtb_u_u1942 then (Obj.repr ((fun dtb_u_u2000 -> (let dtb_u_u2003 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1931) (String.concat "" ["wrote "; dtb_u_u1951; "\n"])) dtb_u_u2000) in (let dtb_u_u2005 = 0 in dtb_u_u2005))))) else (Obj.repr ((fun dtb_u_u2011 -> (let dtb_u_u2012 = Obj.obj ((if dtb_u_u1948 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1930) dtb_u_u1933) (dtb_u_u1949 ^ "/bin")) else (let dtb_u_u2015 = 0 in (Obj.repr ((fun dtb_u_u2016 -> dtb_u_u2015)))))) in (let dtb_u_u2017 = (dtb_u_u2012 dtb_u_u2011) in (let dtb_u_u2025 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1933) dtb_u_u1949) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u2011) in (if (dtb_u_u2025 = 0) then (let dtb_u_u2033 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1931) (String.concat "" ["wrote "; dtb_u_u1952; "\n"])) dtb_u_u2011) in (let dtb_u_u2035 = 0 in dtb_u_u2035)) else (let dtb_u_u2044 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1931) (if dtb_u_u1948 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u2025); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u2025); "\n"]))) dtb_u_u2011) in (let dtb_u_u2046 = 1 in dtb_u_u2046))))))))))) in (let dtb_u_u2048 = (dtb_u_u1994 dtb_u_u1957) in (if (dtb_u_u2048 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1930) dtb_u_u1931) dtb_u_u1933) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1962)) dtb_u_u1946) dtb_u_u1949) 0) dtb_u_u1957) else (let dtb_u_u2050 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1946 } in dtb_u_u2050)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1882 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1947 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1948 = (target = "native") in (let dtb_u_u1949 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1950 = (dtb_u_u1949 ^ "/build.sh") in (let dtb_u_u1951 = (if dtb_u_u1948 then dtb_u_u1950 else (dtb_u_u1949 ^ "/main.wat")) in (let dtb_u_u1952 = (if dtb_u_u1948 then (String.concat "" [dtb_u_u1949; "/bin/"; dtb_u_u1947]) else (dtb_u_u1949 ^ "/main.wasm")) in (let dtb_u_u1960 = ((((((((((Driver_dTarget.v_compileBackendWith_u_udirect nFs) nEnv) nProcess) (v_cliOptLevel o)) ctx) target) entry) true) dtb_u_u1949) _u_ueffTok) in (match dtb_u_u1960 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1961) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1961) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1962) -> (let dtb_u_u1963 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1962) in (let dtb_u_u1964 = (if dtb_u_u1948 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1947) dtb_u_u1963) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1972 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1980 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1949 ^ "/build-id")) (dtb_u_u1972 ^ "\n")) _u_ueffTok) in (let dtb_u_u1988 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1950) dtb_u_u1964) _u_ueffTok) in (let dtb_u_u1994 = Obj.obj ((if noCompile then (Obj.repr ((fun dtb_u_u2000 -> (let dtb_u_u2003 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1951; "\n"])) dtb_u_u2000) in (let dtb_u_u2005 = 0 in dtb_u_u2005))))) else (Obj.repr ((fun dtb_u_u2011 -> (let dtb_u_u2012 = Obj.obj ((if dtb_u_u1948 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1949 ^ "/bin")) else (let dtb_u_u2015 = 0 in (Obj.repr ((fun dtb_u_u2016 -> dtb_u_u2015)))))) in (let dtb_u_u2017 = (dtb_u_u2012 dtb_u_u2011) in (let dtb_u_u2025 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1949) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u2011) in (if (dtb_u_u2025 = 0) then (let dtb_u_u2033 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1952; "\n"])) dtb_u_u2011) in (let dtb_u_u2035 = 0 in dtb_u_u2035)) else (let dtb_u_u2044 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1948 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u2025); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u2025); "\n"]))) dtb_u_u2011) in (let dtb_u_u2046 = 1 in dtb_u_u2046))))))))))) in (let dtb_u_u2048 = (dtb_u_u1994 _u_ueffTok) in (if (dtb_u_u2048 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1962)) o) dtb_u_u1949) 0) _u_ueffTok) else (let dtb_u_u2050 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2050)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1923 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u2052 : string) (dtb_u_u2053 : string) (dtb_u_u2054 : string) (dtb_u_u2055 : string) (dtb_u_u2056 : string) (dtb_u_u2063 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u2064 : string) (dtb_u_u2065 : bool) (dtb_u_u2066 : bool) (dtb_u_u2067 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2068 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2069 : t_CliOpts) -> (let dtb_u_u2070 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u2068) in (Obj.repr ((fun dtb_u_u2075 -> (let dtb_u_u2078 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2052) dtb_u_u2064) dtb_u_u2075) in (if dtb_u_u2078 then (let dtb_u_u2079 = (((v_buildOutDir dtb_u_u2066) dtb_u_u2067) dtb_u_u2068) in (if dtb_u_u2065 then (let dtb_u_u2087 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2063) dtb_u_u2064) true) dtb_u_u2079) dtb_u_u2075) in (match dtb_u_u2087 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2088) -> (((((v_printDiag_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2069) dtb_u_u2088) dtb_u_u2075)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2089) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2056) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2089)) dtb_u_u2069) dtb_u_u2079) 0) dtb_u_u2075)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u2090 = (String.concat "" [dtb_u_u2079; "/bin/"; dtb_u_u2070]) in (let dtb_u_u2098 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u2052) dtb_u_u2055) dtb_u_u2079) dtb_u_u2063) dtb_u_u2064) dtb_u_u2090) (dtb_u_u2069).f_CliOpts_optOptLevel) dtb_u_u2075) in (if dtb_u_u2098 then (let dtb_u_u2106 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2053) (String.concat "" ["up to date: "; dtb_u_u2090; "\n"])) dtb_u_u2075) in (let dtb_u_u2108 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2069 } in dtb_u_u2108)) else (let dtb_u_u2117 = ((((v_cleanOutDir_u_udirect dtb_u_u2052) dtb_u_u2067) dtb_u_u2079) dtb_u_u2075) in (let dtb_u_u2125 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2063) dtb_u_u2064) true) dtb_u_u2079) dtb_u_u2075) in (match dtb_u_u2125 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2126) -> (((((v_printDiag_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2069) dtb_u_u2126) dtb_u_u2075)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2127) -> (let dtb_u_u2135 = ((((((((((v_buildLinked_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2055) dtb_u_u2056) dtb_u_u2063) dtb_u_u2064) dtb_u_u2079) dtb_u_u2070) dtb_u_u2069) dtb_u_u2075) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2135) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2056) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2127)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2135)) dtb_u_u2079) 0) dtb_u_u2075) else (let dtb_u_u2137 = dtb_u_u2135 in dtb_u_u2137)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2146 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2052) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) (dtb_u_u2069).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u2068) dtb_u_u2075) in (match dtb_u_u2146 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2147) -> (((((v_printDiag_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2069) dtb_u_u2147) dtb_u_u2075)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2148) -> (let dtb_u_u2156 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u2053) (String.concat "" ["skipped (library): "; dtb_u_u2070; "\n"])) dtb_u_u2075) in (let dtb_u_u2158 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2069 } in dtb_u_u2158))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1923 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2070 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u2078 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u2078 then (let dtb_u_u2079 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u2087 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u2079) _u_ueffTok) in (match dtb_u_u2087 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2088) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2088) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2089) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2089)) o) dtb_u_u2079) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u2090 = (String.concat "" [dtb_u_u2079; "/bin/"; dtb_u_u2070]) in (let dtb_u_u2098 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u2079) ctx) entry) dtb_u_u2090) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (if dtb_u_u2098 then (let dtb_u_u2106 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u2090; "\n"])) _u_ueffTok) in (let dtb_u_u2108 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2108)) else (let dtb_u_u2117 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u2079) _u_ueffTok) in (let dtb_u_u2125 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u2079) _u_ueffTok) in (match dtb_u_u2125 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2126) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2126) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2127) -> (let dtb_u_u2135 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u2079) dtb_u_u2070) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2135) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2127)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2135)) dtb_u_u2079) 0) _u_ueffTok) else (let dtb_u_u2137 = dtb_u_u2135 in dtb_u_u2137)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2146 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u2146 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2147) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2147) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2148) -> (let dtb_u_u2156 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u2070; "\n"])) _u_ueffTok) in (let dtb_u_u2158 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2158))
  | _ -> failwith "DT: impossible branch"
))))))

# 1977 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2160 : string) (dtb_u_u2161 : string) (dtb_u_u2162 : string) (dtb_u_u2163 : string) (dtb_u_u2164 : string) (dtb_u_u2171 : bool) (dtb_u_u2172 : bool) (dtb_u_u2173 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2174 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2175 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2176 : t_CliOpts) -> (let dtb_u_u2177 = ((v_buildEntry dtb_u_u2174) dtb_u_u2175) in (Obj.repr ((fun dtb_u_u2182 -> (let dtb_u_u2183 = Obj.obj ((match dtb_u_u2174 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2186 = true in (Obj.repr ((fun dtb_u_u2187 -> dtb_u_u2186))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2188) -> ((B_dEffect_dFs.v_fsFileExists dtb_u_u2160) dtb_u_u2177)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2189 = (dtb_u_u2183 dtb_u_u2182) in (if dtb_u_u2189 then (let dtb_u_u2197 = (((((v_appContextEff_u_udirect dtb_u_u2160) dtb_u_u2163) (dtb_u_u2176).f_CliOpts_optRelease) dtb_u_u2175) dtb_u_u2182) in (match dtb_u_u2197 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2198) -> (((((v_printDiag_u_udirect dtb_u_u2160) dtb_u_u2161) dtb_u_u2176) dtb_u_u2198) dtb_u_u2182)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2199) -> (if ((dtb_u_u2176).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2160) dtb_u_u2161) dtb_u_u2163) dtb_u_u2164) dtb_u_u2199) "wasm") dtb_u_u2177) dtb_u_u2171) dtb_u_u2172) dtb_u_u2173) dtb_u_u2175) dtb_u_u2176) dtb_u_u2182) else (if ((dtb_u_u2176).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2160) dtb_u_u2161) dtb_u_u2163) dtb_u_u2164) dtb_u_u2199) "native") dtb_u_u2177) dtb_u_u2171) dtb_u_u2172) dtb_u_u2173) dtb_u_u2175) dtb_u_u2176) dtb_u_u2182) else (((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2160) dtb_u_u2161) dtb_u_u2162) dtb_u_u2163) dtb_u_u2164) dtb_u_u2199) dtb_u_u2177) dtb_u_u2171) dtb_u_u2172) dtb_u_u2173) dtb_u_u2175) dtb_u_u2176) dtb_u_u2182)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect dtb_u_u2176) ((v_printErr dtb_u_u2161) ("no such entry file: " ^ dtb_u_u2177))) dtb_u_u2182)))))))))

# 1977 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2177 = ((v_buildEntry entryM) pkg) in (let dtb_u_u2183 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2186 = true in (Obj.repr ((fun dtb_u_u2187 -> dtb_u_u2186))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2188) -> ((B_dEffect_dFs.v_fsFileExists nFs) dtb_u_u2177)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2189 = (dtb_u_u2183 _u_ueffTok) in (if dtb_u_u2189 then (let dtb_u_u2197 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2197 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2198) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2198) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2199) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2199) "wasm") dtb_u_u2177) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2199) "native") dtb_u_u2177) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2199) dtb_u_u2177) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect o) ((v_printErr nConsole) ("no such entry file: " ^ dtb_u_u2177))) _u_ueffTok))))))

# 1968 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2200 : string) (dtb_u_u2201 : string) (dtb_u_u2202 : string) (dtb_u_u2203 : string) (dtb_u_u2204 : string) (dtb_u_u2211 : bool) (dtb_u_u2212 : bool) (dtb_u_u2213 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2214 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2215 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2216 : t_CliOpts) -> (if (dtb_u_u2216).f_CliOpts_optExplain then (Obj.repr ((fun dtb_u_u2221 -> (let dtb_u_u2222 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2216).f_CliOpts_optDiagFormat) then (let dtb_u_u2225 = 0 in (Obj.repr ((fun dtb_u_u2226 -> dtb_u_u2225)))) else ((((((v_printExplainEff dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2203) dtb_u_u2204) dtb_u_u2215))) in (let dtb_u_u2227 = (dtb_u_u2222 dtb_u_u2221) in ((((((((((((v_buildOneGo_u_udirect dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2203) dtb_u_u2204) dtb_u_u2211) dtb_u_u2212) dtb_u_u2213) dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2221)))))) else (((((((((((v_buildOneGo dtb_u_u2200) dtb_u_u2201) dtb_u_u2202) dtb_u_u2203) dtb_u_u2204) dtb_u_u2211) dtb_u_u2212) dtb_u_u2213) dtb_u_u2214) dtb_u_u2215) dtb_u_u2216)))

# 1968 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2222 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2225 = 0 in (Obj.repr ((fun dtb_u_u2226 -> dtb_u_u2225)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2227 = (dtb_u_u2222 _u_ueffTok) in ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok))) else ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok)))

# 1847 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2228 : string) (dtb_u_u2229 : string) (dtb_u_u2230 : string) (dtb_u_u2231 : string) (dtb_u_u2232 : string) (dtb_u_u2239 : bool) (dtb_u_u2240 : bool) (dtb_u_u2241 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2242 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2243 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2244 : int) (dtb_u_u2245 : t_CliOpts) -> (match dtb_u_u2243 with
  | Core.C_List__x58__x58_ (dtb_u_u2246, dtb_u_u2247) -> (Obj.repr ((fun dtb_u_u2252 -> (let dtb_u_u2255 = ((((((((((((v_buildOne_u_udirect dtb_u_u2228) dtb_u_u2229) dtb_u_u2230) dtb_u_u2231) dtb_u_u2232) dtb_u_u2239) dtb_u_u2240) dtb_u_u2241) dtb_u_u2242) dtb_u_u2246) dtb_u_u2245) dtb_u_u2252) in (let dtb_u_u2256 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2255) > dtb_u_u2244) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2255) else dtb_u_u2244) in (((((((((((((v_buildTargets_u_udirect dtb_u_u2228) dtb_u_u2229) dtb_u_u2230) dtb_u_u2231) dtb_u_u2232) dtb_u_u2239) dtb_u_u2240) dtb_u_u2241) dtb_u_u2242) dtb_u_u2247) dtb_u_u2256) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2255)) dtb_u_u2252))))))
  | Core.C_List_Nil -> (let dtb_u_u2258 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2244; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2245 } in (Obj.repr ((fun dtb_u_u2259 -> dtb_u_u2258))))
  | _ -> failwith "DT: impossible branch"
))
# 1847 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc5 : int) (mc6 : t_CliOpts) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u2246, dtb_u_u2247) -> (let dtb_u_u2255 = ((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2246) mc6) _u_ueffTok) in (let dtb_u_u2256 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2255) > mc5) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2255) else mc5) in (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2247) dtb_u_u2256) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2255)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u2258 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } in dtb_u_u2258)
  | _ -> failwith "DT: impossible branch"
))

# 1793 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2260 : string) (dtb_u_u2261 : string) (dtb_u_u2262 : string) (dtb_u_u2263 : string) (dtb_u_u2264 : string) (dtb_u_u2271 : bool) (dtb_u_u2272 : string) (dtb_u_u2273 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2274 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2275 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2276 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2281 -> (let dtb_u_u2284 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2260) dtb_u_u2263) dtb_u_u2272) dtb_u_u2281) in (match dtb_u_u2284 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2285) -> (((((v_printDiag_u_udirect dtb_u_u2260) dtb_u_u2261) dtb_u_u2276) dtb_u_u2285) dtb_u_u2281)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2286) -> (let dtb_u_u2292 = Obj.obj ((match dtb_u_u2275 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2294) -> (let dtb_u_u2296 = false in (Obj.repr ((fun dtb_u_u2297 -> dtb_u_u2296))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage dtb_u_u2260) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2286))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2298 = (dtb_u_u2292 dtb_u_u2281) in (if dtb_u_u2298 then (((v_withOpts_u_udirect dtb_u_u2276) ((v_printErr dtb_u_u2261) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2286)))) dtb_u_u2281) else (match ((v_selectBuildTargets dtb_u_u2274) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2286)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2299) -> (((((v_printDiag_u_udirect dtb_u_u2260) dtb_u_u2261) dtb_u_u2276) dtb_u_u2299) dtb_u_u2281)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2300) -> (((((((((((((v_buildTargets_u_udirect dtb_u_u2260) dtb_u_u2261) dtb_u_u2262) dtb_u_u2263) dtb_u_u2264) dtb_u_u2271) (v_workspaceMultiOut dtb_u_u2286)) dtb_u_u2273) dtb_u_u2275) dtb_u_u2300) 0) dtb_u_u2276) dtb_u_u2281)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1793 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2284 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2284 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2285) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2285) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2286) -> (let dtb_u_u2292 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2294) -> (let dtb_u_u2296 = false in (Obj.repr ((fun dtb_u_u2297 -> dtb_u_u2296))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2286))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2298 = (dtb_u_u2292 _u_ueffTok) in (if dtb_u_u2298 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2286)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2286)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2299) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2299) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2300) -> (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2286)) outM) entryM) dtb_u_u2300) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1718 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut19 = args in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__460, dtb__461) -> (if (dtb__460 = "--no-compile") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb__461) o) else (if (dtb__460 = "--explain") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__461) (v_markExplain o)) else (if (dtb__460 = "--release") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__461) (v_markRelease o)) else (if (dtb__460 = "--wasm-opt") then (match dtb__461 with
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
)))))))))))
  | Core.C_List_Nil -> (((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1718 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2320 = args in (match dtb_u_u2320 with
  | Core.C_List__x58__x58_ (dtb_u_u2321, dtb_u_u2322) -> (if (dtb_u_u2321 = "--no-compile") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb_u_u2322) o) _u_ueffTok) else (if (dtb_u_u2321 = "--explain") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2322) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2321 = "--release") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2322) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2321 = "--wasm-opt") then (match dtb_u_u2322 with
  | Core.C_List__x58__x58_ (dtb_u_u2323, dtb_u_u2324) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2323) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2323)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2323) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2325) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2324) ((v_markWasmOpt dtb_u_u2325) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2321 = "--opt") then (match dtb_u_u2322 with
  | Core.C_List__x58__x58_ (dtb_u_u2326, dtb_u_u2327) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2326) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2326)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2326) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2328) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2327) ((v_markOptLevel dtb_u_u2328) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2321 = "--target") then (match dtb_u_u2322 with
  | Core.C_List__x58__x58_ (dtb_u_u2329, dtb_u_u2330) -> (if (v_isKnownTarget dtb_u_u2329) then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2330) ((v_markTarget dtb_u_u2329) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2321) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2321)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2321))) pkg) entry) dtb_u_u2322) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2331) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2321 = "--out") then (match dtb_u_u2322 with
  | Core.C_List__x58__x58_ (dtb_u_u2332, dtb_u_u2333) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2332) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2332)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2332))) dir) pkg) entry) dtb_u_u2333) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2334) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2321 = "--entry") then (match dtb_u_u2322 with
  | Core.C_List__x58__x58_ (dtb_u_u2335, dtb_u_u2336) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2335) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2335)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2335))) dtb_u_u2336) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2337) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2321 = "--package") then (match dtb_u_u2322 with
  | Core.C_List__x58__x58_ (dtb_u_u2338, dtb_u_u2339) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2338) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2338)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2338))) entry) dtb_u_u2339) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2340) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2321) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2321)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2321))) pkg) entry) dtb_u_u2322) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2341) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | Core.C_List_Nil -> ((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1715 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1715 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 2075 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__481, dtb__482) -> (if (dtb__481 = "--lang") then (match dtb__482 with
  | Core.C_List__x58__x58_ (dtb__483, dtb__484) -> (((v_stripLangGo dtb__484) mc1) dtb__483)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__481) then (((v_stripLangGo dtb__482) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__481) - 7))) dtb__481)) else (((v_stripLangGo dtb__482) (Core.C_List__x58__x58_ (dtb__481, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 2071 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string Core.t_List) -> (((v_stripLangGo args) Core.C_List_Nil) "en"))

# 2088 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (if (if (dtb__485 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__485)) then true else (v_hasLangFlag dtb__486))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2096 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__487, dtb__488) -> (if (dtb__487 = "--continue-on-error") then (((v_stripContinueGo dtb__488) mc1) true) else (((v_stripContinueGo dtb__488) (Core.C_List__x58__x58_ (dtb__487, mc1))) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 2093 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string Core.t_List) -> (((v_stripContinueGo args) Core.C_List_Nil) false))

# 2144 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2373 : string) (dtb_u_u2374 : string) (dtb_u_u2378 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2379 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2380 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u2381 : t_CliOpts) -> (let dtb_u_u2382 = ((v_takeDiags (dtb_u_u2381).f_CliOpts_optMaxErrors) dtb_u_u2380) in (Obj.repr ((fun dtb_u_u2387 -> (let dtb_u_u2390 = ((((((v_printDiagList_u_udirect dtb_u_u2373) dtb_u_u2374) dtb_u_u2381) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2378); "] "])) dtb_u_u2382) dtb_u_u2387) in (if ((B_dData_dList.v_length dtb_u_u2382) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2373) dtb_u_u2374) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2390)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2378); "] "])) dtb_u_u2379) dtb_u_u2387) else (let dtb_u_u2392 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2390) } in dtb_u_u2392))))))))

# 2144 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2382 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2390 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2382) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2382) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2390)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2392 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2390) } in dtb_u_u2392)))))

# 2117 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2394 : string) (dtb_u_u2395 : string) (dtb_u_u2396 : string) (dtb_u_u2397 : string) (dtb_u_u2403 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2404 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2405 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2410 -> (let dtb_u_u2413 = (((((v_appContextEff_u_udirect dtb_u_u2394) dtb_u_u2396) (dtb_u_u2405).f_CliOpts_optRelease) dtb_u_u2403) dtb_u_u2410) in (match dtb_u_u2413 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2414) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2394) dtb_u_u2395) dtb_u_u2405) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2403); "] "])) dtb_u_u2414) dtb_u_u2410)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2415) -> (let dtb_u_u2423 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2394) dtb_u_u2396) dtb_u_u2397) dtb_u_u2415) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2403)) dtb_u_u2410) in (match dtb_u_u2423 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2424) -> (((((((v_printRecovered_u_udirect dtb_u_u2394) dtb_u_u2395) dtb_u_u2403) dtb_u_u2404) dtb_u_u2424) dtb_u_u2405) dtb_u_u2410)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2425) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2394) dtb_u_u2395) dtb_u_u2405) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2403); "] "])) dtb_u_u2425) dtb_u_u2410)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 2117 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2413 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2413 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2414) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2414) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2415) -> (let dtb_u_u2423 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2415) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2423 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2424) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2424) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2425) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2425) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 2131 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2426 : string) (dtb_u_u2427 : string) (dtb_u_u2428 : string) (dtb_u_u2429 : string) (dtb_u_u2435 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2436 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2437 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2435) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2438) -> (Obj.repr ((fun dtb_u_u2443 -> (let dtb_u_u2446 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2426) dtb_u_u2428) dtb_u_u2429) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2437).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2435))) dtb_u_u2438) dtb_u_u2443) in (match dtb_u_u2446 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2447) -> (((((((v_printRecovered_u_udirect dtb_u_u2426) dtb_u_u2427) dtb_u_u2435) dtb_u_u2436) dtb_u_u2447) dtb_u_u2437) dtb_u_u2443)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2448) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2426) dtb_u_u2427) dtb_u_u2437) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2435); "] "])) dtb_u_u2448) dtb_u_u2443)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2426) dtb_u_u2427) dtb_u_u2437) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2435); "] "])) dtb_u_u2436)
  | _ -> failwith "DT: impossible branch"
))

# 2131 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2438) -> (let dtb_u_u2446 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2438) _u_ueffTok) in (match dtb_u_u2446 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2447) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2447) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2448) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2448) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 2110 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2449 : string) (dtb_u_u2450 : string) (dtb_u_u2451 : string) (dtb_u_u2452 : string) (dtb_u_u2458 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2459 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2460 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2465 -> (let dtb_u_u2468 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2449) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2458)) dtb_u_u2465) in (if dtb_u_u2468 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2449) dtb_u_u2450) dtb_u_u2451) dtb_u_u2452) dtb_u_u2458) dtb_u_u2459) dtb_u_u2460) dtb_u_u2465) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2449) dtb_u_u2450) dtb_u_u2451) dtb_u_u2452) dtb_u_u2458) dtb_u_u2459) dtb_u_u2460) dtb_u_u2465)))))))

# 2110 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2468 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2468 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 2101 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 2101 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1438 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2481 : string) (dtb_u_u2482 : string) (dtb_u_u2483 : string) (dtb_u_u2484 : string) (dtb_u_u2485 : string) (dtb_u_u2492 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2493 : bool) (dtb_u_u2494 : Driver_dCompile.t_CheckScopes) (dtb_u_u2495 : t_CliOpts) (dtb_u_u2496 : int) -> (Obj.repr ((fun dtb_u_u2501 -> (let dtb_u_u2504 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2481) dtb_u_u2483) dtb_u_u2484) dtb_u_u2485) (dtb_u_u2495).f_CliOpts_optRelease) (if dtb_u_u2493 then true else (dtb_u_u2495).f_CliOpts_optFix)) dtb_u_u2494) dtb_u_u2492) dtb_u_u2501) in (match dtb_u_u2504 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2505) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2481) dtb_u_u2482) dtb_u_u2484) dtb_u_u2485) dtb_u_u2492) dtb_u_u2505) dtb_u_u2495) dtb_u_u2501)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2506) -> (let dtb_u_u2514 = ((((v_applyCheckPolicy_u_udirect dtb_u_u2481) dtb_u_u2495) dtb_u_u2506) dtb_u_u2501) in (match dtb_u_u2514 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2515) -> (let dtb_u_u2523 = (((((v_printDiag_u_udirect dtb_u_u2481) dtb_u_u2482) dtb_u_u2495) dtb_u_u2515) dtb_u_u2501) in (let dtb_u_u2525 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2495 } in dtb_u_u2525))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2527) -> (let dtb_u_u2528 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2492)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2527)) in (if (dtb_u_u2496 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2481) dtb_u_u2482) dtb_u_u2492) dtb_u_u2528) dtb_u_u2495) dtb_u_u2501) else (let dtb_u_u2536 = (((v_applyFixableWarnings_u_udirect dtb_u_u2481) dtb_u_u2528) dtb_u_u2501) in (let dtb_u_u2537 = dtb_u_u2536 in (match dtb_u_u2537 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2538) -> (match dtb_u_u2538 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2539; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2540 } -> (if (dtb_u_u2539 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2481) dtb_u_u2482) dtb_u_u2492) dtb_u_u2528) dtb_u_u2495) dtb_u_u2501) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2481) dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2485) dtb_u_u2492) dtb_u_u2493) dtb_u_u2494) dtb_u_u2495) (dtb_u_u2496 - 1)) dtb_u_u2501))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2541) -> (((((v_printDiag_u_udirect dtb_u_u2481) dtb_u_u2482) dtb_u_u2495) dtb_u_u2541) dtb_u_u2501)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1438 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2504 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2504 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2505) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2505) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2506) -> (let dtb_u_u2514 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u2506) _u_ueffTok) in (match dtb_u_u2514 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2515) -> (let dtb_u_u2523 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2515) _u_ueffTok) in (let dtb_u_u2525 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2525))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2527) -> (let dtb_u_u2528 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2527)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2528) o) _u_ueffTok) else (let dtb_u_u2536 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2528) _u_ueffTok) in (let dtb_u_u2537 = dtb_u_u2536 in (match dtb_u_u2537 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2538) -> (match dtb_u_u2538 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2539; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2540 } -> (if (dtb_u_u2539 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2528) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2541) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2541) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1533 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2542 : string) (dtb_u_u2543 : string) (dtb_u_u2544 : string) (dtb_u_u2545 : string) (dtb_u_u2546 : string) (dtb_u_u2553 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2554 : bool) (dtb_u_u2555 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2560 -> (let dtb_u_u2563 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2542) dtb_u_u2553) dtb_u_u2555) dtb_u_u2560) in (let dtb_u_u2569 = Obj.obj ((if (if (dtb_u_u2555).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (dtb_u_u2555).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2542) dtb_u_u2543) dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) dtb_u_u2553) else (let dtb_u_u2572 = 0 in (Obj.repr ((fun dtb_u_u2573 -> dtb_u_u2572)))))) in (let dtb_u_u2574 = (dtb_u_u2569 dtb_u_u2560) in (let dtb_u_u2580 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2563) then (if (dtb_u_u2555).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2542) dtb_u_u2543) dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) dtb_u_u2553) dtb_u_u2554) dtb_u_u2563) dtb_u_u2555) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2586 -> (let dtb_u_u2589 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2542) dtb_u_u2544) dtb_u_u2545) dtb_u_u2546) (dtb_u_u2555).f_CliOpts_optRelease) dtb_u_u2554) dtb_u_u2563) dtb_u_u2553) dtb_u_u2586) in (match dtb_u_u2589 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2590) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2542) dtb_u_u2543) dtb_u_u2545) dtb_u_u2546) dtb_u_u2553) dtb_u_u2590) dtb_u_u2555) dtb_u_u2586)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2591) -> (let dtb_u_u2599 = ((((v_applyCheckPolicy_u_udirect dtb_u_u2542) dtb_u_u2555) dtb_u_u2591) dtb_u_u2586) in (match dtb_u_u2599 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2600) -> (let dtb_u_u2608 = (((((v_printDiag_u_udirect dtb_u_u2542) dtb_u_u2543) dtb_u_u2555) dtb_u_u2600) dtb_u_u2586) in (let dtb_u_u2610 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2555 } in dtb_u_u2610))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2612) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2542) dtb_u_u2543) dtb_u_u2553) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2553)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2612))) dtb_u_u2555) dtb_u_u2586)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2614 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2555 } in (Obj.repr ((fun dtb_u_u2615 -> dtb_u_u2614)))))) in (let dtb_u_u2616 = (dtb_u_u2580 dtb_u_u2560) in (if (Core.v_not (dtb_u_u2563).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2618 = dtb_u_u2616 in dtb_u_u2618) else (let dtb_u_u2627 = (((((((v_checkPackageTests_u_udirect dtb_u_u2542) dtb_u_u2543) dtb_u_u2545) dtb_u_u2546) dtb_u_u2553) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2616)) dtb_u_u2560) in (let dtb_u_u2629 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2627) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2616)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2627) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2616)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2627) } in dtb_u_u2629))))))))))))

# 1533 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2563 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2569 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2572 = 0 in (Obj.repr ((fun dtb_u_u2573 -> dtb_u_u2572)))))) in (let dtb_u_u2574 = (dtb_u_u2569 _u_ueffTok) in (let dtb_u_u2580 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2563) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2563) o) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2586 -> (let dtb_u_u2589 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2563) pkg) dtb_u_u2586) in (match dtb_u_u2589 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2590) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2590) o) dtb_u_u2586)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2591) -> (let dtb_u_u2599 = ((((v_applyCheckPolicy_u_udirect nFs) o) dtb_u_u2591) dtb_u_u2586) in (match dtb_u_u2599 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2600) -> (let dtb_u_u2608 = (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2600) dtb_u_u2586) in (let dtb_u_u2610 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2610))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2612) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2612))) o) dtb_u_u2586)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2614 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun dtb_u_u2615 -> dtb_u_u2614)))))) in (let dtb_u_u2616 = (dtb_u_u2580 _u_ueffTok) in (if (Core.v_not (dtb_u_u2563).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2618 = dtb_u_u2616 in dtb_u_u2618) else (let dtb_u_u2627 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2616)) _u_ueffTok) in (let dtb_u_u2629 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2627) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2616)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2627) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2616)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2627) } in dtb_u_u2629)))))))))

# 1101 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2631 : string) (dtb_u_u2632 : string) (dtb_u_u2633 : string) (dtb_u_u2634 : string) (dtb_u_u2635 : string) (dtb_u_u2642 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2643 : int) (dtb_u_u2644 : t_CliOpts) -> (let dtb_u_u2645 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2642))) dtb_u_u2644) in (let dtb_u_u2646 = (if (if (if (dtb_u_u2645).f_CliOpts_optShowWarnings then true else (dtb_u_u2645).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2645).f_CliOpts_optFix) then true else ((B_dData_dList.v_length (dtb_u_u2645).f_CliOpts_optCheckRules) > 0)) in (Obj.repr ((fun dtb_u_u2651 -> (let dtb_u_u2654 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2631) dtb_u_u2632) dtb_u_u2633) dtb_u_u2634) dtb_u_u2635) dtb_u_u2642) dtb_u_u2646) dtb_u_u2645) dtb_u_u2651) in (let dtb_u_u2656 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2654) > dtb_u_u2643) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2654) else dtb_u_u2643); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2654) } in dtb_u_u2656))))))))

# 1101 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2645 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2646 = (if (if (if (dtb_u_u2645).f_CliOpts_optShowWarnings then true else (dtb_u_u2645).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2645).f_CliOpts_optFix) then true else ((B_dData_dList.v_length (dtb_u_u2645).f_CliOpts_optCheckRules) > 0)) in (let dtb_u_u2654 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2646) dtb_u_u2645) _u_ueffTok) in (let dtb_u_u2656 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2654) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2654) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2654) } in dtb_u_u2656)))))

# 1080 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2658 : string) (dtb_u_u2659 : string) (dtb_u_u2660 : string) (dtb_u_u2661 : string) (dtb_u_u2662 : string) (dtb_u_u2669 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2670 : int) (dtb_u_u2671 : t_CliOpts) -> (match dtb_u_u2669 with
  | Core.C_List__x58__x58_ (dtb_u_u2672, dtb_u_u2673) -> (Obj.repr ((fun dtb_u_u2678 -> (let dtb_u_u2681 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2658) dtb_u_u2659) dtb_u_u2660) dtb_u_u2661) dtb_u_u2662) dtb_u_u2672) dtb_u_u2670) dtb_u_u2671) dtb_u_u2678) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2658) dtb_u_u2659) dtb_u_u2660) dtb_u_u2661) dtb_u_u2662) dtb_u_u2673) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2681)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2681)) dtb_u_u2678)))))
  | Core.C_List_Nil -> (let dtb_u_u2683 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2670; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2671 } in (Obj.repr ((fun dtb_u_u2684 -> dtb_u_u2683))))
  | _ -> failwith "DT: impossible branch"
))
# 1080 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2672, dtb_u_u2673) -> (let dtb_u_u2681 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2672) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2673) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2681)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2681)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u2683 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2683)
  | _ -> failwith "DT: impossible branch"
))

# 1092 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2685 : string) (dtb_u_u2686 : string) (dtb_u_u2687 : string) (dtb_u_u2688 : string) (dtb_u_u2689 : string) (dtb_u_u2696 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2697 : int) (dtb_u_u2698 : t_CliOpts) -> (match dtb_u_u2696 with
  | Core.C_List__x58__x58_ (dtb_u_u2699, dtb_u_u2700) -> (Obj.repr ((fun dtb_u_u2705 -> (let dtb_u_u2708 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2685) dtb_u_u2686) dtb_u_u2687) dtb_u_u2688) dtb_u_u2689) dtb_u_u2699) dtb_u_u2697) dtb_u_u2698) dtb_u_u2705) in (let dtb_u_u2709 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2708) in (if (if (dtb_u_u2698).f_CliOpts_optFailFast then (dtb_u_u2709 <> 0) else false) then (let dtb_u_u2711 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2709; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2708) } in dtb_u_u2711) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2685) dtb_u_u2686) dtb_u_u2687) dtb_u_u2688) dtb_u_u2689) dtb_u_u2700) dtb_u_u2709) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2708)) dtb_u_u2705)))))))
  | Core.C_List_Nil -> (let dtb_u_u2714 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2697; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2698 } in (Obj.repr ((fun dtb_u_u2715 -> dtb_u_u2714))))
  | _ -> failwith "DT: impossible branch"
))
# 1092 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2699, dtb_u_u2700) -> (let dtb_u_u2708 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2699) mc1) mc2) _u_ueffTok) in (let dtb_u_u2709 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2708) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2709 <> 0) else false) then (let dtb_u_u2711 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2709; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2708) } in dtb_u_u2711) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2700) dtb_u_u2709) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2708)) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u2714 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2714)
  | _ -> failwith "DT: impossible branch"
))

# 1025 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2716 : string) (dtb_u_u2717 : string) (dtb_u_u2718 : string) (dtb_u_u2719 : string) (dtb_u_u2720 : string) (dtb_u_u2727 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2728 : int) (dtb_u_u2729 : t_CliOpts) -> (match dtb_u_u2727 with
  | Core.C_List_Nil -> (let dtb_u_u2731 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2728; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2729 } in (Obj.repr ((fun dtb_u_u2732 -> dtb_u_u2731))))
  | _ -> (let dtb_u_u2733 = ((B_dData_dList.v_filter (fun (dtb_u_u2744 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2744)))) dtb_u_u2727) in (let dtb_u_u2734 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2727) in (let dtb_u_u2735 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2733) in (Obj.repr ((fun dtb_u_u2740 -> (let dtb_u_u2743 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2716) dtb_u_u2717) dtb_u_u2718) dtb_u_u2719) dtb_u_u2720) dtb_u_u2734) dtb_u_u2728) dtb_u_u2729) dtb_u_u2740) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2716) dtb_u_u2717) dtb_u_u2718) dtb_u_u2719) dtb_u_u2720) dtb_u_u2733) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2743)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2743)) dtb_u_u2740))))))))
))

# 1025 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u2731 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2731)
  | _ -> (let dtb_u_u2733 = ((B_dData_dList.v_filter (fun (dtb_u_u2744 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2744)))) mc0) in (let dtb_u_u2734 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2735 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2733) in (let dtb_u_u2743 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2734) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2733) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2743)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2743)) _u_ueffTok)))))
))

# 1005 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2745 : string) (dtb_u_u2746 : string) (dtb_u_u2747 : string) (dtb_u_u2748 : string) (dtb_u_u2749 : string) (dtb_u_u2756 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2757 : int) (dtb_u_u2758 : t_CliOpts) -> (match dtb_u_u2756 with
  | Core.C_List__x58__x58_ (dtb_u_u2759, dtb_u_u2760) -> (match dtb_u_u2760 with
  | Core.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2745) dtb_u_u2746) dtb_u_u2747) dtb_u_u2748) dtb_u_u2749) dtb_u_u2759) dtb_u_u2757) dtb_u_u2758)
  | _ -> (let dtb_u_u2761 = (v_markFormatExplicit dtb_u_u2758) in (if (v_isMachineFormat (dtb_u_u2758).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2745) dtb_u_u2746) dtb_u_u2747) dtb_u_u2748) dtb_u_u2749) dtb_u_u2756) dtb_u_u2757) dtb_u_u2761) else ((((((((v_checkPackagesSpawn dtb_u_u2745) dtb_u_u2746) dtb_u_u2747) dtb_u_u2748) dtb_u_u2749) dtb_u_u2756) dtb_u_u2757) dtb_u_u2758)))
)
  | Core.C_List_Nil -> (let dtb_u_u2763 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2757; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2758 } in (Obj.repr ((fun dtb_u_u2764 -> dtb_u_u2763))))
  | _ -> failwith "DT: impossible branch"
))

# 1005 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2759, dtb_u_u2760) -> (match dtb_u_u2760 with
  | Core.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2759) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2761 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2761) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | Core.C_List_Nil -> (let dtb_u_u2763 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2763)
  | _ -> failwith "DT: impossible branch"
))

# 955 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2765 : string) (dtb_u_u2766 : string) (dtb_u_u2767 : string) (dtb_u_u2768 : string) (dtb_u_u2769 : string) (dtb_u_u2776 : string) (dtb_u_u2777 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2782 -> (let dtb_u_u2785 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2765) dtb_u_u2768) dtb_u_u2776) dtb_u_u2782) in (match dtb_u_u2785 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2786) -> (((((v_printDiag_u_udirect dtb_u_u2765) dtb_u_u2766) dtb_u_u2777) dtb_u_u2786) dtb_u_u2782)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2787) -> (((((((((v_checkPackages_u_udirect dtb_u_u2765) dtb_u_u2766) dtb_u_u2767) dtb_u_u2768) dtb_u_u2769) dtb_u_u2787) 0) dtb_u_u2777) dtb_u_u2782)
  | _ -> failwith "DT: impossible branch"
))))))

# 955 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2785 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2785 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2786) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2786) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2787) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2787) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 944 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2788 : string) (dtb_u_u2789 : string) (dtb_u_u2790 : string) (dtb_u_u2791 : string) (dtb_u_u2792 : string) (dtb_u_u2799 : string) (dtb_u_u2800 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2805 -> (let dtb_u_u2808 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2788) dtb_u_u2799) dtb_u_u2805) in (if dtb_u_u2808 then (let dtb_u_u2816 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2788) dtb_u_u2799) dtb_u_u2805) in (if dtb_u_u2816 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2788) dtb_u_u2789) dtb_u_u2790) dtb_u_u2791) dtb_u_u2792) dtb_u_u2799) dtb_u_u2800) dtb_u_u2805) else (((((((v_checkFileEntry_u_udirect dtb_u_u2788) dtb_u_u2789) dtb_u_u2791) dtb_u_u2792) dtb_u_u2799) dtb_u_u2800) dtb_u_u2805))) else (((v_withOpts_u_udirect dtb_u_u2800) ((v_dtPathErr dtb_u_u2789) dtb_u_u2799)) dtb_u_u2805)))))))

# 944 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2808 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2808 then (let dtb_u_u2816 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2816 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 926 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__562, dtb__563) -> (if (dtb__562 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markRelease mc2)) else (if (dtb__562 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markExplain mc2)) else (if (dtb__562 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markFix mc2)) else (if (dtb__562 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__562 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__562 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__562 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__563) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__562) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__562)) else (match dtb__563 with
  | Core.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__562) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | Core.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 926 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u2831, dtb_u_u2832) -> (if (dtb_u_u2831 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2831 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2831 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2831 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2831 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2831 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2831 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2832) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2831) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2831)) _u_ueffTok) else (match dtb_u_u2832 with
  | Core.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2831) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 626 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (match args with
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | Core.C_List__x58__x58_ (dtb__564, dtb__565) -> (if (dtb__564 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__565) o) else (if (dtb__564 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__564 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__564 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__564 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__564) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__564)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__564)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 626 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | Core.C_List__x58__x58_ (dtb_u_u2849, dtb_u_u2850) -> (if (dtb_u_u2849 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2850) o) _u_ueffTok) else (if (dtb_u_u2849 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2850) o) _u_ueffTok) else (if (dtb_u_u2849 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2850) o) _u_ueffTok) else (if (dtb_u_u2849 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2850) o) _u_ueffTok) else (if (dtb_u_u2849 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2849 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2849 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2849 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2849) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2849)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2849)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 561 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2851 : string) (dtb_u_u2852 : string) (dtb_u_u2853 : string) (dtb_u_u2854 : string) (dtb_u_u2855 : string) (dtb_u_u2856 : string) (dtb_u_u2864 : string) (dtb_u_u2865 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u2870 -> (let dtb_u_u2873 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2856) dtb_u_u2870) in (let dtb_u_u2874 = (v_stripDiagFormat dtb_u_u2865) in (let dtb_u_u2875 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2874)) in (let dtb_u_u2876 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2875)) in (let dtb_u_u2877 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2876)) in (let dtb_u_u2878 = (v_stripContinueOnError dtb_u_u2877) in (let dtb_u_u2879 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2875) in (let dtb_u_u2880 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2874) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2890) -> dtb_u_u2890
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2879 = "en") then (if dtb_u_u2873 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2881 = { f_CliOpts_optDiagFormat = dtb_u_u2880; f_CliOpts_optDiagLang = dtb_u_u2879; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2865); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2865); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2865) then true else (v_hasShowWarnings dtb_u_u2865)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2865); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2865) then true else (v_hasShowWarnings dtb_u_u2865)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2865); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2876); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2878); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2865); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2865); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2865); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing; f_CliOpts_optCheckRules = Core.C_List_Nil } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2878)) then (((v_helpFor_u_udirect dtb_u_u2852) dtb_u_u2864) dtb_u_u2870) else (let dtb_u_u2889 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2851) dtb_u_u2852) dtb_u_u2853) dtb_u_u2854) dtb_u_u2855) dtb_u_u2856) dtb_u_u2864) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2878))))) dtb_u_u2881) dtb_u_u2870) in ((((((v_flushSarif_u_udirect dtb_u_u2851) dtb_u_u2852) dtb_u_u2854) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2889)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2889)) dtb_u_u2870))))))))))))))))

# 561 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) _u_ueffTok -> (let dtb_u_u2873 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2874 = (v_stripDiagFormat args) in (let dtb_u_u2875 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2874)) in (let dtb_u_u2876 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2875)) in (let dtb_u_u2877 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2876)) in (let dtb_u_u2878 = (v_stripContinueOnError dtb_u_u2877) in (let dtb_u_u2879 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2875) in (let dtb_u_u2880 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2874) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2890) -> dtb_u_u2890
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2879 = "en") then (if dtb_u_u2873 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2881 = { f_CliOpts_optDiagFormat = dtb_u_u2880; f_CliOpts_optDiagLang = dtb_u_u2879; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2876); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2878); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing; f_CliOpts_optCheckRules = Core.C_List_Nil } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2878)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2889 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2878))))) dtb_u_u2881) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2889)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2889)) _u_ueffTok)))))))))))))

# 76 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 76 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 80 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__571; f_CliOpts_optDiagLang = dtb__572; f_CliOpts_optLangExplicit = dtb__573; f_CliOpts_optDenyWarnings = dtb__574; f_CliOpts_optShowWarnings = dtb__575; f_CliOpts_optFormatExplicit = dtb__576; f_CliOpts_optWarningsExplicit = dtb__577; f_CliOpts_optDenyExplicit = dtb__578; f_CliOpts_optMaxErrors = dtb__579; f_CliOpts_optContinueOnError = dtb__580; f_CliOpts_optSarifItems = dtb__581; f_CliOpts_optRelease = dtb__582; f_CliOpts_optShowCascade = dtb__583; f_CliOpts_optWithSources = dtb__584; f_CliOpts_optFailFast = dtb__585; f_CliOpts_optTarget = dtb__586; f_CliOpts_optWasmOpt = dtb__587; f_CliOpts_optOptLevel = dtb__588; f_CliOpts_optExplain = dtb__589; f_CliOpts_optFix = dtb__590; f_CliOpts_optCheckScopes = dtb__591; f_CliOpts_optCheckRules = dtb__592 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))

# 81 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__593; f_CliOpts_optDiagLang = dtb__594; f_CliOpts_optLangExplicit = dtb__595; f_CliOpts_optDenyWarnings = dtb__596; f_CliOpts_optShowWarnings = dtb__597; f_CliOpts_optFormatExplicit = dtb__598; f_CliOpts_optWarningsExplicit = dtb__599; f_CliOpts_optDenyExplicit = dtb__600; f_CliOpts_optMaxErrors = dtb__601; f_CliOpts_optContinueOnError = dtb__602; f_CliOpts_optSarifItems = dtb__603; f_CliOpts_optRelease = dtb__604; f_CliOpts_optShowCascade = dtb__605; f_CliOpts_optWithSources = dtb__606; f_CliOpts_optFailFast = dtb__607; f_CliOpts_optTarget = dtb__608; f_CliOpts_optWasmOpt = dtb__609; f_CliOpts_optOptLevel = dtb__610; f_CliOpts_optExplain = dtb__611; f_CliOpts_optFix = dtb__612; f_CliOpts_optCheckScopes = dtb__613; f_CliOpts_optCheckRules = dtb__614 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 82 "app/Vunac/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__615; f_CliOpts_optDiagLang = dtb__616; f_CliOpts_optLangExplicit = dtb__617; f_CliOpts_optDenyWarnings = dtb__618; f_CliOpts_optShowWarnings = dtb__619; f_CliOpts_optFormatExplicit = dtb__620; f_CliOpts_optWarningsExplicit = dtb__621; f_CliOpts_optDenyExplicit = dtb__622; f_CliOpts_optMaxErrors = dtb__623; f_CliOpts_optContinueOnError = dtb__624; f_CliOpts_optSarifItems = dtb__625; f_CliOpts_optRelease = dtb__626; f_CliOpts_optShowCascade = dtb__627; f_CliOpts_optWithSources = dtb__628; f_CliOpts_optFailFast = dtb__629; f_CliOpts_optTarget = dtb__630; f_CliOpts_optWasmOpt = dtb__631; f_CliOpts_optOptLevel = dtb__632; f_CliOpts_optExplain = dtb__633; f_CliOpts_optFix = dtb__634; f_CliOpts_optCheckScopes = dtb__635; f_CliOpts_optCheckRules = dtb__636 } -> dtb__617
  | _ -> failwith "DT: impossible branch"
))

# 83 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__637; f_CliOpts_optDiagLang = dtb__638; f_CliOpts_optLangExplicit = dtb__639; f_CliOpts_optDenyWarnings = dtb__640; f_CliOpts_optShowWarnings = dtb__641; f_CliOpts_optFormatExplicit = dtb__642; f_CliOpts_optWarningsExplicit = dtb__643; f_CliOpts_optDenyExplicit = dtb__644; f_CliOpts_optMaxErrors = dtb__645; f_CliOpts_optContinueOnError = dtb__646; f_CliOpts_optSarifItems = dtb__647; f_CliOpts_optRelease = dtb__648; f_CliOpts_optShowCascade = dtb__649; f_CliOpts_optWithSources = dtb__650; f_CliOpts_optFailFast = dtb__651; f_CliOpts_optTarget = dtb__652; f_CliOpts_optWasmOpt = dtb__653; f_CliOpts_optOptLevel = dtb__654; f_CliOpts_optExplain = dtb__655; f_CliOpts_optFix = dtb__656; f_CliOpts_optCheckScopes = dtb__657; f_CliOpts_optCheckRules = dtb__658 } -> dtb__640
  | _ -> failwith "DT: impossible branch"
))

# 84 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__659; f_CliOpts_optDiagLang = dtb__660; f_CliOpts_optLangExplicit = dtb__661; f_CliOpts_optDenyWarnings = dtb__662; f_CliOpts_optShowWarnings = dtb__663; f_CliOpts_optFormatExplicit = dtb__664; f_CliOpts_optWarningsExplicit = dtb__665; f_CliOpts_optDenyExplicit = dtb__666; f_CliOpts_optMaxErrors = dtb__667; f_CliOpts_optContinueOnError = dtb__668; f_CliOpts_optSarifItems = dtb__669; f_CliOpts_optRelease = dtb__670; f_CliOpts_optShowCascade = dtb__671; f_CliOpts_optWithSources = dtb__672; f_CliOpts_optFailFast = dtb__673; f_CliOpts_optTarget = dtb__674; f_CliOpts_optWasmOpt = dtb__675; f_CliOpts_optOptLevel = dtb__676; f_CliOpts_optExplain = dtb__677; f_CliOpts_optFix = dtb__678; f_CliOpts_optCheckScopes = dtb__679; f_CliOpts_optCheckRules = dtb__680 } -> dtb__663
  | _ -> failwith "DT: impossible branch"
))

# 85 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__681; f_CliOpts_optDiagLang = dtb__682; f_CliOpts_optLangExplicit = dtb__683; f_CliOpts_optDenyWarnings = dtb__684; f_CliOpts_optShowWarnings = dtb__685; f_CliOpts_optFormatExplicit = dtb__686; f_CliOpts_optWarningsExplicit = dtb__687; f_CliOpts_optDenyExplicit = dtb__688; f_CliOpts_optMaxErrors = dtb__689; f_CliOpts_optContinueOnError = dtb__690; f_CliOpts_optSarifItems = dtb__691; f_CliOpts_optRelease = dtb__692; f_CliOpts_optShowCascade = dtb__693; f_CliOpts_optWithSources = dtb__694; f_CliOpts_optFailFast = dtb__695; f_CliOpts_optTarget = dtb__696; f_CliOpts_optWasmOpt = dtb__697; f_CliOpts_optOptLevel = dtb__698; f_CliOpts_optExplain = dtb__699; f_CliOpts_optFix = dtb__700; f_CliOpts_optCheckScopes = dtb__701; f_CliOpts_optCheckRules = dtb__702 } -> dtb__686
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__703; f_CliOpts_optDiagLang = dtb__704; f_CliOpts_optLangExplicit = dtb__705; f_CliOpts_optDenyWarnings = dtb__706; f_CliOpts_optShowWarnings = dtb__707; f_CliOpts_optFormatExplicit = dtb__708; f_CliOpts_optWarningsExplicit = dtb__709; f_CliOpts_optDenyExplicit = dtb__710; f_CliOpts_optMaxErrors = dtb__711; f_CliOpts_optContinueOnError = dtb__712; f_CliOpts_optSarifItems = dtb__713; f_CliOpts_optRelease = dtb__714; f_CliOpts_optShowCascade = dtb__715; f_CliOpts_optWithSources = dtb__716; f_CliOpts_optFailFast = dtb__717; f_CliOpts_optTarget = dtb__718; f_CliOpts_optWasmOpt = dtb__719; f_CliOpts_optOptLevel = dtb__720; f_CliOpts_optExplain = dtb__721; f_CliOpts_optFix = dtb__722; f_CliOpts_optCheckScopes = dtb__723; f_CliOpts_optCheckRules = dtb__724 } -> dtb__709
  | _ -> failwith "DT: impossible branch"
))

# 87 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__725; f_CliOpts_optDiagLang = dtb__726; f_CliOpts_optLangExplicit = dtb__727; f_CliOpts_optDenyWarnings = dtb__728; f_CliOpts_optShowWarnings = dtb__729; f_CliOpts_optFormatExplicit = dtb__730; f_CliOpts_optWarningsExplicit = dtb__731; f_CliOpts_optDenyExplicit = dtb__732; f_CliOpts_optMaxErrors = dtb__733; f_CliOpts_optContinueOnError = dtb__734; f_CliOpts_optSarifItems = dtb__735; f_CliOpts_optRelease = dtb__736; f_CliOpts_optShowCascade = dtb__737; f_CliOpts_optWithSources = dtb__738; f_CliOpts_optFailFast = dtb__739; f_CliOpts_optTarget = dtb__740; f_CliOpts_optWasmOpt = dtb__741; f_CliOpts_optOptLevel = dtb__742; f_CliOpts_optExplain = dtb__743; f_CliOpts_optFix = dtb__744; f_CliOpts_optCheckScopes = dtb__745; f_CliOpts_optCheckRules = dtb__746 } -> dtb__732
  | _ -> failwith "DT: impossible branch"
))

# 88 "app/Vunac/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__747; f_CliOpts_optDiagLang = dtb__748; f_CliOpts_optLangExplicit = dtb__749; f_CliOpts_optDenyWarnings = dtb__750; f_CliOpts_optShowWarnings = dtb__751; f_CliOpts_optFormatExplicit = dtb__752; f_CliOpts_optWarningsExplicit = dtb__753; f_CliOpts_optDenyExplicit = dtb__754; f_CliOpts_optMaxErrors = dtb__755; f_CliOpts_optContinueOnError = dtb__756; f_CliOpts_optSarifItems = dtb__757; f_CliOpts_optRelease = dtb__758; f_CliOpts_optShowCascade = dtb__759; f_CliOpts_optWithSources = dtb__760; f_CliOpts_optFailFast = dtb__761; f_CliOpts_optTarget = dtb__762; f_CliOpts_optWasmOpt = dtb__763; f_CliOpts_optOptLevel = dtb__764; f_CliOpts_optExplain = dtb__765; f_CliOpts_optFix = dtb__766; f_CliOpts_optCheckScopes = dtb__767; f_CliOpts_optCheckRules = dtb__768 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 89 "app/Vunac/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__769; f_CliOpts_optDiagLang = dtb__770; f_CliOpts_optLangExplicit = dtb__771; f_CliOpts_optDenyWarnings = dtb__772; f_CliOpts_optShowWarnings = dtb__773; f_CliOpts_optFormatExplicit = dtb__774; f_CliOpts_optWarningsExplicit = dtb__775; f_CliOpts_optDenyExplicit = dtb__776; f_CliOpts_optMaxErrors = dtb__777; f_CliOpts_optContinueOnError = dtb__778; f_CliOpts_optSarifItems = dtb__779; f_CliOpts_optRelease = dtb__780; f_CliOpts_optShowCascade = dtb__781; f_CliOpts_optWithSources = dtb__782; f_CliOpts_optFailFast = dtb__783; f_CliOpts_optTarget = dtb__784; f_CliOpts_optWasmOpt = dtb__785; f_CliOpts_optOptLevel = dtb__786; f_CliOpts_optExplain = dtb__787; f_CliOpts_optFix = dtb__788; f_CliOpts_optCheckScopes = dtb__789; f_CliOpts_optCheckRules = dtb__790 } -> dtb__778
  | _ -> failwith "DT: impossible branch"
))

# 90 "app/Vunac/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__791; f_CliOpts_optDiagLang = dtb__792; f_CliOpts_optLangExplicit = dtb__793; f_CliOpts_optDenyWarnings = dtb__794; f_CliOpts_optShowWarnings = dtb__795; f_CliOpts_optFormatExplicit = dtb__796; f_CliOpts_optWarningsExplicit = dtb__797; f_CliOpts_optDenyExplicit = dtb__798; f_CliOpts_optMaxErrors = dtb__799; f_CliOpts_optContinueOnError = dtb__800; f_CliOpts_optSarifItems = dtb__801; f_CliOpts_optRelease = dtb__802; f_CliOpts_optShowCascade = dtb__803; f_CliOpts_optWithSources = dtb__804; f_CliOpts_optFailFast = dtb__805; f_CliOpts_optTarget = dtb__806; f_CliOpts_optWasmOpt = dtb__807; f_CliOpts_optOptLevel = dtb__808; f_CliOpts_optExplain = dtb__809; f_CliOpts_optFix = dtb__810; f_CliOpts_optCheckScopes = dtb__811; f_CliOpts_optCheckRules = dtb__812 } -> dtb__801
  | _ -> failwith "DT: impossible branch"
))

# 91 "app/Vunac/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__813; f_CliOpts_optDiagLang = dtb__814; f_CliOpts_optLangExplicit = dtb__815; f_CliOpts_optDenyWarnings = dtb__816; f_CliOpts_optShowWarnings = dtb__817; f_CliOpts_optFormatExplicit = dtb__818; f_CliOpts_optWarningsExplicit = dtb__819; f_CliOpts_optDenyExplicit = dtb__820; f_CliOpts_optMaxErrors = dtb__821; f_CliOpts_optContinueOnError = dtb__822; f_CliOpts_optSarifItems = dtb__823; f_CliOpts_optRelease = dtb__824; f_CliOpts_optShowCascade = dtb__825; f_CliOpts_optWithSources = dtb__826; f_CliOpts_optFailFast = dtb__827; f_CliOpts_optTarget = dtb__828; f_CliOpts_optWasmOpt = dtb__829; f_CliOpts_optOptLevel = dtb__830; f_CliOpts_optExplain = dtb__831; f_CliOpts_optFix = dtb__832; f_CliOpts_optCheckScopes = dtb__833; f_CliOpts_optCheckRules = dtb__834 } -> dtb__824
  | _ -> failwith "DT: impossible branch"
))

# 92 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__835; f_CliOpts_optDiagLang = dtb__836; f_CliOpts_optLangExplicit = dtb__837; f_CliOpts_optDenyWarnings = dtb__838; f_CliOpts_optShowWarnings = dtb__839; f_CliOpts_optFormatExplicit = dtb__840; f_CliOpts_optWarningsExplicit = dtb__841; f_CliOpts_optDenyExplicit = dtb__842; f_CliOpts_optMaxErrors = dtb__843; f_CliOpts_optContinueOnError = dtb__844; f_CliOpts_optSarifItems = dtb__845; f_CliOpts_optRelease = dtb__846; f_CliOpts_optShowCascade = dtb__847; f_CliOpts_optWithSources = dtb__848; f_CliOpts_optFailFast = dtb__849; f_CliOpts_optTarget = dtb__850; f_CliOpts_optWasmOpt = dtb__851; f_CliOpts_optOptLevel = dtb__852; f_CliOpts_optExplain = dtb__853; f_CliOpts_optFix = dtb__854; f_CliOpts_optCheckScopes = dtb__855; f_CliOpts_optCheckRules = dtb__856 } -> dtb__847
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__857; f_CliOpts_optDiagLang = dtb__858; f_CliOpts_optLangExplicit = dtb__859; f_CliOpts_optDenyWarnings = dtb__860; f_CliOpts_optShowWarnings = dtb__861; f_CliOpts_optFormatExplicit = dtb__862; f_CliOpts_optWarningsExplicit = dtb__863; f_CliOpts_optDenyExplicit = dtb__864; f_CliOpts_optMaxErrors = dtb__865; f_CliOpts_optContinueOnError = dtb__866; f_CliOpts_optSarifItems = dtb__867; f_CliOpts_optRelease = dtb__868; f_CliOpts_optShowCascade = dtb__869; f_CliOpts_optWithSources = dtb__870; f_CliOpts_optFailFast = dtb__871; f_CliOpts_optTarget = dtb__872; f_CliOpts_optWasmOpt = dtb__873; f_CliOpts_optOptLevel = dtb__874; f_CliOpts_optExplain = dtb__875; f_CliOpts_optFix = dtb__876; f_CliOpts_optCheckScopes = dtb__877; f_CliOpts_optCheckRules = dtb__878 } -> dtb__870
  | _ -> failwith "DT: impossible branch"
))

# 94 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__879; f_CliOpts_optDiagLang = dtb__880; f_CliOpts_optLangExplicit = dtb__881; f_CliOpts_optDenyWarnings = dtb__882; f_CliOpts_optShowWarnings = dtb__883; f_CliOpts_optFormatExplicit = dtb__884; f_CliOpts_optWarningsExplicit = dtb__885; f_CliOpts_optDenyExplicit = dtb__886; f_CliOpts_optMaxErrors = dtb__887; f_CliOpts_optContinueOnError = dtb__888; f_CliOpts_optSarifItems = dtb__889; f_CliOpts_optRelease = dtb__890; f_CliOpts_optShowCascade = dtb__891; f_CliOpts_optWithSources = dtb__892; f_CliOpts_optFailFast = dtb__893; f_CliOpts_optTarget = dtb__894; f_CliOpts_optWasmOpt = dtb__895; f_CliOpts_optOptLevel = dtb__896; f_CliOpts_optExplain = dtb__897; f_CliOpts_optFix = dtb__898; f_CliOpts_optCheckScopes = dtb__899; f_CliOpts_optCheckRules = dtb__900 } -> dtb__893
  | _ -> failwith "DT: impossible branch"
))

# 95 "app/Vunac/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__901; f_CliOpts_optDiagLang = dtb__902; f_CliOpts_optLangExplicit = dtb__903; f_CliOpts_optDenyWarnings = dtb__904; f_CliOpts_optShowWarnings = dtb__905; f_CliOpts_optFormatExplicit = dtb__906; f_CliOpts_optWarningsExplicit = dtb__907; f_CliOpts_optDenyExplicit = dtb__908; f_CliOpts_optMaxErrors = dtb__909; f_CliOpts_optContinueOnError = dtb__910; f_CliOpts_optSarifItems = dtb__911; f_CliOpts_optRelease = dtb__912; f_CliOpts_optShowCascade = dtb__913; f_CliOpts_optWithSources = dtb__914; f_CliOpts_optFailFast = dtb__915; f_CliOpts_optTarget = dtb__916; f_CliOpts_optWasmOpt = dtb__917; f_CliOpts_optOptLevel = dtb__918; f_CliOpts_optExplain = dtb__919; f_CliOpts_optFix = dtb__920; f_CliOpts_optCheckScopes = dtb__921; f_CliOpts_optCheckRules = dtb__922 } -> dtb__916
  | _ -> failwith "DT: impossible branch"
))

# 96 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__923; f_CliOpts_optDiagLang = dtb__924; f_CliOpts_optLangExplicit = dtb__925; f_CliOpts_optDenyWarnings = dtb__926; f_CliOpts_optShowWarnings = dtb__927; f_CliOpts_optFormatExplicit = dtb__928; f_CliOpts_optWarningsExplicit = dtb__929; f_CliOpts_optDenyExplicit = dtb__930; f_CliOpts_optMaxErrors = dtb__931; f_CliOpts_optContinueOnError = dtb__932; f_CliOpts_optSarifItems = dtb__933; f_CliOpts_optRelease = dtb__934; f_CliOpts_optShowCascade = dtb__935; f_CliOpts_optWithSources = dtb__936; f_CliOpts_optFailFast = dtb__937; f_CliOpts_optTarget = dtb__938; f_CliOpts_optWasmOpt = dtb__939; f_CliOpts_optOptLevel = dtb__940; f_CliOpts_optExplain = dtb__941; f_CliOpts_optFix = dtb__942; f_CliOpts_optCheckScopes = dtb__943; f_CliOpts_optCheckRules = dtb__944 } -> dtb__939
  | _ -> failwith "DT: impossible branch"
))

# 98 "app/Vunac/Driver/CompilerCli.vuna"
let v_optOptLevel = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__945; f_CliOpts_optDiagLang = dtb__946; f_CliOpts_optLangExplicit = dtb__947; f_CliOpts_optDenyWarnings = dtb__948; f_CliOpts_optShowWarnings = dtb__949; f_CliOpts_optFormatExplicit = dtb__950; f_CliOpts_optWarningsExplicit = dtb__951; f_CliOpts_optDenyExplicit = dtb__952; f_CliOpts_optMaxErrors = dtb__953; f_CliOpts_optContinueOnError = dtb__954; f_CliOpts_optSarifItems = dtb__955; f_CliOpts_optRelease = dtb__956; f_CliOpts_optShowCascade = dtb__957; f_CliOpts_optWithSources = dtb__958; f_CliOpts_optFailFast = dtb__959; f_CliOpts_optTarget = dtb__960; f_CliOpts_optWasmOpt = dtb__961; f_CliOpts_optOptLevel = dtb__962; f_CliOpts_optExplain = dtb__963; f_CliOpts_optFix = dtb__964; f_CliOpts_optCheckScopes = dtb__965; f_CliOpts_optCheckRules = dtb__966 } -> dtb__962
  | _ -> failwith "DT: impossible branch"
))

# 99 "app/Vunac/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__967; f_CliOpts_optDiagLang = dtb__968; f_CliOpts_optLangExplicit = dtb__969; f_CliOpts_optDenyWarnings = dtb__970; f_CliOpts_optShowWarnings = dtb__971; f_CliOpts_optFormatExplicit = dtb__972; f_CliOpts_optWarningsExplicit = dtb__973; f_CliOpts_optDenyExplicit = dtb__974; f_CliOpts_optMaxErrors = dtb__975; f_CliOpts_optContinueOnError = dtb__976; f_CliOpts_optSarifItems = dtb__977; f_CliOpts_optRelease = dtb__978; f_CliOpts_optShowCascade = dtb__979; f_CliOpts_optWithSources = dtb__980; f_CliOpts_optFailFast = dtb__981; f_CliOpts_optTarget = dtb__982; f_CliOpts_optWasmOpt = dtb__983; f_CliOpts_optOptLevel = dtb__984; f_CliOpts_optExplain = dtb__985; f_CliOpts_optFix = dtb__986; f_CliOpts_optCheckScopes = dtb__987; f_CliOpts_optCheckRules = dtb__988 } -> dtb__985
  | _ -> failwith "DT: impossible branch"
))

# 101 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__989; f_CliOpts_optDiagLang = dtb__990; f_CliOpts_optLangExplicit = dtb__991; f_CliOpts_optDenyWarnings = dtb__992; f_CliOpts_optShowWarnings = dtb__993; f_CliOpts_optFormatExplicit = dtb__994; f_CliOpts_optWarningsExplicit = dtb__995; f_CliOpts_optDenyExplicit = dtb__996; f_CliOpts_optMaxErrors = dtb__997; f_CliOpts_optContinueOnError = dtb__998; f_CliOpts_optSarifItems = dtb__999; f_CliOpts_optRelease = dtb__1000; f_CliOpts_optShowCascade = dtb__1001; f_CliOpts_optWithSources = dtb__1002; f_CliOpts_optFailFast = dtb__1003; f_CliOpts_optTarget = dtb__1004; f_CliOpts_optWasmOpt = dtb__1005; f_CliOpts_optOptLevel = dtb__1006; f_CliOpts_optExplain = dtb__1007; f_CliOpts_optFix = dtb__1008; f_CliOpts_optCheckScopes = dtb__1009; f_CliOpts_optCheckRules = dtb__1010 } -> dtb__1008
  | _ -> failwith "DT: impossible branch"
))

# 103 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1011; f_CliOpts_optDiagLang = dtb__1012; f_CliOpts_optLangExplicit = dtb__1013; f_CliOpts_optDenyWarnings = dtb__1014; f_CliOpts_optShowWarnings = dtb__1015; f_CliOpts_optFormatExplicit = dtb__1016; f_CliOpts_optWarningsExplicit = dtb__1017; f_CliOpts_optDenyExplicit = dtb__1018; f_CliOpts_optMaxErrors = dtb__1019; f_CliOpts_optContinueOnError = dtb__1020; f_CliOpts_optSarifItems = dtb__1021; f_CliOpts_optRelease = dtb__1022; f_CliOpts_optShowCascade = dtb__1023; f_CliOpts_optWithSources = dtb__1024; f_CliOpts_optFailFast = dtb__1025; f_CliOpts_optTarget = dtb__1026; f_CliOpts_optWasmOpt = dtb__1027; f_CliOpts_optOptLevel = dtb__1028; f_CliOpts_optExplain = dtb__1029; f_CliOpts_optFix = dtb__1030; f_CliOpts_optCheckScopes = dtb__1031; f_CliOpts_optCheckRules = dtb__1032 } -> dtb__1031
  | _ -> failwith "DT: impossible branch"
))

# 105 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckRules = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__1033; f_CliOpts_optDiagLang = dtb__1034; f_CliOpts_optLangExplicit = dtb__1035; f_CliOpts_optDenyWarnings = dtb__1036; f_CliOpts_optShowWarnings = dtb__1037; f_CliOpts_optFormatExplicit = dtb__1038; f_CliOpts_optWarningsExplicit = dtb__1039; f_CliOpts_optDenyExplicit = dtb__1040; f_CliOpts_optMaxErrors = dtb__1041; f_CliOpts_optContinueOnError = dtb__1042; f_CliOpts_optSarifItems = dtb__1043; f_CliOpts_optRelease = dtb__1044; f_CliOpts_optShowCascade = dtb__1045; f_CliOpts_optWithSources = dtb__1046; f_CliOpts_optFailFast = dtb__1047; f_CliOpts_optTarget = dtb__1048; f_CliOpts_optWasmOpt = dtb__1049; f_CliOpts_optOptLevel = dtb__1050; f_CliOpts_optExplain = dtb__1051; f_CliOpts_optFix = dtb__1052; f_CliOpts_optCheckScopes = dtb__1053; f_CliOpts_optCheckRules = dtb__1054 } -> dtb__1054
  | _ -> failwith "DT: impossible branch"
))

# 1178 "app/Vunac/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1055; f_RangeEdit_reEnd = dtb__1056; f_RangeEdit_reText = dtb__1057 } -> dtb__1055
  | _ -> failwith "DT: impossible branch"
))

# 1179 "app/Vunac/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1058; f_RangeEdit_reEnd = dtb__1059; f_RangeEdit_reText = dtb__1060 } -> dtb__1059
  | _ -> failwith "DT: impossible branch"
))

# 1180 "app/Vunac/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__1061; f_RangeEdit_reEnd = dtb__1062; f_RangeEdit_reText = dtb__1063 } -> dtb__1063
  | _ -> failwith "DT: impossible branch"
))

# 1293 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1064; f_PreparedFix_pfText = dtb__1065; f_PreparedFix_pfCount = dtb__1066 } -> dtb__1064
  | _ -> failwith "DT: impossible branch"
))

# 1294 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1067; f_PreparedFix_pfText = dtb__1068; f_PreparedFix_pfCount = dtb__1069 } -> dtb__1068
  | _ -> failwith "DT: impossible branch"
))

# 1295 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__1070; f_PreparedFix_pfText = dtb__1071; f_PreparedFix_pfCount = dtb__1072 } -> dtb__1072
  | _ -> failwith "DT: impossible branch"
))
