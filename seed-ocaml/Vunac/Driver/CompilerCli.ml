open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic Core.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optOptLevel : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 50 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--opt N] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] [--opt N] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--opt N] [--out DIR] [--package NAME] [--entry FILE] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --opt N                vuna \228\190\167 IR \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 2\239\188\155O2 = \230\151\162\230\156\137\233\147\190\239\188\137\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 70 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 106 "app/Vunac/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 110 "app/Vunac/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 114 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 118 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 125 "app/Vunac/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 129 "app/Vunac/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 133 "app/Vunac/Driver/CompilerCli.vuna"
let v_markOptLevel = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optOptLevel = n })

# 137 "app/Vunac/Driver/CompilerCli.vuna"
let v_cliOptLevel = (fun (o : t_CliOpts) -> (match (Vuna_dIr_dPassTable.v_optLevelOfInt (o).f_CliOpts_optOptLevel) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> dtb__1
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dPassTable.C_OptLevel_Opt2
  | _ -> failwith "DT: impossible branch"
))

# 144 "app/Vunac/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (o).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 171 "app/Vunac/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (o).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 197 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u20 : t_CliOpts) (dtb_u_u21 : int Core.t_Eff) -> (Obj.repr ((fun dtb_u_u26 -> (let dtb_u_u27 = Obj.obj (dtb_u_u21) in (let dtb_u_u29 = (dtb_u_u27 dtb_u_u26) in (let dtb_u_u31 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u20 } in dtb_u_u31)))))))

# 197 "app/Vunac/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int Core.t_Eff) _u_ueffTok -> (let dtb_u_u27 = Obj.obj (m) in (let dtb_u_u29 = (dtb_u_u27 _u_ueffTok) in (let dtb_u_u31 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u29; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u31))))

# 203 "app/Vunac/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
  | _ -> 0
)))

# 239 "app/Vunac/Driver/CompilerCli.vuna"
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
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optOptLevel = (mc1).f_CliOpts_optOptLevel; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain; f_CliOpts_optFix = (mc1).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (mc1).f_CliOpts_optCheckScopes }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 236 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 304 "app/Vunac/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 312 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__10, ((v_takeDiagsGo (mc0 - 1)) dtb__11))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 308 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 329 "app/Vunac/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 321 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (v_isErrorDiag dtb__12) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__13) else (Core.C_List__x58__x58_ (dtb__12, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__13)))) else (Core.C_List__x58__x58_ (dtb__12, ((v_takeErrorDiagsGo mc0) dtb__13))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 317 "app/Vunac/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 336 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (if (if (dtb__14 = "--deny-warnings") then true else (dtb__14 = "--warnings")) then true else (dtb__14 = "-W")) then (v_stripDenyWarnings dtb__15) else (Core.C_List__x58__x58_ (dtb__14, (v_stripDenyWarnings dtb__15))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 345 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (dtb__16 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__17))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 350 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--show-cascade") then true else (v_hasShowCascade dtb__19))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 354 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--show-cascade") then (v_stripShowCascade dtb__21) else (Core.C_List__x58__x58_ (dtb__20, (v_stripShowCascade dtb__21))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 359 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--with-sources") then true else (v_hasWithSources dtb__23))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 363 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--fail-fast") then true else (v_hasFailFast dtb__25))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 367 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (dtb__26 = "--fail-fast") then (v_stripFailFast dtb__27) else (Core.C_List__x58__x58_ (dtb__26, (v_stripFailFast dtb__27))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 372 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (dtb__28 = "--with-sources") then (v_stripWithSources dtb__29) else (Core.C_List__x58__x58_ (dtb__28, (v_stripWithSources dtb__29))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 391 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (mc0 = dtb__30) then true else ((v_memStr mc0) dtb__31))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 382 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> ((v_labelFiles dtb__33) (match (dtb__32).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (if (if ((dtb__34).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__34).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (Core.C_List__x58__x58_ ((dtb__34).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 378 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> ((v_collectLabelFiles dtb__36) ((v_labelFiles (dtb__35).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 396 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (((v_lastSlashGo dtb__38) (mc1 + 1)) (if (dtb__37 = 47) then mc1 else mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 400 "app/Vunac/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (Core.dtp_unpack s)) 0) (0 - 1)))

# 403 "app/Vunac/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 409 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 422 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (if (dtb__39 = 47) then (((v_splitSlashGo dtb__40) Core.C_List_Nil) (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__40) (Core.C_List__x58__x58_ (dtb__39, mc1))) mc2))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((Core.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 419 "app/Vunac/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (Core.dtp_unpack s)) Core.C_List_Nil) Core.C_List_Nil))

# 430 "app/Vunac/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 444 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u122 : string) (dtb_u_u125 : int) (dtb_u_u126 : string) -> (if (dtb_u_u125 <= 0) then (let dtb_u_u128 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun dtb_u_u129 -> dtb_u_u128)))) else (let dtb_u_u130 = (if (dtb_u_u126 = "/") then "/vuna.toml" else (dtb_u_u126 ^ "/vuna.toml")) in (Obj.repr ((fun dtb_u_u135 -> (let dtb_u_u138 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u122) dtb_u_u130) dtb_u_u135) in (if dtb_u_u138 then (let dtb_u_u146 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u122) dtb_u_u130) dtb_u_u135) in (let dtb_u_u147 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u130) dtb_u_u146) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u151) -> (match (dtb_u_u151).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u152) -> dtb_u_u152
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u153) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u149 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u126; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u147 } in dtb_u_u149))) else (if (if (dtb_u_u126 = "/") then true else (dtb_u_u126 = ".")) then (let dtb_u_u155 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u155) else ((((v_findPkgRootGo_u_udirect dtb_u_u122) (dtb_u_u125 - 1)) (v_dirOf dtb_u_u126)) dtb_u_u135))))))))))
# 444 "app/Vunac/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u128 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u128) else (let dtb_u_u130 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u138 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u130) _u_ueffTok) in (if dtb_u_u138 then (let dtb_u_u146 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u130) _u_ueffTok) in (let dtb_u_u147 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u130) dtb_u_u146) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u151) -> (match (dtb_u_u151).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u152) -> dtb_u_u152
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u153) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u149 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u147 } in dtb_u_u149))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u155 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u155) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 467 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u157 : string) (dtb_u_u158 : string) (dtb_u_u162 : string) -> (Obj.repr ((fun dtb_u_u167 -> (let dtb_u_u170 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u158) dtb_u_u162) dtb_u_u167) in (let dtb_u_u178 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u157) dtb_u_u170) dtb_u_u167) in (let dtb_u_u184 = Obj.obj ((if dtb_u_u178 then (Obj.repr ((fun dtb_u_u190 -> (let dtb_u_u193 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u157) dtb_u_u170) dtb_u_u190) in (let dtb_u_u195 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u193)) in dtb_u_u195))))) else (let dtb_u_u198 = "" in (Obj.repr ((fun dtb_u_u199 -> dtb_u_u198)))))) in (let dtb_u_u200 = (dtb_u_u184 dtb_u_u167) in (let dtb_u_u208 = ((((v_findPkgRootGo_u_udirect dtb_u_u157) 12) (v_dirOf dtb_u_u170)) dtb_u_u167) in (let dtb_u_u209 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u208) in (let dtb_u_u210 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u208) in (let dtb_u_u211 = (if (dtb_u_u209 = "") then dtb_u_u162 else ((v_stripPathPrefix dtb_u_u209) dtb_u_u170)) in (let dtb_u_u213 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u162; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u200; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u210; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u211); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u211 } in dtb_u_u213)))))))))))))

# 467 "app/Vunac/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u170 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u178 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u170) _u_ueffTok) in (let dtb_u_u184 = Obj.obj ((if dtb_u_u178 then (Obj.repr ((fun dtb_u_u190 -> (let dtb_u_u193 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u170) dtb_u_u190) in (let dtb_u_u195 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u193)) in dtb_u_u195))))) else (let dtb_u_u198 = "" in (Obj.repr ((fun dtb_u_u199 -> dtb_u_u198)))))) in (let dtb_u_u200 = (dtb_u_u184 _u_ueffTok) in (let dtb_u_u208 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u170)) _u_ueffTok) in (let dtb_u_u209 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u208) in (let dtb_u_u210 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u208) in (let dtb_u_u211 = (if (dtb_u_u209 = "") then file else ((v_stripPathPrefix dtb_u_u209) dtb_u_u170)) in (let dtb_u_u213 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u200; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u210; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u211); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u211 } in dtb_u_u213))))))))))

# 486 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u215 : string) (dtb_u_u216 : string) (dtb_u_u220 : string Core.t_List) -> (match dtb_u_u220 with
  | Core.C_List__x58__x58_ (dtb_u_u221, dtb_u_u222) -> (Obj.repr ((fun dtb_u_u227 -> (let dtb_u_u230 = ((((v_sourcePairsEff_u_udirect dtb_u_u215) dtb_u_u216) dtb_u_u222) dtb_u_u227) in (let dtb_u_u238 = ((((v_sourceRefEff_u_udirect dtb_u_u215) dtb_u_u216) dtb_u_u221) dtb_u_u227) in (let dtb_u_u240 = (Core.C_List__x58__x58_ (dtb_u_u238, dtb_u_u230)) in dtb_u_u240))))))
  | Core.C_List_Nil -> (let dtb_u_u243 = Core.C_List_Nil in (Obj.repr ((fun dtb_u_u244 -> dtb_u_u243))))
  | _ -> failwith "DT: impossible branch"
))
# 486 "app/Vunac/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u221, dtb_u_u222) -> (let dtb_u_u230 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u222) _u_ueffTok) in (let dtb_u_u238 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u221) _u_ueffTok) in (let dtb_u_u240 = (Core.C_List__x58__x58_ (dtb_u_u238, dtb_u_u230)) in dtb_u_u240)))
  | Core.C_List_Nil -> (let dtb_u_u243 = Core.C_List_Nil in dtb_u_u243)
  | _ -> failwith "DT: impossible branch"
))

# 213 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u245 : string) (dtb_u_u246 : string) (dtb_u_u247 : string) (dtb_u_u252 : int) (dtb_u_u253 : t_CliOpts) -> (let dtb_u_u254 = ((v_takeErrorDiags (dtb_u_u253).f_CliOpts_optMaxErrors) (dtb_u_u253).f_CliOpts_optSarifItems) in (if ((dtb_u_u253).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun dtb_u_u259 -> (let dtb_u_u262 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u246) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u254) ^ "\n")) dtb_u_u259) in (let dtb_u_u264 = dtb_u_u252 in dtb_u_u264))))) else (if ((dtb_u_u253).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u253).f_CliOpts_optWithSources then (Obj.repr ((fun dtb_u_u270 -> (let dtb_u_u273 = ((((v_sourcePairsEff_u_udirect dtb_u_u245) dtb_u_u247) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u254) Core.C_List_Nil))) dtb_u_u270) in (let dtb_u_u281 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u246) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u253).f_CliOpts_optDiagLang) dtb_u_u254) dtb_u_u273) ^ "\n")) dtb_u_u270) in (let dtb_u_u283 = dtb_u_u252 in dtb_u_u283)))))) else (Obj.repr ((fun dtb_u_u289 -> (let dtb_u_u292 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u246) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u253).f_CliOpts_optDiagLang) dtb_u_u254) ^ "\n")) dtb_u_u289) in (let dtb_u_u294 = dtb_u_u252 in dtb_u_u294)))))) else (let dtb_u_u297 = dtb_u_u252 in (Obj.repr ((fun dtb_u_u298 -> dtb_u_u297))))))))

# 213 "app/Vunac/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u254 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u262 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u254) ^ "\n")) _u_ueffTok) in (let dtb_u_u264 = code in dtb_u_u264)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u273 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u254) Core.C_List_Nil))) _u_ueffTok) in (let dtb_u_u281 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u254) dtb_u_u273) ^ "\n")) _u_ueffTok) in (let dtb_u_u283 = code in dtb_u_u283))) else (let dtb_u_u292 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u254) ^ "\n")) _u_ueffTok) in (let dtb_u_u294 = code in dtb_u_u294))) else (let dtb_u_u297 = code in dtb_u_u297)))))

# 494 "app/Vunac/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__72) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 501 "app/Vunac/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 504 "app/Vunac/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (Core.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (Core.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 514 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (if (dtb__73 = "--warnings") then true else (dtb__73 = "-W")) then true else (v_hasShowWarnings dtb__74))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 520 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (if (if (dtb__75 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__75)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__75)) then true else (v_hasFormatFlag dtb__76))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 533 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (dtb__77 = "--json") then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__77 = "--error-format") then (match dtb__78 with
  | Core.C_List__x58__x58_ (dtb__79, dtb__80) -> (((v_stripDiagFormatGo dtb__80) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__79)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__77) then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__77) - 15))) dtb__77)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__77) then (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__77) - 17))) dtb__77)))) else (((v_stripDiagFormatGo dtb__78) (Core.C_List__x58__x58_ (dtb__77, mc1))) mc2)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 529 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string Core.t_List) -> (((v_stripDiagFormatGo args) Core.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 585 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (if (dtb__81 >= 48) then (dtb__81 <= 57) else false) then ((((v_parseIntChars dtb__82) ((mc1 * 10) + (dtb__81 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | Core.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 581 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (Core.dtp_unpack s)) 0) 0) fallback))

# 593 "app/Vunac/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 604 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (dtb__83 = "--max-errors") then (match dtb__84 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (((v_stripMaxErrorsGo dtb__86) mc1) ((v_parseIntOr dtb__85) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__83) then (((v_stripMaxErrorsGo dtb__84) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__83) - 13))) dtb__83)) mc2)) else (((v_stripMaxErrorsGo dtb__84) (Core.C_List__x58__x58_ (dtb__83, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 600 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string Core.t_List) -> (((v_stripMaxErrorsGo args) Core.C_List_Nil) 20))

# 641 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u338 : string) (dtb_u_u341 : int) -> (Obj.repr ((fun dtb_u_u346 -> (let dtb_u_u349 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u338) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u346) in (let dtb_u_u351 = 0 in dtb_u_u351))))))

# 641 "app/Vunac/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u349 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vunac "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u351 = 0 in dtb_u_u351)))

# 648 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (if (if (dtb__89 = "-h") then true else (dtb__89 = "--help")) then true else (v_anyHelp dtb__90))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 653 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u356 : string) (dtb_u_u359 : string) -> (Obj.repr ((fun dtb_u_u364 -> (let dtb_u_u367 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u356) (v_compilerUsage dtb_u_u359)) dtb_u_u364) in (let dtb_u_u369 = 0 in dtb_u_u369))))))

# 653 "app/Vunac/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u367 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u369 = 0 in dtb_u_u369)))

# 660 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u371 : string) (dtb_u_u374 : string) -> (Obj.repr ((fun dtb_u_u379 -> (let dtb_u_u382 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u371) (v_compilerUsage dtb_u_u374)) dtb_u_u379) in (let dtb_u_u384 = 2 in dtb_u_u384))))))

# 660 "app/Vunac/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u382 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u384 = 2 in dtb_u_u384)))

# 667 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u386 : string) (dtb_u_u389 : string) (dtb_u_u390 : string) -> (Obj.repr ((fun dtb_u_u395 -> (let dtb_u_u398 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u386) (String.concat "" ["error: unknown command "; dtb_u_u390; "\nrun "; dtb_u_u389; " help for the command list\n"])) dtb_u_u395) in (let dtb_u_u400 = 2 in dtb_u_u400))))))

# 667 "app/Vunac/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u398 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u400 = 2 in dtb_u_u400)))

# 673 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u402 : string) (dtb_u_u405 : string) (dtb_u_u406 : string) (dtb_u_u407 : string) -> (Obj.repr ((fun dtb_u_u412 -> (let dtb_u_u415 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u402) (String.concat "" ["error: "; dtb_u_u406; " has been removed; "; dtb_u_u407; "\n"])) dtb_u_u412) in (let dtb_u_u417 = 2 in dtb_u_u417))))))

# 673 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u415 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u417 = 2 in dtb_u_u417)))

# 680 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u419 : string) (dtb_u_u422 : string) (dtb_u_u423 : string) -> (match (Driver_dCliSupport.v_removedFlagHint dtb_u_u423) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u419) dtb_u_u422)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u424) -> (Obj.repr ((fun dtb_u_u429 -> (let dtb_u_u432 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u419) (String.concat "" ["error: "; dtb_u_u423; " has been removed; "; dtb_u_u424; "\n"])) dtb_u_u429) in (let dtb_u_u434 = 2 in dtb_u_u434)))))
  | _ -> failwith "DT: impossible branch"
))

# 680 "app/Vunac/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (Driver_dCliSupport.v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u424) -> (let dtb_u_u432 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u424; "\n"])) _u_ueffTok) in (let dtb_u_u434 = 2 in dtb_u_u434))
  | _ -> failwith "DT: impossible branch"
))

# 692 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u436 : string) (dtb_u_u439 : string) -> (Obj.repr ((fun dtb_u_u444 -> (let dtb_u_u447 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u436) dtb_u_u439) dtb_u_u444) in (let dtb_u_u449 = 1 in dtb_u_u449))))))

# 692 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u447 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u449 = 1 in dtb_u_u449)))

# 699 "app/Vunac/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 732 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (Core.C_List__x58__x58_ (d, Core.C_List_Nil))) })

# 708 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u454 : string) (dtb_u_u455 : string) (dtb_u_u459 : t_CliOpts) (dtb_u_u460 : string) (dtb_u_u461 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u463 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u459) dtb_u_u461) } in (Obj.repr ((fun dtb_u_u464 -> dtb_u_u463)))) else (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun dtb_u_u469 -> (let dtb_u_u472 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u454) (dtb_u_u459).f_CliOpts_optDiagLang) dtb_u_u461) dtb_u_u469) in (let dtb_u_u480 = (((v_printErrText_u_udirect dtb_u_u455) (dtb_u_u472 ^ "\n")) dtb_u_u469) in (let dtb_u_u482 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } in dtb_u_u482)))))) else (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u485 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u459) dtb_u_u461) } in (Obj.repr ((fun dtb_u_u486 -> dtb_u_u485)))) else (if ((dtb_u_u459).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun dtb_u_u491 -> (let dtb_u_u494 = (((v_printErrText_u_udirect dtb_u_u455) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u461) ^ "\n")) dtb_u_u491) in (let dtb_u_u496 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } in dtb_u_u496))))) else (Obj.repr ((fun dtb_u_u502 -> (let dtb_u_u505 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u454) dtb_u_u461) dtb_u_u502) in (let dtb_u_u513 = (((v_printErrText_u_udirect dtb_u_u455) (String.concat "" [(v_severityLabelOf dtb_u_u461); ": "; dtb_u_u460; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u461); dtb_u_u505; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u461).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u502) in (let dtb_u_u515 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u461); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u459 } in dtb_u_u515)))))))))))

# 708 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u463 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u463) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u472 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u480 = (((v_printErrText_u_udirect nConsole) (dtb_u_u472 ^ "\n")) _u_ueffTok) in (let dtb_u_u482 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u482))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u485 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u485) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u494 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u496 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u496)) else (let dtb_u_u505 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u513 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u505; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u515 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u515))))))))

# 739 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u517 : string) (dtb_u_u518 : string) (dtb_u_u522 : t_CliOpts) (dtb_u_u523 : string) (dtb_u_u524 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match dtb_u_u524 with
  | Core.C_List__x58__x58_ (dtb_u_u525, dtb_u_u526) -> (Obj.repr ((fun dtb_u_u531 -> (let dtb_u_u534 = ((((((v_emitDiag_u_udirect dtb_u_u517) dtb_u_u518) dtb_u_u522) dtb_u_u523) dtb_u_u525) dtb_u_u531) in ((((((v_emitDiagSeq_u_udirect dtb_u_u517) dtb_u_u518) (B_dData_dTuple_dOps.v_secondOf dtb_u_u534)) dtb_u_u523) dtb_u_u526) dtb_u_u531)))))
  | Core.C_List_Nil -> (let dtb_u_u536 = dtb_u_u522 in (Obj.repr ((fun dtb_u_u537 -> dtb_u_u536))))
  | _ -> failwith "DT: impossible branch"
))
# 739 "app/Vunac/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb_u_u525, dtb_u_u526) -> (let dtb_u_u534 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u525) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u534)) mc1) dtb_u_u526) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u536 = mc0 in dtb_u_u536)
  | _ -> failwith "DT: impossible branch"
))

# 736 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 736 "app/Vunac/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 746 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u546 : string) (dtb_u_u547 : string) (dtb_u_u551 : t_CliOpts) (dtb_u_u552 : string) (dtb_u_u553 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u553).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> (((((v_emitDiag dtb_u_u546) dtb_u_u547) dtb_u_u551) dtb_u_u552) dtb_u_u553)
  | _ -> (let dtb_u_u554 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u551)) (Core.C_List__x58__x58_ (dtb_u_u553, ((v_visibleDiags dtb_u_u551) (dtb_u_u553).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun dtb_u_u559 -> (let dtb_u_u562 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u546) dtb_u_u547) dtb_u_u551) dtb_u_u552) dtb_u_u554) dtb_u_u559) in (let dtb_u_u564 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u553); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u562 } in dtb_u_u564))))))
))

# 746 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | Core.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u554 = ((v_takeErrorDiags (v_maxErrorsOf o)) (Core.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u562 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u554) _u_ueffTok) in (let dtb_u_u564 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u562 } in dtb_u_u564)))
))

# 758 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 758 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 762 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 762 "app/Vunac/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 766 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u577 : string) (dtb_u_u578 : string) (dtb_u_u582 : t_CliOpts) (dtb_u_u583 : string) (dtb_u_u584 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (let dtb_u_u585 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u582)) ((v_visibleDiags dtb_u_u582) dtb_u_u584)) in (Obj.repr ((fun dtb_u_u590 -> (let dtb_u_u593 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u577) dtb_u_u578) dtb_u_u582) dtb_u_u583) dtb_u_u585) dtb_u_u590) in (let dtb_u_u595 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u593 } in dtb_u_u595)))))))

# 766 "app/Vunac/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) _u_ueffTok -> (let dtb_u_u585 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u593 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u585) _u_ueffTok) in (let dtb_u_u595 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u593 } in dtb_u_u595))))

# 774 "app/Vunac/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> dtb__122
  | _ -> failwith "DT: impossible branch"
))

# 781 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 781 "app/Vunac/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 796 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u603 : string) (dtb_u_u604 : string) (dtb_u_u608 : string) (dtb_u_u609 : string) -> (Obj.repr ((fun dtb_u_u614 -> (let dtb_u_u617 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u603) dtb_u_u604) dtb_u_u609) dtb_u_u614) in (match dtb_u_u617 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u618) -> (let dtb_u_u620 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u618)) in dtb_u_u620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u622) -> (let dtb_u_u630 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u603) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u622)) dtb_u_u614) in (if dtb_u_u630 then (let dtb_u_u632 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u622)) in dtb_u_u632) else (let dtb_u_u635 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u608; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u622); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u635)))
  | _ -> failwith "DT: impossible branch"
))))))

# 796 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u617 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u617 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u618) -> (let dtb_u_u620 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u618)) in dtb_u_u620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u622) -> (let dtb_u_u630 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u622)) _u_ueffTok) in (if dtb_u_u630 then (let dtb_u_u632 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u622)) in dtb_u_u632) else (let dtb_u_u635 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u622); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u635)))
  | _ -> failwith "DT: impossible branch"
)))

# 785 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u637 : string) (dtb_u_u638 : string) (dtb_u_u642 : string) (dtb_u_u643 : string) -> (Obj.repr ((fun dtb_u_u648 -> (let dtb_u_u651 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u637) dtb_u_u643) dtb_u_u648) in (if dtb_u_u651 then (let dtb_u_u659 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u637) dtb_u_u643) dtb_u_u648) in (if dtb_u_u659 then (((((v_executablePackageAt_u_udirect dtb_u_u637) dtb_u_u638) dtb_u_u642) dtb_u_u643) dtb_u_u648) else (let dtb_u_u661 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u642; ": expected a package directory, not a file: "; dtb_u_u643])) in dtb_u_u661))) else (let dtb_u_u664 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u643)) in dtb_u_u664)))))))

# 785 "app/Vunac/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u651 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u651 then (let dtb_u_u659 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u659 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u661 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u661))) else (let dtb_u_u664 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u664))))

# 845 "app/Vunac/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 867 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u670 : string) (dtb_u_u671 : string) (dtb_u_u678 : Vuna_dIr_dPassTable.t_OptLevel) (dtb_u_u679 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u680 : string) (dtb_u_u681 : bool) (dtb_u_u682 : string) (dtb_u_u683 : string) -> (if (dtb_u_u683 = "ocaml") then (Obj.repr ((fun dtb_u_u688 -> (let dtb_u_u691 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u670) dtb_u_u671) dtb_u_u679) dtb_u_u680) dtb_u_u681) dtb_u_u682) dtb_u_u688) in (let dtb_u_u693 = (match dtb_u_u691 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u695) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u695))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u696) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u696) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u693))))) else (((((((((Driver_dTarget.v_compileBackendWith dtb_u_u667) dtb_u_u670) dtb_u_u671) dtb_u_u678) dtb_u_u679) dtb_u_u683) dtb_u_u680) dtb_u_u681) dtb_u_u682)))

# 867 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (level : Vuna_dIr_dPassTable.t_OptLevel) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u691 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u693 = (match dtb_u_u691 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u695) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u695))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u696) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u696) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u693)) else ((((((((((Driver_dTarget.v_compileBackendWith_u_udirect nFs) nEnv) nProcess) level) ctx) target) entry) printResult) outDir) _u_ueffTok)))

# 964 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> ((B_dData_dList.v_append (if (dtb__137).Driver_dCompile.f_CheckScopes_csLib then (Core.C_List__x58__x58_ ("--lib", Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__137).Driver_dCompile.f_CheckScopes_csApp then (Core.C_List__x58__x58_ ("--app", Core.C_List_Nil)) else Core.C_List_Nil)) (if (dtb__137).Driver_dCompile.f_CheckScopes_csTests then (Core.C_List__x58__x58_ ("--tests", Core.C_List_Nil)) else Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 971 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("--release", Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ("check", Core.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (Core.C_List__x58__x58_ ("--fix", Core.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ (dir, Core.C_List_Nil))) else ((B_dData_dList.v_append base0) (Core.C_List__x58__x58_ ("--error-format", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (Core.C_List__x58__x58_ (dir, Core.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ("--warnings", Core.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (Core.C_List__x58__x58_ ("--deny-warnings", Core.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (Core.C_List__x58__x58_ ("--lang", (Core.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, Core.C_List_Nil)))) else Core.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (Core.C_List__x58__x58_ ("--show-cascade", Core.C_List_Nil)) else Core.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (Core.C_List__x58__x58_ ("--with-sources", Core.C_List_Nil)) else Core.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (Core.C_List__x58__x58_ ("--fail-fast", Core.C_List_Nil)) else Core.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (Core.C_List__x58__x58_ ("--explain", Core.C_List_Nil)) else Core.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (Core.C_List__x58__x58_ ("--max-errors", (Core.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), Core.C_List_Nil)))) else Core.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 996 "app/Vunac/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1032 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u714 : string) (dtb_u_u717 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u722 -> (let dtb_u_u725 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u714) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u722) in (let dtb_u_u727 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u717 } in dtb_u_u727))))))

# 1032 "app/Vunac/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u725 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u727 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u727)))

# 1052 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1055 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1083 "app/Vunac/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1106 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u732 : string) (dtb_u_u735 : string Core.t_List) -> (match dtb_u_u735 with
  | Core.C_List__x58__x58_ (dtb_u_u736, dtb_u_u737) -> (Obj.repr ((fun dtb_u_u742 -> (let dtb_u_u745 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u732) (dtb_u_u736 ^ "\n")) dtb_u_u742) in (((v_printExplainLines_u_udirect dtb_u_u732) dtb_u_u737) dtb_u_u742)))))
  | Core.C_List_Nil -> (let dtb_u_u747 = 0 in (Obj.repr ((fun dtb_u_u748 -> dtb_u_u747))))
  | _ -> failwith "DT: impossible branch"
))
# 1106 "app/Vunac/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u736, dtb_u_u737) -> (let dtb_u_u745 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u736 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u737) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u747 = 0 in dtb_u_u747)
  | _ -> failwith "DT: impossible branch"
))

# 1113 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u751 : string) (dtb_u_u752 : string) (dtb_u_u753 : string) (dtb_u_u760 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u765 -> (let dtb_u_u768 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u749) dtb_u_u751) dtb_u_u752) dtb_u_u753) dtb_u_u760) dtb_u_u765) in (((v_printExplainLines_u_udirect dtb_u_u750) dtb_u_u768) dtb_u_u765))))))

# 1113 "app/Vunac/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u768 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u768) _u_ueffTok)))

# 1125 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (Core.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), Core.C_List_Nil))))))))))

# 1143 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__146, dtb__147) -> (if (mc0 = dtb__146) then true else ((v_memCodeOf mc0) dtb__147))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1135 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1147 "app/Vunac/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> Core.C_List_Nil
))

# 1153 "app/Vunac/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else Core.C_List_Nil))

# 1156 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__148)) (v_collectFixableEdits dtb__149))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1164 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__150 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 } -> (if (dtb__152 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, dtb__153)) }, dtb__151)) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__152; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 }, (((v_addEditByFile mc0) mc1) dtb__151))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1160 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (((v_addEditByFile ((dtb__154).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__154) (v_groupEditsByFile dtb__155))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1176 "app/Vunac/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1179 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (if (v_isLineSpace dtb__156) then (v_allLineSpaceChars dtb__157) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1183 "app/Vunac/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (Core.dtp_unpack s)))

# 1190 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (if (mc1 >= mc3) then mc2 else (if (dtb__158 = 10) then ((((v_lineStartBeforeGo dtb__159) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__159) (mc1 + 1)) mc2) mc3)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1187 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (Core.dtp_unpack text)) 0) 0) off))

# 1204 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (if (mc1 >= mc2) then (dtb__160 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__161) (mc1 + 1)) mc2))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1201 "app/Vunac/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (Core.dtp_unpack text)) 0) off))

# 1213 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__162 = 10) then ((((((v_offsetAtLineColGo dtb__163) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__163) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | Core.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1210 "app/Vunac/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (Core.dtp_unpack text)) 1) 1) line) col) 0))

# 1225 "app/Vunac/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1232 "app/Vunac/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1237 "app/Vunac/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1262 "app/Vunac/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__164, dtb__165) -> (if ((mc0).f_RangeEdit_reStart > (dtb__164).f_RangeEdit_reStart) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__164, dtb__165)))) else (Core.C_List__x58__x58_ (dtb__164, ((v_insertRangeDesc mc0) dtb__165))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1258 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> ((v_insertRangeDesc dtb__166) (v_sortRangesDesc dtb__167))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1275 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (if (if (if ((dtb__168).f_RangeEdit_reStart < 0) then true else ((dtb__168).f_RangeEdit_reEnd < (dtb__168).f_RangeEdit_reStart)) then true else ((dtb__168).f_RangeEdit_reEnd > mc3)) then true else ((dtb__168).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__169) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__168).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__168).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__168).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__168).f_RangeEdit_reText; suffix])) dtb__169) (dtb__168).f_RangeEdit_reStart) (mc4 + 1)))))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1269 "app/Vunac/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1291 "app/Vunac/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1294 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u855 : string) (dtb_u_u858 : string) (dtb_u_u859 : Base_dDiagnostic.t_DiagEdit Core.t_List) -> (if (dtb_u_u858 = "") then (let dtb_u_u861 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in (Obj.repr ((fun dtb_u_u862 -> dtb_u_u861)))) else (Obj.repr ((fun dtb_u_u867 -> (let dtb_u_u870 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u855) dtb_u_u858) dtb_u_u867) in (let dtb_u_u871 = ((v_applyEditsText dtb_u_u870) dtb_u_u859) in (match dtb_u_u871 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u873 } -> (if (dtb_u_u872 = 0) then (let dtb_u_u875 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u875) else (match ((Frontend_dParser.v_parseSource dtb_u_u858) dtb_u_u873) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u877) -> (let dtb_u_u879 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u877)) in dtb_u_u879)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u881) -> (let dtb_u_u883 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u858; f_PreparedFix_pfText = dtb_u_u873; f_PreparedFix_pfCount = dtb_u_u872 }, Core.C_List_Nil)))) in dtb_u_u883)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1294 "app/Vunac/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit Core.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u861 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u861) else (let dtb_u_u870 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u871 = ((v_applyEditsText dtb_u_u870) edits) in (match dtb_u_u871 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u872; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u873 } -> (if (dtb_u_u872 = 0) then (let dtb_u_u875 = (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) in dtb_u_u875) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u873) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u877) -> (let dtb_u_u879 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u877)) in dtb_u_u879)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u881) -> (let dtb_u_u883 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u873; f_PreparedFix_pfCount = dtb_u_u872 }, Core.C_List_Nil)))) in dtb_u_u883)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1308 "app/Vunac/Driver/CompilerCli.vuna"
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
# 1308 "app/Vunac/Driver/CompilerCli.vuna"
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

# 1317 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u910 : string) (dtb_u_u913 : t_PreparedFix Core.t_List) (dtb_u_u914 : int) -> (match dtb_u_u913 with
  | Core.C_List__x58__x58_ (dtb_u_u915, dtb_u_u916) -> (Obj.repr ((fun dtb_u_u921 -> (let dtb_u_u924 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u910) (dtb_u_u915).f_PreparedFix_pfPath) (dtb_u_u915).f_PreparedFix_pfText) dtb_u_u921) in ((((v_writePrepared_u_udirect dtb_u_u910) dtb_u_u916) (dtb_u_u914 + (dtb_u_u915).f_PreparedFix_pfCount)) dtb_u_u921)))))
  | Core.C_List_Nil -> (let dtb_u_u926 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u914)) in (Obj.repr ((fun dtb_u_u927 -> dtb_u_u926))))
  | _ -> failwith "DT: impossible branch"
))
# 1317 "app/Vunac/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix Core.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u915, dtb_u_u916) -> (let dtb_u_u924 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u915).f_PreparedFix_pfPath) (dtb_u_u915).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u916) (mc1 + (dtb_u_u915).f_PreparedFix_pfCount)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u926 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u926)
  | _ -> failwith "DT: impossible branch"
))

# 1326 "app/Vunac/Driver/CompilerCli.vuna"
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

# 1326 "app/Vunac/Driver/CompilerCli.vuna"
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

# 1345 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u962 : string) (dtb_u_u963 : string) (dtb_u_u967 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u968 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u969 : t_CliOpts) -> (let dtb_u_u970 = (if (if (if (dtb_u_u969).f_CliOpts_optShowWarnings then true else (dtb_u_u969).f_CliOpts_optDenyWarnings) then true else (dtb_u_u969).f_CliOpts_optFix) then dtb_u_u968 else Core.C_List_Nil) in (let dtb_u_u971 = (if (if (dtb_u_u969).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u968) > 0) else false) then 1 else 0) in (Obj.repr ((fun dtb_u_u976 -> (let dtb_u_u979 = ((((((v_printDiagList_u_udirect dtb_u_u962) dtb_u_u963) dtb_u_u969) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u967); "] "])) dtb_u_u970) dtb_u_u976) in (let dtb_u_u981 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u971; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u979) } in dtb_u_u981))))))))

# 1345 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u970 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else Core.C_List_Nil) in (let dtb_u_u971 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u979 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u970) _u_ueffTok) in (let dtb_u_u981 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u971; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u979) } in dtb_u_u981)))))

# 1356 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1382 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u983 : string) (dtb_u_u986 : string) -> (Obj.repr ((fun dtb_u_u991 -> (let dtb_u_u994 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u983) dtb_u_u986) dtb_u_u991) in (if dtb_u_u994 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u983) dtb_u_u986) dtb_u_u991) else (let dtb_u_u996 = false in dtb_u_u996)))))))

# 1382 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u994 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u994 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u996 = false in dtb_u_u996))))

# 1388 "app/Vunac/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1391 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u999 : string) (dtb_u_u1002 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1003 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1002) ^ "/test") in (Obj.repr ((fun dtb_u_u1008 -> (let dtb_u_u1011 = (((v_checkDirExists_u_udirect dtb_u_u999) dtb_u_u1003) dtb_u_u1008) in (if (Core.v_not dtb_u_u1011) then (let dtb_u_u1013 = Core.C_List_Nil in dtb_u_u1013) else (let dtb_u_u1022 = (((v_checkDirExists_u_udirect dtb_u_u999) (dtb_u_u1003 ^ "/Typed")) dtb_u_u1008) in (if dtb_u_u1022 then (let dtb_u_u1030 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u999) (dtb_u_u1003 ^ "/Typed")) dtb_u_u1008) in (let dtb_u_u1032 = ((B_dData_dList.v_map (fun (dtb_u_u1034 : string) -> (String.concat "" [dtb_u_u1003; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1034))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1030)) in dtb_u_u1032)) else (let dtb_u_u1036 = Core.C_List_Nil in dtb_u_u1036))))))))))

# 1391 "app/Vunac/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1003 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1011 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1003) _u_ueffTok) in (if (Core.v_not dtb_u_u1011) then (let dtb_u_u1013 = Core.C_List_Nil in dtb_u_u1013) else (let dtb_u_u1022 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1003 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1022 then (let dtb_u_u1030 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1003 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1032 = ((B_dData_dList.v_map (fun (dtb_u_u1034 : string) -> (String.concat "" [dtb_u_u1003; "/Typed/"; ((Core.v_interp Core.v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String) (Obj.magic dtb_u_u1034))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1030)) in dtb_u_u1032)) else (let dtb_u_u1036 = Core.C_List_Nil in dtb_u_u1036)))))))

# 1431 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1038 : string) (dtb_u_u1041 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1041) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1042) -> (let dtb_u_u1044 = true in (Obj.repr ((fun dtb_u_u1045 -> dtb_u_u1044))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1038) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1041) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1431 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1042) -> (let dtb_u_u1044 = true in dtb_u_u1044)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1437 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1046 : string) (dtb_u_u1049 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1050 : t_CliOpts) -> (match (dtb_u_u1050).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1051) -> (let dtb_u_u1053 = dtb_u_u1051 in (Obj.repr ((fun dtb_u_u1054 -> dtb_u_u1053))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun dtb_u_u1059 -> (let dtb_u_u1062 = (((v_packageHasLibSurface_u_udirect dtb_u_u1046) dtb_u_u1049) dtb_u_u1059) in (let dtb_u_u1064 = (if dtb_u_u1062 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1064)))))
  | _ -> failwith "DT: impossible branch"
))

# 1437 "app/Vunac/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1051) -> (let dtb_u_u1053 = dtb_u_u1051 in dtb_u_u1053)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1062 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1064 = (if dtb_u_u1062 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1064))
  | _ -> failwith "DT: impossible branch"
))

# 1471 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__211, dtb__212) -> (if (dtb__211 = 0) then ((v_countFailures mc0) dtb__212) else ((v_countFailures 1) dtb__212))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1059 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1070 : string) (dtb_u_u1071 : string) (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1074 : string) (dtb_u_u1081 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u1082 : int) (dtb_u_u1083 : t_CliOpts) -> (match dtb_u_u1081 with
  | Core.C_List_Nil -> (let dtb_u_u1085 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1082; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1083 } in (Obj.repr ((fun dtb_u_u1086 -> dtb_u_u1085))))
  | _ -> (Obj.repr ((fun dtb_u_u1091 -> (let dtb_u_u1106 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1094 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1099 -> (let dtb_u_u1102 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1074) ((v_checkSpawnArgs dtb_u_u1083) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1094))) dtb_u_u1099) in (let dtb_u_u1104 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1094; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1102 } in dtb_u_u1104))))))) dtb_u_u1081) dtb_u_u1091) in (let dtb_u_u1115 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1114 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1074) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1114))))) dtb_u_u1106) dtb_u_u1091) in (let dtb_u_u1117 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1082) dtb_u_u1115); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1083 } in dtb_u_u1117))))))
))

# 1059 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u1085 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1085)
  | _ -> (let dtb_u_u1106 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1094 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1099 -> (let dtb_u_u1102 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1094))) dtb_u_u1099) in (let dtb_u_u1104 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1094; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1102 } in dtb_u_u1104))))))) mc0) _u_ueffTok) in (let dtb_u_u1115 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1114 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1114))))) dtb_u_u1106) _u_ueffTok) in (let dtb_u_u1117 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1115); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1117)))
))

# 1045 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1130 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (dtb_u_u1131 : int) (dtb_u_u1132 : t_CliOpts) -> (match dtb_u_u1130 with
  | Core.C_List__x58__x58_ (dtb_u_u1133, dtb_u_u1134) -> (Obj.repr ((fun dtb_u_u1139 -> (let dtb_u_u1142 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1119) dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1133) dtb_u_u1131) dtb_u_u1132) dtb_u_u1139) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1119) dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1134) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1142)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1142)) dtb_u_u1139)))))
  | Core.C_List_Nil -> (let dtb_u_u1144 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1131; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1132 } in (Obj.repr ((fun dtb_u_u1145 -> dtb_u_u1144))))
  | _ -> failwith "DT: impossible branch"
))
# 1045 "app/Vunac/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1133, dtb_u_u1134) -> (let dtb_u_u1142 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1133) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1134) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1142)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1142)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u1144 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1144)
  | _ -> failwith "DT: impossible branch"
))

# 1039 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__223) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__224) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__224) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1039 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package Core.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1160) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1161) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1161) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1493 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1162 : string) (dtb_u_u1163 : string) (dtb_u_u1164 : string) (dtb_u_u1169 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1170 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1170) then (let dtb_u_u1172 = false in (Obj.repr ((fun dtb_u_u1173 -> dtb_u_u1172)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1162) dtb_u_u1163) dtb_u_u1164) dtb_u_u1170)))

# 1493 "app/Vunac/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1172 = false in dtb_u_u1172) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1498 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1174 : string) (dtb_u_u1175 : string) (dtb_u_u1179 : string) (dtb_u_u1180 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1181 : t_CliOpts) -> (let dtb_u_u1182 = (if (if (if (dtb_u_u1181).f_CliOpts_optShowWarnings then true else (dtb_u_u1181).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1181).f_CliOpts_optFix) then dtb_u_u1180 else Core.C_List_Nil) in (let dtb_u_u1183 = (if (if (dtb_u_u1181).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1180) > 0) else false) then 1 else 0) in (Obj.repr ((fun dtb_u_u1188 -> (let dtb_u_u1191 = ((((((v_printDiagList_u_udirect dtb_u_u1174) dtb_u_u1175) dtb_u_u1181) "") dtb_u_u1182) dtb_u_u1188) in (let dtb_u_u1193 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1183; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1191) } in dtb_u_u1193))))))))

# 1498 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1182 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else Core.C_List_Nil) in (let dtb_u_u1183 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1191 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1182) _u_ueffTok) in (let dtb_u_u1193 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1183; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1191) } in dtb_u_u1193)))))

# 1568 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1195 : string) (dtb_u_u1196 : string) (dtb_u_u1197 : string) (dtb_u_u1198 : string) (dtb_u_u1204 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1205 : string) (dtb_u_u1206 : t_CliOpts) (dtb_u_u1207 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1206).f_CliOpts_optContinueOnError then (Obj.repr ((fun dtb_u_u1212 -> (let dtb_u_u1215 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1195) dtb_u_u1197) dtb_u_u1198) dtb_u_u1204) dtb_u_u1205) dtb_u_u1212) in (match dtb_u_u1215 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1216) -> (let dtb_u_u1217 = ((v_takeDiags (dtb_u_u1206).f_CliOpts_optMaxErrors) dtb_u_u1216) in (let dtb_u_u1225 = ((((((v_printDiagList_u_udirect dtb_u_u1195) dtb_u_u1196) dtb_u_u1206) "") dtb_u_u1217) dtb_u_u1212) in (if ((B_dData_dList.v_length dtb_u_u1217) = 0) then (((((v_printDiag_u_udirect dtb_u_u1195) dtb_u_u1196) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1225)) dtb_u_u1207) dtb_u_u1212) else (let dtb_u_u1227 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1225) } in dtb_u_u1227))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1229) -> (((((v_printDiag_u_udirect dtb_u_u1195) dtb_u_u1196) dtb_u_u1206) dtb_u_u1207) dtb_u_u1212)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1195) dtb_u_u1196) dtb_u_u1206) dtb_u_u1207)))

# 1568 "app/Vunac/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1215 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1215 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1216) -> (let dtb_u_u1217 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1216) in (let dtb_u_u1225 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1217) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1217) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1225)) e) _u_ueffTok) else (let dtb_u_u1227 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1225) } in dtb_u_u1227))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1229) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1666 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildEntry = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Frontend_dPackages_dPkg.v_packageEntry mc1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> dtb__233
  | _ -> failwith "DT: impossible branch"
))

# 1691 "app/Vunac/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__234) -> (v_isWorkspaceRoot dtb__234)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1699 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1235 : string) (dtb_u_u1238 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match dtb_u_u1238 with
  | Core.C_List__x58__x58_ (dtb_u_u1239, dtb_u_u1240) -> (match dtb_u_u1240 with
  | Core.C_List_Nil -> (Obj.repr ((fun dtb_u_u1245 -> (let dtb_u_u1248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1235) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1239)) dtb_u_u1245) in (let dtb_u_u1250 = (Core.v_not dtb_u_u1248) in dtb_u_u1250)))))
  | _ -> (let dtb_u_u1253 = false in (Obj.repr ((fun dtb_u_u1254 -> dtb_u_u1253))))
)
  | _ -> (let dtb_u_u1256 = false in (Obj.repr ((fun dtb_u_u1257 -> dtb_u_u1256))))
))

# 1699 "app/Vunac/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u1239, dtb_u_u1240) -> (match dtb_u_u1240 with
  | Core.C_List_Nil -> (let dtb_u_u1248 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1239)) _u_ueffTok) in (let dtb_u_u1250 = (Core.v_not dtb_u_u1248) in dtb_u_u1250))
  | _ -> (let dtb_u_u1253 = false in dtb_u_u1253)
)
  | _ -> (let dtb_u_u1256 = false in dtb_u_u1256)
))

# 1706 "app/Vunac/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> "no package to build"
  | Core.C_List__x58__x58_ (dtb__239, dtb__240) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__239); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1718 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__241, dtb__242) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__241) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__241)) else ((v_findPackageByName mc0) dtb__242))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1711 "app/Vunac/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (match ((v_findPackageByName dtb__243) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__243))
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__244, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1739 "app/Vunac/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1753 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (if mc0 then (String.concat "" [dtb__245; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__245)
  | _ -> failwith "DT: impossible branch"
))

# 1878 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1278 : string) (dtb_u_u1279 : string) (dtb_u_u1283 : bool) (dtb_u_u1284 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun dtb_u_u1289 -> (let dtb_u_u1292 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1278) dtb_u_u1279) dtb_u_u1284) dtb_u_u1289) in (let dtb_u_u1294 = (match dtb_u_u1292 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1297) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1283) dtb_u_u1297)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1294))))))

# 1878 "app/Vunac/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1292 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1294 = (match dtb_u_u1292 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1297) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1297)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1294)))

# 1889 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1298 : string) (dtb_u_u1301 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1302 : string) -> (match dtb_u_u1301 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1303) -> (let dtb_u_u1305 = 0 in (Obj.repr ((fun dtb_u_u1306 -> dtb_u_u1305))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1298) dtb_u_u1302)
  | _ -> failwith "DT: impossible branch"
))

# 1889 "app/Vunac/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1303) -> (let dtb_u_u1305 = 0 in dtb_u_u1305)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1895 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1307 : string) (dtb_u_u1308 : string) (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1316 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1317 : string) (dtb_u_u1318 : string) (dtb_u_u1319 : string) (dtb_u_u1320 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1325 -> (let dtb_u_u1328 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1307) dtb_u_u1310) (dtb_u_u1318 ^ "/bin")) dtb_u_u1325) in (let dtb_u_u1336 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1310) dtb_u_u1318) ("bin/" ^ dtb_u_u1319)) dtb_u_u1319) dtb_u_u1325) in (match dtb_u_u1336 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1337) -> (((((v_printDiag_u_udirect dtb_u_u1307) dtb_u_u1308) dtb_u_u1320) dtb_u_u1337) dtb_u_u1325)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1338) -> (let dtb_u_u1346 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1307) dtb_u_u1309) dtb_u_u1318) dtb_u_u1316) dtb_u_u1317) true) (dtb_u_u1320).f_CliOpts_optOptLevel) dtb_u_u1325) in (let dtb_u_u1354 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1308) (String.concat "" ["built "; dtb_u_u1318; "/bin/"; dtb_u_u1319; "\n"])) dtb_u_u1325) in (let dtb_u_u1356 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1320 } in dtb_u_u1356)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1895 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1328 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1336 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1336 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1337) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1337) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1338) -> (let dtb_u_u1346 = ((((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (let dtb_u_u1354 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1356 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1356)))
  | _ -> failwith "DT: impossible branch"
))))

# 1912 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1917 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1520 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1361 : string) (dtb_u_u1362 : string) (dtb_u_u1363 : string) (dtb_u_u1364 : string) (dtb_u_u1370 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1371 : string) (dtb_u_u1372 : t_CliOpts) (dtb_u_u1373 : int) -> (Obj.repr ((fun dtb_u_u1378 -> (let dtb_u_u1381 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1361) dtb_u_u1363) dtb_u_u1364) dtb_u_u1370) dtb_u_u1371) dtb_u_u1378) in (match dtb_u_u1381 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1382) -> (((((v_printDiag_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1372) dtb_u_u1382) dtb_u_u1378)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1383) -> (let dtb_u_u1384 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1371)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1383)) in (if (dtb_u_u1373 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1371) dtb_u_u1384) dtb_u_u1372) dtb_u_u1378) else (let dtb_u_u1392 = (((v_applyFixableWarnings_u_udirect dtb_u_u1361) dtb_u_u1384) dtb_u_u1378) in (let dtb_u_u1393 = dtb_u_u1392 in (match dtb_u_u1393 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1394) -> (match dtb_u_u1394 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1395; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1396 } -> (if (dtb_u_u1395 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1371) dtb_u_u1384) dtb_u_u1372) dtb_u_u1378) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1364) dtb_u_u1370) dtb_u_u1371) dtb_u_u1372) (dtb_u_u1373 - 1)) dtb_u_u1378))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1397) -> (((((v_printDiag_u_udirect dtb_u_u1361) dtb_u_u1362) dtb_u_u1372) dtb_u_u1397) dtb_u_u1378)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1520 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1381 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1381 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1382) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1382) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1383) -> (let dtb_u_u1384 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1383)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1384) o) _u_ueffTok) else (let dtb_u_u1392 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1384) _u_ueffTok) in (let dtb_u_u1393 = dtb_u_u1392 in (match dtb_u_u1393 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1394) -> (match dtb_u_u1394 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1395; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1396 } -> (if (dtb_u_u1395 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1384) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1397) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1397) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1509 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1398 : string) (dtb_u_u1399 : string) (dtb_u_u1400 : string) (dtb_u_u1401 : string) (dtb_u_u1407 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1408 : string) (dtb_u_u1409 : t_CliOpts) -> (if (dtb_u_u1409).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1398) dtb_u_u1399) dtb_u_u1400) dtb_u_u1401) dtb_u_u1407) dtb_u_u1408) dtb_u_u1409) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1414 -> (let dtb_u_u1417 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1398) dtb_u_u1400) dtb_u_u1401) dtb_u_u1407) dtb_u_u1408) dtb_u_u1414) in (match dtb_u_u1417 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1418) -> (((((v_printDiag_u_udirect dtb_u_u1398) dtb_u_u1399) dtb_u_u1409) dtb_u_u1418) dtb_u_u1414)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1419) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1398) dtb_u_u1399) dtb_u_u1408) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1408)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1419))) dtb_u_u1409) dtb_u_u1414)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1509 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1417 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1417 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1418) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1418) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1419) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1419))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1409 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1420 : string) (dtb_u_u1421 : string) (dtb_u_u1422 : string) (dtb_u_u1423 : string) (dtb_u_u1429 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1430 : string Core.t_List) (dtb_u_u1431 : int) (dtb_u_u1432 : t_CliOpts) -> (match dtb_u_u1430 with
  | Core.C_List__x58__x58_ (dtb_u_u1433, dtb_u_u1434) -> (Obj.repr ((fun dtb_u_u1439 -> (let dtb_u_u1442 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1420) dtb_u_u1421) dtb_u_u1422) dtb_u_u1423) dtb_u_u1429) dtb_u_u1433) dtb_u_u1432) dtb_u_u1439) in (let dtb_u_u1443 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1442) > dtb_u_u1431) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1442) else dtb_u_u1431) in (((((((((v_checkTestSources_u_udirect dtb_u_u1420) dtb_u_u1421) dtb_u_u1422) dtb_u_u1423) dtb_u_u1429) dtb_u_u1434) dtb_u_u1443) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1442)) dtb_u_u1439))))))
  | Core.C_List_Nil -> (let dtb_u_u1445 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1431; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1432 } in (Obj.repr ((fun dtb_u_u1446 -> dtb_u_u1445))))
  | _ -> failwith "DT: impossible branch"
))
# 1409 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string Core.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u1433, dtb_u_u1434) -> (let dtb_u_u1442 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1433) mc3) _u_ueffTok) in (let dtb_u_u1443 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1442) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1442) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1434) dtb_u_u1443) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1442)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u1445 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1445)
  | _ -> failwith "DT: impossible branch"
))

# 1417 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1447 : string) (dtb_u_u1448 : string) (dtb_u_u1449 : string) (dtb_u_u1450 : string) (dtb_u_u1456 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1457 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1462 -> (let dtb_u_u1465 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1447) dtb_u_u1449) dtb_u_u1456) dtb_u_u1462) in (match dtb_u_u1465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1466) -> (((((v_printDiag_u_udirect dtb_u_u1447) dtb_u_u1448) dtb_u_u1457) dtb_u_u1466) dtb_u_u1462)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1467) -> (let dtb_u_u1475 = (((v_collectCheckTestSources_u_udirect dtb_u_u1447) dtb_u_u1456) dtb_u_u1462) in (let dtb_u_u1476 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1457).f_CliOpts_optRelease) dtb_u_u1467) in (((((((((v_checkTestSources_u_udirect dtb_u_u1447) dtb_u_u1448) dtb_u_u1449) dtb_u_u1450) dtb_u_u1476) dtb_u_u1475) 0) dtb_u_u1457) dtb_u_u1462)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1417 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1465 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1465 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1466) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1466) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1467) -> (let dtb_u_u1475 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1476 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1467) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1476) dtb_u_u1475) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1550 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1477 : string) (dtb_u_u1478 : string) (dtb_u_u1479 : string) (dtb_u_u1480 : string) (dtb_u_u1486 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1487 : string) (dtb_u_u1488 : t_CliOpts) (dtb_u_u1489 : int) -> (Obj.repr ((fun dtb_u_u1494 -> (let dtb_u_u1497 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1477) dtb_u_u1479) dtb_u_u1480) dtb_u_u1486) dtb_u_u1487) dtb_u_u1494) in (match dtb_u_u1497 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1498) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1477) dtb_u_u1478) dtb_u_u1479) dtb_u_u1480) dtb_u_u1486) dtb_u_u1487) dtb_u_u1488) dtb_u_u1498) dtb_u_u1494)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1499) -> (let dtb_u_u1500 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1487)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1499)) in (if (dtb_u_u1489 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1477) dtb_u_u1478) dtb_u_u1487) dtb_u_u1500) dtb_u_u1488) dtb_u_u1494) else (let dtb_u_u1508 = (((v_applyFixableWarnings_u_udirect dtb_u_u1477) dtb_u_u1500) dtb_u_u1494) in (let dtb_u_u1509 = dtb_u_u1508 in (match dtb_u_u1509 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1510) -> (match dtb_u_u1510 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1511; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1512 } -> (if (dtb_u_u1511 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1477) dtb_u_u1478) dtb_u_u1487) dtb_u_u1500) dtb_u_u1488) dtb_u_u1494) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1477) dtb_u_u1478) dtb_u_u1479) dtb_u_u1480) dtb_u_u1486) dtb_u_u1487) dtb_u_u1488) (dtb_u_u1489 - 1)) dtb_u_u1494))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1513) -> (((((v_printDiag_u_udirect dtb_u_u1477) dtb_u_u1478) dtb_u_u1488) dtb_u_u1513) dtb_u_u1494)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1550 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1497 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1497 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1498) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1498) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1499) -> (let dtb_u_u1500 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1499)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1500) o) _u_ueffTok) else (let dtb_u_u1508 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1500) _u_ueffTok) in (let dtb_u_u1509 = dtb_u_u1508 in (match dtb_u_u1509 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1510) -> (match dtb_u_u1510 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1511; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1512 } -> (if (dtb_u_u1511 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1500) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1513) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1513) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1539 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1514 : string) (dtb_u_u1515 : string) (dtb_u_u1516 : string) (dtb_u_u1517 : string) (dtb_u_u1523 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1524 : string) (dtb_u_u1525 : t_CliOpts) -> (if (dtb_u_u1525).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1514) dtb_u_u1515) dtb_u_u1516) dtb_u_u1517) dtb_u_u1523) dtb_u_u1524) dtb_u_u1525) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u1530 -> (let dtb_u_u1533 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1514) dtb_u_u1516) dtb_u_u1517) dtb_u_u1523) dtb_u_u1524) dtb_u_u1530) in (match dtb_u_u1533 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1534) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1514) dtb_u_u1515) dtb_u_u1516) dtb_u_u1517) dtb_u_u1523) dtb_u_u1524) dtb_u_u1525) dtb_u_u1534) dtb_u_u1530)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1535) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1514) dtb_u_u1515) dtb_u_u1524) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1524)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1535))) dtb_u_u1525) dtb_u_u1530)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1539 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1533 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1533 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1534) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1534) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1535) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1535))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1475 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1536 : string) (dtb_u_u1537 : string) (dtb_u_u1538 : string) (dtb_u_u1539 : string) (dtb_u_u1545 : string) (dtb_u_u1546 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1551 -> (let dtb_u_u1554 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1536) dtb_u_u1538) dtb_u_u1545) dtb_u_u1551) in (match dtb_u_u1554 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1555) -> (((((v_printDiag_u_udirect dtb_u_u1536) dtb_u_u1537) dtb_u_u1546) dtb_u_u1555) dtb_u_u1551)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1556) -> (let dtb_u_u1557 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1546).f_CliOpts_optRelease) dtb_u_u1556) in (let dtb_u_u1558 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1557)) dtb_u_u1546) in (let dtb_u_u1566 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1536) dtb_u_u1538) dtb_u_u1539) dtb_u_u1557) dtb_u_u1545) dtb_u_u1551) in (if dtb_u_u1566 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1536) dtb_u_u1537) dtb_u_u1538) dtb_u_u1539) dtb_u_u1557) dtb_u_u1545) dtb_u_u1558) dtb_u_u1551) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1536) dtb_u_u1537) dtb_u_u1538) dtb_u_u1539) dtb_u_u1557) dtb_u_u1545) dtb_u_u1558) dtb_u_u1551)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1475 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1554 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1554 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1555) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1555) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1556) -> (let dtb_u_u1557 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1556) in (let dtb_u_u1558 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1557)) o) in (let dtb_u_u1566 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1557) path) _u_ueffTok) in (if dtb_u_u1566 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1557) path) dtb_u_u1558) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1557) path) dtb_u_u1558) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1921 "app/Vunac/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1932 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1572 : string) (dtb_u_u1573 : string) (dtb_u_u1574 : string) (dtb_u_u1579 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u1580 : t_CliOpts) (dtb_u_u1581 : string) (dtb_u_u1582 : int) -> (let dtb_u_u1583 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1579) in (let dtb_u_u1584 = (if (if (dtb_u_u1580).f_CliOpts_optShowWarnings then true else (dtb_u_u1580).f_CliOpts_optDenyWarnings) then dtb_u_u1583 else Core.C_List_Nil) in (Obj.repr ((fun dtb_u_u1589 -> (let dtb_u_u1592 = ((((((v_printDiagList_u_udirect dtb_u_u1572) dtb_u_u1573) dtb_u_u1580) "") dtb_u_u1584) dtb_u_u1589) in (if (if (dtb_u_u1580).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1583) > 0) else false) then (let dtb_u_u1600 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1572) dtb_u_u1581) dtb_u_u1589) in (let dtb_u_u1602 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1592) } in dtb_u_u1602)) else (let dtb_u_u1605 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1582; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1592) } in dtb_u_u1605)))))))))

# 1932 "app/Vunac/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1583 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1584 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1583 else Core.C_List_Nil) in (let dtb_u_u1592 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1584) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1583) > 0) else false) then (let dtb_u_u1600 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1602 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1592) } in dtb_u_u1602)) else (let dtb_u_u1605 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1592) } in dtb_u_u1605))))))

# 880 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1607 : string) (dtb_u_u1608 : string) (dtb_u_u1609 : string) (dtb_u_u1610 : string) (dtb_u_u1611 : string) (dtb_u_u1618 : bool) (dtb_u_u1619 : string) (dtb_u_u1620 : string) (dtb_u_u1621 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1626 -> (let dtb_u_u1629 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1607) dtb_u_u1610) dtb_u_u1619) dtb_u_u1626) in (match dtb_u_u1629 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1630) -> (((((v_printDiag_u_udirect dtb_u_u1607) dtb_u_u1608) dtb_u_u1621) dtb_u_u1630) dtb_u_u1626)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1631) -> (let dtb_u_u1632 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1621).f_CliOpts_optRelease) dtb_u_u1631) in (let dtb_u_u1633 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1632)) dtb_u_u1621) in (let dtb_u_u1641 = ((((((((((((v_compileToTarget_u_udirect dtb_u_u1607) dtb_u_u1608) dtb_u_u1609) dtb_u_u1610) dtb_u_u1611) (v_cliOptLevel dtb_u_u1621)) dtb_u_u1632) dtb_u_u1619) dtb_u_u1618) dtb_u_u1620) (dtb_u_u1621).f_CliOpts_optTarget) dtb_u_u1626) in (match dtb_u_u1641 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1642) -> (((((v_printDiag_u_udirect dtb_u_u1607) dtb_u_u1608) dtb_u_u1633) dtb_u_u1642) dtb_u_u1626)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1643) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1607) dtb_u_u1608) dtb_u_u1611) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1643)) dtb_u_u1633) dtb_u_u1620) 0) dtb_u_u1626)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 880 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1629 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1629 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1630) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1630) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1631) -> (let dtb_u_u1632 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1631) in (let dtb_u_u1633 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1632)) o) in (let dtb_u_u1641 = ((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1632) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1641 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1642) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1633) dtb_u_u1642) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1643) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1643)) dtb_u_u1633) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 896 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1644 : string) (dtb_u_u1645 : string) (dtb_u_u1646 : string) (dtb_u_u1647 : string) (dtb_u_u1648 : string) (dtb_u_u1655 : bool) (dtb_u_u1656 : string) (dtb_u_u1657 : string) (dtb_u_u1658 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1663 -> (let dtb_u_u1666 = (((((v_executablePackage_u_udirect dtb_u_u1644) dtb_u_u1647) "compile") dtb_u_u1656) dtb_u_u1663) in (match dtb_u_u1666 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667) -> (((((v_printDiag_u_udirect dtb_u_u1644) dtb_u_u1645) dtb_u_u1658) dtb_u_u1667) dtb_u_u1663)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1668) -> (let dtb_u_u1669 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1668))) dtb_u_u1658) in (let dtb_u_u1677 = (((((v_appContextEff_u_udirect dtb_u_u1644) dtb_u_u1647) (dtb_u_u1658).f_CliOpts_optRelease) dtb_u_u1668) dtb_u_u1663) in (match dtb_u_u1677 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1678) -> (((((v_printDiag_u_udirect dtb_u_u1644) dtb_u_u1645) dtb_u_u1669) dtb_u_u1678) dtb_u_u1663)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1679) -> (let dtb_u_u1687 = ((((((((((((v_compileToTarget_u_udirect dtb_u_u1644) dtb_u_u1645) dtb_u_u1646) dtb_u_u1647) dtb_u_u1648) (v_cliOptLevel dtb_u_u1658)) dtb_u_u1679) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1668)) dtb_u_u1655) dtb_u_u1657) (dtb_u_u1658).f_CliOpts_optTarget) dtb_u_u1663) in (match dtb_u_u1687 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1688) -> (((((v_printDiag_u_udirect dtb_u_u1644) dtb_u_u1645) dtb_u_u1669) dtb_u_u1688) dtb_u_u1663)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1689) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1644) dtb_u_u1645) dtb_u_u1648) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1689)) dtb_u_u1669) dtb_u_u1657) 0) dtb_u_u1663)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 896 "app/Vunac/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1666 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1666 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1667) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1667) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1668) -> (let dtb_u_u1669 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1668))) o) in (let dtb_u_u1677 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1668) _u_ueffTok) in (match dtb_u_u1677 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1678) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1669) dtb_u_u1678) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1679) -> (let dtb_u_u1687 = ((((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) (v_cliOptLevel o)) dtb_u_u1679) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1668)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1687 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1688) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1669) dtb_u_u1688) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1689) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1689)) dtb_u_u1669) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 855 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1690 : string) (dtb_u_u1691 : string) (dtb_u_u1692 : string) (dtb_u_u1693 : string) (dtb_u_u1694 : string) (dtb_u_u1701 : bool) (dtb_u_u1702 : string) (dtb_u_u1703 : string) (dtb_u_u1704 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u1709 -> (let dtb_u_u1712 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1690) dtb_u_u1702) dtb_u_u1709) in (if dtb_u_u1712 then (let dtb_u_u1720 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1690) dtb_u_u1702) dtb_u_u1709) in (if dtb_u_u1720 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1690) dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1701) dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1709) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1690) dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1701) dtb_u_u1702) dtb_u_u1703) dtb_u_u1704) dtb_u_u1709))) else (((v_withOpts_u_udirect dtb_u_u1704) ((v_dtPathErr dtb_u_u1691) dtb_u_u1702)) dtb_u_u1709)))))))

# 855 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1712 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1712 then (let dtb_u_u1720 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1720 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 848 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__333) dtb__334) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 848 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1737) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1738) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1737) dtb_u_u1738) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 815 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | Core.C_List__x58__x58_ (dtb__335, dtb__336) -> (if (dtb__335 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__336) o) else (if (dtb__335 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__336) (v_markRelease o)) else (if (dtb__335 = "--opt") then (match dtb__336 with
  | Core.C_List__x58__x58_ (dtb__337, dtb__338) -> (match (v_parseWasmOptLevel dtb__337) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__338) ((v_markOptLevel dtb__339) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__335 = "--target") then (match dtb__336 with
  | Core.C_List__x58__x58_ (dtb__340, dtb__341) -> (if (v_isKnownTarget dtb__340) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__341) ((v_markTarget dtb__340) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__335) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__335)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) outDir) dtb__336) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__342) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) dtb__336) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__335) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__335)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) outDir) dtb__336) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__344) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) dtb__336) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__345) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 815 "app/Vunac/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1756 = args in (match dtb_u_u1756 with
  | Core.C_List__x58__x58_ (dtb_u_u1757, dtb_u_u1758) -> (if (dtb_u_u1757 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1758) o) _u_ueffTok) else (if (dtb_u_u1757 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1758) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1757 = "--opt") then (match dtb_u_u1758 with
  | Core.C_List__x58__x58_ (dtb_u_u1759, dtb_u_u1760) -> (match (v_parseWasmOptLevel dtb_u_u1759) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1761) -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1760) ((v_markOptLevel dtb_u_u1761) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1757 = "--target") then (match dtb_u_u1758 with
  | Core.C_List__x58__x58_ (dtb_u_u1762, dtb_u_u1763) -> (if (v_isKnownTarget dtb_u_u1762) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1763) ((v_markTarget dtb_u_u1762) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1757) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1757)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1757))) outDir) dtb_u_u1758) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1764) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1757))) dtb_u_u1758) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1765) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1757) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1757)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1757))) outDir) dtb_u_u1758) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1766) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1757))) dtb_u_u1758) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1767) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 812 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 812 "app/Vunac/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1759 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1782 : string) (dtb_u_u1783 : string) (dtb_u_u1784 : string) (dtb_u_u1785 : string) (dtb_u_u1791 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1792 : string) (dtb_u_u1793 : string) (dtb_u_u1794 : bool) (dtb_u_u1795 : bool) (dtb_u_u1796 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1797 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1798 : t_CliOpts) -> (let dtb_u_u1799 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1797) in (let dtb_u_u1800 = (dtb_u_u1792 = "native") in (let dtb_u_u1801 = (((v_buildOutDir dtb_u_u1795) dtb_u_u1796) dtb_u_u1797) in (let dtb_u_u1802 = (dtb_u_u1801 ^ "/build.sh") in (let dtb_u_u1803 = (if dtb_u_u1800 then dtb_u_u1802 else (dtb_u_u1801 ^ "/main.wat")) in (let dtb_u_u1804 = (if dtb_u_u1800 then (String.concat "" [dtb_u_u1801; "/bin/"; dtb_u_u1799]) else (dtb_u_u1801 ^ "/main.wasm")) in (Obj.repr ((fun dtb_u_u1809 -> (let dtb_u_u1812 = ((((((((((Driver_dTarget.v_compileBackendWith_u_udirect dtb_u_u1782) dtb_u_u1784) dtb_u_u1785) (v_cliOptLevel dtb_u_u1798)) dtb_u_u1791) dtb_u_u1792) dtb_u_u1793) true) dtb_u_u1801) dtb_u_u1809) in (match dtb_u_u1812 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1813) -> (((((v_printDiag_u_udirect dtb_u_u1782) dtb_u_u1783) dtb_u_u1798) dtb_u_u1813) dtb_u_u1809)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1814) -> (let dtb_u_u1815 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1814) in (let dtb_u_u1816 = (if dtb_u_u1800 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1799) dtb_u_u1815) else (v_wasmBuildScript (dtb_u_u1798).f_CliOpts_optWasmOpt)) in (let dtb_u_u1824 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1782) dtb_u_u1784) dtb_u_u1785) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1797)) dtb_u_u1809) in (let dtb_u_u1832 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1782) (dtb_u_u1801 ^ "/build-id")) (dtb_u_u1824 ^ "\n")) dtb_u_u1809) in (let dtb_u_u1840 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1782) dtb_u_u1802) dtb_u_u1816) dtb_u_u1809) in (let dtb_u_u1846 = Obj.obj ((if dtb_u_u1794 then (Obj.repr ((fun dtb_u_u1852 -> (let dtb_u_u1855 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1783) (String.concat "" ["wrote "; dtb_u_u1803; "\n"])) dtb_u_u1852) in (let dtb_u_u1857 = 0 in dtb_u_u1857))))) else (Obj.repr ((fun dtb_u_u1863 -> (let dtb_u_u1864 = Obj.obj ((if dtb_u_u1800 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1782) dtb_u_u1785) (dtb_u_u1801 ^ "/bin")) else (let dtb_u_u1867 = 0 in (Obj.repr ((fun dtb_u_u1868 -> dtb_u_u1867)))))) in (let dtb_u_u1869 = (dtb_u_u1864 dtb_u_u1863) in (let dtb_u_u1877 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1785) dtb_u_u1801) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u1863) in (if (dtb_u_u1877 = 0) then (let dtb_u_u1885 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1783) (String.concat "" ["wrote "; dtb_u_u1804; "\n"])) dtb_u_u1863) in (let dtb_u_u1887 = 0 in dtb_u_u1887)) else (let dtb_u_u1896 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1783) (if dtb_u_u1800 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1877); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1877); "\n"]))) dtb_u_u1863) in (let dtb_u_u1898 = 1 in dtb_u_u1898))))))))))) in (let dtb_u_u1900 = (dtb_u_u1846 dtb_u_u1809) in (if (dtb_u_u1900 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1782) dtb_u_u1783) dtb_u_u1785) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1814)) dtb_u_u1798) dtb_u_u1801) 0) dtb_u_u1809) else (let dtb_u_u1902 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1798 } in dtb_u_u1902)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1759 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1799 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1800 = (target = "native") in (let dtb_u_u1801 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1802 = (dtb_u_u1801 ^ "/build.sh") in (let dtb_u_u1803 = (if dtb_u_u1800 then dtb_u_u1802 else (dtb_u_u1801 ^ "/main.wat")) in (let dtb_u_u1804 = (if dtb_u_u1800 then (String.concat "" [dtb_u_u1801; "/bin/"; dtb_u_u1799]) else (dtb_u_u1801 ^ "/main.wasm")) in (let dtb_u_u1812 = ((((((((((Driver_dTarget.v_compileBackendWith_u_udirect nFs) nEnv) nProcess) (v_cliOptLevel o)) ctx) target) entry) true) dtb_u_u1801) _u_ueffTok) in (match dtb_u_u1812 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1813) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1813) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1814) -> (let dtb_u_u1815 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1814) in (let dtb_u_u1816 = (if dtb_u_u1800 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1799) dtb_u_u1815) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1824 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1832 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1801 ^ "/build-id")) (dtb_u_u1824 ^ "\n")) _u_ueffTok) in (let dtb_u_u1840 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1802) dtb_u_u1816) _u_ueffTok) in (let dtb_u_u1846 = Obj.obj ((if noCompile then (Obj.repr ((fun dtb_u_u1852 -> (let dtb_u_u1855 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1803; "\n"])) dtb_u_u1852) in (let dtb_u_u1857 = 0 in dtb_u_u1857))))) else (Obj.repr ((fun dtb_u_u1863 -> (let dtb_u_u1864 = Obj.obj ((if dtb_u_u1800 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1801 ^ "/bin")) else (let dtb_u_u1867 = 0 in (Obj.repr ((fun dtb_u_u1868 -> dtb_u_u1867)))))) in (let dtb_u_u1869 = (dtb_u_u1864 dtb_u_u1863) in (let dtb_u_u1877 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1801) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u1863) in (if (dtb_u_u1877 = 0) then (let dtb_u_u1885 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1804; "\n"])) dtb_u_u1863) in (let dtb_u_u1887 = 0 in dtb_u_u1887)) else (let dtb_u_u1896 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1800 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1877); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1877); "\n"]))) dtb_u_u1863) in (let dtb_u_u1898 = 1 in dtb_u_u1898))))))))))) in (let dtb_u_u1900 = (dtb_u_u1846 _u_ueffTok) in (if (dtb_u_u1900 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1814)) o) dtb_u_u1801) 0) _u_ueffTok) else (let dtb_u_u1902 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1902)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1800 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1904 : string) (dtb_u_u1905 : string) (dtb_u_u1906 : string) (dtb_u_u1907 : string) (dtb_u_u1908 : string) (dtb_u_u1915 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1916 : string) (dtb_u_u1917 : bool) (dtb_u_u1918 : bool) (dtb_u_u1919 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1920 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1921 : t_CliOpts) -> (let dtb_u_u1922 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1920) in (Obj.repr ((fun dtb_u_u1927 -> (let dtb_u_u1930 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1904) dtb_u_u1916) dtb_u_u1927) in (if dtb_u_u1930 then (let dtb_u_u1931 = (((v_buildOutDir dtb_u_u1918) dtb_u_u1919) dtb_u_u1920) in (if dtb_u_u1917 then (let dtb_u_u1939 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1906) dtb_u_u1907) dtb_u_u1908) dtb_u_u1915) dtb_u_u1916) true) dtb_u_u1931) dtb_u_u1927) in (match dtb_u_u1939 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1940) -> (((((v_printDiag_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1921) dtb_u_u1940) dtb_u_u1927)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1941) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1908) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1941)) dtb_u_u1921) dtb_u_u1931) 0) dtb_u_u1927)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1942 = (String.concat "" [dtb_u_u1931; "/bin/"; dtb_u_u1922]) in (let dtb_u_u1950 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u1904) dtb_u_u1907) dtb_u_u1931) dtb_u_u1915) dtb_u_u1916) dtb_u_u1942) (dtb_u_u1921).f_CliOpts_optOptLevel) dtb_u_u1927) in (if dtb_u_u1950 then (let dtb_u_u1958 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1905) (String.concat "" ["up to date: "; dtb_u_u1942; "\n"])) dtb_u_u1927) in (let dtb_u_u1960 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1921 } in dtb_u_u1960)) else (let dtb_u_u1969 = ((((v_cleanOutDir_u_udirect dtb_u_u1904) dtb_u_u1919) dtb_u_u1931) dtb_u_u1927) in (let dtb_u_u1977 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1906) dtb_u_u1907) dtb_u_u1908) dtb_u_u1915) dtb_u_u1916) true) dtb_u_u1931) dtb_u_u1927) in (match dtb_u_u1977 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1978) -> (((((v_printDiag_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1921) dtb_u_u1978) dtb_u_u1927)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1979) -> (let dtb_u_u1987 = ((((((((((v_buildLinked_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1907) dtb_u_u1908) dtb_u_u1915) dtb_u_u1916) dtb_u_u1931) dtb_u_u1922) dtb_u_u1921) dtb_u_u1927) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1987) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1908) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1979)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1987)) dtb_u_u1931) 0) dtb_u_u1927) else (let dtb_u_u1989 = dtb_u_u1987 in dtb_u_u1989)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1998 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1904) dtb_u_u1906) dtb_u_u1907) dtb_u_u1908) (dtb_u_u1921).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u1920) dtb_u_u1927) in (match dtb_u_u1998 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1999) -> (((((v_printDiag_u_udirect dtb_u_u1904) dtb_u_u1905) dtb_u_u1921) dtb_u_u1999) dtb_u_u1927)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2000) -> (let dtb_u_u2008 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1905) (String.concat "" ["skipped (library): "; dtb_u_u1922; "\n"])) dtb_u_u1927) in (let dtb_u_u2010 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1921 } in dtb_u_u2010))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1800 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1922 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1930 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1930 then (let dtb_u_u1931 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1939 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1931) _u_ueffTok) in (match dtb_u_u1939 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1940) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1940) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1941) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1941)) o) dtb_u_u1931) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1942 = (String.concat "" [dtb_u_u1931; "/bin/"; dtb_u_u1922]) in (let dtb_u_u1950 = ((((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1931) ctx) entry) dtb_u_u1942) (o).f_CliOpts_optOptLevel) _u_ueffTok) in (if dtb_u_u1950 then (let dtb_u_u1958 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1942; "\n"])) _u_ueffTok) in (let dtb_u_u1960 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1960)) else (let dtb_u_u1969 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1931) _u_ueffTok) in (let dtb_u_u1977 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1931) _u_ueffTok) in (match dtb_u_u1977 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1978) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1978) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1979) -> (let dtb_u_u1987 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1931) dtb_u_u1922) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1987) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1979)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1987)) dtb_u_u1931) 0) _u_ueffTok) else (let dtb_u_u1989 = dtb_u_u1987 in dtb_u_u1989)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1998 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u1998 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1999) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1999) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2000) -> (let dtb_u_u2008 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1922; "\n"])) _u_ueffTok) in (let dtb_u_u2010 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2010))
  | _ -> failwith "DT: impossible branch"
))))))

# 1854 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2012 : string) (dtb_u_u2013 : string) (dtb_u_u2014 : string) (dtb_u_u2015 : string) (dtb_u_u2016 : string) (dtb_u_u2023 : bool) (dtb_u_u2024 : bool) (dtb_u_u2025 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2026 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2027 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2028 : t_CliOpts) -> (let dtb_u_u2029 = ((v_buildEntry dtb_u_u2026) dtb_u_u2027) in (Obj.repr ((fun dtb_u_u2034 -> (let dtb_u_u2035 = Obj.obj ((match dtb_u_u2026 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2038 = true in (Obj.repr ((fun dtb_u_u2039 -> dtb_u_u2038))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2040) -> ((B_dEffect_dFs.v_fsFileExists dtb_u_u2012) dtb_u_u2029)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2041 = (dtb_u_u2035 dtb_u_u2034) in (if dtb_u_u2041 then (let dtb_u_u2049 = (((((v_appContextEff_u_udirect dtb_u_u2012) dtb_u_u2015) (dtb_u_u2028).f_CliOpts_optRelease) dtb_u_u2027) dtb_u_u2034) in (match dtb_u_u2049 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2050) -> (((((v_printDiag_u_udirect dtb_u_u2012) dtb_u_u2013) dtb_u_u2028) dtb_u_u2050) dtb_u_u2034)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2051) -> (if ((dtb_u_u2028).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2012) dtb_u_u2013) dtb_u_u2015) dtb_u_u2016) dtb_u_u2051) "wasm") dtb_u_u2029) dtb_u_u2023) dtb_u_u2024) dtb_u_u2025) dtb_u_u2027) dtb_u_u2028) dtb_u_u2034) else (if ((dtb_u_u2028).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect dtb_u_u2012) dtb_u_u2013) dtb_u_u2015) dtb_u_u2016) dtb_u_u2051) "native") dtb_u_u2029) dtb_u_u2023) dtb_u_u2024) dtb_u_u2025) dtb_u_u2027) dtb_u_u2028) dtb_u_u2034) else (((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2012) dtb_u_u2013) dtb_u_u2014) dtb_u_u2015) dtb_u_u2016) dtb_u_u2051) dtb_u_u2029) dtb_u_u2023) dtb_u_u2024) dtb_u_u2025) dtb_u_u2027) dtb_u_u2028) dtb_u_u2034)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect dtb_u_u2028) ((v_printErr dtb_u_u2013) ("no such entry file: " ^ dtb_u_u2029))) dtb_u_u2034)))))))))

# 1854 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2029 = ((v_buildEntry entryM) pkg) in (let dtb_u_u2035 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u2038 = true in (Obj.repr ((fun dtb_u_u2039 -> dtb_u_u2038))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2040) -> ((B_dEffect_dFs.v_fsFileExists nFs) dtb_u_u2029)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2041 = (dtb_u_u2035 _u_ueffTok) in (if dtb_u_u2041 then (let dtb_u_u2049 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2049 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2050) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2050) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2051) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2051) "wasm") dtb_u_u2029) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then (((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2051) "native") dtb_u_u2029) noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2051) dtb_u_u2029) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)) else (((v_withOpts_u_udirect o) ((v_printErr nConsole) ("no such entry file: " ^ dtb_u_u2029))) _u_ueffTok))))))

# 1845 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2052 : string) (dtb_u_u2053 : string) (dtb_u_u2054 : string) (dtb_u_u2055 : string) (dtb_u_u2056 : string) (dtb_u_u2063 : bool) (dtb_u_u2064 : bool) (dtb_u_u2065 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2066 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2067 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2068 : t_CliOpts) -> (if (dtb_u_u2068).f_CliOpts_optExplain then (Obj.repr ((fun dtb_u_u2073 -> (let dtb_u_u2074 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2068).f_CliOpts_optDiagFormat) then (let dtb_u_u2077 = 0 in (Obj.repr ((fun dtb_u_u2078 -> dtb_u_u2077)))) else ((((((v_printExplainEff dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2067))) in (let dtb_u_u2079 = (dtb_u_u2074 dtb_u_u2073) in ((((((((((((v_buildOneGo_u_udirect dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2063) dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2067) dtb_u_u2068) dtb_u_u2073)))))) else (((((((((((v_buildOneGo dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2055) dtb_u_u2056) dtb_u_u2063) dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2067) dtb_u_u2068)))

# 1845 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2074 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2077 = 0 in (Obj.repr ((fun dtb_u_u2078 -> dtb_u_u2077)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2079 = (dtb_u_u2074 _u_ueffTok) in ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok))) else ((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) entryM) pkg) o) _u_ueffTok)))

# 1724 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2080 : string) (dtb_u_u2081 : string) (dtb_u_u2082 : string) (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2091 : bool) (dtb_u_u2092 : bool) (dtb_u_u2093 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2094 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2095 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2096 : int) (dtb_u_u2097 : t_CliOpts) -> (match dtb_u_u2095 with
  | Core.C_List__x58__x58_ (dtb_u_u2098, dtb_u_u2099) -> (Obj.repr ((fun dtb_u_u2104 -> (let dtb_u_u2107 = ((((((((((((v_buildOne_u_udirect dtb_u_u2080) dtb_u_u2081) dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2091) dtb_u_u2092) dtb_u_u2093) dtb_u_u2094) dtb_u_u2098) dtb_u_u2097) dtb_u_u2104) in (let dtb_u_u2108 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2107) > dtb_u_u2096) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2107) else dtb_u_u2096) in (((((((((((((v_buildTargets_u_udirect dtb_u_u2080) dtb_u_u2081) dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2091) dtb_u_u2092) dtb_u_u2093) dtb_u_u2094) dtb_u_u2099) dtb_u_u2108) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2107)) dtb_u_u2104))))))
  | Core.C_List_Nil -> (let dtb_u_u2110 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2096; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2097 } in (Obj.repr ((fun dtb_u_u2111 -> dtb_u_u2110))))
  | _ -> failwith "DT: impossible branch"
))
# 1724 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc5 : int) (mc6 : t_CliOpts) _u_ueffTok -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb_u_u2098, dtb_u_u2099) -> (let dtb_u_u2107 = ((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2098) mc6) _u_ueffTok) in (let dtb_u_u2108 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2107) > mc5) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2107) else mc5) in (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) mc3) dtb_u_u2099) dtb_u_u2108) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2107)) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u2110 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc5; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 } in dtb_u_u2110)
  | _ -> failwith "DT: impossible branch"
))

# 1670 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2112 : string) (dtb_u_u2113 : string) (dtb_u_u2114 : string) (dtb_u_u2115 : string) (dtb_u_u2116 : string) (dtb_u_u2123 : bool) (dtb_u_u2124 : string) (dtb_u_u2125 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2126 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2127 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2128 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2133 -> (let dtb_u_u2136 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2112) dtb_u_u2115) dtb_u_u2124) dtb_u_u2133) in (match dtb_u_u2136 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2137) -> (((((v_printDiag_u_udirect dtb_u_u2112) dtb_u_u2113) dtb_u_u2128) dtb_u_u2137) dtb_u_u2133)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2138) -> (let dtb_u_u2144 = Obj.obj ((match dtb_u_u2127 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2146) -> (let dtb_u_u2148 = false in (Obj.repr ((fun dtb_u_u2149 -> dtb_u_u2148))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage dtb_u_u2112) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2138))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2150 = (dtb_u_u2144 dtb_u_u2133) in (if dtb_u_u2150 then (((v_withOpts_u_udirect dtb_u_u2128) ((v_printErr dtb_u_u2113) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2138)))) dtb_u_u2133) else (match ((v_selectBuildTargets dtb_u_u2126) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2138)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2151) -> (((((v_printDiag_u_udirect dtb_u_u2112) dtb_u_u2113) dtb_u_u2128) dtb_u_u2151) dtb_u_u2133)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2152) -> (((((((((((((v_buildTargets_u_udirect dtb_u_u2112) dtb_u_u2113) dtb_u_u2114) dtb_u_u2115) dtb_u_u2116) dtb_u_u2123) (v_workspaceMultiOut dtb_u_u2138)) dtb_u_u2125) dtb_u_u2127) dtb_u_u2152) 0) dtb_u_u2128) dtb_u_u2133)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1670 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (entryM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2136 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2136 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2137) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2137) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2138) -> (let dtb_u_u2144 = Obj.obj ((match entryM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2146) -> (let dtb_u_u2148 = false in (Obj.repr ((fun dtb_u_u2149 -> dtb_u_u2148))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_isSingleLibraryPackage nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2138))
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u2150 = (dtb_u_u2144 _u_ueffTok) in (if dtb_u_u2150 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2138)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2138)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2151) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2151) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2152) -> (((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2138)) outM) entryM) dtb_u_u2152) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1595 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) -> (let nd_uscrut19 = args in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__414, dtb__415) -> (if (dtb__414 = "--no-compile") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb__415) o) else (if (dtb__414 = "--explain") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__415) (v_markExplain o)) else (if (dtb__414 = "--release") then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__415) (v_markRelease o)) else (if (dtb__414 = "--wasm-opt") then (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__416, dtb__417) -> (if ((B_dData_dString.v_startsWith "-") dtb__416) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__416)) else (match (v_parseWasmOptLevel dtb__416) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__417) ((v_markWasmOpt dtb__418) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__414 = "--opt") then (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__419, dtb__420) -> (if ((B_dData_dString.v_startsWith "-") dtb__419) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__419)) else (match (v_parseWasmOptLevel dtb__419) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__421) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__420) ((v_markOptLevel dtb__421) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__414 = "--target") then (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__422, dtb__423) -> (if (v_isKnownTarget dtb__422) then (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb__423) ((v_markTarget dtb__422) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__414) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__414)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__414))) pkg) entry) dtb__415) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__424) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__414 = "--out") then (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__425, dtb__426) -> (if ((B_dData_dString.v_startsWith "-") dtb__425) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__425)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__425))) dir) pkg) entry) dtb__426) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__427) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__414 = "--entry") then (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__428, dtb__429) -> (if ((B_dData_dString.v_startsWith "-") dtb__428) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__428)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb__428))) dtb__429) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__430) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__414 = "--package") then (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__431, dtb__432) -> (if ((B_dData_dString.v_startsWith "-") dtb__431) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__431)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__431))) entry) dtb__432) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__414) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__414)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__414))) pkg) entry) dtb__415) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | Core.C_List_Nil -> (((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1595 "app/Vunac/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (entry : string B_dData_dMaybe.t_Maybe) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2172 = args in (match dtb_u_u2172 with
  | Core.C_List__x58__x58_ (dtb_u_u2173, dtb_u_u2174) -> (if (dtb_u_u2173 = "--no-compile") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) entry) dtb_u_u2174) o) _u_ueffTok) else (if (dtb_u_u2173 = "--explain") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2174) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2173 = "--release") then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2174) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2173 = "--wasm-opt") then (match dtb_u_u2174 with
  | Core.C_List__x58__x58_ (dtb_u_u2175, dtb_u_u2176) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2175) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2175)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2175) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2177) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2176) ((v_markWasmOpt dtb_u_u2177) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2173 = "--opt") then (match dtb_u_u2174 with
  | Core.C_List__x58__x58_ (dtb_u_u2178, dtb_u_u2179) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2178) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2178)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2178) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2180) -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2179) ((v_markOptLevel dtb_u_u2180) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2173 = "--target") then (match dtb_u_u2174 with
  | Core.C_List__x58__x58_ (dtb_u_u2181, dtb_u_u2182) -> (if (v_isKnownTarget dtb_u_u2181) then ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) entry) dtb_u_u2182) ((v_markTarget dtb_u_u2181) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2173) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2173)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2173))) pkg) entry) dtb_u_u2174) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2183) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2173 = "--out") then (match dtb_u_u2174 with
  | Core.C_List__x58__x58_ (dtb_u_u2184, dtb_u_u2185) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2184) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2184)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2184))) dir) pkg) entry) dtb_u_u2185) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2186) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2173 = "--entry") then (match dtb_u_u2174 with
  | Core.C_List__x58__x58_ (dtb_u_u2187, dtb_u_u2188) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2187) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2187)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2187))) dtb_u_u2188) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2189) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2173 = "--package") then (match dtb_u_u2174 with
  | Core.C_List__x58__x58_ (dtb_u_u2190, dtb_u_u2191) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2190) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2190)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2190))) entry) dtb_u_u2191) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2192) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2173) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2173)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2173))) pkg) entry) dtb_u_u2174) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2193) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | Core.C_List_Nil -> ((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) entry) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1592 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1592 "app/Vunac/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1952 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__435, dtb__436) -> (if (dtb__435 = "--lang") then (match dtb__436 with
  | Core.C_List__x58__x58_ (dtb__437, dtb__438) -> (((v_stripLangGo dtb__438) mc1) dtb__437)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__435) then (((v_stripLangGo dtb__436) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__435) - 7))) dtb__435)) else (((v_stripLangGo dtb__436) (Core.C_List__x58__x58_ (dtb__435, mc1))) mc2)))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1948 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string Core.t_List) -> (((v_stripLangGo args) Core.C_List_Nil) "en"))

# 1965 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__439, dtb__440) -> (if (if (dtb__439 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__439)) then true else (v_hasLangFlag dtb__440))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1973 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__441, dtb__442) -> (if (dtb__441 = "--continue-on-error") then (((v_stripContinueGo dtb__442) mc1) true) else (((v_stripContinueGo dtb__442) (Core.C_List__x58__x58_ (dtb__441, mc1))) mc2))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1970 "app/Vunac/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string Core.t_List) -> (((v_stripContinueGo args) Core.C_List_Nil) false))

# 2021 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2225 : string) (dtb_u_u2226 : string) (dtb_u_u2230 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2231 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2232 : Base_dDiagnostic.t_Diagnostic Core.t_List) (dtb_u_u2233 : t_CliOpts) -> (let dtb_u_u2234 = ((v_takeDiags (dtb_u_u2233).f_CliOpts_optMaxErrors) dtb_u_u2232) in (Obj.repr ((fun dtb_u_u2239 -> (let dtb_u_u2242 = ((((((v_printDiagList_u_udirect dtb_u_u2225) dtb_u_u2226) dtb_u_u2233) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2230); "] "])) dtb_u_u2234) dtb_u_u2239) in (if ((B_dData_dList.v_length dtb_u_u2234) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2225) dtb_u_u2226) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2242)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2230); "] "])) dtb_u_u2231) dtb_u_u2239) else (let dtb_u_u2244 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2242) } in dtb_u_u2244))))))))

# 2021 "app/Vunac/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic Core.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2234 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2242 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2234) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2234) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2242)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2244 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2242) } in dtb_u_u2244)))))

# 1994 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2246 : string) (dtb_u_u2247 : string) (dtb_u_u2248 : string) (dtb_u_u2249 : string) (dtb_u_u2255 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2256 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2257 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2262 -> (let dtb_u_u2265 = (((((v_appContextEff_u_udirect dtb_u_u2246) dtb_u_u2248) (dtb_u_u2257).f_CliOpts_optRelease) dtb_u_u2255) dtb_u_u2262) in (match dtb_u_u2265 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2266) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2257) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2255); "] "])) dtb_u_u2266) dtb_u_u2262)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2267) -> (let dtb_u_u2275 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2246) dtb_u_u2248) dtb_u_u2249) dtb_u_u2267) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2255)) dtb_u_u2262) in (match dtb_u_u2275 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2276) -> (((((((v_printRecovered_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2255) dtb_u_u2256) dtb_u_u2276) dtb_u_u2257) dtb_u_u2262)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2277) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2246) dtb_u_u2247) dtb_u_u2257) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2255); "] "])) dtb_u_u2277) dtb_u_u2262)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 1994 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2265 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2265 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2266) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2266) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2267) -> (let dtb_u_u2275 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2267) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2275 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2276) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2276) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2277) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2277) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 2008 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2278 : string) (dtb_u_u2279 : string) (dtb_u_u2280 : string) (dtb_u_u2281 : string) (dtb_u_u2287 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2288 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2289 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2287) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2290) -> (Obj.repr ((fun dtb_u_u2295 -> (let dtb_u_u2298 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2278) dtb_u_u2280) dtb_u_u2281) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2289).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2287))) dtb_u_u2290) dtb_u_u2295) in (match dtb_u_u2298 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2299) -> (((((((v_printRecovered_u_udirect dtb_u_u2278) dtb_u_u2279) dtb_u_u2287) dtb_u_u2288) dtb_u_u2299) dtb_u_u2289) dtb_u_u2295)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2300) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2278) dtb_u_u2279) dtb_u_u2289) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2287); "] "])) dtb_u_u2300) dtb_u_u2295)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2278) dtb_u_u2279) dtb_u_u2289) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2287); "] "])) dtb_u_u2288)
  | _ -> failwith "DT: impossible branch"
))

# 2008 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2290) -> (let dtb_u_u2298 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2290) _u_ueffTok) in (match dtb_u_u2298 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2299) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2299) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2300) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2300) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1987 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2301 : string) (dtb_u_u2302 : string) (dtb_u_u2303 : string) (dtb_u_u2304 : string) (dtb_u_u2310 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2311 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2312 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2317 -> (let dtb_u_u2320 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2301) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2310)) dtb_u_u2317) in (if dtb_u_u2320 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2301) dtb_u_u2302) dtb_u_u2303) dtb_u_u2304) dtb_u_u2310) dtb_u_u2311) dtb_u_u2312) dtb_u_u2317) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2301) dtb_u_u2302) dtb_u_u2303) dtb_u_u2304) dtb_u_u2310) dtb_u_u2311) dtb_u_u2312) dtb_u_u2317)))))))

# 1987 "app/Vunac/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2320 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2320 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 1978 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1978 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1359 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2333 : string) (dtb_u_u2334 : string) (dtb_u_u2335 : string) (dtb_u_u2336 : string) (dtb_u_u2337 : string) (dtb_u_u2344 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2345 : bool) (dtb_u_u2346 : Driver_dCompile.t_CheckScopes) (dtb_u_u2347 : t_CliOpts) (dtb_u_u2348 : int) -> (Obj.repr ((fun dtb_u_u2353 -> (let dtb_u_u2356 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2333) dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) (dtb_u_u2347).f_CliOpts_optRelease) (if dtb_u_u2345 then true else (dtb_u_u2347).f_CliOpts_optFix)) dtb_u_u2346) dtb_u_u2344) dtb_u_u2353) in (match dtb_u_u2356 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2357) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2333) dtb_u_u2334) dtb_u_u2336) dtb_u_u2337) dtb_u_u2344) dtb_u_u2357) dtb_u_u2347) dtb_u_u2353)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2358) -> (let dtb_u_u2359 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2344)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2358)) in (if (dtb_u_u2348 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2333) dtb_u_u2334) dtb_u_u2344) dtb_u_u2359) dtb_u_u2347) dtb_u_u2353) else (let dtb_u_u2367 = (((v_applyFixableWarnings_u_udirect dtb_u_u2333) dtb_u_u2359) dtb_u_u2353) in (let dtb_u_u2368 = dtb_u_u2367 in (match dtb_u_u2368 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2369) -> (match dtb_u_u2369 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2371 } -> (if (dtb_u_u2370 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2333) dtb_u_u2334) dtb_u_u2344) dtb_u_u2359) dtb_u_u2347) dtb_u_u2353) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2333) dtb_u_u2334) dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2344) dtb_u_u2345) dtb_u_u2346) dtb_u_u2347) (dtb_u_u2348 - 1)) dtb_u_u2353))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2372) -> (((((v_printDiag_u_udirect dtb_u_u2333) dtb_u_u2334) dtb_u_u2347) dtb_u_u2372) dtb_u_u2353)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1359 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2356 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2356 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2357) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2357) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2358) -> (let dtb_u_u2359 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2358)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2359) o) _u_ueffTok) else (let dtb_u_u2367 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2359) _u_ueffTok) in (let dtb_u_u2368 = dtb_u_u2367 in (match dtb_u_u2368 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2369) -> (match dtb_u_u2369 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2371 } -> (if (dtb_u_u2370 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2359) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2372) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2372) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1446 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2373 : string) (dtb_u_u2374 : string) (dtb_u_u2375 : string) (dtb_u_u2376 : string) (dtb_u_u2377 : string) (dtb_u_u2384 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2385 : bool) (dtb_u_u2386 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2391 -> (let dtb_u_u2394 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2373) dtb_u_u2384) dtb_u_u2386) dtb_u_u2391) in (let dtb_u_u2400 = Obj.obj ((if (if (dtb_u_u2386).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (dtb_u_u2386).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2373) dtb_u_u2374) dtb_u_u2375) dtb_u_u2376) dtb_u_u2377) dtb_u_u2384) else (let dtb_u_u2403 = 0 in (Obj.repr ((fun dtb_u_u2404 -> dtb_u_u2403)))))) in (let dtb_u_u2405 = (dtb_u_u2400 dtb_u_u2391) in (let dtb_u_u2411 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2394) then (if (dtb_u_u2386).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2373) dtb_u_u2374) dtb_u_u2375) dtb_u_u2376) dtb_u_u2377) dtb_u_u2384) dtb_u_u2385) dtb_u_u2394) dtb_u_u2386) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2417 -> (let dtb_u_u2420 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2373) dtb_u_u2375) dtb_u_u2376) dtb_u_u2377) (dtb_u_u2386).f_CliOpts_optRelease) dtb_u_u2385) dtb_u_u2394) dtb_u_u2384) dtb_u_u2417) in (match dtb_u_u2420 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2421) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2373) dtb_u_u2374) dtb_u_u2376) dtb_u_u2377) dtb_u_u2384) dtb_u_u2421) dtb_u_u2386) dtb_u_u2417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2422) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2373) dtb_u_u2374) dtb_u_u2384) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2384)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2422))) dtb_u_u2386) dtb_u_u2417)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2424 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2386 } in (Obj.repr ((fun dtb_u_u2425 -> dtb_u_u2424)))))) in (let dtb_u_u2426 = (dtb_u_u2411 dtb_u_u2391) in (if (Core.v_not (dtb_u_u2394).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2428 = dtb_u_u2426 in dtb_u_u2428) else (let dtb_u_u2437 = (((((((v_checkPackageTests_u_udirect dtb_u_u2373) dtb_u_u2374) dtb_u_u2376) dtb_u_u2377) dtb_u_u2384) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2426)) dtb_u_u2391) in (let dtb_u_u2439 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2437) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2437) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2437) } in dtb_u_u2439))))))))))))

# 1446 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2394 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2400 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (Core.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2403 = 0 in (Obj.repr ((fun dtb_u_u2404 -> dtb_u_u2403)))))) in (let dtb_u_u2405 = (dtb_u_u2400 _u_ueffTok) in (let dtb_u_u2411 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2394) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2394) o) v_checkFixPasses) else (Obj.repr ((fun dtb_u_u2417 -> (let dtb_u_u2420 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2394) pkg) dtb_u_u2417) in (match dtb_u_u2420 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2421) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2421) o) dtb_u_u2417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2422) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2422))) o) dtb_u_u2417)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2424 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun dtb_u_u2425 -> dtb_u_u2424)))))) in (let dtb_u_u2426 = (dtb_u_u2411 _u_ueffTok) in (if (Core.v_not (dtb_u_u2394).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2428 = dtb_u_u2426 in dtb_u_u2428) else (let dtb_u_u2437 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2426)) _u_ueffTok) in (let dtb_u_u2439 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2437) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2437) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2437) } in dtb_u_u2439)))))))))

# 1095 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2441 : string) (dtb_u_u2442 : string) (dtb_u_u2443 : string) (dtb_u_u2444 : string) (dtb_u_u2445 : string) (dtb_u_u2452 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2453 : int) (dtb_u_u2454 : t_CliOpts) -> (let dtb_u_u2455 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2452))) dtb_u_u2454) in (let dtb_u_u2456 = (if (if (dtb_u_u2455).f_CliOpts_optShowWarnings then true else (dtb_u_u2455).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2455).f_CliOpts_optFix) in (Obj.repr ((fun dtb_u_u2461 -> (let dtb_u_u2464 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2441) dtb_u_u2442) dtb_u_u2443) dtb_u_u2444) dtb_u_u2445) dtb_u_u2452) dtb_u_u2456) dtb_u_u2455) dtb_u_u2461) in (let dtb_u_u2466 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2464) > dtb_u_u2453) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2464) else dtb_u_u2453); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2464) } in dtb_u_u2466))))))))

# 1095 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2455 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2456 = (if (if (dtb_u_u2455).f_CliOpts_optShowWarnings then true else (dtb_u_u2455).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2455).f_CliOpts_optFix) in (let dtb_u_u2464 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2456) dtb_u_u2455) _u_ueffTok) in (let dtb_u_u2466 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2464) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2464) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2464) } in dtb_u_u2466)))))

# 1074 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2468 : string) (dtb_u_u2469 : string) (dtb_u_u2470 : string) (dtb_u_u2471 : string) (dtb_u_u2472 : string) (dtb_u_u2479 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2480 : int) (dtb_u_u2481 : t_CliOpts) -> (match dtb_u_u2479 with
  | Core.C_List__x58__x58_ (dtb_u_u2482, dtb_u_u2483) -> (Obj.repr ((fun dtb_u_u2488 -> (let dtb_u_u2491 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2468) dtb_u_u2469) dtb_u_u2470) dtb_u_u2471) dtb_u_u2472) dtb_u_u2482) dtb_u_u2480) dtb_u_u2481) dtb_u_u2488) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2468) dtb_u_u2469) dtb_u_u2470) dtb_u_u2471) dtb_u_u2472) dtb_u_u2483) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2491)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2491)) dtb_u_u2488)))))
  | Core.C_List_Nil -> (let dtb_u_u2493 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2480; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2481 } in (Obj.repr ((fun dtb_u_u2494 -> dtb_u_u2493))))
  | _ -> failwith "DT: impossible branch"
))
# 1074 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2482, dtb_u_u2483) -> (let dtb_u_u2491 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2482) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2483) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2491)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2491)) _u_ueffTok))
  | Core.C_List_Nil -> (let dtb_u_u2493 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2493)
  | _ -> failwith "DT: impossible branch"
))

# 1086 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2495 : string) (dtb_u_u2496 : string) (dtb_u_u2497 : string) (dtb_u_u2498 : string) (dtb_u_u2499 : string) (dtb_u_u2506 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2507 : int) (dtb_u_u2508 : t_CliOpts) -> (match dtb_u_u2506 with
  | Core.C_List__x58__x58_ (dtb_u_u2509, dtb_u_u2510) -> (Obj.repr ((fun dtb_u_u2515 -> (let dtb_u_u2518 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2497) dtb_u_u2498) dtb_u_u2499) dtb_u_u2509) dtb_u_u2507) dtb_u_u2508) dtb_u_u2515) in (let dtb_u_u2519 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2518) in (if (if (dtb_u_u2508).f_CliOpts_optFailFast then (dtb_u_u2519 <> 0) else false) then (let dtb_u_u2521 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2519; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2518) } in dtb_u_u2521) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2495) dtb_u_u2496) dtb_u_u2497) dtb_u_u2498) dtb_u_u2499) dtb_u_u2510) dtb_u_u2519) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2518)) dtb_u_u2515)))))))
  | Core.C_List_Nil -> (let dtb_u_u2524 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2507; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2508 } in (Obj.repr ((fun dtb_u_u2525 -> dtb_u_u2524))))
  | _ -> failwith "DT: impossible branch"
))
# 1086 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2509, dtb_u_u2510) -> (let dtb_u_u2518 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2509) mc1) mc2) _u_ueffTok) in (let dtb_u_u2519 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2518) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2519 <> 0) else false) then (let dtb_u_u2521 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2519; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2518) } in dtb_u_u2521) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2510) dtb_u_u2519) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2518)) _u_ueffTok))))
  | Core.C_List_Nil -> (let dtb_u_u2524 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2524)
  | _ -> failwith "DT: impossible branch"
))

# 1019 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2526 : string) (dtb_u_u2527 : string) (dtb_u_u2528 : string) (dtb_u_u2529 : string) (dtb_u_u2530 : string) (dtb_u_u2537 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2538 : int) (dtb_u_u2539 : t_CliOpts) -> (match dtb_u_u2537 with
  | Core.C_List_Nil -> (let dtb_u_u2541 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2538; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2539 } in (Obj.repr ((fun dtb_u_u2542 -> dtb_u_u2541))))
  | _ -> (let dtb_u_u2543 = ((B_dData_dList.v_filter (fun (dtb_u_u2554 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2554)))) dtb_u_u2537) in (let dtb_u_u2544 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2537) in (let dtb_u_u2545 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2543) in (Obj.repr ((fun dtb_u_u2550 -> (let dtb_u_u2553 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2526) dtb_u_u2527) dtb_u_u2528) dtb_u_u2529) dtb_u_u2530) dtb_u_u2544) dtb_u_u2538) dtb_u_u2539) dtb_u_u2550) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2526) dtb_u_u2527) dtb_u_u2528) dtb_u_u2529) dtb_u_u2530) dtb_u_u2543) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2553)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2553)) dtb_u_u2550))))))))
))

# 1019 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List_Nil -> (let dtb_u_u2541 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2541)
  | _ -> (let dtb_u_u2543 = ((B_dData_dList.v_filter (fun (dtb_u_u2554 : Frontend_dPackages_dPkg.t_Package) -> (Core.v_not (v_isWorkspaceRoot dtb_u_u2554)))) mc0) in (let dtb_u_u2544 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2545 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2543) in (let dtb_u_u2553 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2544) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2543) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2553)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2553)) _u_ueffTok)))))
))

# 999 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2555 : string) (dtb_u_u2556 : string) (dtb_u_u2557 : string) (dtb_u_u2558 : string) (dtb_u_u2559 : string) (dtb_u_u2566 : Frontend_dPackages_dPkg.t_Package Core.t_List) (dtb_u_u2567 : int) (dtb_u_u2568 : t_CliOpts) -> (match dtb_u_u2566 with
  | Core.C_List__x58__x58_ (dtb_u_u2569, dtb_u_u2570) -> (match dtb_u_u2570 with
  | Core.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2555) dtb_u_u2556) dtb_u_u2557) dtb_u_u2558) dtb_u_u2559) dtb_u_u2569) dtb_u_u2567) dtb_u_u2568)
  | _ -> (let dtb_u_u2571 = (v_markFormatExplicit dtb_u_u2568) in (if (v_isMachineFormat (dtb_u_u2568).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2555) dtb_u_u2556) dtb_u_u2557) dtb_u_u2558) dtb_u_u2559) dtb_u_u2566) dtb_u_u2567) dtb_u_u2571) else ((((((((v_checkPackagesSpawn dtb_u_u2555) dtb_u_u2556) dtb_u_u2557) dtb_u_u2558) dtb_u_u2559) dtb_u_u2566) dtb_u_u2567) dtb_u_u2568)))
)
  | Core.C_List_Nil -> (let dtb_u_u2573 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2567; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2568 } in (Obj.repr ((fun dtb_u_u2574 -> dtb_u_u2573))))
  | _ -> failwith "DT: impossible branch"
))

# 999 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package Core.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u2569, dtb_u_u2570) -> (match dtb_u_u2570 with
  | Core.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2569) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2571 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2571) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | Core.C_List_Nil -> (let dtb_u_u2573 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2573)
  | _ -> failwith "DT: impossible branch"
))

# 949 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2575 : string) (dtb_u_u2576 : string) (dtb_u_u2577 : string) (dtb_u_u2578 : string) (dtb_u_u2579 : string) (dtb_u_u2586 : string) (dtb_u_u2587 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2592 -> (let dtb_u_u2595 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2575) dtb_u_u2578) dtb_u_u2586) dtb_u_u2592) in (match dtb_u_u2595 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2596) -> (((((v_printDiag_u_udirect dtb_u_u2575) dtb_u_u2576) dtb_u_u2587) dtb_u_u2596) dtb_u_u2592)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2597) -> (((((((((v_checkPackages_u_udirect dtb_u_u2575) dtb_u_u2576) dtb_u_u2577) dtb_u_u2578) dtb_u_u2579) dtb_u_u2597) 0) dtb_u_u2587) dtb_u_u2592)
  | _ -> failwith "DT: impossible branch"
))))))

# 949 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2595 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2595 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2596) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2596) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2597) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2597) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 938 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2598 : string) (dtb_u_u2599 : string) (dtb_u_u2600 : string) (dtb_u_u2601 : string) (dtb_u_u2602 : string) (dtb_u_u2609 : string) (dtb_u_u2610 : t_CliOpts) -> (Obj.repr ((fun dtb_u_u2615 -> (let dtb_u_u2618 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2598) dtb_u_u2609) dtb_u_u2615) in (if dtb_u_u2618 then (let dtb_u_u2626 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2598) dtb_u_u2609) dtb_u_u2615) in (if dtb_u_u2626 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2598) dtb_u_u2599) dtb_u_u2600) dtb_u_u2601) dtb_u_u2602) dtb_u_u2609) dtb_u_u2610) dtb_u_u2615) else (((((((v_checkFileEntry_u_udirect dtb_u_u2598) dtb_u_u2599) dtb_u_u2601) dtb_u_u2602) dtb_u_u2609) dtb_u_u2610) dtb_u_u2615))) else (((v_withOpts_u_udirect dtb_u_u2610) ((v_dtPathErr dtb_u_u2599) dtb_u_u2609)) dtb_u_u2615)))))))

# 938 "app/Vunac/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2618 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2618 then (let dtb_u_u2626 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2626 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 920 "app/Vunac/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__504, dtb__505) -> (if (dtb__504 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) (v_markRelease mc2)) else (if (dtb__504 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) (v_markExplain mc2)) else (if (dtb__504 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) (v_markFix mc2)) else (if (dtb__504 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__504 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__504 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__504 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__505) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__504) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__504)) else (match dtb__505 with
  | Core.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__504) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | Core.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 920 "app/Vunac/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb_u_u2641, dtb_u_u2642) -> (if (dtb_u_u2641 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2641 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2641 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2641 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2641 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2641 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2641 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2642) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2641) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2641)) _u_ueffTok) else (match dtb_u_u2642 with
  | Core.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2641) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | Core.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 620 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) -> (match args with
  | Core.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | Core.C_List__x58__x58_ (dtb__506, dtb__507) -> (if (dtb__506 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__507) o) else (if (dtb__506 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__507) o) else (if (dtb__506 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__507) o) else (if (dtb__506 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__507) o) else (if (dtb__506 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__506 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__506 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__506 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__506) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__506)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__506)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 620 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | Core.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | Core.C_List__x58__x58_ (dtb_u_u2659, dtb_u_u2660) -> (if (dtb_u_u2659 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2660) o) _u_ueffTok) else (if (dtb_u_u2659 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2660) o) _u_ueffTok) else (if (dtb_u_u2659 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2660) o) _u_ueffTok) else (if (dtb_u_u2659 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2660) o) _u_ueffTok) else (if (dtb_u_u2659 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2659 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2659 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2659 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2659) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2659)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2659)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 555 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2661 : string) (dtb_u_u2662 : string) (dtb_u_u2663 : string) (dtb_u_u2664 : string) (dtb_u_u2665 : string) (dtb_u_u2666 : string) (dtb_u_u2674 : string) (dtb_u_u2675 : string Core.t_List) -> (Obj.repr ((fun dtb_u_u2680 -> (let dtb_u_u2683 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2666) dtb_u_u2680) in (let dtb_u_u2684 = (v_stripDiagFormat dtb_u_u2675) in (let dtb_u_u2685 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2684)) in (let dtb_u_u2686 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2685)) in (let dtb_u_u2687 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2686)) in (let dtb_u_u2688 = (v_stripContinueOnError dtb_u_u2687) in (let dtb_u_u2689 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2685) in (let dtb_u_u2690 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2684) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2700) -> dtb_u_u2700
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2689 = "en") then (if dtb_u_u2683 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2691 = { f_CliOpts_optDiagFormat = dtb_u_u2690; f_CliOpts_optDiagLang = dtb_u_u2689; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2675); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2675); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2675) then true else (v_hasShowWarnings dtb_u_u2675)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2675); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2675) then true else (v_hasShowWarnings dtb_u_u2675)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2675); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2686); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2688); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2675); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2675); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2675); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2688)) then (((v_helpFor_u_udirect dtb_u_u2662) dtb_u_u2674) dtb_u_u2680) else (let dtb_u_u2699 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2661) dtb_u_u2662) dtb_u_u2663) dtb_u_u2664) dtb_u_u2665) dtb_u_u2666) dtb_u_u2674) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2688))))) dtb_u_u2691) dtb_u_u2680) in ((((((v_flushSarif_u_udirect dtb_u_u2661) dtb_u_u2662) dtb_u_u2664) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2699)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2699)) dtb_u_u2680))))))))))))))))

# 555 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string Core.t_List) _u_ueffTok -> (let dtb_u_u2683 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2684 = (v_stripDiagFormat args) in (let dtb_u_u2685 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2684)) in (let dtb_u_u2686 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2685)) in (let dtb_u_u2687 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2686)) in (let dtb_u_u2688 = (v_stripContinueOnError dtb_u_u2687) in (let dtb_u_u2689 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2685) in (let dtb_u_u2690 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2684) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2700) -> dtb_u_u2700
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2689 = "en") then (if dtb_u_u2683 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2691 = { f_CliOpts_optDiagFormat = dtb_u_u2690; f_CliOpts_optDiagLang = dtb_u_u2689; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2686); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2688); f_CliOpts_optSarifItems = Core.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optOptLevel = 2; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2688)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2699 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2688))))) dtb_u_u2691) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2699)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2699)) _u_ueffTok)))))))))))))

# 75 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 75 "app/Vunac/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string Core.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 79 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__513; f_CliOpts_optDiagLang = dtb__514; f_CliOpts_optLangExplicit = dtb__515; f_CliOpts_optDenyWarnings = dtb__516; f_CliOpts_optShowWarnings = dtb__517; f_CliOpts_optFormatExplicit = dtb__518; f_CliOpts_optWarningsExplicit = dtb__519; f_CliOpts_optDenyExplicit = dtb__520; f_CliOpts_optMaxErrors = dtb__521; f_CliOpts_optContinueOnError = dtb__522; f_CliOpts_optSarifItems = dtb__523; f_CliOpts_optRelease = dtb__524; f_CliOpts_optShowCascade = dtb__525; f_CliOpts_optWithSources = dtb__526; f_CliOpts_optFailFast = dtb__527; f_CliOpts_optTarget = dtb__528; f_CliOpts_optWasmOpt = dtb__529; f_CliOpts_optOptLevel = dtb__530; f_CliOpts_optExplain = dtb__531; f_CliOpts_optFix = dtb__532; f_CliOpts_optCheckScopes = dtb__533 } -> dtb__513
  | _ -> failwith "DT: impossible branch"
))

# 80 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__534; f_CliOpts_optDiagLang = dtb__535; f_CliOpts_optLangExplicit = dtb__536; f_CliOpts_optDenyWarnings = dtb__537; f_CliOpts_optShowWarnings = dtb__538; f_CliOpts_optFormatExplicit = dtb__539; f_CliOpts_optWarningsExplicit = dtb__540; f_CliOpts_optDenyExplicit = dtb__541; f_CliOpts_optMaxErrors = dtb__542; f_CliOpts_optContinueOnError = dtb__543; f_CliOpts_optSarifItems = dtb__544; f_CliOpts_optRelease = dtb__545; f_CliOpts_optShowCascade = dtb__546; f_CliOpts_optWithSources = dtb__547; f_CliOpts_optFailFast = dtb__548; f_CliOpts_optTarget = dtb__549; f_CliOpts_optWasmOpt = dtb__550; f_CliOpts_optOptLevel = dtb__551; f_CliOpts_optExplain = dtb__552; f_CliOpts_optFix = dtb__553; f_CliOpts_optCheckScopes = dtb__554 } -> dtb__535
  | _ -> failwith "DT: impossible branch"
))

# 81 "app/Vunac/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__555; f_CliOpts_optDiagLang = dtb__556; f_CliOpts_optLangExplicit = dtb__557; f_CliOpts_optDenyWarnings = dtb__558; f_CliOpts_optShowWarnings = dtb__559; f_CliOpts_optFormatExplicit = dtb__560; f_CliOpts_optWarningsExplicit = dtb__561; f_CliOpts_optDenyExplicit = dtb__562; f_CliOpts_optMaxErrors = dtb__563; f_CliOpts_optContinueOnError = dtb__564; f_CliOpts_optSarifItems = dtb__565; f_CliOpts_optRelease = dtb__566; f_CliOpts_optShowCascade = dtb__567; f_CliOpts_optWithSources = dtb__568; f_CliOpts_optFailFast = dtb__569; f_CliOpts_optTarget = dtb__570; f_CliOpts_optWasmOpt = dtb__571; f_CliOpts_optOptLevel = dtb__572; f_CliOpts_optExplain = dtb__573; f_CliOpts_optFix = dtb__574; f_CliOpts_optCheckScopes = dtb__575 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 82 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__576; f_CliOpts_optDiagLang = dtb__577; f_CliOpts_optLangExplicit = dtb__578; f_CliOpts_optDenyWarnings = dtb__579; f_CliOpts_optShowWarnings = dtb__580; f_CliOpts_optFormatExplicit = dtb__581; f_CliOpts_optWarningsExplicit = dtb__582; f_CliOpts_optDenyExplicit = dtb__583; f_CliOpts_optMaxErrors = dtb__584; f_CliOpts_optContinueOnError = dtb__585; f_CliOpts_optSarifItems = dtb__586; f_CliOpts_optRelease = dtb__587; f_CliOpts_optShowCascade = dtb__588; f_CliOpts_optWithSources = dtb__589; f_CliOpts_optFailFast = dtb__590; f_CliOpts_optTarget = dtb__591; f_CliOpts_optWasmOpt = dtb__592; f_CliOpts_optOptLevel = dtb__593; f_CliOpts_optExplain = dtb__594; f_CliOpts_optFix = dtb__595; f_CliOpts_optCheckScopes = dtb__596 } -> dtb__579
  | _ -> failwith "DT: impossible branch"
))

# 83 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__597; f_CliOpts_optDiagLang = dtb__598; f_CliOpts_optLangExplicit = dtb__599; f_CliOpts_optDenyWarnings = dtb__600; f_CliOpts_optShowWarnings = dtb__601; f_CliOpts_optFormatExplicit = dtb__602; f_CliOpts_optWarningsExplicit = dtb__603; f_CliOpts_optDenyExplicit = dtb__604; f_CliOpts_optMaxErrors = dtb__605; f_CliOpts_optContinueOnError = dtb__606; f_CliOpts_optSarifItems = dtb__607; f_CliOpts_optRelease = dtb__608; f_CliOpts_optShowCascade = dtb__609; f_CliOpts_optWithSources = dtb__610; f_CliOpts_optFailFast = dtb__611; f_CliOpts_optTarget = dtb__612; f_CliOpts_optWasmOpt = dtb__613; f_CliOpts_optOptLevel = dtb__614; f_CliOpts_optExplain = dtb__615; f_CliOpts_optFix = dtb__616; f_CliOpts_optCheckScopes = dtb__617 } -> dtb__601
  | _ -> failwith "DT: impossible branch"
))

# 84 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__618; f_CliOpts_optDiagLang = dtb__619; f_CliOpts_optLangExplicit = dtb__620; f_CliOpts_optDenyWarnings = dtb__621; f_CliOpts_optShowWarnings = dtb__622; f_CliOpts_optFormatExplicit = dtb__623; f_CliOpts_optWarningsExplicit = dtb__624; f_CliOpts_optDenyExplicit = dtb__625; f_CliOpts_optMaxErrors = dtb__626; f_CliOpts_optContinueOnError = dtb__627; f_CliOpts_optSarifItems = dtb__628; f_CliOpts_optRelease = dtb__629; f_CliOpts_optShowCascade = dtb__630; f_CliOpts_optWithSources = dtb__631; f_CliOpts_optFailFast = dtb__632; f_CliOpts_optTarget = dtb__633; f_CliOpts_optWasmOpt = dtb__634; f_CliOpts_optOptLevel = dtb__635; f_CliOpts_optExplain = dtb__636; f_CliOpts_optFix = dtb__637; f_CliOpts_optCheckScopes = dtb__638 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))

# 85 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__639; f_CliOpts_optDiagLang = dtb__640; f_CliOpts_optLangExplicit = dtb__641; f_CliOpts_optDenyWarnings = dtb__642; f_CliOpts_optShowWarnings = dtb__643; f_CliOpts_optFormatExplicit = dtb__644; f_CliOpts_optWarningsExplicit = dtb__645; f_CliOpts_optDenyExplicit = dtb__646; f_CliOpts_optMaxErrors = dtb__647; f_CliOpts_optContinueOnError = dtb__648; f_CliOpts_optSarifItems = dtb__649; f_CliOpts_optRelease = dtb__650; f_CliOpts_optShowCascade = dtb__651; f_CliOpts_optWithSources = dtb__652; f_CliOpts_optFailFast = dtb__653; f_CliOpts_optTarget = dtb__654; f_CliOpts_optWasmOpt = dtb__655; f_CliOpts_optOptLevel = dtb__656; f_CliOpts_optExplain = dtb__657; f_CliOpts_optFix = dtb__658; f_CliOpts_optCheckScopes = dtb__659 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vunac/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__660; f_CliOpts_optDiagLang = dtb__661; f_CliOpts_optLangExplicit = dtb__662; f_CliOpts_optDenyWarnings = dtb__663; f_CliOpts_optShowWarnings = dtb__664; f_CliOpts_optFormatExplicit = dtb__665; f_CliOpts_optWarningsExplicit = dtb__666; f_CliOpts_optDenyExplicit = dtb__667; f_CliOpts_optMaxErrors = dtb__668; f_CliOpts_optContinueOnError = dtb__669; f_CliOpts_optSarifItems = dtb__670; f_CliOpts_optRelease = dtb__671; f_CliOpts_optShowCascade = dtb__672; f_CliOpts_optWithSources = dtb__673; f_CliOpts_optFailFast = dtb__674; f_CliOpts_optTarget = dtb__675; f_CliOpts_optWasmOpt = dtb__676; f_CliOpts_optOptLevel = dtb__677; f_CliOpts_optExplain = dtb__678; f_CliOpts_optFix = dtb__679; f_CliOpts_optCheckScopes = dtb__680 } -> dtb__667
  | _ -> failwith "DT: impossible branch"
))

# 87 "app/Vunac/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__681; f_CliOpts_optDiagLang = dtb__682; f_CliOpts_optLangExplicit = dtb__683; f_CliOpts_optDenyWarnings = dtb__684; f_CliOpts_optShowWarnings = dtb__685; f_CliOpts_optFormatExplicit = dtb__686; f_CliOpts_optWarningsExplicit = dtb__687; f_CliOpts_optDenyExplicit = dtb__688; f_CliOpts_optMaxErrors = dtb__689; f_CliOpts_optContinueOnError = dtb__690; f_CliOpts_optSarifItems = dtb__691; f_CliOpts_optRelease = dtb__692; f_CliOpts_optShowCascade = dtb__693; f_CliOpts_optWithSources = dtb__694; f_CliOpts_optFailFast = dtb__695; f_CliOpts_optTarget = dtb__696; f_CliOpts_optWasmOpt = dtb__697; f_CliOpts_optOptLevel = dtb__698; f_CliOpts_optExplain = dtb__699; f_CliOpts_optFix = dtb__700; f_CliOpts_optCheckScopes = dtb__701 } -> dtb__689
  | _ -> failwith "DT: impossible branch"
))

# 88 "app/Vunac/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__702; f_CliOpts_optDiagLang = dtb__703; f_CliOpts_optLangExplicit = dtb__704; f_CliOpts_optDenyWarnings = dtb__705; f_CliOpts_optShowWarnings = dtb__706; f_CliOpts_optFormatExplicit = dtb__707; f_CliOpts_optWarningsExplicit = dtb__708; f_CliOpts_optDenyExplicit = dtb__709; f_CliOpts_optMaxErrors = dtb__710; f_CliOpts_optContinueOnError = dtb__711; f_CliOpts_optSarifItems = dtb__712; f_CliOpts_optRelease = dtb__713; f_CliOpts_optShowCascade = dtb__714; f_CliOpts_optWithSources = dtb__715; f_CliOpts_optFailFast = dtb__716; f_CliOpts_optTarget = dtb__717; f_CliOpts_optWasmOpt = dtb__718; f_CliOpts_optOptLevel = dtb__719; f_CliOpts_optExplain = dtb__720; f_CliOpts_optFix = dtb__721; f_CliOpts_optCheckScopes = dtb__722 } -> dtb__711
  | _ -> failwith "DT: impossible branch"
))

# 89 "app/Vunac/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__723; f_CliOpts_optDiagLang = dtb__724; f_CliOpts_optLangExplicit = dtb__725; f_CliOpts_optDenyWarnings = dtb__726; f_CliOpts_optShowWarnings = dtb__727; f_CliOpts_optFormatExplicit = dtb__728; f_CliOpts_optWarningsExplicit = dtb__729; f_CliOpts_optDenyExplicit = dtb__730; f_CliOpts_optMaxErrors = dtb__731; f_CliOpts_optContinueOnError = dtb__732; f_CliOpts_optSarifItems = dtb__733; f_CliOpts_optRelease = dtb__734; f_CliOpts_optShowCascade = dtb__735; f_CliOpts_optWithSources = dtb__736; f_CliOpts_optFailFast = dtb__737; f_CliOpts_optTarget = dtb__738; f_CliOpts_optWasmOpt = dtb__739; f_CliOpts_optOptLevel = dtb__740; f_CliOpts_optExplain = dtb__741; f_CliOpts_optFix = dtb__742; f_CliOpts_optCheckScopes = dtb__743 } -> dtb__733
  | _ -> failwith "DT: impossible branch"
))

# 90 "app/Vunac/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__744; f_CliOpts_optDiagLang = dtb__745; f_CliOpts_optLangExplicit = dtb__746; f_CliOpts_optDenyWarnings = dtb__747; f_CliOpts_optShowWarnings = dtb__748; f_CliOpts_optFormatExplicit = dtb__749; f_CliOpts_optWarningsExplicit = dtb__750; f_CliOpts_optDenyExplicit = dtb__751; f_CliOpts_optMaxErrors = dtb__752; f_CliOpts_optContinueOnError = dtb__753; f_CliOpts_optSarifItems = dtb__754; f_CliOpts_optRelease = dtb__755; f_CliOpts_optShowCascade = dtb__756; f_CliOpts_optWithSources = dtb__757; f_CliOpts_optFailFast = dtb__758; f_CliOpts_optTarget = dtb__759; f_CliOpts_optWasmOpt = dtb__760; f_CliOpts_optOptLevel = dtb__761; f_CliOpts_optExplain = dtb__762; f_CliOpts_optFix = dtb__763; f_CliOpts_optCheckScopes = dtb__764 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 91 "app/Vunac/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__765; f_CliOpts_optDiagLang = dtb__766; f_CliOpts_optLangExplicit = dtb__767; f_CliOpts_optDenyWarnings = dtb__768; f_CliOpts_optShowWarnings = dtb__769; f_CliOpts_optFormatExplicit = dtb__770; f_CliOpts_optWarningsExplicit = dtb__771; f_CliOpts_optDenyExplicit = dtb__772; f_CliOpts_optMaxErrors = dtb__773; f_CliOpts_optContinueOnError = dtb__774; f_CliOpts_optSarifItems = dtb__775; f_CliOpts_optRelease = dtb__776; f_CliOpts_optShowCascade = dtb__777; f_CliOpts_optWithSources = dtb__778; f_CliOpts_optFailFast = dtb__779; f_CliOpts_optTarget = dtb__780; f_CliOpts_optWasmOpt = dtb__781; f_CliOpts_optOptLevel = dtb__782; f_CliOpts_optExplain = dtb__783; f_CliOpts_optFix = dtb__784; f_CliOpts_optCheckScopes = dtb__785 } -> dtb__777
  | _ -> failwith "DT: impossible branch"
))

# 92 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__786; f_CliOpts_optDiagLang = dtb__787; f_CliOpts_optLangExplicit = dtb__788; f_CliOpts_optDenyWarnings = dtb__789; f_CliOpts_optShowWarnings = dtb__790; f_CliOpts_optFormatExplicit = dtb__791; f_CliOpts_optWarningsExplicit = dtb__792; f_CliOpts_optDenyExplicit = dtb__793; f_CliOpts_optMaxErrors = dtb__794; f_CliOpts_optContinueOnError = dtb__795; f_CliOpts_optSarifItems = dtb__796; f_CliOpts_optRelease = dtb__797; f_CliOpts_optShowCascade = dtb__798; f_CliOpts_optWithSources = dtb__799; f_CliOpts_optFailFast = dtb__800; f_CliOpts_optTarget = dtb__801; f_CliOpts_optWasmOpt = dtb__802; f_CliOpts_optOptLevel = dtb__803; f_CliOpts_optExplain = dtb__804; f_CliOpts_optFix = dtb__805; f_CliOpts_optCheckScopes = dtb__806 } -> dtb__799
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__807; f_CliOpts_optDiagLang = dtb__808; f_CliOpts_optLangExplicit = dtb__809; f_CliOpts_optDenyWarnings = dtb__810; f_CliOpts_optShowWarnings = dtb__811; f_CliOpts_optFormatExplicit = dtb__812; f_CliOpts_optWarningsExplicit = dtb__813; f_CliOpts_optDenyExplicit = dtb__814; f_CliOpts_optMaxErrors = dtb__815; f_CliOpts_optContinueOnError = dtb__816; f_CliOpts_optSarifItems = dtb__817; f_CliOpts_optRelease = dtb__818; f_CliOpts_optShowCascade = dtb__819; f_CliOpts_optWithSources = dtb__820; f_CliOpts_optFailFast = dtb__821; f_CliOpts_optTarget = dtb__822; f_CliOpts_optWasmOpt = dtb__823; f_CliOpts_optOptLevel = dtb__824; f_CliOpts_optExplain = dtb__825; f_CliOpts_optFix = dtb__826; f_CliOpts_optCheckScopes = dtb__827 } -> dtb__821
  | _ -> failwith "DT: impossible branch"
))

# 94 "app/Vunac/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__828; f_CliOpts_optDiagLang = dtb__829; f_CliOpts_optLangExplicit = dtb__830; f_CliOpts_optDenyWarnings = dtb__831; f_CliOpts_optShowWarnings = dtb__832; f_CliOpts_optFormatExplicit = dtb__833; f_CliOpts_optWarningsExplicit = dtb__834; f_CliOpts_optDenyExplicit = dtb__835; f_CliOpts_optMaxErrors = dtb__836; f_CliOpts_optContinueOnError = dtb__837; f_CliOpts_optSarifItems = dtb__838; f_CliOpts_optRelease = dtb__839; f_CliOpts_optShowCascade = dtb__840; f_CliOpts_optWithSources = dtb__841; f_CliOpts_optFailFast = dtb__842; f_CliOpts_optTarget = dtb__843; f_CliOpts_optWasmOpt = dtb__844; f_CliOpts_optOptLevel = dtb__845; f_CliOpts_optExplain = dtb__846; f_CliOpts_optFix = dtb__847; f_CliOpts_optCheckScopes = dtb__848 } -> dtb__843
  | _ -> failwith "DT: impossible branch"
))

# 95 "app/Vunac/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__849; f_CliOpts_optDiagLang = dtb__850; f_CliOpts_optLangExplicit = dtb__851; f_CliOpts_optDenyWarnings = dtb__852; f_CliOpts_optShowWarnings = dtb__853; f_CliOpts_optFormatExplicit = dtb__854; f_CliOpts_optWarningsExplicit = dtb__855; f_CliOpts_optDenyExplicit = dtb__856; f_CliOpts_optMaxErrors = dtb__857; f_CliOpts_optContinueOnError = dtb__858; f_CliOpts_optSarifItems = dtb__859; f_CliOpts_optRelease = dtb__860; f_CliOpts_optShowCascade = dtb__861; f_CliOpts_optWithSources = dtb__862; f_CliOpts_optFailFast = dtb__863; f_CliOpts_optTarget = dtb__864; f_CliOpts_optWasmOpt = dtb__865; f_CliOpts_optOptLevel = dtb__866; f_CliOpts_optExplain = dtb__867; f_CliOpts_optFix = dtb__868; f_CliOpts_optCheckScopes = dtb__869 } -> dtb__865
  | _ -> failwith "DT: impossible branch"
))

# 97 "app/Vunac/Driver/CompilerCli.vuna"
let v_optOptLevel = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__870; f_CliOpts_optDiagLang = dtb__871; f_CliOpts_optLangExplicit = dtb__872; f_CliOpts_optDenyWarnings = dtb__873; f_CliOpts_optShowWarnings = dtb__874; f_CliOpts_optFormatExplicit = dtb__875; f_CliOpts_optWarningsExplicit = dtb__876; f_CliOpts_optDenyExplicit = dtb__877; f_CliOpts_optMaxErrors = dtb__878; f_CliOpts_optContinueOnError = dtb__879; f_CliOpts_optSarifItems = dtb__880; f_CliOpts_optRelease = dtb__881; f_CliOpts_optShowCascade = dtb__882; f_CliOpts_optWithSources = dtb__883; f_CliOpts_optFailFast = dtb__884; f_CliOpts_optTarget = dtb__885; f_CliOpts_optWasmOpt = dtb__886; f_CliOpts_optOptLevel = dtb__887; f_CliOpts_optExplain = dtb__888; f_CliOpts_optFix = dtb__889; f_CliOpts_optCheckScopes = dtb__890 } -> dtb__887
  | _ -> failwith "DT: impossible branch"
))

# 98 "app/Vunac/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__891; f_CliOpts_optDiagLang = dtb__892; f_CliOpts_optLangExplicit = dtb__893; f_CliOpts_optDenyWarnings = dtb__894; f_CliOpts_optShowWarnings = dtb__895; f_CliOpts_optFormatExplicit = dtb__896; f_CliOpts_optWarningsExplicit = dtb__897; f_CliOpts_optDenyExplicit = dtb__898; f_CliOpts_optMaxErrors = dtb__899; f_CliOpts_optContinueOnError = dtb__900; f_CliOpts_optSarifItems = dtb__901; f_CliOpts_optRelease = dtb__902; f_CliOpts_optShowCascade = dtb__903; f_CliOpts_optWithSources = dtb__904; f_CliOpts_optFailFast = dtb__905; f_CliOpts_optTarget = dtb__906; f_CliOpts_optWasmOpt = dtb__907; f_CliOpts_optOptLevel = dtb__908; f_CliOpts_optExplain = dtb__909; f_CliOpts_optFix = dtb__910; f_CliOpts_optCheckScopes = dtb__911 } -> dtb__909
  | _ -> failwith "DT: impossible branch"
))

# 100 "app/Vunac/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__912; f_CliOpts_optDiagLang = dtb__913; f_CliOpts_optLangExplicit = dtb__914; f_CliOpts_optDenyWarnings = dtb__915; f_CliOpts_optShowWarnings = dtb__916; f_CliOpts_optFormatExplicit = dtb__917; f_CliOpts_optWarningsExplicit = dtb__918; f_CliOpts_optDenyExplicit = dtb__919; f_CliOpts_optMaxErrors = dtb__920; f_CliOpts_optContinueOnError = dtb__921; f_CliOpts_optSarifItems = dtb__922; f_CliOpts_optRelease = dtb__923; f_CliOpts_optShowCascade = dtb__924; f_CliOpts_optWithSources = dtb__925; f_CliOpts_optFailFast = dtb__926; f_CliOpts_optTarget = dtb__927; f_CliOpts_optWasmOpt = dtb__928; f_CliOpts_optOptLevel = dtb__929; f_CliOpts_optExplain = dtb__930; f_CliOpts_optFix = dtb__931; f_CliOpts_optCheckScopes = dtb__932 } -> dtb__931
  | _ -> failwith "DT: impossible branch"
))

# 102 "app/Vunac/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__933; f_CliOpts_optDiagLang = dtb__934; f_CliOpts_optLangExplicit = dtb__935; f_CliOpts_optDenyWarnings = dtb__936; f_CliOpts_optShowWarnings = dtb__937; f_CliOpts_optFormatExplicit = dtb__938; f_CliOpts_optWarningsExplicit = dtb__939; f_CliOpts_optDenyExplicit = dtb__940; f_CliOpts_optMaxErrors = dtb__941; f_CliOpts_optContinueOnError = dtb__942; f_CliOpts_optSarifItems = dtb__943; f_CliOpts_optRelease = dtb__944; f_CliOpts_optShowCascade = dtb__945; f_CliOpts_optWithSources = dtb__946; f_CliOpts_optFailFast = dtb__947; f_CliOpts_optTarget = dtb__948; f_CliOpts_optWasmOpt = dtb__949; f_CliOpts_optOptLevel = dtb__950; f_CliOpts_optExplain = dtb__951; f_CliOpts_optFix = dtb__952; f_CliOpts_optCheckScopes = dtb__953 } -> dtb__953
  | _ -> failwith "DT: impossible branch"
))

# 1171 "app/Vunac/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__954; f_RangeEdit_reEnd = dtb__955; f_RangeEdit_reText = dtb__956 } -> dtb__954
  | _ -> failwith "DT: impossible branch"
))

# 1172 "app/Vunac/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__957; f_RangeEdit_reEnd = dtb__958; f_RangeEdit_reText = dtb__959 } -> dtb__958
  | _ -> failwith "DT: impossible branch"
))

# 1173 "app/Vunac/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__960; f_RangeEdit_reEnd = dtb__961; f_RangeEdit_reText = dtb__962 } -> dtb__962
  | _ -> failwith "DT: impossible branch"
))

# 1286 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__963; f_PreparedFix_pfText = dtb__964; f_PreparedFix_pfCount = dtb__965 } -> dtb__963
  | _ -> failwith "DT: impossible branch"
))

# 1287 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__966; f_PreparedFix_pfText = dtb__967; f_PreparedFix_pfCount = dtb__968 } -> dtb__967
  | _ -> failwith "DT: impossible branch"
))

# 1288 "app/Vunac/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__969; f_PreparedFix_pfText = dtb__970; f_PreparedFix_pfCount = dtb__971 } -> dtb__971
  | _ -> failwith "DT: impossible branch"
))
